# 07_raten.R — § 201: zählen, rechnen, unsicher werden, gruppieren
#
# Dieselbe Zählung (Tatverdächtige nach Nationalität, § 201 StGB,
# 2020–2025), fünf Herangehensweisen:
#   A  nur zählen
#   B  mit Nenner rechnen
#   C  die Unsicherheit dazuholen
#   D  eine Mindestgröße als Regel
#   E  Gruppen bilden statt Länder vergleichen
# Die Skripte rechnen Verhältnisse, sie deuten sie nicht. Eine Rangfolge
# ist eine Rangfolge nach Anzahl oder nach Rate — keine Aussage über Menschen.
# Wer über die Verhältnisse spricht, spricht von angezeigten Tatverdächtigen
# je Einwohner — abhängig von Anzeigeverhalten, Alters- und
# Geschlechtsstruktur, Staatsbürgerschaftsrecht.

PRO_100000 <- 100000

# Tabellen ohne abgeschnittene Nationalitätsbezeichnungen ausgeben.
zeige <- function(x, n = 10) {
  print(as.data.frame(head(x, n)), digits = 3, row.names = FALSE)
  invisible(x)
}

# --- Exaktes Poisson-Intervall für eine Anzahl -------------------------------
# Eine Anzahl x wird als Realisation einer Poisson-Verteilung gelesen. Ihr
# exaktes 95 %-Intervall läuft von der halben Chi-Quadrat-Quantile mit 2·x
# Freiheitsgraden (0,025) bis zur halben mit 2·(x + 1) Freiheitsgraden
# (0,975); bei x = 0 ist die untere Grenze 0. Das Intervall braucht keinen
# Nenner — die Grenzen der Rate entstehen, indem man es durch die
# Personenjahre teilt.
poisson_intervall <- function(x, konfidenz = 0.95) {
  alpha <- 1 - konfidenz
  tibble(
    unten = if_else(x == 0, 0, qchisq(alpha / 2, 2 * x) / 2),
    oben = qchisq(1 - alpha / 2, 2 * (x + 1)) / 2
  )
}

# --- Nenner je Staat: Personenjahre 2020–2025 ---------------------------------
# Summe der sechs Jahresanfangsstände (Regel in 06_nenner.R). Fehlende
# Werte werden gezählt, nicht übersprungen: Einträge ohne jeden Wert im
# Zeitraum behalten NA.
personenjahre <- bev_land |>
  filter(jahr %in% JAHRE_TV) |>
  summarise(
    werte_fehlend = sum(is.na(bevoelkerung)),
    personenjahre = if_else(werte_fehlend == n(), NA_real_,
                            sum(bevoelkerung, na.rm = TRUE)),
    .by = "staatsang"
  ) |>
  rename(stat_label = staatsang)
cat("\n== Personenjahre", min(JAHRE_TV), "–", max(JAHRE_TV), "je Staat:",
    nrow(personenjahre), "Zeilen, davon ohne jeden Wert:",
    sum(is.na(personenjahre$personenjahre)), "\n")

# Jede Zeilenbezeichnung aus dem Mapping muss in der Bevölkerungstabelle
# stehen — sonst würde ein Land stillschweigend ohne Nenner bleiben.
mit_label <- staatsang_mapping |> filter(!is.na(stat_label))
stopifnot(all(mit_label$stat_label %in% personenjahre$stat_label))
# Und jedes Mapping-Land hat im Zeitraum sechs Werte.
stopifnot(all(personenjahre$werte_fehlend[match(mit_label$stat_label,
                                               personenjahre$stat_label)] == 0))

# --- Zähler je Nationalität: Summe der sechs Jahre ---------------------------
zaehler <- tv201 |>
  filter(pks_label != "Gesamt") |>
  summarise(tatverdaechtige = sum(anzahl), .by = "pks_label")
stopifnot(nrow(zaehler) == sum(staatsang_mapping$pks_label != "Gesamt"))

