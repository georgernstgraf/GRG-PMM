# daten/ — Diagramme und Daten zu Lektion KM7-08

Schüler-Downloads zur Lektion
([lesson.html](../lesson.html), [aufgabe.md](../aufgabe.md)).

| Datei | Inhalt |
|---|---|
| `siedlungsabfaelle-2024.html` | Sankey-Widget: Siedlungsabfälle 2024 (7.116 Tsd. t → 5 Behandlungsarten) — **self-contained**, per Doppelklick öffnen |
| `gesamtabfall-2024.html` | Sankey-Widget: Gesamtabfall 2024 (62,96 Mio. t, 9 stärkste Kategorien → Behandlungswege + Rest-Knoten) — **self-contained** |
| `fluesse-siedlungsabfaelle-2024.csv` | Kantenliste zu Widget A (Spalten `von`, `nach`, `tausend_t`) |
| `fluesse-gesamtabfall-2024.csv` | Kantenliste zu Widget B (Spalten `von`, `nach`, `tonnen`) |
| `env_wasmun_AT.csv` | Rohdaten (Eurostat, geglättet): Siedlungsabfälle je Behandlungsart, AT, 2022/2024 |
| `env_wastrt_AT.csv` | Rohdaten (Eurostat, geglättet): Behandlung je Abfallkategorie, AT, 2022/2024 |
| `setup-check-networkd3.R` | Setup-Check für die Schule (Net.FX-Vorbereitung): prüft Pakete, die „T"-Falle, Mini-Sankey und Widget-Export — Muster wie im Praxistest 5AHWIT |
| `das-sankeydiagramm.pdf` | Eineseitige Übersicht „Das Sankey-Diagramm" (Anwendungen, Vorteile) — Einstiegs-/Handout-Blatt zur Lektion |

## Quelle & Stand

- Abgerufen 2026-12-10 per Eurostat-Dissemination-API
  (`env_wasmun` / `env_wastrt`, Geo = AT, Units `THS_T`/`T`,
  `lastTimePeriod=2`). Lizenz: Eurostat-Daten frei nutzbar mit
  Quellenangabe.
- Node-Labels im **Original-Wortlaut Eurostat** (keine Übersetzung) —
  Diagramme und Quelldaten sind so 1:1 vergleichbar.
- Amtlicher Rahmen: BML, „Die Bestandsaufnahme der Abfallwirtschaft in
  Österreich — Statusbericht 2026 (Referenzjahr 2024)": 54 % stofflich
  verwertet (36 % rezykliert, 18 % verfüllt), 6 % thermisch, 38 %
  deponiert, < 3 % sonstige.
- Erzeugung: lauffähiges Runbook im Repo
  (`Projekte/km7-08-sankey-stofffluesse/`, GitHub); die Widgets und
  Fluss-CSVs hier sind die eingefrorenen Ausgaben desselben Runbooks.

## Bilanz-Hinweise (aus der Aufbereitung)

- Widget A: Kantensumme 7.117 vs. amtliches Aufkommen GEN 7.116
  Tsd. t — Delta 1 Tsd. t durch Rundung der Quelle.
- Widget B: Kantensumme 62.957.959 vs. amtliches TOTAL/TRT
  62.957.957 t — Delta 2 t durch Rundung der Quelle.
- In `env_wastrt` ist die thermische Behandlung für AT auf
  Kategorieebene nicht aufgeschlüsselt → Residual-Knoten
  „Treatment not broken down by operation".
