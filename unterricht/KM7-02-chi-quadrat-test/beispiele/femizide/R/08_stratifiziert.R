# 08_stratifiziert.R — dasselbe Verhältnis, einmal mit Alter bereinigt
#
# Baut auf den Objekten aus 06_nenner.R und 07_raten.R auf (bev_jd, pks,
# PRO_100000, zeige). Zwei Tabellen, dieselbe Auswertung:
#   F  Opfer vollendeter Morde an Frauen (PKS-Beilage 2019–2023),
#      Altersklasse × Österreich / nicht Österreich
#   G  IKF-Tabelle A 40: Tatverdächtige 2010–2020 nach Herkunft ×
#      zehnjähriger Altersgruppe
#
# Eine rohe Rate vergleicht zwei Gruppen, die unterschiedlich alt sein
# können. Hier wird dreimal gerechnet: roh, je Altersklasse und als
# zusammengefasstes Verhältnis mit gleicher Altersgewichtung. Die Skripte
# rechnen Verhältnisse, sie deuten sie nicht: ein Verhältnis aus
# angezeigten Fällen je Einwohner hängt auch von Anzeigeverhalten und
# Staatsbürgerschaftsrecht ab, nicht nur vom Alter.

# --- eine Auswertung, zwei Anwendungen ---------------------------------------
# `d` braucht je Schicht (Altersklasse) und Gruppe (Österreich / nicht
# Österreich) die Fälle und die Personenjahre — vollständig, also jede
# Schicht in beiden Gruppen.
#
# Mantel-Haenszel-Ratenverhältnis (nicht-Österreich / Österreich) über die
# Schichten i, mit a = Fälle nicht-Österreich, b = Fälle Österreich,
# N1 = Personenjahre nicht-Österreich, N0 = Personenjahre Österreich und
# T = N1 + N0:
#
#   RR_MH = Σ(a·N0/T) / Σ(b·N1/T)
#
# Varianz des Logarithmus nach Greenland & Robins (1985) für
# Raten (Inzidenzdichten):
#
#   Var(ln RR_MH) = Σ[(a + b)·N1·N0 / T²] / [ Σ(a·N0/T) · Σ(b·N1/T) ]
#
# Direkt standardisierte Raten: je Gruppe die Raten der Schichten,
# gewichtet mit der Altersstruktur aller Personenjahre (beider Gruppen).
stratifiziert <- function(d) {
  breit <- d |>
    mutate(gruppe = if_else(gruppe == "Österreich", "oesterreich", "nicht_oesterreich")) |>
    pivot_wider(names_from = gruppe, values_from = c(faelle, personenjahre)) |>
    arrange(schicht)
  stopifnot(nrow(breit) == n_distinct(d$schicht), !anyNA(breit))

  b <- breit$faelle_oesterreich
  a <- breit$faelle_nicht_oesterreich
  n0 <- breit$personenjahre_oesterreich
  n1 <- breit$personenjahre_nicht_oesterreich
  gesamt <- n0 + n1
  stopifnot(all(n0 > 0), all(n1 > 0), sum(a) > 0, sum(b) > 0)

  tabelle <- breit |>
    mutate(
      rate_oe = b / n0 * PRO_100000,
      rate_noe = a / n1 * PRO_100000,
      rate_ratio = rate_noe / rate_oe,
      anteil_personenjahre = gesamt / sum(gesamt)
    ) |>
    rename(faelle_oe = faelle_oesterreich, faelle_noe = faelle_nicht_oesterreich,
           personenjahre_oe = personenjahre_oesterreich,
           personenjahre_noe = personenjahre_nicht_oesterreich)

  # roh: alle Schichten zusammen
  roh <- (sum(a) / sum(n1)) / (sum(b) / sum(n0))
  # Mantel-Haenszel über die Schichten
  mh <- sum(a * n0 / gesamt) / sum(b * n1 / gesamt)
  var_ln_mh <- sum((a + b) * n1 * n0 / gesamt^2) /
    (sum(a * n0 / gesamt) * sum(b * n1 / gesamt))
  # direkt standardisiert: Altersstruktur aller Personenjahre als Gewicht
  gewichte <- gesamt / sum(gesamt)
  std_oe <- sum(gewichte * b / n0) * PRO_100000
  std_noe <- sum(gewichte * a / n1) * PRO_100000

  zusammenfassung <- tibble(
    verfahren = c("roh", "Mantel-Haenszel", "standardisiert"),
    rate_oe = c(sum(b) / sum(n0) * PRO_100000, NA, std_oe),
    rate_noe = c(sum(a) / sum(n1) * PRO_100000, NA, std_noe),
    rate_ratio = c(roh, mh, std_noe / std_oe),
    ratio_unten = c(
      exp(log(roh) - 1.96 * sqrt(1 / sum(a) + 1 / sum(b))),
      exp(log(mh) - 1.96 * sqrt(var_ln_mh)),
      NA
    ),
    ratio_oben = c(
      exp(log(roh) + 1.96 * sqrt(1 / sum(a) + 1 / sum(b))),
      exp(log(mh) + 1.96 * sqrt(var_ln_mh)),
      NA
    )
  )
  list(tabelle = tabelle, zusammenfassung = zusammenfassung)
}

