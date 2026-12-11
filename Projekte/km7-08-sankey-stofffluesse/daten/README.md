# daten/ — Eurostat-Rohdaten

Unbearbeitete Downloads („roh", 🎓) — die Build-Skripte unter `R/`
verändern sie nicht.

| Datei | Inhalt |
|---|---|
| `env_wasmun_AT.csv` | Municipal waste by waste management operations, AT — geglättet (JSON → CSV), Units `THS_T`/`KG_HAB`, Jahre 2022/2024 |
| `env_wastrt_AT.csv` | Treatment of waste by waste category, hazardousness and waste management operations, AT — geglättet, Unit `T`, Jahre 2022/2024 |
| `env_wasmun_AT.json` | Original-API-Antwort (Quelle der Node-Labels, Original-Wortlaut Eurostat) |
| `env_wastrt_AT.json` | Original-API-Antwort (Quelle der Node-Labels) |

## Quelle

- Abgerufen 2026-12-10 per Dissemination-API, z. B.:
  `https://ec.europa.eu/eurostat/api/dissemination/statistics/1.0/data/env_wasmun?lang=EN&format=JSON&geo=AT&unit=THS_T&lastTimePeriod=2`
  (analog `env_wastrt?...&unit=T`).
- Databrowser: <https://ec.europa.eu/eurostat/databrowser/view/env_wasmun>
  und <https://ec.europa.eu/eurostat/databrowser/view/env_wastrt>.
- Lizenz: Eurostat-Daten sind frei nutzbar mit Quellenangabe
  („Eurostat", Datenstand Berichtsjahr 2024).

## Stolperfallen (aus der Aufbereitung)

- Der Unit-Code `T` (Tonnen) wird von `read_csv`/`read.csv` zu **logisch
  TRUE** gedeutet — deshalb lesen alle Skripte mit
  `col_types = cols(.default = col_character())`.
- `env_wastrm` (das alte Dataset) ist eingestellt; die Nachfolger heißen
  `env_wasmun`/`env_wasgen`/`env_wastrt`.
- In `env_wastrt` ist die thermische Behandlung (DSP_I) für AT auf
  Kategorieebene nicht aufgeschlüsselt; Kategorien ohne
  Operationsaufschlüsselung (u. a. W101, W103) werden im Residual-Knoten
  „Treatment not broken down by operation" sichtbar gehalten.
- Werte sind gerundet: die Siedlungsabfall-Kanten summieren auf
  7.117 Tsd. t, das amtliche Aufkommen (GEN) ist 7.116 Tsd. t.