# --- A + B in einer Tabelle ---------------------------------------------------
# Zählen braucht keinen Nenner, Rechnen schon: die Zeilen mit „ohne Nenner“
# behalten ihre Zählung und bekommen NA bei den Raten.
intervall <- poisson_intervall(zaehler$tatverdaechtige)   # gleiche Zeilenordnung
raten201_land <- zaehler |>
  mutate(intervall_unten = intervall$unten, intervall_oben = intervall$oben) |>
  left_join(staatsang_mapping, by = "pks_label") |>
  left_join(personenjahre, by = "stat_label") |>
  mutate(
    rang_anzahl = as.integer(min_rank(desc(tatverdaechtige))),
    rate = tatverdaechtige / personenjahre * PRO_100000,
    rate_unten = intervall_unten / personenjahre * PRO_100000,
    rate_oben = intervall_oben / personenjahre * PRO_100000
  )

# === A. Nur zählen ===========================================================
cat("\n================ A. Nur zählen: Tatverdächtige je Nationalität",
    min(JAHRE_TV), "bis", max(JAHRE_TV), "\n")
cat("Nationalitäten in der Beilage:", nrow(raten201_land),
    "| mit mindestens einem Tatverdächtigen:",
    sum(raten201_land$tatverdaechtige > 0), "\n")
cat("Ohne Nenner:", sum(raten201_land$tatverdaechtige[is.na(raten201_land$personenjahre)]),
    "Tatverdächtige in", sum(is.na(raten201_land$personenjahre)),
    "Zeilen:", str_c(raten201_land$pks_label[is.na(raten201_land$personenjahre)],
                     collapse = ", "), "\n")
cat("\nRangfolge nach Anzahl, die ersten zehn (Rang 1 = häufigste):\n")
zeige(raten201_land |>
        arrange(rang_anzahl, pks_label) |>
        select(rang_anzahl, pks_label, gruppe, tatverdaechtige) |>
        head(10))

# === B. Mit Nenner rechnen ===================================================
# Nur die Nationalitäten mit Nenner. Dieselbe Zählung, andere Reihenfolge:
# Rangfolge nach Rate. Die Beilage führt nur Nationalitäten mit mindestens
# einem Tatverdächtigen — Staaten ohne einzigen Tatverdächtigen im Zeitraum
# stehen nicht in der Liste und damit auch nicht in dieser Rangfolge.
mit_nenner <- raten201_land |>
  filter(!is.na(personenjahre)) |>
  mutate(rang_rate = as.integer(min_rank(desc(rate))))

# Österreich ist die Vergleichsgröße.
at <- mit_nenner |> filter(pks_label == "Österreich")
stopifnot(nrow(at) == 1)

mit_nenner <- mit_nenner |>
  mutate(
    rate_ratio = rate / at$rate,
    # Grobes 95 %-Intervall für das Verhältnis zur Rate Österreichs:
    # exp(log(RR) ± 1,96 · sqrt(1/x1 + 1/x0)) — nur wo beide Zählungen > 0.
    # Österreich selbst ist die Bezugsgröße und bekommt kein Intervall.
    rate_ratio_unten = if_else(
      tatverdaechtige > 0 & pks_label != "Österreich",
      exp(log(rate_ratio) - 1.96 * sqrt(1 / tatverdaechtige + 1 / at$tatverdaechtige)),
      NA_real_
    ),
    rate_ratio_oben = if_else(
      tatverdaechtige > 0 & pks_label != "Österreich",
      exp(log(rate_ratio) + 1.96 * sqrt(1 / tatverdaechtige + 1 / at$tatverdaechtige)),
      NA_real_
    )
  )

cat("\n================ B. Mit Nenner rechnen: Rate je 100 000\n")
cat("Personenjahre = Summe der Bevölkerungsstände",
    str_c("01.01.", min(JAHRE_TV), "bis 01.01.", max(JAHRE_TV)), ".\n")
