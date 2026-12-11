# Praxistest PMM, 5AHWIT, 9. Dezember 2026 — Vorbereitung prüfen
#
# Dieses Skript prüft, ob in diesem Windows-Konto (dem Net.FX-Prüfungskonto)
# alles für den Test vorhanden ist. Es gehört in die Vorbereitungsphase mit
# Internet, nicht in den Test selbst.
#
# So geht man vor:
#   1. RStudio öffnen.
#   2. Falls das Paket fehlt, einmal installieren (dauert einige Minuten):
#          install.packages("tidyverse")
#      Fragen, ob Pakete aus dem Quelltext kompiliert oder RTools installiert
#      werden soll, mit "nein" beantworten.
#   3. Dieses Skript öffnen und auf "Source" klicken.
#
# Steht am Ende "ALLES OK", ist das Konto vorbereitet.
# Bei einem Fehler steht "FEHLER" mit einer Zeile Erklärung; das Skript
# bricht an der ersten fehlenden Stelle ab.

meldung <- function(text) cat("\n==", text, "==\n")

meldung("1. Paket tidyverse laden")
if (!requireNamespace("tidyverse", quietly = TRUE)) {
  stop("FEHLER: Das Paket tidyverse ist in diesem Konto nicht installiert.\n",
       "Abhilfe: install.packages(\"tidyverse\") — mit Internet, in diesem Konto.",
       call. = FALSE)
}
library(tidyverse)
cat("tidyverse", as.character(packageVersion("tidyverse")), "geladen\n")

meldung("2. Benötigte Pakete")
for (p in c("readr", "dplyr", "tidyr")) {
  if (!requireNamespace(p, quietly = TRUE)) stop("FEHLER: Paket ", p, " fehlt.", call. = FALSE)
  cat(p, as.character(packageVersion(p)), "\n")
}

meldung("3. Semikolon-Datei mit Dezimalkomma einlesen (Aufgabe 1)")
d <- read_csv2(I("linie;gewicht_g\nL1;80,4\nL2;79,3\n"), show_col_types = FALSE)
stopifnot(ncol(d) == 2, is.numeric(d$gewicht_g),
          abs(d$gewicht_g[1] - 80.4) < 1e-9, abs(d$gewicht_g[2] - 79.3) < 1e-9)
cat("80,4 wird als", d$gewicht_g[1], "gelesen — richtig.\n")

meldung("4. Fehlender Wert ':' beim Einlesen (Aufgabe 4)")
s <- read_csv(I("fach,anzahl\nA,12\nB,:\n"), na = ":", show_col_types = FALSE)
stopifnot(length(s$anzahl) == 2, s$anzahl[1] == 12, is.na(s$anzahl[2]))
cat("':' wird als fehlender Wert erkannt.\n")

meldung("5. Kreuztabelle aus Summen bauen (Aufgabe 4)")
breit <- tibble(fach = c("A", "A", "B", "B"), gruppe = c("w", "m", "w", "m"),
                anzahl = c(3, 5, 7, 9)) |>
  pivot_wider(names_from = gruppe, values_from = anzahl)
stopifnot(breit$w[2] == 7, breit$m[1] == 5)
cat("pivot_wider() funktioniert.\n")

meldung("6. In den Arbeitsordner schreiben können")
pfad <- file.path(getwd(), "setup-check.txt")
writeLines("Praxistest 9. Dezember 2026: Vorbereitung abgeschlossen.", pfad)
stopifnot(file.exists(pfad))
cat("Datei angelegt:", pfad, "\n")

cat("\nALLES OK — dieses Konto ist für den Praxistest vorbereitet.\n")
