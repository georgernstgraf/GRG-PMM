# Schülerrecherchen zu `beispiele/femizide` — Beiträge der Klasse 4AHWIT-y

Die Klasse hat zur Recherche-Aufgabe „Datenquellen zu Femiziden" (27.11.2026)
selbstständig Quellen gesucht, geprüft und maschinenlesbar aufbereitet. Dieser
Ordner enthält die übernommenen Beiträge — **fünf Abgaben, vier ergänzende
Rollen**. Attribution ausschließlich via GitHub-Login; alle Abgaben wurden
durch Zellstichproben gegen die Original-Publikationen verifiziert
(Verifikationsstand: 2026-11-29, Details je Beitrag unten).

## Die vier Rollen

| Ordner | Beitrag von | Rolle | Was er ergänzt |
|---|---|---|---|
| `ikf-studie-tabellen/` | @PatrickSchweitzer | **Daten-Ingenieur** | die *gesamte* IKF-Studie 2023 als tidy-CSV — inkl. der Dimensionen Tatmotiv, Hochrisikoindikatoren, Tatort, Tathandlung, die in keinem anderen Datensatz des Projekts existieren; jede Zahl mit Tabellennummer der Originalstudie |
| `ikf-a40-b40/` | @DavidSchmutterer | **Quellenkritiker** | Tab. A 40 (Tatverdächtige Herkunft × Alter, n=767) und Tab. B 40 (Opfer- × Täter-Nationalität) — und den **nachgewiesenen Druckfehler** „n=78" statt 98 in Tab. B 40 der Originalstudie (Fußnote plus Zeilensummen als Beleg) |
| `vergewaltigung-201-eu-praevalenz/` | @tol230145 | **Rohdaten-Lieferant** | die Beilage zu **4981/AB**: § 201 StGB (Vergewaltigung), Tatverdächtige je Nationalität 2020–2025 (103 Nationalitäten); dazu Statistik-Austria-Prävalenz 2021, EU-27-Vergleich, PKS-Zeitreihe — Quelle: Anfragebeantwortung 5526/J → 4981/AB |
| `wien-ma57-aoef-2026/` | @LenaP17 | **Breitensucherin** | die **Wien-Studie der MA 57** (Femizide und Femizidversuche in Beziehungen, 1.1.2022–30.6.2023 — 4 vollendete, 6 versuchte, 3 Opferinnen ohne öst. Staatsbürgerschaft) und die AÖF-Nebenzählung **„91 Fälle schwerer Gewalt" 2026** |
| — | @FelixRatzenberger | **Kontextgeber** | keine Dateiübernahme (Synthese-PDF, kein Rohdatensatz); sein Jahresvergleich stimmt mit unserem AÖF-Extrakt überein, seine Rate „2026: alle ~16 Tage" (322 Tage ÷ 20 Fälle) ist korrekt gerechnet |

Ohne die Abgaben würde dem Projekt das dritte Messinstrument (Justizakten) als
Daten fehlen, das Delikt § 201 als Vergleichsgröße, die Tathergangs-Dimension
und der städtische Blick.

## Verifikation (Stichproben gegen die Original-PDFs, 2026-11-29)

Geprüft wurden pro Beitrag mehrere Zellwerte gegen das Originaldokument:

- **IKF-Studie** (Haller/Eberhardt/Temel 2023, *Untersuchung Frauenmorde*,
  PDF via bundeskanzleramt.gv.at): Tab. A 40 — Randsummen 499/83/140/45/767
  und sechs Zellwerte stimmen; Tab. B 40 — 64/7/8/19, Fußnote „98 Opfer" gegen
  Überschrift „n=78\*"; Tab. B 23 (Tatmotive: Eifersucht 18 / 21,2 %),
  Tab. B 45 (Hochrisikoindikatoren: psychische Erkrankung 36 / 41,4 %),
  Tab. B 31 (Opfer: 71/27/2), Tab. B 38 (Täter: 67/25/5/18/2/1),
  Tab. B 18/B 19 (90/31, Migrationshintergrund 40,3 % vs. Bevölkerung 24,4 %)
  — **alle Stichproben stimmen**.
- **Beilage 4981/AB** (§ 201, 10 Seiten, BKA Büro 4.3, Datenstand 10.04.2026):
  Österreich-Reihe 499/539/583/609/634/609, Gesamt 867/943/1.019/1.125/1.196/1.147,
  Asylwerber 71/55/40/55/69/66, Top-Nationalitäten 2025 (Syrien 101,
  Afghanistan 53, Rumänien 36, Türkei 34, Deutschland 31, Serbien 22,
  Russische Föderation 21, Irak 17, Bosnien-Herzegowina 15, Ungarn 14) —
  **alle Stichproben stimmen**.
- **Prävalenz/EU** (@tol230145): die Prävalenzwerte stimmen wörtlich mit der
  Statistik-Austria-Presseaussendung vom 25.11.2022 überein; der EU-Vergleich
  (Österreich 35,7 %, EU-27 30,7 %) ist durch Zweitquellen bestätigt.
- **Wien MA 57** (@LenaP17): die Zahlen stehen wörtlich im Summary der Studie
  `wien.gv.at/pdf/ma57/studie-2025-femizid-versuche-wien.pdf` (4 Femizide +
  6 Femizidversuche, 1.1.2022–30.6.2023, 3 Ausländerinnen unter den Opfern).
- **AÖF 2026**: „20 Femizide / 91 Fälle schwerer Gewalt, Stand 18.11.2026"
  steht so auf der AÖF-Zählungsseite (Hinweis: das Synthese-PDF von
  @FelixRatzenberger nennt Stand 23.11.2026 — verifiziert ist 18.11.2026).
- **Nicht übernommen:** die IKF-Zeile in @LenaP17s CSV („93 Fälle, 59 : 34,
  63,4 % : 36,6 %"). Die 93 ist echt (Täterzahl, Tab. B 38), die Aufteilung
  59 : 34 entspricht aber keiner Tabelle der Studie (dort 67 : 25 : 1).
  Die Zeile bleibt in der CSV sichtbar (roh bleibt roh), ist im README der
  CSV-Ordner aber als unbestätigt markiert. Dass vier Abgaben aus derselben
  Studie unterschiedliche Zahlenkomplexe ziehen, ist übrigens exakt der
  Unterrichtsstoff des Projekts.

## Formate

- @PatrickSchweitzer und @DavidSchmutterer: Komma-separiert, UTF-8, direkt
  mit `read_csv()` lesbar (Import-Hinweise in `ikf-studie-tabellen/README_R.md`)
- @tol230145: **Semikolon-separiert, Dezimalkomma, UTF-8 mit BOM** —
  `readr::read_csv2()` oder `read.csv2()`
- @LenaP17: Semikolon-separiert, **Kodierung Windows-1252** (Excel-Export) —
  `read.csv2(..., fileEncoding = "CP1252")`

## Hinweis zum Ton

Wie im übergeordneten `daten/README.md`: Die Daten handeln von getöteten und
verletzten Frauen. Keine Namen, keine Adressen, keine Fallschilderungen mit
Rückschlussmöglichkeit. Geredet wird über Tatverdächtige und Fälle, nicht über
„Täter" und „Ausländer"; eine Überrepräsentation in einer Anzeigenstatistik ist
kein Beweis für einen kulturellen oder ethnischen Zusammenhang (Nennerproblem,
Konfundierung, Anzeigeverhalten — siehe Dossier).