# Ausgabe mit einem Satz zu Richtung und Größenordnung. Verglichen wird das
# Mantel-Haenszel-Verhältnis mit dem rohen; die Schwellen für „kaum“,
# „merklich“ und „deutlich“ (10 % und 50 % Abweichung) sind rein
# beschreibend — ein Ergebnis, das sich nicht bewegt, ist ein Ergebnis.
berichte_stratifiziert <- function(titel, erg) {
  cat("\n================ ", titel, "\n", sep = "")
  zeige(erg$tabelle, n = Inf)
  zeige(erg$zusammenfassung, n = Inf)

  z <- erg$zusammenfassung
  hole <- function(name, spalte) z[[spalte]][z$verfahren == name]
  roh <- hole("roh", "rate_ratio")
  mh <- hole("Mantel-Haenszel", "rate_ratio")
  std <- hole("standardisiert", "rate_ratio")
  gleiche_seite <- length(unique(sign(c(log(roh), log(mh), log(std))))) == 1
  schliesst_1 <- function(name) {
    hole(name, "ratio_unten") <= 1 & hole(name, "ratio_oben") >= 1
  }
  aenderung <- mh / roh - 1
  groesse <- case_when(
    abs(aenderung) < 0.1 ~ "nicht",
    abs(aenderung) < 0.5 ~ "merklich",
    TRUE ~ "deutlich"
  )
  cat("Schließt das Intervall den Wert 1 ein? roh:", schliesst_1("roh"),
      " | Mantel-Haenszel:", schliesst_1("Mantel-Haenszel"), "\n")
  if (gleiche_seite) {
    cat("Satz: Alle drei Verfahren liegen auf derselben Seite von 1; das",
        "Mantel-Haenszel-Verhältnis liegt", round(abs(aenderung) * 100, 1), "%",
        if_else(aenderung > 0, "über", "unter"),
        "dem rohen Verhältnis — die Größenordnung ändert sich", groesse, ".\n")
  } else {
    # Welches Verfahren liegt auf der anderen Seite von 1 als das rohe?
    andere <- z$verfahren[sign(log(z$rate_ratio)) != sign(log(roh))]
    cat("Satz: Nicht alle drei Verfahren liegen auf derselben Seite von 1 (roh",
        round(roh, 2), "| Mantel-Haenszel", round(mh, 2), "| standardisiert",
        round(std, 2), "); auf der anderen Seite als das rohe Verhältnis liegt:",
        str_c(andere, collapse = ", "), ".")
    if (schliesst_1("roh") && schliesst_1("Mantel-Haenszel")) {
      cat(" Beide Intervalle schließen den Wert 1 ein: ob über oder unter 1,",
          "ist bei diesen Zahlen nicht zu entscheiden — die Richtung hängt",
          "am Verfahren, nicht an den Fällen.\n")
    } else {
      cat("\n")
    }
  }
}

# === F. Opfer vollendeter Morde an Frauen (PKS 2019–2023) ====================
JAHRE_OPFER <- 2019:2023
ABSCHNITT_OPFER <- "mord_vollendet_opfer_alter_nation"

