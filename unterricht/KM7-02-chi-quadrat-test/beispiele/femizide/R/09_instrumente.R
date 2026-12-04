# 09_instrumente.R — das Messinstrument und den Zeitraum wechseln
#
#   H  Drei Instrumente, ein Jahr: 2023 nach PKS, nach AÖF und (als Hinweis)
#      nach der IKF-Studie
#   I  Zeitraum wechseln: 2019–2025, mit Unsicherheit
# Dieselben Frauen, drei Zahlen: die PKS zählt alle vollendeten Tötungen
# weiblicher Opfer, die AÖF-Zählung die medienberichteten Femizide, die
# IKF-Studie die nach EIGE-Definition klassifizierten Justizakten. Die
# Skripte stellen die Zahlen nebeneinander, sie deuten sie nicht.

# === H. Drei Instrumente, ein Jahr ============================================
JAHR_INSTRUMENTE <- 2023

pks_jahr <- pks_land |>
  summarise(pks = sum(anzahl), .by = jahr) |>
  arrange(jahr)
stopifnot(nrow(pks_jahr) == n_distinct(pks_land$jahr))

# Kontrolle: die PKS-Zahl des Jahres ist die Spaltensumme der Tafel 2
# aus 04_kontingenz.R (Bundesland × Jahr).
spalte_tafel2 <- tafel_bundesland_jahr[, paste0("jahr_", JAHR_INSTRUMENTE)]
stopifnot(pks_jahr$pks[pks_jahr$jahr == JAHR_INSTRUMENTE] == sum(spalte_tafel2))

# Die AÖF-Zählung zählt Zeilen (so zählt auch 03_kodieren.R). Eine Zeile
# kann aber zwei Nummern der Liste führen („11/12“): die Zahl der Nummern
# wird deshalb mit ausgegeben — Zeilen und Nummern sind nicht dasselbe.
aoef_jahr <- aoef |>
  filter(ist_hauptliste) |>
  mutate(nummern = 1 + str_count(nr, "/")) |>
  summarise(aoef = n(), aoef_nummern = sum(nummern), .by = jahr) |>
  arrange(jahr)

instrumente <- tibble(
  jahr = JAHR_INSTRUMENTE,
  pks_vollendete_toetungen_frauen = pks_jahr$pks[pks_jahr$jahr == JAHR_INSTRUMENTE],
  aoef_femizide_hauptliste = aoef_jahr$aoef[aoef_jahr$jahr == JAHR_INSTRUMENTE],
  aoef_nummern_der_liste = aoef_jahr$aoef_nummern[aoef_jahr$jahr == JAHR_INSTRUMENTE],
  # Fälle der Liste dieses Jahres, deren Datum in ein anderes Jahr fällt
  aoef_liste_dieses_jahr = sum(aoef$ist_hauptliste & aoef$liste_jahr == JAHR_INSTRUMENTE)
) |>
  mutate(
    differenz = aoef_femizide_hauptliste - pks_vollendete_toetungen_frauen,
    anteil_pks_an_aoef = pks_vollendete_toetungen_frauen / aoef_femizide_hauptliste
  )

cat("\n================ H. Drei Instrumente, ein Jahr:", JAHR_INSTRUMENTE, "\n")
zeige(instrumente, n = Inf)
cat("PKS: vollendete Tötungen weiblicher Opfer (alle Tötungen nach § 75 StGB).\n")
cat("AÖF: Femizide laut Hauptliste (Medienauswertung), gezählt in Zeilen;\n",
    "     eine Zeile mit zwei Nummern ist eine Zeile, aber eine Nummer mehr —\n",
    "     deshalb steht die Zahl der Nummern daneben.\n", sep = "")
cat("IKF-Studie: ein anderer Zeitraum (2010–2020 bzw. 2016–2020) und eine\n",
    "andere Definition (klassifizierte Justizakten) — ihre Zahlen lassen\n",
    "sich nicht auf ein einzelnes Jahr", JAHR_INSTRUMENTE, "umrechnen.\n")
