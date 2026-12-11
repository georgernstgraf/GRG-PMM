# runbook.R — Sankey-Diagramme der österreichischen Abfallwirtschaft 2024
# Ausführung: Rscript runbook.R   (in RStudio: Projekt hier öffnen und sourcen)
#
# Daten: Eurostat env_wasmun + env_wastrt (AT, 2024) — Rohdaten liegen in daten/,
# Node-Labels im Original-Wortlaut Eurostat. Rahmen: BML Statusbericht 2026
# (Referenzjahr 2024). Details: README.md und daten/README.md.

library(here)

source(here::here("R", "01_fluesse.R"))   # Fluss-Tabellen (Kantenlisten) bauen
source(here::here("R", "02_widgets.R"))   # Sankey-Widgets (self-contained HTML)