# Hierarchie des Abschnitts: Bundesland → Altersklasse → Nationalität.
# Das Label entscheidet über die Ebene (siehe 02_tidy.R); die Summen- und
# Bundeslandzeilen waren dort schon markiert.
opfer_roh <- pks |>
  filter(abschnitt == ABSCHNITT_OPFER, !ist_summe, !ist_bundesland) |>
  group_by(bundesland) |>
  mutate(altersklasse = if_else(str_detect(label, altersklasse_re), label, NA_character_)) |>
  fill(altersklasse, .direction = "down") |>
  ungroup() |>
  mutate(
    art = case_when(
      str_detect(label, altersklasse_re) ~ "Altersklasse",
      label == "Ungeklärte Staatsangehörigkeit" ~ "ungeklärt",
      label == "Österreich" ~ "Österreich",
      TRUE ~ "nicht Österreich"
    )
  )

summen_opfer <- pks |>
  filter(abschnitt == ABSCHNITT_OPFER, ist_summe) |>
  select(jahr, gedruckt = anzahl)
bundesland_opfer <- pks |> filter(abschnitt == ABSCHNITT_OPFER, ist_bundesland)

cat("\n== F. Opfer vollendeter Morde an Frauen, Abschnitt", ABSCHNITT_OPFER, "\n")
cat("   Zeilen im Abschnitt (je Jahr):", nrow(pks |> filter(abschnitt == ABSCHNITT_OPFER, jahr == 2019)),
    "| Bundesland-Zeilen:", nrow(bundesland_opfer) / length(JAHRE_OPFER),
    "| Summenzeilen:", nrow(summen_opfer), "\n")

# Jede Nationalitätszeile braucht eine Altersklasse — sonst stimmt die
# Hierarchie nicht, und die Zellen ließen sich nicht zuordnen.
stopifnot(!anyNA(opfer_roh$altersklasse))

# Was weggelassen wird, wird gezählt: die ungeklärten Fälle bleiben in der
# Kontrolle, aber nicht in der Zweiteilung.
opfer_zellen <- opfer_roh |> filter(art != "Altersklasse")
opfer_ungeklaert <- opfer_zellen |> filter(art == "ungeklärt")
cat("   weg in der Zweiteilung: Ungeklärte Staatsangehörigkeit —",
    sum(opfer_ungeklaert$anzahl), "Fälle in", nrow(opfer_ungeklaert), "Zellen\n")
cat("   weg: Bundesland-Zeilen —", sum(bundesland_opfer$anzahl),
    "Fälle | Summenzeilen —", sum(summen_opfer$gedruckt), "Fälle\n")

# Kontrolle: die Summe aller Zellen je Jahr (inklusive der ungeklärten)
# ist die gedruckte Österreich-Zeile des Abschnitts.
opfer_probe <- opfer_zellen |>
  summarise(summe = sum(anzahl), .by = jahr) |>
  left_join(summen_opfer, by = "jahr")
cat("\n   Kontrolle: Summe aller Zellen je Jahr gegen die gedruckte Österreich-Zeile:\n")
zeige(opfer_probe, n = Inf)
stopifnot(nrow(opfer_probe) == length(JAHRE_OPFER),
          all(opfer_probe$summe == opfer_probe$gedruckt))

# Die Zweiteilung: Fälle je Altersklasse, über die Jahre summiert.
opfer <- opfer_zellen |>
  filter(art %in% c("Österreich", "nicht Österreich")) |>
  rename(gruppe = art) |>
  summarise(faelle = sum(anzahl), .by = c(altersklasse, gruppe))
stopifnot(sum(opfer$faelle) + sum(opfer_ungeklaert$anzahl) == sum(opfer_probe$gedruckt))

# --- Nenner: Frauen im Jahresdurchschnitt 2019–2023, nach Altersklasse --------
# Die Einzelalter der Datei 2 werden auf die Altersklassen der Beilage
# zusammengefasst. Die Klassengrenzen stehen in den Labels der Beilage
# („40 bis unter 65 J.“): links einschließlich, rechts ausschließlich.
altersklassen <- opfer_roh |> filter(art == "Altersklasse") |>
  distinct(altersklasse) |>
  # „unter 6 J.“ beginnt bei 0; sonst nennt das Label die Untergrenze.
  mutate(von = if_else(str_detect(altersklasse, "^unter"), 0L,
                       as.integer(str_extract(altersklasse, "\\d+")))) |>
  arrange(von)
stopifnot(!anyNA(altersklassen$von), all(diff(altersklassen$von) > 0),
          altersklassen$altersklasse[nrow(altersklassen)] == "65 und älter")
alterklassen_grenzen <- c(altersklassen$von, max(bev_jd$alter) + 1)
altersklassen <- altersklassen$altersklasse
cat("   Altersklassen der Beilage:", str_c(altersklassen, collapse = ", "), "\n")