cat("Beide Zahlen sind richtig — sie messen nicht dasselbe.\n")

# === I. Zeitraum wechseln =====================================================
JAHRE_ZEITRAUM <- 2019:2025

# Die PKS-Beilage reicht nur bis 2023, die AÖF-Liste bis 2025. Das ist Teil
# der Antwort: die Instrumente decken nicht denselben Zeitraum ab. Für die
# Jahre ohne PKS-Zahl bleiben deren Spalten leer (NA) und werden gezählt,
# nicht übersprungen.
pks_fehlt <- setdiff(JAHRE_ZEITRAUM, pks_jahr$jahr)
cat("\n================ I. Zeitraum wechseln: ", min(JAHRE_ZEITRAUM), " bis ",
    max(JAHRE_ZEITRAUM), "\n")
cat("Jahre ohne PKS-Zahl (die Beilage endet im Jahr", max(pks_jahr$jahr), "): ",
    str_c(pks_fehlt, collapse = ", "), "\n")

# Zahl der Nachbarjahrespaare mit zwei vorhandenen Werten
paare <- function(x) sum(!is.na(x) & !is.na(dplyr::lag(x)))
p_paar <- function(x, y) {
  if (is.na(x) || is.na(y)) return(NA_real_)
  poisson.test(c(x, y))$p.value
}

zeitraum <- tibble(jahr = JAHRE_ZEITRAUM) |>
  left_join(pks_jahr, by = "jahr") |>
  left_join(aoef_jahr, by = "jahr") |>
  mutate(
    pks_unten = if_else(is.na(pks), NA_real_, poisson_intervall(pks)$unten),
    pks_oben = if_else(is.na(pks), NA_real_, poisson_intervall(pks)$oben),
    aoef_unten = poisson_intervall(aoef)$unten,
    aoef_oben = poisson_intervall(aoef)$oben
  )
stopifnot(!anyNA(zeitraum$aoef), all(is.na(zeitraum$pks) == (zeitraum$jahr %in% pks_fehlt)))

# Überschneiden sich die Intervalle zweier Nachbarjahre, liegt der
# Jahresunterschied noch innerhalb der Zufallsschwankung — das ist ein
# grobes Kriterium (überschneidende Intervalle schließen einen Unterschied
# nicht aus, sie machen ihn nur unwahrscheinlicher). Daneben steht der
# exakte Test auf gleiche Rate zweier Poisson-Zählungen.
zeitraum <- zeitraum |>
  mutate(
    pks_ueberlappt_vorjahr = pks_unten <= dplyr::lag(pks_oben) & pks_oben >= dplyr::lag(pks_unten),
    aoef_ueberlappt_vorjahr = aoef_unten <= dplyr::lag(aoef_oben) & aoef_oben >= dplyr::lag(aoef_unten),
    pks_p_exakt = map2_dbl(pks, dplyr::lag(pks), p_paar),
    aoef_p_exakt = map2_dbl(aoef, dplyr::lag(aoef), p_paar)
  )

zeige(zeitraum, n = Inf)
cat("Jahr nach Datum gegen Jahr der Liste (Hauptliste):",
    sum(aoef$ist_hauptliste & aoef$jahr != aoef$liste_jahr),
    "Fälle liegen in einem anderen Jahr als ihre Liste.\n")
cat("Nachbarjahrespaare: PKS", paare(zeitraum$pks), "| AÖF", paare(zeitraum$aoef), "\n")
cat("PKS: Intervalle überlappen in", sum(zeitraum$pks_ueberlappt_vorjahr, na.rm = TRUE),
    "von", paare(zeitraum$pks), "Paaren\n")
cat("AÖF: Intervalle überlappen in", sum(zeitraum$aoef_ueberlappt_vorjahr, na.rm = TRUE),
    "von", paare(zeitraum$aoef), "Paaren\n")
