# R/02_widgets.R — Sankey-Widgets aus den Fluss-Tabellen bauen
# networkD3: gerichteter, gewichteter Graph als interaktives HTML (D3.js).
# Achtung: networkD3 zählt die Knoten ab 0 (D3-Konvention), R ab 1 —
# deshalb match(... ) - 1.

library(tidyverse)
library(htmlwidgets)
library(here)

# networkD3 muss einmalig installiert sein — klare Meldung statt nacktem Error
if (!requireNamespace("networkD3", quietly = TRUE)) {
  stop("Paket networkD3 fehlt — einmalig installieren: ",
       "install.packages(\"networkD3\") (bringt igraph und htmlwidgets mit)")
}
library(networkD3)

baue_widget <- function(fluesse, wertspalte, units) {
  knoten <- data.frame(name = unique(c(fluesse$von, fluesse$nach)))
  links  <- fluesse |>
    mutate(source = match(von, knoten$name) - 1,   # networkD3 zählt ab 0!
           target = match(nach, knoten$name) - 1) |>
    as.data.frame()   # networkD3 arbeitet mit schlichten data.frames
  sankeyNetwork(Links = links, Nodes = knoten, Source = "source",
                Target = "target", Value = wertspalte, NodeID = "name",
                units = units, fontSize = 14, nodeWidth = 18)
}

## --- Widget A: Siedlungsabfälle 2024 (Tausend Tonnen) ---
fluesse_a <- read_csv(here::here("ergebnisse", "fluesse-siedlungsabfaelle-2024.csv"),
                      col_types = cols(.default = col_character())) |>
  mutate(tausend_t = as.numeric(tausend_t))
widget_a <- baue_widget(fluesse_a, "tausend_t", "Thousand tonnes")
saveWidget(widget_a, here::here("ergebnisse", "siedlungsabfaelle-2024.html"),
           selfcontained = TRUE)

## --- Widget B: Gesamtabfall 2024 (Tonnen) ---
fluesse_b <- read_csv(here::here("ergebnisse", "fluesse-gesamtabfall-2024.csv"),
                      col_types = cols(.default = col_character())) |>
  mutate(tonnen = as.numeric(tonnen))
widget_b <- baue_widget(fluesse_b, "tonnen", "Tonnes")
saveWidget(widget_b, here::here("ergebnisse", "gesamtabfall-2024.html"),
           selfcontained = TRUE)

cat("02_widgets: zwei self-contained HTML in ergebnisse/ geschrieben\n")
