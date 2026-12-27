# Glossar — Abkürzungen & Fachbegriffe

Zentrales Nachschlagewerk für alle Abkürzungen und Fachbegriffe, die in
diesem Repository verwendet werden. Gruppiert nach Domäne, innerhalb der
Tabellen alphabetisch.

**Konventionen:** Deutsche Erklärung, englischer Original-Begriff in
Klammern wo relevant. Spalte 3 gibt Kontext: wo der Begriff im Repo bzw.
Unterricht vorkommt. **UE-Verweise immer vollqualifiziert** als
`UE n (KMx, Klasse WS/SS)` — UE-Nummern sind nur innerhalb eines
Semesterplans eindeutig (UE 5 in KM7 ≠ UE 5 in KM9a). Einträge ohne
konkrete UE (noch nicht geplante Semester) nennen nur das KM.
Semesterpläne: `lehrplan/pmm-hwit/jg4-semesterplan-ws.md`,
`lehrplan/pmm-hwit/jg5-semesterplan-ws.md`.

---

## ⚠ Kollisionen & Mehrdeutigkeiten

Diese Begriffe haben **zwei Bedeutungen** — Kontext entscheidet:

| Begriff | Bedeutung 1 | Bedeutung 2 | Auflösung |
|---|---|---|---|
| **KM** | Kompetenzmodul (Lehrplan-Einheit, KM3–KM9b) | Kaplan-Meier (Schätzer, Überlebenszeitanalyse) | Kaplan-Meier nur im Zuverlässigkeits-Kontext (KM9b); sonst immer Kompetenzmodul |
| **R** | Programmiersprache R | Zuverlässigkeitsfunktion R(t) | R(t) nur im Zuverlässigkeits-Kontext (KM9b) |
| **CI** | Confidence Interval (Konfidenzintervall) | Continuous Integration (Software) | In diesem Repo **immer** Konfidenzintervall |
| **LR** | Learning Record (Lernprotokoll der Lehrperson, privat in `~/svn/georg/Selbststudium-PMM/learning-records/`) | Likelihood Ratio (Statistik) | In diesem Repo **immer** Learning Record |
| **SS** | Sommersemester | — | Gegenstück: WS = Wintersemester |
| **DS** | Doppelstunde (2 Schulstunden) | Data Science | In Semesterplänen **immer** Doppelstunde |

---

## 1. Schule & Lehrplan

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| ASchG | ArbeitnehmerInnenschutzgesetz | Österr. Arbeitssicherheitsgesetz; UE 12 (KM9a, 5HWIT WS) |
| BGBl. | Bundesgesetzblatt | Verlautbarungsorgan; Lehrplan = BGBl. II Nr. 262/2015 |
| BLVG | Bundeslehrer-Lehrverpflichtungsgesetz | Ermächtigungsgrundlage des Lehrplans (§ 7) |
| BMBF | Bundesministerium für Bildung und Frauen | Einbringende Stelle des Lehrplans (2015) |
| Doppelstunde | 2 Schulstunden am Stück | Grundeinheit der Planung: 1 DS/Woche pro Klasse |
| ELI | European Legislation Identifier | Eindeutige URI für Rechtsdokumente; RIS-Verweise in `lehrplan/METADATA.md` |
| GER | Gemeinsamer Europäischer Referenzrahmen (Sprachen) | Zielniveaus: B1+ Ende JG4, B2 Ende JG5 — englische R4DS-Lektüre bedient das |
| HTL | Höhere Technische Lehranstalt | Schulform; hier: HTL Spengergasse, Wien |
| HÜ | Hausübung | Beurteilungsdrittel (PLF / HÜ / Mitarbeit), siehe Root-README |
| JG | Jahrgang | JG1–JG5 = 1.–5. Klasse; Statistik beginnt in JG3 (KM5)! |
| KM | Kompetenzmodul | Semesterweise Lehrplaneinheit (KM3–KM9b) — ⚠ Kollision, s.o. |
| KVP | Kontinuierlicher Verbesserungsprozess | Prozessmanagement-Grundprinzip (JG1) |
| LF | Leistungsfeststellung | Prüfungstermine; reservierte DS im Semesterplan |
| PLF | Praxis-Leistungs-Feststellung | Große praktische Prüfung; 1/3 der Note |
| PMM | Prozessmanagement | Fachname im Lehrplan (Anlage 1.28, Abschnitt 5); Maturafach der WIT |
| PMN | Projektmanagement und Netzwerktechnik | **Schulischer** Name an der Spengergasse — steht nicht im Lehrplan! |
| RIS | Rechtsinformationssystem des Bundes | Quelle der Lehrplan-PDFs (ris.bka.gv.at) |
| SA | schulautonom | Einheiten-Präfix ohne KM-Lehrstoff (z. B. R-Toolchain); `unterricht/SA-<NN>-<slug>/` |
| SchOG | Schulorganisationsgesetz | Ermächtigungsgrundlage (§§ 6, 68a, 72) |
| Stundentafel | — | Wochenstunden je Fach/Jahrgang; schulautonom anpassbar (IV. Abschnitt) |
| UE | Unterrichtseinheit | Eine Doppelstunde; Semester = 13 echte UE + 2 reservierte DS |
| WIT | Wirtschaftsingenieurwesen – Technisches Management | Abteilung an der HTL Spengergasse |
| WS / SS | Wintersemester / Sommersemester | Semester 7+9 = WS (4HWIT/5HWIT), 8+10 = SS |