zuordnung_alter <- bev_jd |>
  filter(geschlecht == "Frauen", alter %in% 0:100) |>
  distinct(alter) |>
  mutate(altersklasse = cut(alter, alterklassen_grenzen, labels = altersklassen,
                            right = FALSE)) |>
  summarise(alter_von = min(alter), alter_bis = max(alter), .by = altersklasse)

cat("\n   Zuordnung Einzelalter -> Altersklasse der Beilage:\n")
zeige(zuordnung_alter, n = Inf)

frauen_jahre <- bev_jd |>
  filter(geschlecht == "Frauen", jahr %in% JAHRE_OPFER,
         staatsang %in% c("Österreich", "Ausland")) |>
  mutate(altersklasse = cut(alter, alterklassen_grenzen, labels = altersklassen,
                            right = FALSE)) |>
  summarise(personenjahre = sum(bevoelkerung), .by = c(altersklasse, staatsang)) |>
  mutate(altersklasse = as.character(altersklasse))

# Kontrolle: die Klassen ergeben je Jahr die Gesamtzahl der Frauen
# (Österreich + Ausland = Zeile „zusammen“ der Datei 2).
frauen_probe <- bev_jd |>
  filter(geschlecht == "Frauen", jahr %in% JAHRE_OPFER) |>
  summarise(
    zusammen = sum(bevoelkerung * (staatsang == "zusammen")),
    klassen = sum(bevoelkerung * (staatsang %in% c("Österreich", "Ausland"))),
    .by = jahr
  ) |>
  mutate(differenz = round(klassen - zusammen, 3))
cat("\n   Kontrolle Nenner: Österreich + Ausland = zusammen (Frauen, je Jahr):\n")
zeige(frauen_probe, n = Inf)
stopifnot(all(frauen_probe$differenz == 0))

opfer_daten <- opfer |>
  # Leere Zellen sind null Fälle — sie werden ergänzt, nicht weggelassen.
  complete(altersklasse, gruppe, fill = list(faelle = 0)) |>
  left_join(
    frauen_jahre |>
      mutate(gruppe = if_else(staatsang == "Österreich", "Österreich", "nicht Österreich")) |>
      select(altersklasse, gruppe, personenjahre),
    by = c("altersklasse", "gruppe")
  ) |>
  mutate(schicht = factor(altersklasse, levels = altersklassen)) |>
  select(-altersklasse)
stopifnot(!anyNA(opfer_daten$personenjahre))

opfer_erg <- stratifiziert(opfer_daten)
berichte_stratifiziert("F. Opfer nach Altersklasse (PKS 2019–2023), Frauenjahre als Nenner",
                       opfer_erg)

# === G. IKF-Tabelle A 40: Tatverdächtige nach Herkunft und Alter =============
# Tatverdächtige bei Morden und Mordversuchen mit weiblichen Opfern
# 2010–2020, Herkunft × zehnjährige Altersgruppe. Die Tabelle ist eine
# bereits veröffentlichte Kreuzung aus der Studie (siehe
# daten/schueler/ikf-a40-b40/README_femizide.md) — kein Rohdatensatz.
JAHRE_IKF <- 2010:2020

ikf_a40 <- readr::read_csv(
  here::here("daten", "schueler", "ikf-a40-b40", "femizide_taeter_nationalitaet_alter.csv"),
  show_col_types = FALSE
)
cat("\n== G. IKF-Tabelle A 40: Tatverdächtige 2010–2020 nach Herkunft × Altersgruppe\n")
cat("   Zeilen:", nrow(ikf_a40), "| Tatverdächtige gesamt:", sum(ikf_a40$anzahl),
    "| Herkünfte:", str_c(sort(unique(ikf_a40$herkunft)), collapse = ", "), "\n")

# Was weggelassen wird, wird gezählt.
ikf_weg_herkunft <- ikf_a40 |> filter(herkunft == "staatenlos_ungeklaert_kA")
ikf_weg_alter <- ikf_a40 |> filter(herkunft != "staatenlos_ungeklaert_kA", altersgruppe == "kA")
cat("   weg: staatenlos / ungeklärt / k.A. —", sum(ikf_weg_herkunft$anzahl),
    "Tatverdächtige | Altersgruppe k.A. —", sum(ikf_weg_alter$anzahl), "Tatverdächtige\n")