cat("Nationalitäten mit Nenner:", nrow(mit_nenner),
    "| ohne Tatverdächtige im Zeitraum:", sum(mit_nenner$tatverdaechtige == 0), "\n")
cat("\nRangfolge nach Rate, die ersten zehn:\n")
zeige(mit_nenner |>
        arrange(rang_rate, pks_label) |>
        select(rang_rate, pks_label, tatverdaechtige, personenjahre, rate,
               rate_unten, rate_oben) |>
        head(10))
cat("\nDie drei höchsten Raten — mit Anzahl und Personenjahren:\n")
zeige(mit_nenner |>
        arrange(rang_rate) |>
        slice_head(n = 3) |>
        select(pks_label, tatverdaechtige, personenjahre, rate, rate_unten, rate_oben))
cat("-> Eine hohe Rate aus einer kleinen Zählung ist kein Befund, sondern\n",
    "   eine kleine Zahl mit einem weiten Intervall (siehe C).\n")

# === C. Unsicherheit =========================================================
cat("\n================ C. Unsicherheit: die zehn häufigsten nach Anzahl\n")

# Überschneidung mit Österreich: das Intervall des Landes und das
# Intervall Österreichs haben einen gemeinsamen Bereich.
mit_nenner <- mit_nenner |>
  mutate(
    ueberlappt_at = rate_unten <= at$rate_oben & rate_oben >= at$rate_unten,
    # Strenger: das Intervall schließt die Rate Österreichs selbst ein.
    schliesst_at_ein = rate_unten <= at$rate & rate_oben >= at$rate,
    # Rang an der unteren bzw. oberen Intervallgrenze: dieselbe Rangfolge
    # nach Rate, nur steht für das Land nicht seine Rate, sondern seine
    # untere (obere) Intervallgrenze in der Reihe.
    rang_unten = map_int(rate_unten, ~ 1L + sum(rate > .x)),
    rang_oben = map_int(rate_oben, ~ 1L + sum(rate > .x))
  )
stopifnot(all(mit_nenner$rang_oben <= mit_nenner$rang_rate),
          all(mit_nenner$rang_rate <= mit_nenner$rang_unten))

top10 <- mit_nenner |> arrange(rang_anzahl) |> slice_head(n = 10)
cat("Die zehn häufigsten Nationalitäten nach Anzahl, mit Rate und Intervall:\n")
zeige(top10 |>
        select(rang_anzahl, pks_label, tatverdaechtige, rate, rate_unten, rate_oben,
               rang_rate, rang_unten, rang_oben))

andere <- mit_nenner |> filter(pks_label != "Österreich")
cat("Rate Österreichs:", round(at$rate, 1), "Intervall",
    round(at$rate_unten, 1), "bis", round(at$rate_oben, 1), "\n")
cat("Nationalitäten, deren Intervall Österreichs Intervall überlappt:",
    sum(andere$ueberlappt_at), "von", nrow(andere), "\n")
cat("Nationalitäten, deren Intervall Österreichs Rate einschließt:",
    sum(andere$schliesst_at_ein), "von", nrow(andere), "\n")
cat("Davon unter den zehn häufigsten:", sum(top10$ueberlappt_at[top10$pks_label != "Österreich"]),
    "von", sum(top10$pks_label != "Österreich"), "\n")
cat("Rangschwankung (Rang an der oberen bis an der unteren Intervallgrenze),\n",
    "  die zehn häufigsten:\n")
zeige(top10 |>
        select(pks_label, rang_rate, rang_unten, rang_oben) |>
        mutate(rang_spanne = str_c(rang_oben, " bis ", rang_unten)) |>
        select(pks_label, rang_rate, rang_spanne))

# === D. Mindestgröße als Regel ================================================
# Die beiden Schwellen sind eine Demonstration, keine Empfehlung. Sie zeigen
# nur, wie stark die Spitze einer Rangfolge von einer solchen Regel abhängt.
min_tatverdaechtige <- 20
min_personenjahre <- 50000