## 2. Statistik & Qualitätssicherung

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| ANOVA | Analysis of Variance (Varianzanalyse) | Mittelwertvergleich von ≥3 Gruppen; UE 8 (KM7, 4HWIT WS), Konzeptbrücke zu DoE |
| AQL | Acceptable Quality Limit | Schlechtester noch akzeptabler Qualitätszustand; Kerngröße ISO 2859, UE 9–10 (KM7, 4HWIT WS) |
| ARL | Average Run Length | Mittlere Anzahl Punkte bis zum Regelkarten-Alarm; KM8 |
| Ausschuss | Scrap (rejects) | Teile außerhalb der Toleranzgrenzen, als Anteil gemessen; Lektion 0003 (R-On-Ramp, 5AHWIT WS) |
| Ausreißer | outlier | Punkt jenseits der 1,5-IQR-Schranke; **statistische** Kategorie, nicht spezifikationsbezogen — nicht mit Ausschuss verwechseln; `KM6-01` |
| Badewannenkurve | Bathtub curve | Ausfallrate über der Lebensdauer: Früh-/Zufalls-/Verschleißphase; KM9b |
| Bessel-Korrektur | Bessel's correction | Teilen durch n − 1 in `sd()`/`var()` macht die Stichprobenvarianz erwartungstreu; `KM5-05`, UE 4 (KM7, 4HWIT WS) |
| Binomialkoeffizient | n choose k | `(n über k)`: Anzahl der Wege mit genau k Erfolgen unter n; `choose(n, k)`; UE 4 (KM5-Wiederholung, `KM5-01`) |
| Binomialverteilung | binomial distribution | P(X = k) = `(n über k)` · pᵏ · (1−p)ⁿ⁻ᵏ; `dbinom`/`pbinom`; UE 4 (KM5-Wiederholung, `KM5-01`) |
| Binomial-Voraussetzungen | binomial conditions | Genau zwei Ausgänge je Teil, konstantes p, unabhängige Versuche; beim Ziehen ohne Zurücklegen aus endlichem Los stattdessen hypergeometrisch (`dhyper`); KM5-02 (Wiederholung aus KM5) |
| Bootstrap | Resampling mit Zurücklegen | Simulationsweg zu Konfidenzintervallen; ModernDive Kap. 8, UE 5 (KM7, 4HWIT WS) |
| CI | Confidence Interval (Konfidenzintervall) | ⚠ Kollision, s.o.; UE 5 (KM7, 4HWIT WS) |
| CLT | Central Limit Theorem (Zentraler Grenzwertsatz) | Stichprobenmittel → approx. normal für großes n; UE 5 (KM7, 4HWIT WS) |
| Cp / Cpk | Process Capability (Prozessfähigkeitsindizes) | Toleranzbreite vs. Streuung (Cpk zusätzlich lagebezogen); KM8 |
| CUSUM | Cumulative Sum (Regelkarte) | Sensitiv für kleine, anhaltende Shifts; KM8 |
| Dichte (Wahrscheinlichkeitsdichte) | probability density | Höhe f(x) der Verteilungskurve — keine Wahrscheinlichkeit, darf > 1 sein; Wahrscheinlichkeit = Fläche unter der Kurve; `KM5-06` |
| EDA | Exploratory Data Analysis | Explorative Datenanalyse; R4DS Kap. 10, UE 3 (KM7, 4HWIT WS) |
| Ereignisrate λ | rate (lambda) | Mittlere Anzahl Ereignisse pro Zeiteinheit; Kehrwert der mittleren Wartezeit (1/λ); `KM5-07` |
| Erwartungstreue | unbiasedness | Schätzer trifft den Parameter im Mittel über viele Stichproben mit festem n; eine einzelne Stichprobe darf abweichen; `KM5-05` |
| EWMA | Exponentially Weighted Moving Average (Karte) | Regelkarte mit „Gedächtnis"; KM8 |
| Exponentialverteilung | exponential distribution | Stetige Verteilung der Wartezeit bis zum nächsten Ereignis bei konstanter Rate λ: f(x) = λe^(−λx), F(x) = 1 − e^(−λx), E(X) = σ = 1/λ; R: `dexp`/`pexp`/`qexp`/`rexp`; `KM5-07` |
| FWER | Family-Wise Error Rate | α-Inflation bei multiplen Tests; Korrektur: Bonferroni-Holm |
| Gedächtnislosigkeit | memorylessness | Eigenschaft der Exponentialverteilung: P(X > s + t | X > s) = P(X > t) — die Restwartezeit hängt nicht von der bereits gewarteten Zeit ab; `KM5-07` |
| Gesetz der großen Zahlen (GGZ) | law of large numbers | Laufender Mittelwert einer wachsenden Stichprobe nähert sich μ — nicht monoton, nicht exakt; `KM5-05` |
| H0 / H1 | Null- / Alternativhypothese | Grundgerüst jedes Tests; UE 6 (KM7, 4HWIT WS) |
| Histogramm | Histogram | Diagramm für **stetige** Merkmale (Klassen/Bins); kategorial → Balkendiagramm (`geom_bar`); UE 4 (KM7, 4HWIT WS) |
| I-MR | Individuals & Moving Range (Karte) | Regelkarte für Einzelmesswerte; KM8 |
| IQR | Interquartile Range (Interquartilsabstand) | Q3 − Q1, Spannweite der mittleren 50 %, `IQR(x)`; robust gegen Ausreißer; `KM5-04`, `KM6-01`, SA-03 |
| KPI | Key Performance Indicator | Kennzahl; KM4 (Kennzahlensysteme) |
| Lagemaß / Streumaß | measure of location / dispersion | Lage: Mittelwert, Median, Modus · Streuung: Varianz, Standardabweichung, IQR; `KM5-04`, UE 4 (KM7, 4HWIT WS) |
| LTPD | Lot Tolerance Percent Defective | Schlechtes Qualitätsniveau, das fast immer zurückgewiesen werden soll; UE 9 (KM7, 4HWIT WS) |
| Modus (Modalwert) | mode | Häufigster Wert einer Datenreihe; in R über `table()` + `which.max()` (nicht `mode()`, das liefert den Datentyp); nur bei wiederholten Werten aussagekräftig; `KM5-04` |
| MSA | Measurement System Analysis (Messsystemanalyse) | Prüfmittelfähigkeit, Gage R&R; KM8, NIST Kap. 2 |
| MTBF / MTTF / MTTR | Mean Time Between Failures / To Failure / To Repair | Zuverlässigkeits- und Instandhaltungskennzahlen; KM9b, UE 12 (KM9a, 5HWIT WS) |
| Naive Varianz | naive variance | `mean((x - mean(x))^2)` mit Division durch n; unterschätzt σ² im Mittel um den Faktor (n−1)/n; `KM5-05` |
| Normalverteilung | normal distribution | Stetige, glockenförmige Verteilung mit Parametern μ (Lage) und σ (Streuung), N(μ, σ²); R: `dnorm`/`pnorm`/`qnorm`/`rnorm`; Wahrscheinlichkeiten sind Flächen; `KM5-06` |
| OC-Kurve | Operating Characteristic | Annahmewahrscheinlichkeit in Abhängigkeit vom Qualitätsniveau; UE 9 (KM7, 4HWIT WS) |
| p-Wert | — | Wahrscheinlichkeit für Daten, die unter H0 mindestens so extrem sind — **nicht** die Wahrscheinlichkeit, dass H0 gilt!; UE 6 (KM7, 4HWIT WS) |
| Pascalsches Dreieck | Pascal's triangle | Zahlenmuster: Zeile n = die `(n über k)`; „zwei darüber addieren"; R: `choose(n, 0:n)`; UE 4 (KM5-Wiederholung, `KM5-01`) |
| QS | Qualitätssicherung | Anwendungsdomäne des Fachs |
| RBD | Reliability Block Diagram | Systemzuverlässigkeit: Serie/Parallel/k-aus-n; KM9b |
| Robustheit (robust) | robustness | Eigenschaft einer Kennzahl, von einzelnen Extremwerten kaum verändert zu werden; Median/IQR robust, Mittelwert/sd/var/Spannweite empfindlich; `KM5-04` |
| Schiefe (skewness) | skewness | Form einer Verteilung: Mittel ≈ Median symmetrisch, Mittel > Median rechtssteil, Mittel < Median linkssteil; „der Schwanz zieht den Mittelwert“; `KM5-04` |
| Schranke (Boxplot) | fence | Grenze für Ausreißer: Q1 − 1,5·IQR bzw. Q3 + 1,5·IQR; nicht die Toleranzgrenze; `KM6-01` |
| Schätzwert / Parameter | estimate / parameter | x̄, s (aus der Stichprobe) schätzen μ, σ (Grundgesamtheit); p̂ = relative Häufigkeit schätzt p (Binomial); `KM5-02`, `KM5-05`, UE 4 (KM7, 4HWIT WS) |
| Shewhart | Walter A. Shewhart | Erfinder der Regelkarte (1930er); KM8 |
| Sollwert | Target value | Zielwert eines Merkmals, auf den der Prozess mittig einstellt (z. B. 10,00 mm); Lektion 0003 (R-On-Ramp, 5AHWIT WS) |
| Spannweite | range | Maximum − Minimum, `diff(range(x))`; empfindlich gegen Ausreißer; `KM5-04` |
| SPC | Statistical Process Control (Statistische Prozesslenkung) | Prozessüberwachung mit Regelkarten; KM8-Kern |
| Standardisierung (z-Transformation) | standardisation / z-score | z = (x − μ)/σ misst den Abstand in Standardabweichungen, ist einheitenlos und führt zu N(0, 1); mit σ, nicht s; `KM5-06`, KM7-01 |
| Standardnormalverteilung | standard normal distribution | Normalverteilung mit μ = 0 und σ = 1, Ziel der Standardisierung; `qnorm(0.975) = 1,96`; `KM5-06` |
| Toleranz | Tolerance | Erlaubte Abweichung vom Sollwert (z. B. ±0,15 mm); Lektion 0003 (R-On-Ramp, 5AHWIT WS) |
| T²-Karte | Hotelling's T² | Multivariate Regelkarte; KM8 |
| Varianz | variance | Mittlere quadrierte Abweichung vom Mittelwert, `var(x)` (Division durch n − 1); Einheit² (mm²), empfindlich; `KM5-04`, `KM5-05` |
| Weibull | Weibull-Verteilung | Zentrale Lebensdauerverteilung; KM9b, NIST Kap. 8 |

