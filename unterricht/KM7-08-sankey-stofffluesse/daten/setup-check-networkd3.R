# Lektion KM7-08, Sankey-Diagramm — Vorbereitung prüfen
#
# Dieses Skript prüft, ob in diesem Windows-Konto (dem Net.FX-Konto)
# alles vorhanden ist, um das Sankey-Diagramm in R selbst zu bauen.
# Es gehört in die Vorbereitungsphase mit Internet, nicht in die
# Unterrichtsstunde selbst. (Die fertigen Diagramme der Lektion
# brauchen kein R — dies ist die Prüfung für die R-Variante.)
#
# So geht man vor:
#   1. RStudio öffnen.
#   2. Falls das Paket fehlt, einmal installieren (dauert einige Minuten):
#          install.packages("networkD3")
#      Fragen, ob Pakete aus dem Quelltext kompiliert oder RTools installiert
#      werden soll, mit "nein" beantworten.
#   3. Dieses Skript öffnen und auf "Source" klicken.
#
# Steht am Ende "ALLES OK", ist das Konto vorbereitet.
# Bei einem Fehler steht "FEHLER" mit einer Zeile Erklärung; das Skript
# bricht an der ersten fehlenden Stelle ab.

meldung <- function(text) cat("\n==", text, "==\n")

meldung("1. Paket networkD3 laden")
if (!requireNamespace("networkD3", quietly = TRUE)) {
  stop("FEHLER: Das Paket networkD3 ist in diesem Konto nicht installiert.\n",
       "Abhilfe: install.packages(\"networkD3\") — mit Internet, in diesem Konto.\n",
       "(bringt igraph und htmlwidgets mit)",
       call. = FALSE)
}
library(networkD3)
cat("networkD3", as.character(packageVersion("networkD3")), "geladen\n")

meldung("2. Benötigte Pakete")
for (p in c("tidyverse", "igraph", "htmlwidgets", "jsonlite")) {
  if (!requireNamespace(p, quietly = TRUE)) stop("FEHLER: Paket ", p, " fehlt.", call. = FALSE)
  cat(p, as.character(packageVersion(p)), "\n")
}

meldung("3. CSV mit col_types einlesen (Unit-Code \"T\" bleibt Text)")
# Die Lektion erklärt die Falle: ohne col_types liest read_csv aus dem
# Eurostat-Code "T" ein logisch TRUE und filter(unit == "T") findet nichts.
roh <- readr::read_csv(I("unit,value\nT,100004\n"), show_col_types = FALSE,
                       col_types = readr::cols(.default = readr::col_character()))
roh$value <- as.numeric(roh$value)
stopifnot(is.character(roh$unit), roh$unit[1] == "T", roh$value[1] == 100004)
cat("unit bleibt Text: \"", roh$unit[1], "\" — die Falle ist abgefangen.\n", sep = "")

meldung("4. Mini-Sankey bauen (Kantenliste, 0-basiert)")
fluesse <- data.frame(
  von  = c("Waste generated", "Waste generated"),
  nach = c("Recycling - material", "Disposal - landfill"),
  kg   = c(2684, 183)
)
knoten <- data.frame(name = unique(c(fluesse$von, fluesse$nach)))
links  <- fluesse
links$source <- match(fluesse$von,  knoten$name) - 1L
links$target <- match(fluesse$nach, knoten$name) - 1L
stopifnot(links$source[1] == 0, links$target[1] == 1, links$target[2] == 2)
p <- sankeyNetwork(Links = links, Nodes = knoten, Source = "source",
                   Target = "target", Value = "kg", NodeID = "name")
stopifnot(inherits(p, "htmlwidget"))
cat("sankeyNetwork() rendert:", nrow(knoten), "Knoten,",
    nrow(links), "Kanten — 0-basiert stimmt.\n")

meldung("5. Widget als eigenständige Datei schreiben")
pfad <- file.path(getwd(), "setup-check-sankey.html")
htmlwidgets::saveWidget(p, pfad, selfcontained = TRUE)
stopifnot(file.exists(pfad), file.size(pfad) > 50000)
cat("Datei angelegt:", pfad, "(", round(file.size(pfad) / 1024), "KB )\n")

meldung("6. Kontrolltext schreiben")
txt <- file.path(getwd(), "setup-check.txt")
writeLines("Lektion KM7-08: Vorbereitung abgeschlossen.", txt)
stopifnot(file.exists(txt))
cat("Datei angelegt:", txt, "\n")

cat("\nALLES OK — dieses Konto kann das Sankey-Diagramm in R bauen.\n")
