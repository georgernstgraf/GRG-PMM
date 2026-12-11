# Sankey-Diagramm: Abfallflüsse Österreichs 2024

Lauffähiges Projekt zu [Lektion KM7-08](../../unterricht/KM7-08-sankey-stofffluesse/lesson.html)
und [Aufgabe KM7-08](../../unterricht/KM7-08-sankey-stofffluesse/aufgabe.md).
Aus einem gerichteten, gewichteten Graphen wird ein Sankey-Diagramm:
Österreichs Abfallströme 2024, aus echten Eurostat-Daten.

## Loslegen

```bash
cd Projekte/km7-08-sankey-stofffluesse
Rscript runbook.R
```

In RStudio: die Projektdatei `km7-08-sankey-stofffluesse.Rproj`
doppelklicken (oder „Projekt aus vorhandenem Ordner öffnen") und
`runbook.R` **sourcen** (Strg+Shift+S). `here::here()` findet den
Ordner über die Datei `.here` — das Arbeitsverzeichnis ist damit
automatisch richtig.

**Voraussetzungen:** R mit `tidyverse`, `jsonlite`, `here`, `networkD3`
(`install.packages("networkD3")` — einmalig; bringt `igraph` und
`htmlwidgets` mit). In der Schule (Net.FX) vor dem ersten Einsatz
prüfen, ob die Installation im Schülerkonto funktioniert — der
Setup-Check dazu liegt in der Lesson:
`unterricht/KM7-08-sankey-stofffluesse/daten/setup-check-networkd3.R`
(Muster wie beim Praxistest 5AHWIT, `vorbereitung/setup-check.R` in
GRG-PMM-T; am Ende steht „ALLES OK"). Die Lesson kommt auch ohne R
aus: fertige Widgets liegen in deren `daten/`.

## Aufbau

```
runbook.R        Einstiegspunkt, sourced die zwei Schritte
R/01_fluesse.R   Fluss-Tabellen (Kantenlisten) aus den Rohdaten
R/02_widgets.R   Sankey-Widgets (self-contained HTML) bauen
daten/           Eurostat-Rohdaten (CSV + JSON) + README (Quelle, Lizenz)
ergebnisse/      Ausgaben: fluesse-*.csv + siedlungsabfaelle-2024.html + gesamtabfall-2024.html
```

## Erwartetes Ergebnis

- `ergebnisse/siedlungsabfaelle-2024.html` — Siedlungsabfälle 2024:
  7.116 Tsd. t Aufkommen, Aufteilung auf Recycling, Kompostierung,
  energetische Verwertung, Deponierung, Wiederverwendung.
- `ergebnisse/gesamtabfall-2024.html` — Gesamtabfall 2024: 62,96 Mio. t,
  neun stärkste Abfallkategorien → Behandlungswege, Residual-Knoten
  „Treatment not broken down by operation" (u. a. thermische Behandlung).
- Konsole: Sedimentprüfungen (A: |Δ| ≤ 1 Tsd. t gegen das Aufkommen
  GEN; B: Δ = 2 t gegen das amtliche TOTAL/TRT 62.957.957 t — Rundung
  der Quelle).

## Daten & Rahmen

- Eurostat `env_wasmun` (Municipal waste by waste management operations)
  und `env_wastrt` (Treatment of waste by waste category …), Geo = AT,
  Units THS_T/T, Berichtsjahre 2022/2024. Details und Lizenz:
  `daten/README.md`.
- Amtlicher Rahmen: BML, „Die Bestandsaufnahme der Abfallwirtschaft in
  Österreich — Statusbericht 2026 (Referenzjahr 2024)": 54 % stofflich
  verwertet (36 % rezykliert, 18 % verfüllt), 6 % thermisch behandelt,
  38 % deponiert, < 3 % sonstige. Der Statusbericht ist das
  Beschaufnungs-PDF (273 S.) — die Sankey-Zahlen des Runbooks sind aus
  Eurostat und stimmen mit der Schlagzahl überein (36,7/17,5/40,1 %).