## 3. Versuchsplanung (DoE/RSM)

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| 2^k | Vollfaktorieller Plan, k Faktoren à 2 Stufen | Alle Kombinationen; UE 2–4 (KM9a, 5HWIT WS) |
| 2^(k−p) | Teilfaktorieller Plan | Bruchteil der Kombinationen, Preis: Confounding; UE 5 (KM9a, 5HWIT WS) |
| Alias / Confounding | Vermengung | Effekte nicht einzeln identifizierbar; Auflösung III/IV/V sagt, wie schlimm; UE 5 (KM9a, 5HWIT WS) |
| BBD | Box-Behnken Design | RSM-Design ohne extreme Eckpunkte; UE 8 (KM9a, 5HWIT WS) |
| Block | — | Homogene Teilmenge der Versuche; schirmt bekannte Störgröße ab; UE 6 (KM9a, 5HWIT WS) |
| CCD | Central Composite Design | Standard-RSM-Design (Faktorial + Sternpunkte + Zentrum); UE 8 (KM9a, 5HWIT WS) |
| Desirability | Zielufunktion | Mehrzieloptimierung über Wünschbarkeit 0–1; UE 10 (KM9a, 5HWIT WS) |
| DoE | Design of Experiments (Versuchsplanung) | Gezieltes Erzeugen von Daten statt Analysieren vorhandener; KM9a-Kern |
| Faktor / Stufe | Factor / Level | Eingangsgröße und deren gewählte Ausprägung im Versuch; UE 1 (KM9a, 5HWIT WS) |
| OFAT | One Factor At a Time | Naives Vorgehen (einen Faktor nach dem anderen) — versagt bei Wechselwirkungen; UE 1 (KM9a, 5HWIT WS) |
| Randomisierung | Randomization | Zufällige Versuchsreihenfolge; schützt vor versteckten Störgrößen; UE 1 (KM9a, 5HWIT WS) |
| Replikation | Replication | Echte Wiederholung eines Versuchspunkts (nicht: wiederholt messen!); UE 1 (KM9a, 5HWIT WS) |
| RSM | Response Surface Methodology | Quadratische Modelle + Optimumsuche; UE 8–10 (KM9a, 5HWIT WS) |
| S/N | Signal-to-Noise Ratio | Taguchi-Robustheitsmaß; UE 10 (KM9a, 5HWIT WS) |
| Taguchi | Genichi Taguchi | Robust Design: Prozess unempfindlich gegen Rauschen machen; UE 10 (KM9a, 5HWIT WS) |
| Zentrumspunkt | Center point | Versuch in der Faktorraum-Mitte; deckt Krümmung auf; UE 4 (KM9a, 5HWIT WS) |

