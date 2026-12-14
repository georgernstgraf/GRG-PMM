# Musterlösung Aufgabe 1 — Praxistest 5AHWIT, 2026-12-09
# Ausführen als Skript analyse.R in einem RStudio-Projekt, dessen Wurzel der
# Ordner angabe/ ist (dort liegen daten/ und studierende.R).
library(tidyverse)

# 1. Projekt: File > New Project > Existing Directory > Ordner 2026-12-09_test

# 2. Einlesen: Semikolon als Trennzeichen und Dezimalkomma -> read_csv2()
daten <- read_csv2("daten/teiglinge.csv")
daten

# 3. Spalte is_ok: Sollgewicht 80 g, Toleranz ± 1,5 g; fehlende Gewichte bleiben NA
daten <- daten |>
  mutate(is_ok = if_else(is.na(gewicht_g), NA,
                if_else(abs(gewicht_g - 80) > 1.5,
                        "ausserhalb", "in_Toleranz")))

# 4. Kreuztabelle Linie x is_ok und Chi-Quadrat-Test
tab <- table(daten$linie, daten$is_ok)
tab
chisq.test(tab)
