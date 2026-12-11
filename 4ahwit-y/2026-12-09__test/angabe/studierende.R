# Praxistest 5AHWIT, 9. Dezember 2026 — Aufgabe 4: Studierende in Österreich
#
# Dieses Skript ist fertig. Öffne es in deinem RStudio-Projekt (in diesem
# Ordner) und klicke auf "Source" (oben rechts). Alle Ergebnisse
# erscheinen unten in der Konsole. Du musst hier nichts ändern — lies die
# Ausgaben und beantworte die Fragen 4a bis 4d in der README.md.

library(tidyverse)

# 1. Einlesen: ":" steht für einen fehlenden Wert
studierende <- read_csv("daten/studierende.csv", na = ":")

# 2. Bereinigen: Zeilen ohne Wert und Fächer ohne Studierende fallen weg
sauber <- studierende |>
  filter(!is.na(anzahl), anzahl > 0)

# 3. Kreuztabelle: 10 Fachrichtungen (Zeilen) x 6 Spalten
#    (Bachelor, Master, Doktorat — jeweils weiblich und männlich)
breit <- sauber |>
  pivot_wider(names_from = c(abschluss, geschlecht), values_from = anzahl)

cat("\n========== 1. Kreuztabelle (Anzahl Studierende) ==========\n")
print(breit, width = 120)

# 4. Chi-Quadrat-Test: Nur die Zahlen, ohne die Spalte fach
test <- chisq.test(select(breit, -fach))

cat("\n========== 2. Chi-Quadrat-Test ==========\n")
print(test)

# 5. Frauenanteil je Fachrichtung und Abschluss (in Prozent)
anteile <- breit |>
  mutate(
    Bachelor  = round(100 * Bachelor_weiblich  / (Bachelor_weiblich  + `Bachelor_männlich`),  1),
    Master    = round(100 * Master_weiblich    / (Master_weiblich    + `Master_männlich`),    1),
    Doktorat  = round(100 * Doktorat_weiblich  / (Doktorat_weiblich  + `Doktorat_männlich`),  1)) |>
  select(fach, Bachelor, Master, Doktorat)

cat("\n========== 3. Frauenanteil in Prozent ==========\n")
print(anteile, width = 120, n = Inf)

# 6. Wo weicht die Tabelle am stärksten von "Unabhängigkeit" ab?
#    residuen: standardisierte Abweichung je Zelle.
#    0 heißt: beobachtet und erwartet sind gleich.
#    positiv: mehr beobachtet als erwartet. negativ: weniger beobachtet.
#    Je weiter weg von 0, desto stärker weicht die Zelle ab.
#    Die Zeilen stehen in derselben Reihenfolge wie in der Kreuztabelle (1 bis 10).
cat("\n========== 4. Abweichungen (residuen) ==========\n")
print(round(test$residuals, 1))