## 4. Umwelt, Facility & Normen

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| AWG | Abfallwirtschaftsgesetz 2002 | Österr. Abfallrecht; KM8 |
| DIN EN 15221 | Facility-Management-Normfamilie | Begriffe und Strukturen des FM; UE 12 (KM9a, 5HWIT WS) |
| EMAS | Eco-Management and Audit Scheme | EU-Umweltmanagement- und Audit-System; KM8 |
| EnPI | Energy Performance Indicator | Energiekennzahl; KM9b |
| IMS | Integriertes Managementsystem | Gemeinsame Struktur für Qualität+Umwelt+… (High Level Structure); KM8 |
| ISO 2859 | Annahmeprüfung, attributiv | AQL-basierte Stichprobenpläne; UE 10 (KM7, 4HWIT WS) |
| ISO 3951 | Annahmeprüfung, variabel | k-Methode auf Messwerten; UE 11 (KM7, 4HWIT WS) |
| ISO 9001 | Qualitätsmanagementsystem | Basisnorm QM; KM8 |
| ISO 14001 | Umweltmanagementsystem | KM8 |
| ISO 14051 | Materialflusskostenrechnung | Norm zu MFCA; KM8 |
| ISO 22514 | Prozessfähigkeit | Norm für Fähigkeitsberechnung/-berichte; KM8 |
| ISO 50001 | Energiemanagementsystem | KM9b |
| LCA | Life Cycle Assessment (Ökobilanz) | Lebenszyklus-Bilanz eines Produkts; UE 12 (KM7, 4HWIT WS) |
| MFCA | Material Flow Cost Accounting | Materialflusskostenrechnung; KM8 |
| ÖNORM | Österreichische Norm | Nationale Normung; ISO-Spezifika brauchen Eigenmaterial (kein freier Text) |
| Sankey(-Diagramm) | — | Flussdiagramm mit mengenproportionalen Pfeilen; `networkD3`; UE 12 (KM7, 4HWIT WS) |
| Stoffflussanalyse | Material Flow Analysis | Bilanzierung von Materialströmen; UE 12 (KM7, 4HWIT WS) || TQM | Total Quality Management | Managementphilosophie; KM3 |
| UVP-G | Umweltverträglichkeitsprüfungsgesetz | Österr. Umweltrecht; KM8 |
| Verfüllung | Backfilling (RCV_B) | Mineralische Abfälle als Wiederauffüllung von Gruben/Baugruben — stoffliche Verwertung (BML: 18 %), aber nicht Rezyklierung; UE 12 (KM7, 4HWIT WS) |
| WRG | Wasserrechtsgesetz 1959 | Österr. Wasserrecht; KM8 |