# Zweiteilung: Oesterreich gegen EU_Mitgliedsstaat + Drittstaat.
ikf_daten <- ikf_a40 |>
  filter(herkunft != "staatenlos_ungeklaert_kA", altersgruppe != "kA") |>
  mutate(
    gruppe = if_else(herkunft == "Oesterreich", "Österreich", "nicht Österreich"),
    schicht = altersgruppe
  ) |>
  summarise(faelle = sum(anzahl), .by = c(schicht, gruppe))
stopifnot(sum(ikf_daten$faelle) == sum(ikf_a40$anzahl) - sum(ikf_weg_herkunft$anzahl) -
            sum(ikf_weg_alter$anzahl))

# --- Nenner: Gesamtbevölkerung (Männer und Frauen) im Jahresdurchschnitt ------
# 2010–2020, je zehnjähriger Altersgruppe 10–19 bis 90–99. Die Datei 2 trennt
# nur österreichisch / ausländisch: „Ausland“ ist der Nenner für
# EU-Mitgliedsstaaten und Drittstaaten zusammen — und enthält auch die
# Staatenlosen und Ungeklärten, die im Zähler nicht mitzählen.
bev_grenze <- bev_jd |>
  filter(geschlecht == "Männer und Frauen", jahr %in% JAHRE_IKF,
         staatsang == "zusammen") |>
  summarise(personenjahre = sum(bevoelkerung),
            personenjahre_100plus = sum(bevoelkerung[alter == 100]))
cat("\n   Grenze: Alter 100 Jahre und älter bleibt unberücksichtigt —",
    round(100 * bev_grenze$personenjahre_100plus / bev_grenze$personenjahre, 2),
    "% der Personenjahre, nämlich (", format(round(bev_grenze$personenjahre_100plus), big.mark = " "),
    "von", format(round(bev_grenze$personenjahre), big.mark = " "), ")\n")

ikf_jahre <- bev_jd |>
  filter(geschlecht == "Männer und Frauen", jahr %in% JAHRE_IKF,
         staatsang %in% c("Österreich", "Ausland"), alter %in% 10:99) |>
  mutate(schicht = str_c(alter %/% 10 * 10, "-", alter %/% 10 * 10 + 9)) |>
  summarise(personenjahre = sum(bevoelkerung), .by = c(schicht, staatsang)) |>
  mutate(gruppe = if_else(staatsang == "Österreich", "Österreich", "nicht Österreich")) |>
  select(schicht, gruppe, personenjahre)

ikf_schichten <- sort(unique(ikf_daten$schicht))
stopifnot(all(ikf_schichten %in% ikf_jahre$schicht),
          setequal(unique(ikf_jahre$schicht), ikf_schichten))

ikf_daten <- ikf_daten |>
  complete(schicht, gruppe, fill = list(faelle = 0)) |>
  left_join(ikf_jahre, by = c("schicht", "gruppe")) |>
  mutate(schicht = factor(schicht, levels = ikf_schichten))
stopifnot(!anyNA(ikf_daten$personenjahre))

cat("   Zweiteilung:", str_c(sort(unique(ikf_daten$gruppe)), collapse = " / "),
    "| Tatverdächtige in der Auswertung:", sum(ikf_daten$faelle), "\n")

ikf_erg <- stratifiziert(ikf_daten)
berichte_stratifiziert("G. IKF A 40 nach Altersgruppe (2010–2020), Bevölkerung als Nenner",
                       ikf_erg)

# --- Ergebnisse sichern ------------------------------------------------------
# Je Schicht die Fälle, die Personenjahre und die Raten; daran angehängt die
# drei zusammengefassten Verhältnisse (roh, Mantel-Haenszel, standardisiert).
sichern_stratifiziert <- function(erg) {
  bind_rows(
    erg$tabelle |> mutate(verfahren = "je Schicht"),
    erg$zusammenfassung
  )
}
readr::write_csv(sichern_stratifiziert(opfer_erg),
                 here::here("ergebnisse", "opfer_stratifiziert.csv"))
readr::write_csv(sichern_stratifiziert(ikf_erg),
                 here::here("ergebnisse", "ikf_a40_stratifiziert.csv"))
cat("\n== Ergebnisse geschrieben nach ergebnisse/: opfer_stratifiziert.csv,",
    "ikf_a40_stratifiziert.csv\n")