mit_nenner <- mit_nenner |>
  mutate(in_mindestgroesse = tatverdaechtige >= min_tatverdaechtige &
           personenjahre >= min_personenjahre)

cat("\n================ D. Mindestgröße als Regel\n")
cat("Regel: mindestens", min_tatverdaechtige, "Tatverdächtige und mindestens",
    min_personenjahre, "Personenjahre. (Eine Demonstration, keine Empfehlung.)\n")
cat("Nationalitäten mit Nenner:", nrow(mit_nenner),
    "| Regel erfüllt:", sum(mit_nenner$in_mindestgroesse), "\n")

weg <- mit_nenner |> filter(!in_mindestgroesse)
cat("Weggefallen:", nrow(weg), "\n")
cat("  nur an der Zahl der Tatverdächtigen:",
    sum(weg$tatverdaechtige < min_tatverdaechtige & weg$personenjahre >= min_personenjahre),
    "\n  nur an den Personenjahren:",
    sum(weg$tatverdaechtige >= min_tatverdaechtige & weg$personenjahre < min_personenjahre),
    "\n  an beiden:",
    sum(weg$tatverdaechtige < min_tatverdaechtige & weg$personenjahre < min_personenjahre),
    "\n")
cat("\nDie Weggefallenen mit den meisten Tatverdächtigen (die ersten zehn nach Anzahl):\n")
zeige(weg |> arrange(rang_anzahl) |> slice_head(n = 10) |>
        select(rang_anzahl, pks_label, tatverdaechtige, personenjahre, rang_rate))

liste_d <- mit_nenner |> filter(in_mindestgroesse) |> arrange(rang_rate, pks_label)
cat("\nSpitze der Rangfolge nach Rate ohne und mit Regel (je die ersten zehn):\n")
ohne_regel_spitze <- mit_nenner |> arrange(rang_rate) |> slice_head(n = 10)
cat("  ohne Regel:", str_c(ohne_regel_spitze$pks_label, collapse = ", "), "\n")
cat("  mit Regel: ", str_c(liste_d$pks_label[1:10], collapse = ", "), "\n")
cat("  weggefallen aus der Spitze:",
    str_c(setdiff(ohne_regel_spitze$pks_label, liste_d$pks_label[1:10]), collapse = ", "), "\n")
cat("  neu in der Spitze:   ",
    str_c(setdiff(liste_d$pks_label[1:10], ohne_regel_spitze$pks_label), collapse = ", "), "\n")
zeige(liste_d |>
        slice_head(n = 10) |>
        transmute(rang = row_number(), pks_label, tatverdaechtige, personenjahre,
                  rate, rate_unten, rate_oben))

# === E. Gruppen bilden ========================================================
# Derselbe Zähler, aber nach Gruppen statt nach Ländern. Der Nenner einer
# Gruppe ist die Gruppenzeile der Statistik Austria — nicht die Summe der
# Länder im Mapping, denn die Beilage führt nur Nationalitäten mit mindestens
# einem Tatverdächtigen. Aus dem Nenner der Drittstaaten werden die Zeilen
# „Unbekannt“ und „Ungeklärt“ herausgerechnet: ihre Entsprechung im Zähler
# („Ungeklärte Staatsangehörigkeit“) hat keinen Nenner und bleibt draußen.
gruppen_pj <- bev_land |>
  filter(jahr %in% JAHRE_TV, staatsang %in% c("Österreich",
                                              "EU-, EFTA-Staaten(inkl. Vereinigtes Königreich)",
                                              "Drittstaatsangehörige", "Unbekannt", "Ungeklärt")) |>
  summarise(personenjahre = sum(bevoelkerung), .by = "staatsang")