## 5. R & Data Science

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| 68-95-99,7-Regel | empirical rule | Bei Normalverteilung liegen ~68,3 % / 95,4 % / 99,7 % der Werte innerhalb μ ± 1/2/3σ — Näherung, gilt nur für Normalverteilung; Grundlage der Regelkarten (Brücke zu KM 8); `KM5-06`, SA-03 |
| 0-basiert | zero-based | D3/JavaScript zählt Elemente ab 0, R ab 1 — deshalb `match(...) - 1`, wenn networkD3 eine Kantenliste liest; UE 12 (KM7, 4HWIT WS) |
| Arbeitsverzeichnis | Working Directory | Ordner, in dem R Dateien sucht und speichert; mit `getwd()` abfragbar; im RStudio-Projekt = Projektordner; KM7-04 |
| Batch-Ausführung | Batch Mode | Ein Skript komplett und ohne Interaktion ausführen; in R per `Rscript`; KM7-05 |
| CDN | Content Delivery Network | Zentrale Auslieferung von Bibliotheken (CSS/JS) über das Netz statt lokale Dateien — im Repo nicht mehr im Einsatz, Lessons laufen ohne CDN |
| CRAN | Comprehensive R Archive Network | Offizielles Paket-Repository für R |
| d/p/q/r | density / probability / quantile / random | R-Funktionsfamilien für Verteilungen (`dnorm`, `pnorm`, `qnorm`, `rnorm`, …; `dexp`/`pexp`/`qexp`/`rexp`); UE 4 (KM7, 4HWIT WS), `KM5-06`, `KM5-07` |
| choose / dbinom / pbinom | — | `choose(n,k)` Koeffizient · `dbinom(k,n,p)` genau k · `pbinom(k,n,p)` höchstens k; UE 4 (KM5-Wiederholung, `KM5-01`) |
| data frame | — | Tabellarische Datenstruktur in R (Zeilen = Beobachtungen, Spalten = Variablen) |
| desc() | descending | dplyr-Helper für absteigende Sortierung in `arrange()`; SA-02 |
| Dimensions-Datei | — | Beim Statistik-Austria-OGD-Portal: separate Übersetzungsdatei, die Codes (`KRIMEA9-7`) in Klartexte („LG Linz") übersetzt — per `left_join()` an die Datentabelle kleben; SA-04 |
| dplyr | — | Paket der fünf Daten-Verben (filter, select, mutate, arrange, summarise); SA-02 |
| dplyr-Verben | filter · select · mutate · arrange · summarise | Zeilen behalten / Spalten wählen / Spalte berechnen / sortieren / zusammenfassen; jeweils ein Verb pro Pipe-Schritt; SA-02 |
| DSL | Domain-Specific Language | Interne Mini-Sprachen in R (Formel-Interface `y ~ x`, ggplot2, dplyr) — via NSE umgesetzt |
| Exit-Code | Exit Status | Rückgabewert eines Programms an die Shell (0 = Erfolg, sonst Fehler); Automatisierungen entscheiden danach über Erfolg/Misserfolg; KM7-05 |
| Facetting | facet_wrap() | Eine Mini-Grafik pro Gruppe statt Überlagerung mit Farbe — Gruppen vergleichen, ohne sie auf einen Plot zu drücken; SA-01 |
| Five-Number-Summary | Min/Q1/Median/Q3/Max | Fünf Kennzahlen, die Lage und Streuung kompakt beschreiben; identisch mit der Boxplot-Lesung („dieselbe Info, zweimal gelesen"); SA-03 |
| Geom | Geometrie | ggplot2-Baustein, der Daten zeichnet: `geom_point()` = jeder Pinguin ein Punkt, `geom_bar()` = Balken; Faustregel „ein Geom = ein Fragetyp"; SA-00/01 |
| geom_smooth() | — | Glatte Trendlinie (loess) mit Vertrauensband; ohne `color`-Mapping eine Linie, mit Mapping eine pro Gruppe; SA-01 |
| glimpse() | — | Datenstruktur + Spaltentypen anzeigen; Teil des „Ersten Rituals" vor jeder Auswertung; SA-00/01 |
| ggplot2 | — | Visualisierungspaket nach Grammar of Graphics; UE 1 (KM7, 4HWIT WS) |
| Grammar of Graphics | — | Schichten-Logik hinter ggplot2: Daten + `aes` + `geom` + stats/scales/facets |
| group_by() | — | Gruppierungsschalter in dplyr: eine Gruppe = eine Zeile bei `summarise()`; allein ohne `summarise()` ändert sie nichts Sichtbares; SA-02 |
| IDE | Integrated Development Environment | Programmier-Oberfläche zum Schreiben und Ausführen von Code; RStudio ist die R-IDE; KM7-04 |
| is.na() | — | Test auf fehlende Werte: `is.na(x)` liefert TRUE/FALSE je Element; NA „steckt an" — jede Rechnung mit NA ergibt NA; SA-02/03 |
| ISLR | An Introduction to Statistical Learning (Buch) | Weiterführende Lektüre (statlearning.com), frei verfügbar |
| Kantenliste | edge list | Gerichteter, gewichteter Graph als Tabelle: eine Zeile pro Kante (von, nach, Gewicht) — genau das Format, das `networkD3` als `Links` liest; UE 12 (KM7, 4HWIT WS) |
| locale | Ländereinstellung | Legt Dezimal-/Gruppierungszeichen fest: `read_csv2()` nimmt Komma als Dezimal, `locale(decimal_mark = ".")` stellt um; SA-04 |
| LSR | Learning Statistics with R (Navarro) | Freie Statistik-Lektüre; Anker für Verteilungen/Tests (Kap. 9–16) |
| Mapping (vs. Einstellung) | — | `color = species` in `aes()` ordnet eine Spalte zu (Info aus den Daten) ≠ `color = "red"` im Geom (feste Deko, unverändert); SA-00/01 |
| ML | Machine Learning | Bewusst **out of scope** (siehe `~/svn/georg/Selbststudium-PMM/MISSION.md`) |
| n() | — | dplyr-Helper: zählt die Zeilen je Gruppe in `summarise()` — zählt alle Zeilen, auch die mit NA; SA-02 |
| NA | Not Available | Fehlender Wert in R; sobald einer im Vektor liegt, liefern `mean()` & Co. NA, bis `na.rm = TRUE` die Lücken für die Rechnung weglässt; SA-00 |
| NA-Marker | — | Zeichen für fehlende Werte in Dateien (NASA: `***`, Werkstatt: „n. gemessen") — per `na =` beim Einlesen deklarieren, sonst wird die ganze Spalte Text; SA-04 |
| na.rm | remove NA | Argument (`na.rm = TRUE`), das fehlende Werte aus einer Rechnung ausschließt — vergessen heißt meist NA statt Zahl; SA-00/02/03 |
| networkD3 | — | R-Paket für D3.js-Widgets: interaktive Sankey-/Netzwerkdiagramme als (self-contained) HTML; UE 12 (KM7, 4HWIT WS) |
| NSE | Non-Standard Evaluation | Auswertungstrick hinter dplyr & Co. (Ausdrücke werden im Daten-Kontext evaluiert) |
| palmerpenguins | — | Pinguin-Datensatz (344 Zeilen, 3 Arten) für UE 1–2 und UE 4 (KM7, 4HWIT WS); Lizenz CC0 |
| Pipe | `%>%` bzw. `\|>` | Verkettet Operationen lesbar von links nach rechts; UE 2 (KM7, 4HWIT WS) |
| Preamble | — | Titel-/Kommentarzeile(n) über der eigentlichen Kopfzeile einer Datei (z. B. „Land-Ocean: Global Means") — per `skip = 1` überspringen; SA-04 |
| Quantil | Quantile | Position in der sortierten Liste: Q1 = 25 %, Median = 50 %, Q3 = 75 %; `quantile()` liefert das Fünf-Zahlen-Muster; SA-03 |
| R-Projekt | `.Rproj` | Ordner mit Projektdatei `<name>.Rproj`; Doppelklick öffnet RStudio mit festgelegtem Arbeitsverzeichnis; KM7-04 |
| R-Skript | — | Datei (`*.R`) mit R-Befehlen, gespeichert und wiederholbar ausführbar (`Ctrl + Enter`); KM7-04 |
| R4DS | R for Data Science (Wickham, Çetinkaya-Rundel, Grolemund; 2e) | Hauptlektüre der Toolchain; r4ds.hadley.nz; UE 1–3 (KM7, 4HWIT WS) |
| read_csv2 | — | readrs „europäischer" CSV-Bruder: Semikolon als Trenner, Komma als Dezimalzeichen (österr./dt. Export-Standard); SA-04 |
| readxl | — | Excel-Einlese-Paket (`read_excel()`, `excel_sheets()`); Sheets immer zuerst listen, `sheet =` explizit setzen, Textzellen per `na =` abfangen; SA-04 |
| REPL | Read-Eval-Print-Loop | Interaktive R-Konsole (Prompt `>`): Ausdruck eingeben, Enter, R wertet aus und druckt; KM7-05 |
| Rscript | — | Batch-Läufer von R: liest eine `.R`-Datei komplett aus (frische Session, kein Prompt) und beendet sich; Exit-Code signalisiert Erfolg/Fehler; KM7-05 |
| RStudio | — | IDE für R (Posit); Oberfläche zu R — „erst R, dann RStudio"; KM7-04 |
| sd() | Standard Deviation | Standardabweichung: typische Abweichung vom Mittelwert (Wurzel der Varianz, teilt durch n − 1); ohne `na.rm` → NA; SA-02/03, `KM5-04`, `KM5-05` |
| Schwanz-Regel | Eselsbrücke | Der Schwanz der Verteilung zieht den Mittelwert: Mittel ≈ Median = symmetrisch, Mittel > Median = rechtssteil (Ausreißer), Mittel < Median = linkssteil; SA-03 |
| Shebang | `#!` | Erste Skript-Zeile (`#!/usr/bin/env Rscript`); sagt Linux/macOS, womit die Datei auszuführen ist (nach `chmod +x`); KM7-05 |
| Simpson-Paradoxon | — | Trend kippt auf aggregierter Ebene: hier r = −0.24 gesamt trotz positiver Trends in jeder Art, weil die (in der Aggregation unsichtbare) Art die Höhenlage bestimmt; SA-01 |
| Terminal | — | Kommandozeile des Betriebssystems (in RStudio als Tab); startet Programme wie `Rscript` — die Console ist das R-REPL, nicht das Terminal; KM7-05 |
| snake_case | — | Namenskonvention: Kleinbuchstaben mit `_` (`mittel_wert`); KM7-04 |
| tibble | — | Moderner data frame im tidyverse |
| tidyverse | — | Paketsammlung (ggplot2, dplyr, readr, tidyr, …); UE 1–3 (KM7, 4HWIT WS) |
| Variation / Kovariation | — | Die zwei EDA-Leitfragen: Wie stark variieren Werte einzeln (Variation), und welche Merkmale verändern sich gemeinsam (Kovariation)?; R4DS Kap. 10; SA-03 |
| Vektor | — | Zahlenreihe per `c()` verbunden; Grundform, aus der `mean()` & Co. rechnen; SA-00 |
| Whole Game | — | R4DS-Didaktik: erst das ganze Spiel erleben (Visualisierung!), dann Details; unser UE-1–3-Prinzip (KM7, 4HWIT WS) |

## 6. Lizenzen

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| CC0 | Creative Commons Zero | Public-Domain-ähnlich; palmerpenguins-Datensatz |
| CC BY-NC-ND | CC Namensnennung–NichtKommerziell–KeineBearbeitung | **R4DS-Lizenz!** Lesen/Verlinken ok, Übersetzen/Adaptieren verboten → „link, don't copy" |
| CC BY-NC-SA | CC …–Weitergabe unter gleichen Bedingungen | ModernDive |
| CC BY-SA | CC Namensnennung–ShareAlike | Navarro LSR (kommerziell erlaubt) |
| GPL | GNU General Public License | Lizenzfamilie der R-Pakete; lesen/verlinken/zitieren ok |
| link, don't copy | — | Grundregel (#6): Lektüre per URL/Kapitel zuweisen, nie Text übernehmen |
| US-Gov | US Government Work | Gemeinfrei in den USA; NIST e-Handbook — zitieren mit Quellenangabe |

## 7. Projekt-Konventionen

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| Einstiegstest | — | Test zu Schuljahresbeginn (Repo GRG-PMM-T, 2026-09-07); prüft KM5/KM6-Vorwissen; reservierte DS R1 (KM7, 4HWIT WS) |
| GRG-PMM | — | Dieses Repository (Unterrichtsmaterial, öffentlich) |
| GRG-PMM-T | — | Test-Repository (privat) mit Prüfungsangaben |
| JG3-Track | — | Georgs Selbststudium-Pfad durch KM5/KM6; Verlaufsmap privat in `~/svn/georg/Selbststudium-PMM/reference/jg3-verlauf.html` |
| L03 … | — | Lektions-Nummern im Selbststudium (privat in `~/svn/georg/Selbststudium-PMM/prepared-lessons/`) |
| Lern-Lektion | — | Interaktive HTML-Lektion für Georg (teach skill), Artefakt 1 von 3 pro UE |
| LR | Learning Record | Lernprotokoll nach jeder Selbststudium-Einheit — ⚠ Kollision, s.o. |
| Matrix-Key | — | Slug je Lehrplan-Thema in `lehrplan/ressourcen-matrix.md` (z.B. `KM7-tests`) |
| Meisterschaft | — | Lernziel-Status im teach skill (LR mit voller Punktzahl) |
| KM-/SA-<NN>-slug | — | Ordnername vor Datumsfixierung: KM-Präfix (z.B. `KM5-01-…`) bzw. `SA` für schulautonom, `<NN>` läuft pro KM/Gruppe; datiert wird zu `YYYY-MM-DD__thema/` |
| YYYY-MM-DD | ISO 8601 | Datumsformat für alle Unterrichtsordner und datierten Dokumente |

## 8. Daten, Recht & Kontrolle

| Begriff | Bedeutung | Kurzerklärung & Kontext |
|---|---|---|
| Amtsverschwiegenheit | auch: Amtsgeheimnis | Pflicht der Organe zur Geheimhaltung; bis 31.8.2025 in Art. 20 Abs. 3 B-VG, daneben die Auskunftspflicht (Abs. 4); seit 1.9.2025 durch das Recht auf Zugang zu Informationen (Art. 22a B-VG) ersetzt; SA-08 |
| ARGE DATEN | Österreichische Gesellschaft für Datenschutz | 1983 gegründeter, gemeinnütziger und parteipolitisch unabhängiger Verein („Aktion Feigenblatt" 1988); kontrolliert, ob Firmen und Behörden das Auskunftsrecht ernst nehmen; SA-08 |
| BStatG | Bundesstatistikgesetz 2000 (BGBl. I Nr. 163/1999) | Regelt die Bundesstatistik als „nicht personenbezogenes Informationssystem" (§ 1); § 17 Statistikgeheimnis, § 19 Veröffentlichung ohne Rückschluss auf Personen; SA-08 |
| DSG | Datenschutzgesetz (2000) | Österreichisches Gesetz; Art. 1 § 1 enthält das Grundrecht auf Datenschutz als Verfassungsbestimmung (Geheimhaltung, Auskunft, Richtigstellung, Löschung); SA-08 |
| DSGVO | Datenschutz-Grundverordnung (Verordnung (EU) 2016/679) | Datenschutzrecht der Europäischen Union; nach Angabe anwendbar ab 25.5.2018; Art. 15 regelt das Auskunftsrecht der betroffenen Person; SA-08 |
| EMRK | Europäische Menschenrechtskonvention | Art. 8 schützt das Privat- und Familienleben, Art. 10 die Meinungsäußerung; in Österreich als BGBl. Nr. 210/1958 kundgemacht; SA-08 |
| IFG | Informationsfreiheitsgesetz | Seit 1.9.2025 in Kraft; regelt den Zugang zu Informationen (gebührenfrei, Frist vier Wochen, sieben Versagungsgründe, Bescheid und Verwaltungsgericht); SA-08 |
| Informationsfreiheit | Recht auf Zugang zu Informationen | „Jedermann" hat gegenüber den mit Bundes- oder Landesverwaltung betrauten Organen ein Recht auf Zugang (Art. 22a Abs. 2 B-VG); kein Recht auf Einsicht in jeden Akteninhalt; SA-08 |
| Konvention 108 | Übereinkommen des Europarats | Schutz personenbezogener Daten (nach Angabe 1981); 2018 als Konvention 108+ geöffnet — nicht mit einem Recht der Europäischen Union zu verwechseln; SA-08 |
| Open Data | Open Government Data (OGD) | Der Staat veröffentlicht Daten von sich aus (Portal data.gv.at, präsentiert am 20. April 2012); laut RIS ohne personenbezogene Daten; SA-08 |
| Personenbezogene Daten | — | Angaben, die eine bestimmte Person betreffen; kein Anspruch auf Geheimhaltung, wenn sie allgemein verfügbar oder nicht rückführbar sind (Art. 1 § 1 DSG); SA-08 |
| Rechnungshof | Rechnungshof Österreich | Organ des Parlaments zur Überprüfung der Gebarung (Art. 121–127 B-VG); sieht Daten, die sonst niemand sieht, und berichtet öffentlich; SA-08 |
| RHG 1948 | Rechnungshofgesetz 1948 (BGBl. Nr. 144/1948) | Rechte des Rechnungshofs: § 3 Abs. 2 (Auskunft, Vorlage von Unterlagen, Einsicht an Ort und Stelle, Lokalerhebungen), § 4 Mitwirkungspflicht, § 3a Verarbeitung personenbezogener Daten; SA-08 |
| Statistikgeheimnis | § 17 BStatG | Daten dürfen nicht so ausgewertet werden, dass Merkmale personenbezogen dargestellt werden; seit 1.9.2025 als „Pflicht zur Geheimhaltung gemäß § 310 StGB"; SA-08 |
| ZVR | Zentrales Vereinsregister | Register für Vereine in Österreich; die ZVR-Nummer ist ihr Registrierungszeichen (z. B. ARGE DATEN: 774004629); SA-08 |

---

*Erstellt 2026-07-23 · Issue #6 · Pflege: neue Abkürzungen bei erster
Verwendung hier eintragen; UE-Verweise immer vollqualifiziert
(`UE n (KMx, Klasse WS/SS)`).*