cat("Exakter Poisson-Test (p < 0,05): PKS in",
    sum(zeitraum$pks_p_exakt < 0.05, na.rm = TRUE), "von", paare(zeitraum$pks),
    "Paaren, AÖF in", sum(zeitraum$aoef_p_exakt < 0.05, na.rm = TRUE), "von",
    paare(zeitraum$aoef), "Paaren\n")

# Abschlussfrage: um wie viel müsste die Zahl eines Jahres steigen, damit
# ihr Intervall das Intervall des Vorjahres nicht mehr überlappt? Gesucht
# ist die kleinste Zahl n über der Zahl x des Vorjahres, deren untere
# Intervallgrenze über der oberen Grenze von x liegt. Grobe Schätzung:
# das Kriterium der sich nicht überlappenden Intervalle ist strenger als
# ein Test auf Unterschied — die Antwort ist eine Größenordnung, keine
# Schwelle.
n_min <- function(x) {
  kandidaten <- (x + 1):(20 * x + 200)
  unten <- poisson_intervall(kandidaten)$unten
  kandidaten[which(unten > poisson_intervall(x)$oben)[1]]
}
mindest <- function(x) if (is.na(x)) NA_real_ else as.numeric(n_min(x))

cat("\nUm wie viel müsste ein Jahr steigen, damit sein Intervall das des\n",
    "Vorjahres nicht mehr überlappt? (grobe Schätzung)\n", sep = "")
zeige(zeitraum |>
        mutate(
          pks_vorjahr = dplyr::lag(pks),
          aoef_vorjahr = dplyr::lag(aoef),
          pks_mindest = map_dbl(pks_vorjahr, mindest),
          aoef_mindest = map_dbl(aoef_vorjahr, mindest),
          pks_plus = pks_mindest - pks_vorjahr,
          aoef_plus = aoef_mindest - aoef_vorjahr
        ) |>
        select(jahr, pks_vorjahr, pks_mindest, pks_plus,
               aoef_vorjahr, aoef_mindest, aoef_plus), n = Inf)
mittel_pks <- mean(zeitraum$pks, na.rm = TRUE)
mittel_aoef <- mean(zeitraum$aoef, na.rm = TRUE)
cat("Faustregel aus der Poisson-Verteilung: ein 95 %-Intervall reicht rund",
    "1,96 · Wurzel(x) nach oben und unten; zwei Nachbarjahre rücken also erst",
    "auseinander, wenn ihr Unterschied in die Größenordnung von 4 · Wurzel(x)",
    "kommt. Bei rund", round(mittel_pks), "Tötungen (PKS, Mittel der Jahre mit",
    "Zahl) sind das grob", round(4 * sqrt(mittel_pks)), "Fälle mehr, bei rund",
    round(mittel_aoef), "Fällen (AÖF) grob", round(4 * sqrt(mittel_aoef)),
    "Fälle mehr — eine Größenordnung, keine Schwelle (grobe Schätzung).\n")

paare_pks <- paare(zeitraum$pks)
paare_aoef <- paare(zeitraum$aoef)
cat("Damit liegen nach dem Kriterium der sich überlappenden Intervalle",
    sum(zeitraum$pks_ueberlappt_vorjahr, na.rm = TRUE), "von", paare_pks,
    "Jahresunterschieden (PKS) und",
    sum(zeitraum$aoef_ueberlappt_vorjahr, na.rm = TRUE), "von", paare_aoef,
    "Jahresunterschieden (AÖF) innerhalb der Zufallsschwankung.\n")
cat("Zeilen mit zwei Nummern in der AÖF-Hauptliste:\n")
print(aoef |> filter(ist_hauptliste, str_detect(nr, "/")) |> select(liste_jahr, nr))

# --- Ergebnisse sichern ------------------------------------------------------
readr::write_csv(zeitraum, here::here("ergebnisse", "instrumente_zeitraum.csv"))
cat("\n== Ergebnis geschrieben nach ergebnisse/: instrumente_zeitraum.csv\n")