pj_at <- gruppen_pj$personenjahre[gruppen_pj$staatsang == "Österreich"]
pj_eu <- gruppen_pj$personenjahre[gruppen_pj$staatsang == "EU-, EFTA-Staaten(inkl. Vereinigtes Königreich)"]
pj_dritt <- gruppen_pj$personenjahre[gruppen_pj$staatsang == "Drittstaatsangehörige"] -
  gruppen_pj$personenjahre[gruppen_pj$staatsang == "Unbekannt"] -
  gruppen_pj$personenjahre[gruppen_pj$staatsang == "Ungeklärt"]

gruppen_drei <- raten201_land |>
  filter(gruppe %in% c("Österreich", "EU/EFTA", "Drittstaat")) |>
  summarise(tatverdaechtige = sum(tatverdaechtige), .by = "gruppe") |>
  mutate(personenjahre = c(pj_at, pj_eu, pj_dritt)[match(gruppe, c("Österreich", "EU/EFTA", "Drittstaat"))]) |>
  mutate(
    gruppe = factor(gruppe, levels = c("Österreich", "EU/EFTA", "Drittstaat")),
    anteil_bevoelkerung = personenjahre / sum(personenjahre)
  ) |>
  arrange(gruppe) |>
  mutate(
    rate = tatverdaechtige / personenjahre * PRO_100000,
    rate_unten = poisson_intervall(tatverdaechtige)$unten / personenjahre * PRO_100000,
    rate_oben = poisson_intervall(tatverdaechtige)$oben / personenjahre * PRO_100000
  )

gruppen_zwei <- gruppen_drei |>
  mutate(ist_oesterreich = gruppe == "Österreich") |>
  summarise(tatverdaechtige = sum(tatverdaechtige),
            personenjahre = sum(personenjahre),
            .by = ist_oesterreich) |>
  mutate(gruppe = if_else(ist_oesterreich, "Österreich", "nicht Österreich")) |>
  select(gruppe, tatverdaechtige, personenjahre) |>
  mutate(
    anteil_bevoelkerung = personenjahre / sum(personenjahre),
    rate = tatverdaechtige / personenjahre * PRO_100000,
    rate_unten = poisson_intervall(tatverdaechtige)$unten / personenjahre * PRO_100000,
    rate_oben = poisson_intervall(tatverdaechtige)$oben / personenjahre * PRO_100000
  )

cat("\n================ E. Gruppen bilden\n")
cat("Drittstaaten-Nenner: Gruppenzeile der Quelle ohne „Unbekannt“ und „Ungeklärt“.\n")
cat("Personenjahre nach Mapping-Ländern, gegen die Gruppenzeile der Quelle\n",
    "(die Differenz sind Staaten ohne Tatverdächtigen im Zeitraum bzw. ohne Nenner):\n",
    sep = "")
zeige(raten201_land |>
        filter(gruppe %in% c("EU/EFTA", "Drittstaat")) |>
        summarise(mapping_laender = sum(personenjahre), .by = gruppe) |>
        mutate(quellzeile = c(Drittstaat = pj_dritt, `EU/EFTA` = pj_eu)[gruppe]) |>
        mutate(differenz = quellzeile - mapping_laender))
zeige(bind_rows(
  gruppen_zwei |> mutate(einteilung = "Zweiteilung"),
  gruppen_drei |> mutate(einteilung = "Dreiteilung")
) |>
  select(einteilung, gruppe, tatverdaechtige, personenjahre, anteil_bevoelkerung,
         rate, rate_unten, rate_oben) |>
  mutate(across(where(is.numeric), ~ round(.x, 3))))

# --- Anpassungstests: stimmt die Verteilung mit der Bevölkerung? -------------
# Erwartet werden die Anteile der Gruppen an den Personenjahren. Das ist
# dieselbe Logik wie der Anpassungstest in 05_chisq.R — nur mit einem
# Nenner, der aus derselben Zeit und derselben Quelle stammt wie der Zähler.
cat("\nAnpassungstest gegen die Bevölkerungsanteile aus den Personenjahren:\n")
test_zwei <- chisq.test(gruppen_zwei$tatverdaechtige, p = gruppen_zwei$anteil_bevoelkerung)
test_drei <- chisq.test(gruppen_drei$tatverdaechtige, p = gruppen_drei$anteil_bevoelkerung)
print(test_zwei)
cat("erwartet:\n"); print(round(test_zwei$expected, 1))
print(test_drei)
cat("erwartet:\n"); print(round(test_drei$expected, 1))

# Zum Vergleich: dieselben Zählungen gegen die IKF-Sozialanteile, die
# 05_chisq.R verwendet (Tab. A 13 der IKF-Studie, Bevölkerung 2010–2020 —
# ein anderer Zeitraum als der Zähler hier).
soll_anteil_ikf <- c(Österreich = 0.859, EU = 0.073, Drittstaat = 0.068)
test_drei_ikf <- chisq.test(gruppen_drei$tatverdaechtige, p = unname(soll_anteil_ikf))
cat("\nZum Vergleich dieselbe Dreiteilung gegen die IKF-Anteile",
    "(85,9 / 7,3 / 6,8 %):\n")
print(test_drei_ikf)
cat("Bevölkerungsanteile aus den Personenjahren:",
    str_c(format(100 * gruppen_drei$anteil_bevoelkerung, digits = 3, decimal.mark = ","),
          " %", collapse = " / "), "\n")
if (exists("beobachtet") && exists("soll_anteil")) {
  vergleich <- chisq.test(beobachtet$n, p = soll_anteil)
  cat("Schritt 05 (Morde und Mordversuche 2019–2023, n =", sum(beobachtet$n),
      "Tatverdächtige, IKF-Anteile): X² =", round(unname(vergleich$statistic), 2),
      "| p =", format.pval(vergleich$p.value, digits = 3, eps = 0.001), "\n")
}
cat("-> 'signifikant' heißt auch hier nur: die Verteilung der Tatverdächtigen\n",
    "   entspricht nicht der Bevölkerungsverteilung. Der Test sagt nichts über\n",
    "   die Ursachen — Anzeigeverhalten, Alters- und Geschlechtsstruktur und\n",
    "   Staatsbürgerschaftsrecht bleiben unbereinigt.\n", sep = "")

# --- Ergebnisse sichern ------------------------------------------------------
readr::write_csv(
  # die Zeilen mit Nenner zuerst (alle Spalten), dann die ohne Nenner
  bind_rows(mit_nenner, anti_join(raten201_land, mit_nenner, by = "pks_label")),
  here::here("ergebnisse", "raten201_land.csv")
)
readr::write_csv(
  bind_rows(
    raten201_land |>
      arrange(rang_anzahl, pks_label) |>
      transmute(liste = "A nur zählen", rang = row_number(), pks_label,
                tatverdaechtige, personenjahre, rate, rate_unten, rate_oben),
    mit_nenner |>
      arrange(rang_rate, pks_label) |>
      transmute(liste = "B nach Rate", rang = row_number(), pks_label,
                tatverdaechtige, personenjahre, rate, rate_unten, rate_oben),
    liste_d |>
      transmute(liste = "D nach Rate mit Mindestgröße", rang = row_number(), pks_label,
                tatverdaechtige, personenjahre, rate, rate_unten, rate_oben)
  ),
  here::here("ergebnisse", "raten201_ranglisten.csv")
)
readr::write_csv(
  bind_rows(
    gruppen_zwei |> mutate(einteilung = "Zweiteilung"),
    gruppen_drei |> mutate(einteilung = "Dreiteilung")
  ) |>
    mutate(gruppe = as.character(gruppe)) |>
    select(einteilung, gruppe, tatverdaechtige, personenjahre, anteil_bevoelkerung,
           rate, rate_unten, rate_oben),
  here::here("ergebnisse", "raten201_gruppen.csv")
)
cat("\n== Ergebnisse geschrieben nach ergebnisse/: raten201_land.csv,",
    "raten201_ranglisten.csv, raten201_gruppen.csv\n")
