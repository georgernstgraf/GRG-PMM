---
type: Decisions
title: DECISIONS — GRG-PMM
description: Chronologische Entscheidungen — Ablage, Assets, Pages, Lehrplan-Layout, Quiz-Format
tags: [pmm, entscheidungen, pages, lessons]
generated: { by: opencode/knowledge-persistence, at: 2026-12-27T12:00:00Z}
verified: { by: opencode/knowledge-persistence, at: 2026-12-27T12:00:00Z }
status: stable
sources:
  - id: issue-68
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/68
    title: Ressourcen auf der Lernplattform erreichbar machen — Video-Kanäle + Glossar, konkrete Video-Empfehlungen pro Lesson
  - id: issue-66
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/66
    title: KM5 Binomial — drei Voraussetzungen explizit lehren + Schätzwert-Aspekt ergänzen
  - id: issue-65
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/65
    title: Lernplattform — Docs-Sidebars, Lesson-Manifest, Landing-Navigator
  - id: issue-63
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/63
    title: YouTube-Kanal-Katalog Statistik: lehrplan/ressourcen-youtube.md + Pointer in der Ressourcen-Matrix
  - id: issue-45
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/45
    title: Navigator-Bootstrap index.html
  - id: issue-46
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/46
    title: Lessons — Repo-Pfade durch deutsche Angaben ersetzen
  - id: issue-59
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/59
    title: Praxistest 5AHWIT 2026-12-09 — Nacharbeit nach dem Test
  - id: issue-61
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/61
    title: Querverweis auf das Wissens-Bündel in GRG-PMM-T
---

# Decisions

Architectural and technical decisions made in this project.
Each entry documents WHAT was decided and WHY.

## 2026-12-27: KM5-Lektionen L05 + L06 gebaut — Normalverteilung, Exponentialverteilung (#71)

- **Choice:** `unterricht/KM5-06-normalverteilung-und-standardisierung/`
  (L05: Dichte vs. Wahrscheinlichkeit, 68-95-99,7, z-Transformation,
  `pnorm`/`qnorm`/`rnorm`, Verteilungsgrafik, normal vs. binomial; 9 Quizze,
  25 Fragen) und `unterricht/KM5-07-exponentialverteilung/` (L06: Rate λ,
  E(X) = σ = 1/λ, `dexp`/`pexp`/`qexp`/`rexp`, Gedächtnislosigkeit,
  Poisson-Bezug, Ausfall-/Weibull-Ausblick; 6 Quizze, 16 Fragen).
  Manifest `group: "km5"`, Semesterplan L05/L06 verlinkt, Querverweise
  KM5-05 → KM5-06 → KM5-07 → KM5-04, Glossar um Dichte, Ereignisrate λ,
  Exponentialverteilung, Gedächtnislosigkeit, Normalverteilung,
  Standardisierung, Standardnormalverteilung ergänzt (68-95-Regel auf
  68-95-99,7 erweitert).
- **Why:** Schließt die letzten beiden Lücken des JG3-KM5-Plans; alle
  R-Zahlen per `Rscript` verifiziert (Seeds 2026–2029, 42, 7 in den
  Simulationsbeispielen). Lektüre: Navarro Kap. 9–10, ergänzend NIST.
- **Tradeoff:** Kein interaktiver Browser-/Beamer-Klicktest im Bau-Lauf;
  statische Quiz-Vertragsprüfung grün. Kein `daten/`-Ordner — beide Lessons
  rechnen mit Simulationen/konkreten Beispielzahlen.

## 2026-12-27: KM5-Lektionen L07 + L08 gebaut — Lage- & Streumaße, Parameter vs. Schätzwerte (#70)

- **Choice:** Zwei neue Prepared Lessons unter `unterricht/`:
  `KM5-04-lage-und-streumasse` (L07) und `KM5-05-parameter-vs-schaetzwert`
  (L08), Manifest-Einträge `group: "km5"`, verlinkt im
  `jg3-semesterplan-ws.md`. L07 ist eine Festigungslektion zu SA-03 (Modus,
  Schiefe, Robustheit, `var`/`sd`/`IQR`/Spannweite, Bessel n−1 als
  Ausblick) mit eigenem synthetischem Datensatz `daten/wartezeiten.csv`
  (3 Gruppen: gleicher Mittelwert/verschiedene Streuung, Ausreißer).
  L08 knüpft an KM5-02 Schritt 6 (p vs. p̂) an und behandelt μ/σ vs. x̄/s,
  Erwartungstreue, Bessel-Korrektur und GGZ mit zwei getrennten
  R-Simulationen (`set.seed(2026)`/`(2027)`).
- **Why:** Owner-Entscheidung ersetzt die geplante Reihenfolge „danach L05
  bauen“ — L07/L08 schließen die Lücke bei deskriptiver Statistik und
  Schätzwerten; L05/L06 bleiben offen. Beide Lessons sind per `Rscript`
  zahlenverifiziert; Glossar um Modus, Schiefe, Robustheit, IQR,
  Spannweite, Varianz, Erwartungstreue, GGZ, naive Varianz ergänzt.
- **Tradeoff:** L07 wiederholt bewusst Inhalte aus SA-03 (Verweis statt
  Neueinführung). Kein interaktiver Browser-/Beamer-Klicktest im Bau-Lauf;
  statische Quiz-Prüfung grün (L07: 18 Fragen, L08: 16 Fragen, 0–4 richtig
  variiert, kein `data-loesung`).

## 2026-12-27: `selbststudium/` aufgelöst — privater Bestand nach `~/svn/georg/Selbststudium-PMM/` (#69)

- **Choice:** Der Selbststudium-Bestand (MISSION, RESOURCES, NOTES,
  `learning-records/`, `prepared-lessons/`, `reference/`) wird aus dem
  öffentlichen GRG-PMM-Repo entfernt und 1:1 nach
  `~/svn/georg/Selbststudium-PMM/` verschoben (SVN r8103). Die Ablage
  enthält eine eingefrorene Kopie des GRG-PMM-`assets/`-Ordners (inkl.
  `style.css`) und einen eigenen `serve.sh`, damit die Bootstrap-Seiten per
  HTTP weiterlaufen. `assets/style.css` wird aus GRG-PMM gelöscht (dort
  ohne Nutzer; Lektionen laden `lesson.css`). Der teach-Arbeitsort ist in
  `~/svn/georg/AGENTS.md` eingetragen.
- **Why:** Das Lerntagebuch der Lehrperson („Georg ist Statistik-Anfänger",
  Lernfortschritt) gehört nicht in ein öffentliches Unterrichts-Repo.
  Alle Verweise im Repo (AGENTS, README, lehrplan, Kohorten-README,
  workflows, `.gitignore`, `GLOSSAR.md` → regenerierte
  `unterricht/ressourcen/glossar.html`, `docs/ai`) sind bereinigt.
- **Tradeoff:** Die Git-Historie bleibt öffentlich lesbar (die Dateien
  bleiben in alten Commits); bewusst akzeptiert — kein History-Rewrite
  (Owner-Entscheidung 2026-12-27). Historische Einträge (#25
  zweistellige Nummerierung, JG3-Rückpflege) bleiben unangetastet. Die im
  HANDOFF geplante Fortsetzung „danach L05 bauen" wird durch die
  Owner-Entscheidung ersetzt: zuerst L07 + L08 als öffentliche Lessons
  unter `unterricht/KM5-04…`/`KM5-05…`.

## 2026-12-16: YouTube-Kanäle zentral katalogisiert, nicht in der Matrix (#63)

- **Choice:** Empfohlene Statistik-YouTube-Kanäle (KM5-Basis → sehr
  fortgeschritten) stehen im neuen Fach-Ebene-Dokument
  `lehrplan/ressourcen-youtube.md` (Top 5: StatQuest, MarinStatsLectures,
  Harvard Stat 110, jbstatistics, 3Blue1Brown; plus „Nahe dran" inkl. vonjd
  und deutschsprachige Ergänzung). Die `ressourcen-matrix.md` trägt nur eine
  Pointer-Zeile in „Ressourcen im Überblick" — keine Kanal-KM-Zeilen.
- **Why:** Die Matrix ist Key × lizenziertes Buch (Lizenzprüfung ist ihr
  Zweck); Kanäle spannen viele KM (StatQuest KM5–KM9) und Verlinken ist
  lizenzfrei — pro-KM-Einträge wären ~40 hochfrequente Zellen im falschen
  Artefakt. Katalog = *welche Kanäle existieren*, Matrix = *Medium →
  Lehrstoff-Key*. Ablage im Wurzelverzeichnis verworfen (Root = Eintritts-
  punkte; Fach-Ebene liegt in `lehrplan/`, parallel zur Matrix) — Ablageort
  per Frage an die Lehrperson bestätigt.
- **Tradeoff:** Zwei Ressourcen-Dokumente in der Fach-Ebene (Katalog +
  Matrix); die Semesterplan-Keys (`KM5-verteilungen` …) bleiben unangetastet.
  Basis ist eine Web-Recherche vom 16.12.2026 (Community-Stimmen je Kanal im
  Katalog dokumentiert). Neu angelegt als Sub-Issue von #6.

## 2026-11-08: Pages bleibt strikt die Lernplattform; Lessons ohne Repo-Pfade (#45/#46)

- **Choice (#45):** Der Navigator-Defekt (unformatierte Startseite auf jedem Aufrufweg) war
  kein Pfadproblem, sondern ein fehlender Aufruf `()` der inneren Funktion der
  Bootstrap-Probe in `index.html`. Fix: ein Zeichenpaar (`222cf38`); das Bootstrap-Markup
  bleibt danach byte-identisch zu den 25 funktionierenden Seiten — kein Sonderfall für
  `index.html`, kein Repo-Name im Code.
- **Choice (#46):** `lehrplan/` wird **nicht** in das Pages-Artefakt aufgenommen — Pages ist
  ausschließlich die Lernplattform (`index.html` + `assets/` + `unterricht/`, 45 Dateien,
  Artefakt-Beleg 1:1 zum Repo, nothing else leaks). Statt nur die zwei toten Links zu
  reparieren, wurden alle 19 Repo-Pfad-Referenzen in Lesson-Seiten durch deutsche Angaben
  ersetzt (`2dfe1b9`; Details: CONVENTIONS „Lesson-Sprache“).
- **Reason:** Planungsmaterial gehört nicht auf die Schülerplattform; Pfade, die dort nie
  auflösen, sind für Schüler:innen Rauschen und für Maintainer eine 404-Falle.
- **Tradeoff:** Wer Semesterplan oder KM-Steckbrief öffnen will, geht über das Repo — die
  Lernplattform verlinkt ihn bewusst nicht.

## 2026-11-08: Tabellen — Gitter, Querscroll im Container, 150-%-Deckel (#44)

- **Choice:** `th`/`td` bekommen ein volles 1px-Gitter (`--line`), die
  Kopfzeile `--code-bg` + 2px-Unterkante. `assets/tables.js` hüllt jede
  Tabelle in `div.tabelle-scroll` (Querscroll, `overscroll-behavior-x:
  contain`); darin `display: table; width: max-content; min-width: 100%;
  max-width: 150%`. Randschatten + `tabindex`/`role="region"` nur bei
  tatsächlich scrollenden Tabellen. Druck setzt alles zurück.
- **Why:** Zwei getrennte Befunde. (1) `lesson.css` hatte **keine**
  Tabellen-Regel — kein Gitter. (2) Eine zu breite Tabelle zog die
  Seitenbreite hoch (bei 360 px bis 495 px), mobiles Chrome/Brave skalierte
  die *ganze* Lesson herunter und ließ rechts einen leeren Streifen; genau
  das war das gemeldete Layout-Problem. `display:block` auf der Tabelle
  (naheliegender Null-JS-Trick) verhindert zwar den Seiten-Überlauf,
  staucht aber die Spalten auf min-content (Zeilen 3× hoch) — deshalb der
  Wrapper. Der 150-%-Deckel ist der Kompromiss: natürliche Spaltenbreiten
  statt Wortbruch, aber kein Drei-Bildschirm-Querscroll bei Fließtext-Zellen.
- **Konsequenz:** Neues Asset `assets/tables.js` (Loader lädt es wie
  `site.js` auf jeder Seite); `assets/style.css` bleibt unangetastet
  (Selbststudium/Referenz). Verifikation: Sweep über alle 14
  `unterricht/`-Lessons bei 360/393 px (`scrollWidth === innerWidth`),
  CDP-Touch-Swipe (Tabelle scrollt, Seite bleibt), Desktop 900 px,
  Druck-Medien-Emulation. Doku: CONVENTIONS „Tabellen", PITFALLS.

## 2026-11-08: Infokugeln — Tap toggelt, kein Long-Press, 28-px-Kugel auf Touch (#43)

- **Choice:** Auf Touch öffnet **ein Tap** die Begründungsblase und lässt
  sie offen; zweiter Tap oder Tap daneben schließt. Hover bleibt
  Desktop-only (`pointerenter`/`pointerleave` mit `pointerType === "mouse"`),
  Tastatur öffnet über `:focus-visible`. Auf `@media (hover: none)`:
  Kugel 1.75rem, unsichtbare Trefferfläche 2.5rem × 2.25rem.
- **Why:** Der gemeldete „Hover geht nur mit Herumrühren"-Effekt war ein
  doppelter Toggle: Touch feuert `mouseenter` und `focus` vor `click`, der
  Klick-Toggle schloss die eben geöffnete Blase sofort. Long-Press wurde
  verworfen, weil die Begründungen mehrzeilig sind — beim Loslassen wäre
  die Blase weg und Scrollen blockiert. Kein 44-px-Quadrat als
  Trefferfläche, weil die Option-Zeilen nur 12px auseinanderliegen und
  sich die Flächen benachbarter Kugeln sonst überlappen (Fehltreffer).
- **Konsequenz:** `assets/quiz.js` (Pointer-Events + `aussenklickSchliessen`),
  `assets/lesson.css` (Touch-Block), CONVENTIONS/PITFALLS/STATE ergänzt.
  Verifikation per CDP-Touch-Test gegen `--headless=new`-Chrome
  (`Emulation.setEmulatedMedia` + `Input.dispatchTouchEvent`); Desktop nur
  mit `--blink-settings=primaryHoverType=2,…` prüfbar, weil Headless
  sonst dauerhaft `(hover: none)` meldet.

## 2026-11-07: Folien-Ära beendet — SA-00–03 geerntet, `slides.css` entfernt (#42)

- **Choice:** Die letzten vier reveal.js-Präsentationen (`praesentation.html`
  in SA-00–03) sind gelöscht; SA-00 ist als echte 90-min-Lesson gebaut,
  SA-01–03 um den ungeernteten Folienstoff vertieft, alle Quizze auf
  Format 2.1. `assets/slides.css` ist entfernt; `unterricht/` enthält nur
  mehr Lesson-Ordner (`lesson.html` + `aufgabe.md`, optional `daten/`).
- **Why:** Zwei Formate für denselben Stoff sind doppelter Unterhalt
  (#42-Kernmotiv); der Folienstoff war teils reicher als die Lessons
  (SA-03: komplette Deskriptiv-Statistik, SA-02: `select`/`arrange`/Stil/
  Projekte, SA-01: Setup/Ritual/Geom-Galerie). Ernte = Übernahme mit
  kritischer Prüfung, nicht 1:1-Kopie — mehrere Folien-Behauptungen
  erwiesen sich per Rscript als falsch oder veraltet (344→342 Punkte,
  Ausreißer-Demo 10.0475 ≠ 10.04, „group_by ohne summarise ⇒ Panel“,
  altes dplyr-„= statt ==“-Wording, 8 statt 11 Spalten).
- **Konsequenz:** stil-leitfaden §6 neu (Lesson = Präsentation);
  CONVENTIONS-Folien-Abschnitt entfernt; PITFALLS-reveal-Eintrag
  historisiert; Navigator ohne Folien-Links; tote Folien-Links in
  KM7-04/05, SA-04-Footer, km7-verlauf.html und 4ahwit-x/README
  nachgezogen.

## 2026-11-07: Quiz-Format 2.1 — Lösungsmenge je Option, Optionen mischt quiz.js (#42)

- **Choice:** Die Lösungsmenge steht **je Option** als `data-richtig` am
  Input; `data-loesung` am Feldset entfällt. `quiz.js` mischt die Optionen
  beim Laden per Fisher-Yates; „Nochmal versuchen" behält die Reihenfolge
  (Begründungen bleiben am Platz). `value` ist endgültig bedeutungslos.
  0-richtig-Fragen = nirgends `data-richtig`. Radio-Altmodus unverändert.
- **Why:** Die Positionskodierung (`data-loesung` = DOM-Positionen) erzwang
  Handrotation über A/B/C/D und produzierte genau daraus den KM7-03-Fehler
  (Zyklus 0-1-0-2-1, Position D nie richtig). Shuffle macht Rotation
  strukturell garantiert statt prüfpflichtig — die #42-Abnahme
  „Positionen rotiert" ist damit **überholt** (Issue-Kommentar).
- **Konsequenz:** CONVENTIONS „Format 2.1"; PITFALLS-Regel ersetzt
  (Rotation ist kein Prüfschritt mehr); Migration KM6-01, KM7-01, KM7-02,
  KM7-03 (70 Fragen, 76 `data-richtig`); KM7-02-Quiznamen nachgezogen
  (`km7-02-qN`). `verify_quiz.py`-Rotationsprüfung entfällt.

## 2026-10-29: Schema-Erkundung per psql-Wrapper statt per R (#37)

- **Choice:** Der Join-Graph der Schul-Postgres-DB (`clx`) wird mit `psql`
  erkundet, nicht mit `DBI`/`RPostgres`. Dafür liegt
  `Projekte/boku/psqlx` (dünner bash-Wrapper) neben einer `.env` mit den
  `PG*`-Variablen; das R-Erkunden bleibt für die Lesson selbst.
- **Why:** Joins lassen sich in SQL schneller prüfen (`\d+`, FK-Katalog,
  `count(*)`-Gegenprobe) als über R-Objekte; R soll in der Lesson das
  Werkzeug der Schüler:innen sein, nicht das Debug-Werkzeug der Vorbereitung.
- **Konsequenz:** `.env` ist die **einzige** Quelle der Verbindungsdaten
  (`PGHOST/PGPORT/PGDATABASE/PGUSER/PGPASSWORD/PGSSLMODE` plus Alias
  `READONLY_DB_PASSWORD` für den R-Code aus der ersten Erkundung) und steht
  in der Root-`.gitignore`. Das Repo ist public — Host und Account-Name
  werden in der Doku bewusst nicht wiederholt, nur Variablennamen.
- **Wrapper-Semantik:** `--no-password` (nie interaktiv fragen),
  `default_transaction_read_only=on` per `PGOPTIONS` (abschaltbar mit
  `PSQLX_RW=1`), Zielzeile auf stderr, Passwort nie auf stdout. Alle
  Argumente gehen unverändert an `psql` (`-c`, `-f`, `-l`, interaktiv).

## 2026-10-19: WÜ-Format 35 MC + 3 Freitext, kein Notenschlüssel (GRG-PMM-T #5)

- **Choice:** Wissensüberprüfungen ab 20.10. mit **35 MC à 4 P + 3 Freitext à
  15 P = 185 P** (bisher 25 MC + 3 FT = 145 P). In den Solutions-Dateien steht
  **keine Notenlegende/kein Notenschlüssel** — nur die Punkteaufteilung und
  Erwartungshorizonte.
- **Why:** „30–40 MC, die sind immer schnell beantwortet" — der Lehrer
  bevorzugt breite MC-Abdeckung; der Notenschlüssel war in den ersten
  Prüfungsdateien eine Agenten-Zutat (10-%-Staffelung ab 90 %) und wurde auf
  Hinweis wieder entfernt.
- **Konsequenz:** Punkte→Note-Übersetzung erfolgt außerhalb der Prüfungsdateien.

## 2026-10-19: Kohorten-README-Aufgabenliste — neueste oben, keine Lead-in-Zeile (#34)

- **Choice:** Die `## Aufgaben`-Sektion im Kohorten-README läuft **absteigend
  nach ISO-Datum** (neueste Aufgabe ganz oben) und hat **keine Lead-in-Zeile**
  („Kanonische Liste aller Aufgaben …" entfällt).
- **Why:** „Im Kohorten-README ist die neueste Aufgabe immer OBEN" — die
  vorherige homework-Skill-Regel (aufsteigend + Lead-in) setzte sich gegen die
  Lehrpraxis durch; `5ahwit` war schon von Hand so geführt
  („## Aufgaben .. neueste oben").
- **Konsequenz:** Regel ist im `homework`-Skill verankert (opencode-helpers
  #113, Commit `7633210`); bestehende aufsteigende Listen werden einmalig
  komplett gedreht (x/y/5ahwit, Commit `0ee09e9`).

## 2026-10-14: Datenquellen-Sammlung als eigenes `Projekte/`-Verzeichnis (#33)

- **Choice:** Öffentliche Datenquellen für den Statistikunterricht werden in
  einem neuen Top-Level-Ordner `Projekte/datenquellen-statistikunterricht/`
  gesammelt — `README.md` (Zweck, Verzeichnis, Template-Schema) plus **eine
  Quellen-Datei pro Themenfeld** unter `quellen/<thema>.md`. Erster Eintrag:
  `femizid-taeter-nationalitaet.md` (Parlamentsanfragen PA 18374/J + PA 453/J,
  Statistik-Austria-Prävalenzstudie mit .ods-OGD, AÖF-Jahreslisten, BMJ-Studie/
  Koordinierungsstelle/Eurostat/UNODC + Methodik-Kapitel).
- **Reason:** Die Sammlung ist ein langfristiges, wachsendes Vorhaben — weder
  Unterrichtsmaterial einer Einheit (`unterricht/`) noch Referenzmaterial
  eines Themas (`Unterlagen/`) noch AI-Knowledge (`docs/ai/`). Aus jeder
  Quellen-Datei kann später eine Lesson werden (create-lesson-Konvention).
  Methodische Fallstricke (Nennerproblem, kleine n, Simpson-Paradox,
  Operationalisierung) sind explizit als Unterrichtsstoff dokumentiert.
- **Tradeoff:** Vierter Top-Level-Ordner neben `lehrplan/`, `unterricht/`,
  `Unterlagen/` — Abgrenzung: `Projekte/` =Projekt-bezogene, wachsende
  Ablagen mit eigener README; Root-README-Aufbau-Tabelle wurde nachgezogen.

## 2026-10-12: Knowledge-Checks ins private T-Repo (`GRG-PMM-T`), nicht ins Unterrichts-Repo (#31)

- **Choice:** Exam- und Lösungsdateien gehören in das private
  Schwester-Repo `GRG-PMM-T` (Ablage: flach im Klassenordner, z. B.
  `4ahwit-x/knowledge_4ahwit-x_2026-10-13.md` + `_solutions.md`), niemals
  in das öffentliche Unterrichts-Repo. Umgesetzt im `knowledge-exam`-Skill
  (opencode-helpers `e8813e6`): Ziel-Repo-Resolution + Up-to-date-Check +
  Pflichtlektüre der AGENTS.md des T-Repos.
- **Reason:** Die `-T`-Repos sind Georgs private Prüfungs-Repos (Konvention
  über alle Fächer: `GRG-INFI-T`, `GRG-JAVA-T`, `GRG-SWP-T`, …); im
  Unterrichts-Repo wären Lösungen faktisch öffentlich (GitHub Pages).
- **Tradeoff:** Der `knowledge-exam`-Skill verlangt seitdem keine Commits
  der generierten Dateien, aber Georg kann sie im T-Repo direkt committen.

## 2026-10-04: create-lesson kohortenagnostisch — Thema→KM tragend, UE optional (#26)

- **Choice:** Lessons gehören zu einem **Thema, das einen Teil eines KM
  deckt** — nicht zu einer Kohorte oder fest geplanten UE. Kopfzeile ohne
  Klasse/Semester/UE; Bestellformat nur `KM + Thema` (UE/Kohorte optionaler
  Kontext); keine Lessons-Tabellen in Klassen-READMEs, kein Kohorten-
  Lernfortschritt im Skill. Übernahme bleibt manuell: Lehrperson kopiert
  zur Tagesdynamik in den Kohortenordner und setzt das Datum selbst in den
  Ordnernamen. Umgesetzt im Skill (opencode-helpers #100), erste Lesson
  danach gebaut: `unterricht/KM5-03-ziehen-ohne-zuruecklegen/`.
- **Reason:** Die Direktzuordnung Lesson↔UE ist angesichts der
  Unterrichtsdynamik „völlig lächerlich" (Georg); der Skill mischte sich
  in Kohorten-Lernfortschritt, der allein die Lehrperson betrifft.
- **Konvention:** KM5-03 ist bewusst kohortenfrei gebaut — Übernahme in
  4AHWIT/5AHWIT/was auch immer entscheidet die Tagesdynamik.

## 2026-10-04: Selbststudium-Nummerierung auf zweistellig umgestellt

- **Choice:** Der Selbststudium-Bestand (`selbststudium/prepared-lessons/`, `learning-records/`) wird von vierstellig auf **zweistellig** (`01`–`99`) umgestellt. Umbenannt: 4 Lektionen (`01`–`04`) und 8 Learning Records (`01`–`08`); alle Querverweise (`jg3`/`km7-verlauf.html`, Lektions-Nav, `index.html`, `MISSION.md`, `NOTES.md`, JG3-Semesterpläne, Glossar, `docs/ai`) mitgezogen. Damit ist die Grandfather-Klausel für vierstelliges Selbststudium (Eintrag 2026-09-23) aufgehoben.
- **Reason:** Georg wünscht „höchstens zweistellige Zahlen" für die Selbststudium-Nummerierung; die vierstellige Form war reiner Kollisionsschutz und für einen Pfad < 100 nicht nötig.
- **Tradeoff:** Die Querverweise mussten einmalig nachgezogen werden (bewusste Ausnahme von „never rename a running sequence"). Kohorten-`teach/`-Workspaces (z. B. `5ahwit/teach/`) behalten ihre eigene Nummerierung unverändert.

## 2026-09-29: lehrplan pro Fach-Zweig (`pmm-hwit/`), KM-Steckbriefe auf Fach-Ebene, unterricht entschlackt (#21)

- **Choice (Fach-Ebene):** Das `lehrplan/`-Root trägt das Formunabhängige: `METADATA.md`, `RIS/`, `kompetenzmodule/` (km3–km9b) und die KM-keyed Ressourcen `ressourcen-matrix.md`/`r4ds-abdeckung.md`. Damit ist die flache Ablage aus #19 aufgehoben.
- **Choice (Zweig-Ebene):** `lehrplan/pmm-hwit/` bündelt den Extrakt (`LEHRPLAN.md`), den Rechtsstand (`RIS.md`), die Klassen-Extrakte (`4HWIT/`, `5HWIT/`) und die Semesterpläne (`jg{3,4,5}-semesterplan-{ws,ss}.md`).
- **Choice (unterricht):** Die Unterrichtsebene führt **keine** Zweig-Fach-Ebene mehr — nur flache Einheiten `KM<#>-<NN>-<slug>/` bzw. `SA-<NN>-<slug>/`; `unterricht/HWIT-PMM/` entfällt.
- **Choice (JG3):** Die JG3-Map aus `selbststudium/reference/jg3-verlauf.html` wurde als `jg3-semesterplan-ws.md` (KM5, Selbststudium 0003–0008) + `jg3-semesterplan-ss.md` (KM6, 0009–0015) rückgepflegt; **Provenienz-Kopf** (JG3 wird nicht von Georg unterrichtet) und **kein Fortschritts-Status** (der bleibt im Selbststudium).
- **Reason:** Kompetenzmodule und KM-keyed Ressourcen sind fach-, nicht formabhängig (zugrunde liegende Skill-Konvention: opencode-helpers #92); GRG-WMC hält sie bereits form-übergreifend am Root. Die Unterrichtsebene braucht die Zweig-Fach-Ebene nicht, weil die KM-Präfixe Herkunft und Reihenfolge bereits lesbar machen. Semesterpläne sind Planung → Lehrplan-Ebene.
- **Considered:** `unterricht/HWIT-PMM/` → `unterricht/PMM-HWIT/` nur umbenennen (verworfen — die Ebene wird ganz abgeschafft). Flache lehrplan-Ablage behalten (verworfen — #92). Ressourcen-Matrix nach `pmm-hwit/` (verworfen — KM-keyed = Fach-Ebene).
- **Tradeoff:** Die layout-relevanten Teile von #19 (lehrplan-Flachlegung) und #20 (Semesterpläne in `unterricht/HWIT-PMM/`) sind überholt; historische Einträge bleiben unangetastet, die überholten Layout-Punkte sind nach `HISTORY.md` übernommen.

## 2026-09-28: Kanonische `unterricht/`-Struktur + KM-/SA-Präfix + Lektion 90 min (#20)

- **Choice (Ablage):** Vorbereitete Einheiten liegen **flach** direkt unter
  `unterricht/` als `<PREFIX>-<NN>-<slug>/` (`praesentation.html` +
  `hausaufgabe.md` + `lesson.html`). *(SUPERSEDED 2026-09-29 durch #21: die frühere Klausel „Semesterpläne bleiben im Zweig-Fach-Unterordner `unterricht/HWIT-PMM/`" gilt nicht mehr — Pläne liegen jetzt in `lehrplan/pmm-hwit/`.)* Die Kohorten-`prepared-lessons/`
  (4ahwit-x/y, 5ahwit/teach) wurden aufgelöst — die Lesson-HTMLs wurden vorher
  in die Einheiten überführt (und dabei überarbeitet); in den Kohorten bleiben
  nur datierte Ordner `YYYY-MM-DD__thema/`.
- **Choice (Präfix):** Der Ordnername trägt das **zugehörige Kompetenzmodul**:
  `KM<#>-<NN>-<slug>`; schulautonome Einheiten ohne KM-Lehrstoff tragen
  `SA-<NN>-<slug>`. `<NN>` läuft **pro KM/Gruppe** (nicht pro Schuljahr).
  Bestand: `SA-00-was-kann-r`, `SA-01-datenvisualisierung-ggplot`,
  `SA-02-daten-transformieren-dplyr`, `SA-03-daten-einlesen-deskriptiv`; neu
  `KM5-01-binomialkoeffizient-pascalsches-dreieck` (Wiederholung aus KM5, UE 4).
- **Choice (Lesson-Standard):** Eine Lesson ist **immer 90 Minuten**
  (Doppelstunde), auch Wiederholungen; die Quizfragenzahl ist **nicht** mehr
  auf 1–5 gedeckelt (der Skill entscheidet autonom, wie viele Fragen der Stoff
  braucht).
- **Reason:** R-Toolchain (UE 1–3) ist laut `km7.md:24/79` **schulautonom**,
  nicht KM7-Lehrstoff — daher `SA-` statt `KM7-`. Ein einheitlicher flacher
  Ablageort unter `unterricht/` macht Kanonik, Reihenfolge und Herkunft auf
  einen Blick lesbar. Die lehrplan-Skill-Annahme „Stunden-Ordner unter
  `<ZWEIG>-<FACH>/`" (Skill Z. 204–206, 327–328) wird damit repo-weit ersetzt
  (dokumentierte Abweichung; PMM führt genau einen Zweig → keine KM-Kollision).
- **Tradeoff:** Die flache KM-Präfix-Ablage kollidiert in Mehr-Zweig-Repos,
  wenn mehrere Zweige dieselbe KM-Nummer führen; für GRG-PMM unkritisch. Die
  Lessons saßen zuvor ausschließlich in den Kohorten und wurden vor dem Löschen
  gesichert.

## 2026-09-27: `prepared-lessons/`, ein zentrales `assets/`, lehrplan-Flachlegung, GitHub Pages (#19)

- **Choice (Ablage):** Vorbereitete (undatierte) Lektionen liegen in
  `<klasse>/prepared-lessons/NN-slug.html` (Selbststudium vierstellig);
  terminierte/abgehaltene im Datums-Ordner
  `<klasse>/YYYY-MM-DD__thema/lesson.html`. Der frühere Ordner `lessons/`
  wurde repo-weit umbenannt. Das löst die #17-Regel „kein separater
  lessons/-Ordner" ab: `prepared-lessons/` ist der bewusste Ort für den
  vorbereiteten Bestand.
- **Choice (Assets):** **Genau ein** Top-Level-Ordner `assets/` (CSS, JS,
  `betriebsdaten.csv`). Jede Seite bindet eine generische Inline-Bootstrap
  ein, die `assets/loader.js` über die Ahnen-Verzeichnisse findet; der Loader
  leitet den Root aus seiner eigenen URL ab → **kein Repo-Name im Code**,
  funktioniert in jedem Repo. `assets/site.js` hält die Pages-Basis für den
  Badge „Auf GitHub Pages ansehen", der auf jeder Seite erscheint.
  Nicht-Asset-Links bleiben relativ (kein `<base>`).
- **Choice (Nutzung):** HTML-Seiten laufen über den **Live-Server**
  (`serve.sh`) bzw. GitHub Pages; `file://` ist bewusst aufgegeben, weil
  Firefox' `security.fileuri.strict_origin_policy` Subressourcen aus
  Eltern-/Geschwisterverzeichnissen blockiert (siehe PITFALLS).
- **Choice (lehrplan-Layout):** *(SUPERSEDED 2026-09-29 durch #21 — flache Ablage aufgehoben, Zweig-Ebene `pmm-hwit/` wieder eingeführt.)* Der Zweig-Ordner `lehrplan/pmm-hwit/` wurde
  entfernt; Inhalte liegen flach unter `lehrplan/`. **Dokumentierte
  Abweichung** vom `lehrplan`-Skill (der `<fach>-<zweig>/` verlangt), da das
  Repo genau einen Zweig (HWIT) und ein Fach (PMM) führt; die Zweig-Ebene
  wäre reine Duplikation. Die Klassen-Extrakte behalten GROSSBUCHSTABEN
  (`lehrplan/4HWIT/`, `lehrplan/5HWIT/`).
- **Reason:** Ein zentraler Asset-Ort + generischer Loader macht Lesson-
  Ordner beliebig innerhalb des Repos verschiebbar, ohne dass CSS/JS brechen;
  die flache Lehrplan-Ablage entfernt eine sinnlose Ebene; Live-Server +
  Pages sind online wie offline konsistent benutzbar.
- **Tradeoff:** Datei-Ansehen erfordert einen Server (kein Doppelklick auf
  `file://`); Firefox-offline ist damit nicht mehr (und war es zuvor schon
  nicht) direkt unterstützt. Probe erzeugt beim Laden kurz einige 404s.

## 2026-09-25: create-lesson-Ablage im Datums-Ordner + Aufgaben-Pflicht (#17)

- **Choice**: create-lesson legt jede Lektion **immer direkt im
  Datums-Thema-Ordner** `<klasse>/YYYY-MM-DD__thema/` ab (`lesson.html` +
  Tages-README); kein separater `lessons/`-Ordner mehr. Der Tages-README
  enthält **immer** eine Aufgaben-Referenz (Pflicht). Der Skill erlaubt
  1–5 Quizfragen (stoffabhängig) statt starr 3–5. Erste Anwendung:
  `4ahwit-y/2026-09-25__r-kennzahlen-und-verteilungen/` (Lektion 04,
  KM5-Recap in R, Setup-Nachholung). y bekam den Hell/Dunkel-Toggle
  (`assets/theme.js`).
- **Reason**: Der `lessons/`-Ordner war für Klassen-Lektionen deplatziert
  (Skill-Tages-README sprach schon von `lesson.html` im Datums-Ordner);
  Datum+Thema machen Fundort und Reihenfolge eindeutig. Die Auswertung des
  Einstiegstests (KM5-Blöcke 1–2 gut verankert) verlangte eine
  Wiederholungs-Lektion, die den Taschenrechner-Stoff (Kennzahlen,
  Verteilungen) mit R umsetzt.
- **Tradeoff**: Die „x = Master, y = Kopie“-Regel wird für Lektion 04
  bewusst durchbrochen (y-spezifische Aufhol-/Recap-Lektion, x ist mit
  Setup bereits weiter). Legacy `lessons/01–03` bleiben unangetastet und
  bekommen den Toggle **nicht** nachgerüstet (Klassenkonsistenz-Ausnahme,
  vom Nutzer bestätigt).

## 2026-09-23: Lesson-System — globaler create-lesson-Skill + zweistellige Nummern (#15)

- **Choice**: Klassen-Lektionen baut der neue globale Skill `create-lesson`
  (`~/.config/opencode/skills/`, konventionsbasiert nach Vorbild lehrplan):
  Bestellung `Thema + Ziel-UE [+ Quelle-KM]`, themenfokussierter Kicker
  (`Lektion NN · Thema` + Meta-Zeile `UE n · Klasse Semester [·
  Wiederholung aus KMx]`), zweistellige Dateien `NN-slug.html` pro
  Schuljahr pro Klasse. `teach`-Skill (global + projektlokal) schreibt
  Zweistelligkeit für Klassen-Material vor; Selbststudium-Bestand bleibt
  vierstellig (Grandfather-Klausel, Querverweise intakt). *(Superseded
  2026-10-04: Selbststudium jetzt ebenfalls zweistellig.)* GRG-PMM-Instanz:
  9 Lessons umbenannt (01–03), Lessons-Tabellen in allen Klassen-READMEs
  (Bestellzettel: Nr./Ziel-UE/Quelle/Typ/Quiz/Status), UE-4+-Anker in
  RESOURCES, AGENTS.md §10.
- **Reason**: On-demand-Bestellungen („morgen brauche ich X") brauchen ein
  System statt Recherche: Quelle↔Ort-Trennung macht Wiederholungen aus
  früheren Jahrgängen bestellbar; Tabellen tragen Nummern- und
  Quiz-Rotations-Stand am Einsatzort. Generischer teach-Skill bleibt
  unverschmutzt (Abgrenzung als Referenz statt Kopie).
- **Tradeoff**: Projektlokale Teach-/Productivity-Skills waren per Symlink
  in den mattpocock/skills-Klon verdrahtet (Host-Konfigurationsfehler).
  Bereinigt unter #16: Skills nach `opencode-helpers/skills/` übernommen,
  Klon per Reset gesäubert, `.opencode/`-Verzeichnis aus dem Repo entfernt —
  Skills kommen seither ausschließlich per Symlink aus opencode-helpers.

## 2026-09-22: 5. Klasse im Team-Teaching — Strang-Trennung mit statistikfernem Kollegen (#2)

- **Choice**: KM9 (V. Jahrgang, 4(2) Wochenstunden) wird per Strang-Trennung
  geteilt: Georg = kompletter Statistik-Strang mit R (WS: DoE/RSM UE 2–6,
  8–10; SS: Zuverlässigkeit UE 1–5), Kollege = Management-Strang (WS: FM
  UE 12; SS: Energiemanagement UE 6–9) plus Praxisrahmen/Berichte in den
  geteilten UE (WS: 1, 7, 11, 13; SS: 10, 11, 14, 15). Festgehalten in
  `unterricht/HWIT-PMM/jg5-semesterplan-{ws,ss}.md` (Wer-Spalte +
  Arbeitsteilung-Abschnitt). R-Code erklärt und beurteilt ausschließlich
  Georg; Matura-Fragenpool je 50 % pro Strang.
- **Reason**: Kollege hat mit Statistik wenig am Hut; DoE/RSM und
  Zuverlässigkeit sind nicht statistikfrei lehrbar. Reine Inhalts-Teilung
  geht im WS nicht 50/50 auf (11 UE Statistik vs. 1 UE FM) — Ausgleich
  über SS (Kollege: 4 UE Energie + Projekt) und organisatorische Anteile
  (HÜ-Korrektur FM, R1-Organisation). Einzige R-Stelle im Kollegen-Block:
  UE 7 (KM9b, SS) EnPI-Regression — Georg als Gast.
- **Tradeoff**: WS-Bilanz ca. 10:2–3 zugunsten Georg; FM/Energie-Stoff des
  Kollegen ist voller Eigenbedarf ohne Buch-Anker (Matrix) → Vorlaufzeit
  ab WS nötig.

## 2026-09-10: Semesterpläne decken die Einheiten-Rolle ab (#11)

- **Choice**: GRG-PMM führt keine separaten `jgN-einheiten.md`-Dateien. Die vier Semesterpläne (`unterricht/HWIT-PMM/jg4-/jg5-semesterplan-{ws,ss}.md`) übernehmen die Rolle der Lehrstoffverteilung („Einheiten"): UE-Tabellen nach thematischen Blöcken mit KM/Lernziel-Bezug, Lektüre-Ankern und reservierten DS.
- **Reason**: Der lehrplan-Skill sieht `jgN-einheiten.md` (Ist-Doku) und `jgN-semesterplan-{ws,ss}.md` (Plan) als getrennte Dateien vor. Für PMM ist die Trennung ohne Mehrwert: Die Ist-Doku-Pflege ist seit SJ 2025/26 in den Semesterplänen aufgegangen — eine separate Einheiten-Datei pro Jahrgang wäre eine drift-gefährdete Duplikat-Kopie derselben UE-Tabellen.
- **Consequence**: Der Konformitäts-Check meldet fehlende `jgN-einheiten.md` nicht als Befund (dokumentierte Nutzer-Entscheidung, in `lehrplan/METADATA.md` vermerkt). Der zukünftige Unterricht-Skill fasst die Semesterpläne als Einheiten-Quelle auf.

## 2026-09-07: Phase 3 umgesetzt — Stil-Leitfaden + UE 1–3 Retrofit (#6)
- **Choice**: `docs/stil-leitfaden.md` verbindlich (R4DS-Stimme auf Deutsch:
  Einstiegsfrage → Ziel-Artefakt → inkrementeller Aufbau → „Jetzt du!" →
  typische Fehler → Zusammenfassung/Ausblick + Lektüre-Box). UE 1–3
  umgebaut: `01-datenvisualisierung-ggplot` (neu), `02-daten-transformieren-dplyr`
  (aus Alt-UE 2), `03-daten-einlesen-deskriptiv` (Alt-UE 2-Rest). Alt-UE 1
  (Vektoren/Factor) ist absorbiert: Inspektion-Ritual in UE 1, Coercion/
  Factor-Falle in UE 3-HA (Vorhersage-Aufgaben).
- **Reason**: R4DS-Buchreihenfolge (ggplot zuerst, „Whole Game") war
  beschlossene Sache (2026-07-23), aber Bestands-UE folgten noch der alten
  Syntax-vor-Visualisierung-Reihenfolge. Leitfaden zuerst, dann Umschreiben
  — so ist die Didaktik-Messlatte konsistent dokumentiert, bevor Material
  entsteht.
- **Tradeoff**: Vektor-Detailwissen (Coercion, `list[[ ]]`, factor-Codes)
  rutscht tiefer — vertreten durch UE 3-HA + KM8-Anwendung (factor in
  Regelkarten-Daten). Lern-Lektionen 0001/0002 im Selbststudium bleiben auf
  den alten UE-Bezug (historisch).

## 2026-06-02: ISO 8601 Prefix for Legal Documents
- **Choice**: Legal PDFs are named `YYYY-MM-DD_BGBl-II-NNN_Anlage-…pdf`
- **Reason**: Enables chronological sorting and immediate identification of publication date; matches the `YYYY-MM-DD_thema/` convention used in class lesson folders.

## 2026-06-02: Separate Legal Framework Folder
- **Choice**: Legal documents live in `lehrplan/`, instructional materials in `Unterlagen/`
- **Reason**: Clear separation between binding legal texts and teacher-created content; follows GRG-WMC/GRG-INFI pattern of `docs/` for central documents.

## 2026-06-02: Download Anlage 1 (Allgemeiner Teil)
- **Choice**: The general part (Anlage 1) was downloaded from RIS alongside Anlage 1.28
- **Reason**: Anlage 1.28 references Anlage 1 repeatedly (general subjects, didactics, school autonomy rules). Both are required for a complete legal basis.

## 2026-06-02: Duplicate PDFs Consolidated
- **Choice**: The byte-identical RIS PDF was removed; only the school-named PDF (`2015-09-17_Lehrplan_TechnischesManagement.pdf`) is kept
- **Reason**: Both PDFs had identical content (383.232 bytes, CreationDate 17.09.2015). Keeping one avoids confusion and unnecessary duplication. The date prefix preserves chronological context.

## 2026-06-02: Date Prefix Consistent for All Legal PDFs
- **Choice**: School PDF uses `2015-09-17_` prefix to match the Anlage 1 PDF naming convention
- **Reason**: Enables chronological sorting and consistent naming across `lehrplan/`.

## 2026-06-02: School Website Stundentafel as Reference
- **Choice**: The Stundentafel published on spengergasse.at is documented in METADATA.md alongside the RIS version
- **Reason**: The school has exercised school-autonomous adaptations (shifted hours from Anlagen-/Prüftechnik to Umwelttechnologie). Both versions must be understood when planning lessons.

## 2026-06-02: Time Model for PMM Planning
- **Choice**: Lesson plans target 15 double-periods (Doppelstunden) per semester
- **Reason**: 18-20 theoretical double-periods minus admin/exam overhead yields ~15 net. All semester plans must accommodate this cadence.

## 2026-06-02: Language Policy
- **Choice**: German for teaching materials and commit messages; English for AGENTS.md and technical docs
- **Reason**: Matches the established conventions in GRG-WMC and GRG-INFI repositories.

## 2026-07: Semester Plans Corrected to 15 Double-Periods

- **Choice**: All four semester plans rewritten from 30→15 Doppelstunden each.
- **Reason**: The 2026-06-02 time-model decision correctly stated 15 DS/semester, but three of four plans erroneously listed 30 DS (4 h/Woche). KM9b was already correct. Corrected to match reality: 1 Doppelstunde/week per class.

## 2026-07: Self-Study Curriculum Compressed to 15 Teaching Units

- **Choice**: KM7 selbststudium lessons consolidated from 30→15 Unterrichtseinheiten (UE), each binding ~2 old topics; depth kept.
- **Reason**: Consistency between self-study learning and actual 15-Doppelstunden teaching budget. Each UE maps 1:1 to one Doppelstunde.

## 2026-07: Three Artifacts Per Teaching Unit

- **Choice**: Each UE produces (1) a Lern-Lektion for Georg (teach skill, Meisterschaft+Didaktik), (2) a Schueler-Praesentation (reveal.js via CDN), and (3) a Hausaufgabe (markdown).
- **Reason**: Georg learns and prepares-to-teach simultaneously. Students clone the repo and get slides+homework in-browser, always online (CDN for reveal.js).

## 2026-07: Prep-Numbered Folder Convention (NN-slug)

- **Choice**: Before teaching dates are fixed, class materials live in `NN-slug/` folders (e.g., `01-r-grundlagen-datenstrukturen/`). Renamed to `YYYY-MM-DD_slug/` when the actual teaching date is known.
- **Reason**: Curriculum preparation happens before semester scheduling. NN-slug preserves ordering and enables date assignment later without folder restructuring. Documented in AGENTS.md and 4AHWIT/README.md.

## 2026-07-13: Statistics Starts in JG3 (KM5), Not JG4

- **Finding**: The PMM curriculum has three distinct phases. JG1+JG2 (KM3+KM4) are purely process/quality management — no statistics, no R. **Statistics begins in JG3 (KM5+KM6)** with "Statistische Methoden" (probability distributions, parameters/estimators, confidence intervals, lifetime distributions). JG4+JG5 continue with tests, sampling, SPC, DoE, reliability.
- **Implication**: When Georg takes over 4AHWIT (JG4, KM7), the students should already have KM5+KM6 statistics from JG3. An entry test at the start of the school year is needed to assess what the previous teacher covered. If JG3 coverage is weak, KM7 must compensate.
- **Action**: PMM curriculum extracted to `lehrplan/pmm-lehrplan-text.md` for reference.

## 2026-07-13: PMM Curriculum Text Extracted to Markdown

- **Choice**: The PMM-relevant section (Abschnitt 5) of the legal curriculum PDF was extracted to `lehrplan/pmm-lehrplan-text.md`.
- **Reason**: The PDF is not machine-searchable in this workflow. A Markdown extract enables quick reference and grep across all 5 Jahrgänge without running pdftotext each time. Only the PMM section was extracted (not the full 33-page document) to keep it focused.

## 2026-07-18: R4DS as Main Material for the R Toolchain (#6)

- **Choice**: "R for Data Science" (2e) becomes the primary teaching material where the curriculum allows — concretely KM7 UE 1–3 (R toolchain) and KM6 "Prüfergebnisse darstellen" (Kap. 11, 28–29). Coverage analysis: `lehrplan/r4ds-abdeckung.md`.
- **Reason**: Georg values the book's tone and didactics; analysis shows R4DS covers ~100 % of the toolchain strand but 0 % of the industrial-statistics core. Gap is closed by Navarro LSR (CC BY-SA, KM5/KM7 tests), ModernDive (CC BY-NC-SA, KM6 inference), NIST e-Handbook (US-gov, KM8/KM9: SPC, capability, MSA, DoE, reliability, acceptance sampling), package vignettes, and own materials for ISO/OENORM specifics.
- **Tradeoff**: R4DS is CC BY-NC-ND 3.0 — own materials must be original German text adopting the didactic pattern only ("link, don't copy"); no translated passages.

## 2026-07-18: UE 1–3 Aligned to Book Order, English Reading Assigned (#6)

- **Choice**: UE 1–3 will be restructured along R4DS "whole game" order (visualization with ggplot2 before formal syntax/data structures). Students read the English original chapters (no German chapter bridges).
- **Reason**: Maximizes coherence with the assigned book; English reading serves the curriculum's Business-English target (B1+ end of JG4, B2 end of JG5).
- **Consequence**: Existing UE 1–2 (slides + homework) get a full retrofit in Phase 3 of issue #6; semester plan rows UE 1–3 will be updated; NN-slug folders may be renamed (no dates fixed yet).

## 2026-07-18: Optional Long-Term German Community Translation (Phase 6, #6)

- **Choice**: Pursue an LLM-assisted German translation of R4DS 2e with Georg as human reviewer, via the official community-translation channel: revive hadley/r4ds#1414 (German request, unanswered since 2023-04), wait for Hadley/O'Reilly permission (precedent: #955 Portuguese, ES/PT/VI listings), then translate chapter-wise in a public fork with automated QA (anchor/code diffs, quarto render) and per-chapter review PRs.
- **Reason**: Solves the ND constraint legitimately instead of circumventing it; machine support makes a solo-plus-reviewer effort feasible (~1 chapter per 1–2 weeks).
- **Tradeoff**: Permission latency/denial risk (Hadley never answered #1414); pre-permission work limited to one private sample chapter (private creation of an adaptation is not distribution). Not needed for Sept 2026 — students read English regardless.

## 2026-07-23: Phase 6 (DE-Community-Übersetzung) Abgebrochen (#6)

- **Auslöser:** Hadley antwortete auf [#1414](https://github.com/hadley/r4ds/issues/1414#issuecomment-5045752767): O'Reilly hat bereits einen Übersetzungsvertrag mit einem deutschen Verlag abgeschlossen → keine Community-Freigabe möglich.
- **Konsequenz:** Phase 6 von Issue #6 ist endgültig gestrichen. Thread am 23.07. freundlich geschlossen (Dank + Hinweis auf englisches Original).
- **Unverändert:** R4DS 2e bleibt Hauptmaterial (online englisch). Eigene deutsche Unterrichtsmaterialien (Originaltext, "link, don't copy") sind weiterhin erlaubt.
- **Zu beobachten:** Offizielle kommerzielle DE-Ausgabe von O'Reillys deutschem Verlag — falls sie erscheint, optionale Print-Ergänzung.

## 2026-08-21: Einstiegstest-Formate 4HWIT und 5HWIT überarbeitet (#3)

- **Choice:** 4HWIT bleibt bei 50 Fragen / 200 Punkten; 5HWIT wird auf 60 Fragen / 240 Punkte erweitert. Beide Tests haben jetzt 6 Blöcke (5HWIT) bzw. 5 Blöcke (4HWIT) und eine Mischung aus 0/1/2/3/4-korrekt-Fragen.
- **Reason:** Die Überprüfung gegen den Lehrplan (BGBl. II Nr. 262/2015, Anlage 1.28, Abschnitt 5) ergab: (a) 5HWIT-Test fehlte der komplette Bereich *Umweltmanagement* (KM7+KM8 laut Lehrplan verpflichtend), obwohl in den Hinweisen angekündigt — behoben durch Block 6 (F51–F60). (b) Beide Tests verletzten die CONVENTIONS-Regeln zum Answer-Shuffling (keine 0/1/2-korrekt-Fragen, Distraktor-Cluster, A-Cluster bei 4HWIT Q15–Q23).
- **Inhalt 4HWIT:** 50 Fragen, 5 Blöcke (Verteilungen, Parameter/Schätzwerte, Vertrauensbereiche, Prüfergebnisse, Lebensdauer). Ziel-Mix korrekte Anzahl: 4/4/8/20/14 (0/1/2/3/4). Distraktor bei 3-korrekt: 5/5/5/5.
- **Inhalt 5HWIT:** 60 Fragen, 6 Blöcke (R-Toolchain, Tests, Annahmeprüfung, SPC, Prozessfähigkeit, Umweltmanagement). Ziel-Mix: 5/5/10/24/16 (0/1/2/3/4). Distraktor bei 3-korrekt: 6/6/6/6.
- **Korrektur F44 (5HWIT):** Option C „Cpm ≤ Cpk" war inhaltlich falsch → korrigiert auf „Cpm ≤ Cp" (Gleichheit nur bei μ = T, da dann Cpm = Cpk = Cp).
- **Verify-Skript:** `verify_quiz.py` (in `/tmp/opencode/verify-quiz/`) prüft Konsistenz, Verteilung korrekte Anzahl, Distraktor-Position, Cluster-Länge. Vor jedem Commit laufen lassen (CONVENTIONS Z. 47–49).
- **Ablage:** `4ahwit/knowledge_4ahwit_2026-09-07.md` + `_solutions.md` und `5hwit/knowledge_5hwit_2026-09-08.md` + `_solutions.md` im GRG-PMM-T Repo.

## 2026-09-15: Kohorten-Ablagen 4ahwit-x/ und 4ahwit-y/ am Repo-Root (#13)

- **Choice**: Die 4AHWIT-Klasse wird wegen Klassengröße in zwei Kohorten
  geteilt; Ablagen sind `4ahwit-x/` und `4ahwit-y/` am Repo-Root
  (kleingeschrieben, konform mit der Root-Klassenordner-Konvention wie
  `5ahwit/`).
- **Reason**: Die 2(1)-Wochenstunden von KM7 laufen kohortenweise different;
  kohorten-spezifisches Unterrichtsmaterial braucht eigenen Ablageort.
- **Tradeoff**: Zwei Ordner statt einem = kleine Duplicierungsgefahr;
  README verweist deshalb auf das gemeinsame Material unter
  `unterricht/HWIT-PMM/` (nur Kohorten-spezifisches landet in den Dirs).
- **Umsetzung**: READMEs nach 5ahwit-Muster; METADATA.md Root-Klassenordner-
  Absatz erweitert; Kohorte x ist zugleich Teach-Workspace
  (MISSION/RESOURCES/NOTES/assets/lessons) für Lektionen im R4DS-Stil.

## 2026-09-22: Werkzeug-Überblicksfolie als Master + anonyme HÜ-Kontrolle (#13)

- **Choice**: Die Übersichtsfolie „Was kann R?" liegt als Master unter
  `unterricht/HWIT-PMM/00-was-kann-r/praesentation.html` (reveal.js via
  CDN + `assets/slides.css`, alle R-Code-Blöcke per Rscript verifiziert);
  Kohorten-READMEs verweisen nur darauf. Die HÜ-Kontrolle
  (`4ahwit-x/2026-09-22_hue-kontrolle.md`) ist eine anonyme Strichliste —
  keine Namen im Repo.
- **Reason**: Die Folie ist kohortenübergreifend wiederverwendbar (y hatte
  den Installationstag ohne Überblick); Master/Kopien-Modell und
  „link, don't copy" gelten auch hier. Namen in Kontrolllisten sind
  Datenschutz-Risiko ohne Nutzen — die Zählung reicht für die
  Nachhol-Planung (Partner-Prinzip).

## 2026-09-16: 5AHWIT R-On-Ramp vor DoE + Teach-Workspace im SWP-Muster (#14)

- **Choice**: Die 5AHWIT startet mit drei R-Basics-Lektionen (0001 ggplot,
  0002 dplyr, 0003 einlesen & deskriptiv), bevor UE 1 (DOE-Einführung,
  KM9a) beginnt. Teach-Workspace liegt unter `5ahwit/teach/` nach dem
  SWP-Muster (`GRG-SWP/3ahwii/teach/`): MISSION/NOTES/RESOURCES,
  `assets/`, `lessons/`, `reference/` (Glossar + Cheatsheet),
  `learning-records/` plus Klassenhub-README mit UE-Tabelle.
- **Reason**: Vorwissen unbestätigt (Einstiegstest 5HWIT offen,
  GRG-PMM-T #3); Setup-Log 2026-09-09 zeigt Frisch-Start (git, VS Code,
  Repo-Klon — kein R). Der jg5-semesterplan-ws setzt KM7/KM8-R-Vorwissen
  voraus. Das SWP-Muster wählte Georg explizit als Vorbild
  (reference/ + learning-records/ + Hub-UE-Tabelle gefallen ihm dort).
- **Master/Kopien-Modell**: `unterricht/HWIT-PMM/` hält die Master-
  Dateien (HA, Folien, Assets); Kohortenordner pflegen Kopien +
  Adaptionen (`5ahwit/hausaufgaben/`, `5ahwit/teach/lessons/`), Master
  bleibt unangetastet. Kohorte x funktioniert so weiter.
- **Daten-Strategie**: L0001/0002 behalten penguins (Konsistenz mit den
  Master-HAs, Code dort bereits verifiziert); L0003 nutzt erstmals
  Betriebsdaten — `unterricht/HWIT-PMM/assets/betriebsdaten.csv`
  (synthetisch, `set.seed(20260916)`, 120 Teile, 10 Chargen × 3
  Maschinen, Soll 10,00 mm ± 0,15, M3 als aus-mitte-laufende Maschine
  mit 6/116 Ausschuss). Das löst den Betriebsdaten-Gap aus #13 auch
  für Kohorte x.
- **Tradeoff**: On-Ramp verzögert den DoE-Start um ~1–2 DS; Quiz-Richtige
  rotieren C/B/A.

## 2026-10-06: Folien-Satzspiegel schmal & zentriert wie die Lektionen (#30)

- **Choice**: `assets/slides.css` begrenzt den reveal.js-Satzspiegel auf
  `max-width: 1000px` (CSS-Variable `--pmm-slide-measure`), zentriert ihn
  (`margin-left/right: auto` + `left/right: 0`) und hebt die Grundschrift
  von 30px auf 32px; Print-Reset `max-width: none`. Der Canvas bleibt pro
  Datei `1280×800` (`Reveal.initialize`).
- **Reason**: Die Folien liefen fast randlos über den Beamer (Text/Code/
  Tabellen bis ~1180px) und wirkten breiter als die `lesson.html`-Seiten
  (`max-width: 42rem`). Georg wünschte ausdrücklich „so wie die lessons".
- **Tradeoff**: Größere Schrift + schmalere Spalte erhöhen die Folienhöhe;
  reveal schrumpft überlaufenden Inhalt nicht (siehe PITFALLS). Werte
  empirisch auf 32px/1000px getunt (max. Folienhöhe 778px < 800px).
- **Reichweite**: Eine Änderung an der gemeinsamen `slides.css` wirkt auf
  alle 11 Präsentationen (`unterricht/KM5-02…KM7-03`, `SA-00…SA-03`) plus
  die Kohorten-Kopie.

## 2026-10-13: KM7-05 nur für Rscript statt Werkzeug-Dublette (#32)

- **Choice**: Die Rscript-Thematik wurde als **neue Prepared Lesson**
  `unterricht/KM7-05-rscript-und-kommandozeile/` gebaut — mit bewusst
  **keinem** Recap der vier RStudio-Fenster. Console/Editor/Run-Button
  bleiben vollständig in KM7-04; KM7-05 beginnt mit „Console ist nicht
  Terminal" und behandelt nur das Ausführen ohne RStudio.
- **Reason**: Bestands-Check vor dem Bau zeigte, dass die ursprüngliche
  Verwirrung (Console / geöffnete Dateien / Run-Button) von KM7-04
  bereits komplett abgedeckt wird (Schritt 3 + 5, Fehler 1) — eine
  volle Werkzeug-Lesson wäre eine Dublette gewesen. Neu war nur
  `Rscript`/Terminal/`commandArgs()`/Exit-Code/Shebang (0 Treffer in
  KM7-04).
- **Tradeoff**: KM7-05 setzt das KM7-04-Wissen voraus (Rückverweis statt
  Wiederholung); einzeln gelesen fehlt der Fenster-Kontext. Dafür
  bleiben beide Lessons in ihrem 90-min-Umfang schlank.
- **Reichweite**: Neu gelernte/verifizierte Ecken flossen als
  Lehrstoffe ein: Exit-Code 0 bei `maschine.R M4` (`n = 0, NaN`) als
  Callout „Exit-Code ≠ korrektes Ergebnis"; `Fatal error: cannot open
  file` → Exit-Code 2 (falscher Skriptpfad). Glossar: 6 Begriffe
  (Rscript, Terminal, REPL, Exit-Code, Batch-Ausführung, Shebang).

## 2026-10-19: Fragestellungen-Statistik — drei Datenpfeiler, agridat für DoE (#36)

- **Choice:** Das Projekt `Projekte/fragestellungen-statistik/` (KM7/KM9a)
  stützt sich auf drei Datenpfeiler: **Rdatasets** (sofort-CSVs aus R-Paketen,
  Katalog in `daten/_index/datasets.csv`), **Statistik Austria OGD**
  (Kriminalstatistik/Verurteilungen, VPI, Ökosteuern als CSV) und
  **Eurostat** (JSON-API bzw. `eurostat`-R-Paket). Kuratierte CSVs kommen
  nur mit `<name>.md`-Metadaten (Quelle, Lizenz, Stand, Einlese-Check)
  ins Repo. Die DoE-UEs von KM9a werden mit **echten publizierten
  Versuchsdatensätzen aus `agridat`** gefüllt statt mit Observationsdaten;
  Blöcke ohne offene Datenbasis (Annahmestichproben, RSM-sequenziell,
  FM-Instandhaltung) sind offen als 🏭 Eigenmaterial gekennzeichnet.
- **Why:** Öffentliche Beobachtungsdaten können Versuchsplanung nicht
  ersetzen — Schein-Fragestellungen wären didaktisch unehrlich.
  `agridat` löst das Problem mit Feldversuchen (Cochran & Cox), die man
  auswerten (nicht nachspielen) kann. Rdatasets-Index bleibt Suchwerkzeug
  (~3.600 Einträge), nicht blind geklonter Datenbestand.
- **Tradeoff:** Eurostat-CSVs veralten (Filter `lastTimePeriod=3` — Abruf
  muss vor Unterricht wiederholt werden); agridat-Lizenzen sind pro Paket
  zu prüfen; Statistik-Austria-Energiebilanzen sind nicht im OGD-Portal
  (STATcube braucht Lizenz) → Eurostat als Ersatz.
- **Reichweite:** Erster Lauf nur KM7+KM9a; KM8/KM9b folgen bei der
  SS-2027-Planung. Ablage-Konvention ersetzt die #33-Struktur
  (`datenquellen-statistikunterricht/`-Ordner war 2026-10-15 in `c10d653`
  „un-wslob" aufgelöst worden; Femizid-File liegt direkt in `Projekte/`).

## 2026-10-19: Themenfiles quer zu den KM-Files im Fragestellungen-Projekt (#36)

- **Choice:** Über-KM-thematische Felder (Klima/Klimawandel,
  Impfungen/Corona-Mythen) bekommen eigene Themenfiles
  (`klima-klimawandel.md`, `corona-impfmythen.md`) neben den KM-Files
  (`km7.md`, `km9a.md`) — nicht als Einträge in den KM-Files.
- **Why:** Diese Themen spannen mehrere KM/UE-Blöcke auf (Regression in
  KM7-UE5, Simpson in KM7-UE7, Modellvergleich Richtung KM9a-RSM) und
  tragen einen eigenen, sensitiv-didaktischen Rahmen (Ehrlichkeits-
  Abschnitte), der in einer KM-Tabelle Platz wegnehmen würde.
- **Tradeoff:** Fragestellungen liegen jetzt an zwei Orten (KM-File für
  Standard-Blöcke, Themenfile für Querschnittsthemen); das Projekt-README
  listet beide Ebenen. AÖF/Femizid bleibt als Vertiefungsfile in
  `Projekte/` selbst (dort etabliert, #33-Tradition).

## 2026-10-21: „Kuriose" Daten als Querschnitts-Themenfile (#36)

- **Choice:** Alltags-/Popkultur-Datenquellen (Vornamen, Hunde, Rad-
  zählstellen, Pizza, Spotify, Billboard, LEGO, Schokoladenexperimente)
  bekommen ein eigenes Themenfile `kuriose-quellen.md` mit F-C-Nummern,
  nicht Einträge in `km7.md`/`km9a.md`.
- **Why:** Der verbindende Rahmen ist Motivation, nicht Fachinhalt —
  die Fragen spannen EDA, Tests, Verteilungen und DoE auf einmal auf.
  Ein eigenes File hält die KM-Files bei den Standard-Blöcken und macht
  die „Fun"-Schiene sichtbar.
- **Tradeoff:** Vierte Ablage-Ebene neben KM-Files, Themenfiles und
  `daten/`; README-Tabelle muss mitgepflegt werden.
- **Kuratierungs-Entscheid:** Statistik-Austria-Vornamen nur als
  Top-100-Slice je Jahr × Geschlecht (8.400 Zeilen) ins Repo — die
  28-MB-Roh-CSV bleibt Live-Übung (`read.csv2`), nicht Repo-Ballast.
  Rdatasets-Quellen werden 1:1 kopiert (Original-Spaltennamen, `rownames`
  bleibt), damit die Doku-Links und `Rscript`-Checks eindeutig bleiben.

## 2026-10-21: Nur echte Versuche als DoE-Material — auch bei „Fun"-Daten (#36)

- **Choice:** Die kuriosen DoE-Beispiele (Schokoladenduft-RCT,
  Schokoladenkuchen 3×6) sind publizierte, randomisierte bzw.
  vollfaktorielle Versuche; Beobachtungsdaten (Pizza, Spotify, LEGO,
  Vornamen) bleiben explizit EDA-/Test-Material.
- **Why:** Die Ehrlichkeits-Regel des Projekts gilt unabhängig vom
  Unterhaltungswert; ein „Fun"-Datensatz darf keine Schein-DoE werden.
- **Tradeoff:** Zwei der kuriosen Fragen (F-C11/F-C12) sind
  englischsprachige Fremdversuche — Kennzeichnung „echter Versuch" in
  Metadaten und im Themenfile bleibt Pflicht.

## 2026-11-02: Quiz-Format 2.0 und Übungsbeispiele statt Tages-README-Vorlage (#40)

- **Choice:** Lernquizzes arbeiten mit **Checkboxen** und einer
  **Lösungsmenge** (`data-loesung="0,2"`, 0–4 richtige Optionen), einem
  **Überprüfen-Button je Quiz** (keine Sofort-Auswertung), Färbung der
  Karten (weiches Neongrün/Rot) und **Infokugeln**, die erst nach der
  Prüfung Lösungsmenge und `data-grund`-Begründungen zeigen (Hover, Fokus,
  Tipp). Danach wird der Button zu „Nochmal versuchen".
- **Why:** Das Quiz ist ein **Lernquiz**, kein Punkttest — die Wahrheit zu
  den Fragen zählt, nicht die Quote. Mehrfach-richtig entspricht dem
  WÜ-Format (Knowledge Assessments) und verhindert Rate-Erfolge.
- **Show-Modal:** Dasselbe DOM wird per CSS-Klasse bildschirmfüllend
  (Backdrop-Blur, Kreuz oben rechts, Escape schließt) — Beamer-/Klassenmodus
  ohne zweiten Foliensatz.
- **Übungsbeispiele:** Jede Lesson erzeugt drei abzugebende Beispiele
  (`Übungsbeispiele.md`, Beispiel 1–3, je ≥ 2 Teilaufgaben). Die Lehrperson
  weist daraus zu („als Hausübung: Beispiel 2"); der Begriff „Hausübung"
  kommt in keiner Schülerdatei vor.
- **Kein Template mehr:** Tages-README-Vorlagen entfallen; die Lehrperson
  pflegt das Kohorten-README selbst. Lehrplan/KM/Runtime stehen als
  `<details>`-Block in der Lesson.
- **Tradeoff:** `assets/quiz.js` trägt zwei Modi (Checkbox = Format 2.0,
  Radio = Altmodus mit Sofort-Auswertung), damit die übrigen Lessons
  unverändert laufen. Kein Framework (kein Alpine/Reveal) — Vanilla-JS im
  zentralen Asset.

## 2026-11-03: KM7-02-Erklärungsmodell + Schülerperspektive in den Skill (#22, opencode-helpers #123)

- **Choice:** Die KM7-02-Lesson wurde an vier Stellen erklärend
  nachgeschärft (Commit `4a5ae13`): Zellbeitrags-Zerlegung mit
  aufgedröselter M3-Division, „alle sechs Zellen"-Präzisierung,
  Merke-Callout, der „seltene Zellen zählen mehr" als Ursache der
  Chi-Approximations-Warning benennt (Vorwärtsverweis auf Schritt 5 statt
  Doppelung), und ein df-Abschnitt mit Frei/Fest-Gitter + Kalibrierungssatz.
- **Why:** In der Überarbeitungs-Session fielen wiederkehrende
  Erklärungslücken auf (Abkürzungen ohne Einführung, übersprungene
  Rechenschritte, Warning unverbunden neben der Formel). Die Lehrperson
  wünschte statt fachspezifischer Anweisungslisten eine allgemeine Regel:
  Empathie mit dem Erstkontakt-Leser.
- **Choice (Skill-Ebene):** Die Muster gingen verallgemeinert als Abschnitt
  „Schülerperspektive (Erklärungsempathie)" in den `create-lesson`-Skill
  (opencode-helpers #123, Commit `d93acb0`) — sparsam mit Fachjargon, nichts
  Unerklärtes werfen, Warnings als Konsequenz eingeführter Konzepte,
  Empathie vor Knappheit. Die sechs verworfenen Statistik-Spezialmuster
  stehen dort nur als „Beispielhaft"-Zeile.
- **Tradeoff:** Die Regel ist weicher als eine Checkliste und entzieht sich
  mechanischer Verifikation — sie liegt beim LM-Urteil beim Bau/Nachziehen.

## 2026-11-07: Quiz ohne Stufen und Modal, aufgabe.md, korrigierte Chi-Daten (#42)

- **Choice:** Das Quiz-Format 2.0 wird **ohne** `data-stufe`,
  `niveau`-Sterne und **ohne Show-Modal** weitergeführt (überschreibt die
  entsprechenden Teile von #40). Der Titel steht als `Quiz: <thema-slug>`
  im injizierten `h3`; Fragen sind `<fieldset>`/`<legend>`, ein
  „Überprüfen"-Button je **Frage**, je **Option** eine Infokugel und eine
  Entscheidungsfärbung, dazu eine versteckte `aria-live`-Statuszeile.
  `name` ist lesson-präfixiert, `value` = DOM-Position.
- **Why:** Stufen und Modal waren im Widget nie konsistent umgesetzt und
  im Unterricht nicht gefordert; die Feldset-Semantik ist für
  Screenreader die ehrliche Struktur, und der Klicktest bleibt einfach.
- **Aufgaben-Datei:** `aufgabe.md` (nicht `Übungsbeispiele.md`) — deckt
  sich mit AGENTS.md und der neuesten Lesson SA-04.
- **Datenkorrektur:** 10,15 mm liegt bei ± 0,15 mm **in** Toleranz; der
  ungerundete R-Vergleich zählt es wegen der Binärdarstellung fälschlich
  als Ausschuss. Konsequent: 4 statt 6 Ausschussteile, KM7-02 X² 7,871 /
  p 0,0195, Fisher 0,0335, Erwartungen 1,28/1,34/1,38. Gleiches gilt für
  die M1-Schranke 9,92 mm (exakt auf der Schranke, R zählt sie als
  Ausreißer).
- **Tradeoff:** Historische Prüfungs- und Kohortendateien behalten die
  alten 6er-Zahlen als Beleg; sie werden nicht rückdatiert. Der Nachweis
  der neuen Werte steht in `KM6-01`/`KM7-02` und im Issue #42.

## 2026-11-27: Nachträge zu Lessons — Slot `beispiele/<slug>/` + Hellwig-Regel (#56)

- **Choice:** Eine fertige Lesson darf nachträglich um Zusatzbeispiele
  erweitert werden — in **einem** festen Slot je Lesson:
  `unterricht/<LESSON>/beispiele/<slug>/`, self-contained (eigene `README.md`,
  eigenes `daten/` mit `README.md`, bei R `.here` + `runbook.R` mit
  `source(here::here(...))`). Grenze zwischen Lesson und Projekt-Ablage ist
  die **Hellwig-Regel:** *installationsfrei → darf in die Lesson,
  installierbar → muss nach `Projekte/<km#>-<NN>-<slug>/`.*
  Installationsfrei = Skripte (R/Python/SQL) + Daten + Markdown, keine
  Manifeste, kein Build, kein Server.
- **Why:** Der Vorgang „Lesson ist gebaut, ein gutes Zusatzbeispiel entsteht
  erst danach" ist Normalfall, nicht Ausnahme — er scheiterte bisher an der
  Formulierung „kein lauffähiger Code unter `unterricht/`" im
  `create-lesson`-Skill. Dessen Absicht ist „keine installierbaren
  Scaffolds"; ein R-Skript plus CSV verletzt nur den Wortlaut, nicht den
  Zweck. Ein fester Slot ersetzt Ad-hoc-Ordnernamen (`femizide/`) und macht
  die Ablage ohne neue Entscheidung wählbar; `Projekte/` bleibt der Ort für
  alles, was Abhängigkeiten verwaltet.
- **Nachtrags-Checkliste (6 Punkte, keine Einzelfall-Entscheidung mehr):**
  1. Slot `beispiele/<slug>/` mit eigener `README.md`, von dort ausführbar.
  2. `daten/README.md` mit Quelle, Stand, Lizenz; keine fremden PDFs, nur
     Fakten-CSVs + Quellenlink (nur `unterricht/` wird deployt).
  3. Installationsfreiheit geprüft, Einzeiler zum Ausführen im README.
  4. Verlinkung aus `lesson.html` (relativer Link) und `aufgabe.md`
     (Aufgabenblock); Root-`index.html` bleibt unverändert.
  5. `Unterlagen/check-links.sh` grün; nicht deployte Pfade (`Projekte/`,
     `docs/`) nur per GitHub-URL.
  6. Ein Commit mit Issue-Referenz; die Konventionsabweichung steht hier —
     **nicht** pro Nachtrag erneut.
- **Tradeoff:** Die Grenze „installationsfrei" ist eine Urteilsentscheidung
  (ein R-Skript mit `renv.lock` kippt auf die Projekt-Seite). Dafür ist die
  Regel absichtsbasiert statt wortlautgebunden und hält die
  Lernplattform frei von Build-Artefakten. Erstanwendung:
  `KM7-02-chi-quadrat-test/beispiele/femizide/` (#36).

## 2026-12-04: Femizid-Auswertung zeigt Herangehensweisen statt eines Rankings (#57)

- **Choice:** Die Auswertung der Femizid-Daten (Schritte 06–09 und
  `methodik.html` im Nachtrag `KM7-02-chi-quadrat-test/beispiele/femizide/`)
  beantwortet die Frage „Wie viele Tatverdächtige welcher
  Staatsangehörigkeit — und was sagt das aus?" siebenmal mit verschiedener
  Herangehensweise (zählen, Nenner, Unsicherheit, Mindestgröße, Gruppen,
  Alter bereinigen, Messinstrument/Zeitraum). Es gibt kein „aggressivstes
  Land": Ranglisten heißen „Rangfolge nach Anzahl" oder „nach Rate", jedes
  Land bleibt ohne Eigenschaftswort, jede Ländern-Tabelle beginnt mit dem
  Satz, was die Zahlen sind (angezeigte Tatverdächtige je Einwohner) und was
  nicht. Jede Rate steht mit 95-%-Intervall. Die Seite endet mit einer
  Checkliste, nicht mit einer Rangliste.
- **Why:** Die Lehrperson will als Kernthema zeigen, dass Ergebnisse je nach
  Herangehensweise sehr unterschiedlich aussehen und statistischen Aussagen
  nur mit Vorsicht zu trauen ist. Ohne Nenner hat das Thema keinen
  Lehrstoff; ein Ranking wäre aber eine Aussage über Menschen und widerspräche
  dem Ton-Hinweis des Issues („keine Risikogruppen-Konstruktion").
- **Tradeoff:** Auch die methodisch saubere Fassung zeigt belastete Zahlen
  (z. B. Raten je Staatsangehörigkeit) auf der öffentlichen Lernplattform.
  Deshalb bleibt die Sichtung durch die Lehrperson vor dem Einsatz
  Bedingung (`HANDOFF.md`). Zahlen auf der Seite sind statisch: Nach jeder
  Änderung an den Skripten sind sie mit einem frischen `Rscript runbook.R`
  nachzuziehen.

## 2026-12-06: Praxistest 5AHWIT 2026-12-09 — vier Aufgaben, Ausführung über Net.FX (#59, GRG-PMM-T #8)
- **Choice:** Der Praxistest (80 Minuten, 40 Punkte) besteht aus vier
  Aufgaben für alle: (1) Bäckerei in R nach der Vorlage KM7-02 (8 P, Spalte
  `is_ok`, 4 Linien, 400 Teiglinge), (2) dieselbe Kreuztabelle in Excel von
  Hand mit Grundrechenarten und Zellbezügen (12 P), (3) Verständnisblock zum
  Zusammenhang von X², df und p-Wert mit zwei Versuchen in derselben
  Excel-Datei (8 P), (4) Studierendendaten aus Eurostat `educ_uoe_enrt03`
  mit fertigen Skript ausführen und interpretieren (12 P). Für den p-Wert
  steht genau eine vorgegebene Formel (`CHIVERT`); dafür gibt es keine
  Berechnung mit Grundrechenarten.
- **Why:** Die Lücke der Klasse ist laut WÜ vom 2026-10-21 und Lehrperson der
  Zusammenhang zwischen X², df und p-Wert. Das eigene Nachrechnen in Excel
  und die zwei Versuche (anderes df, verdoppelte Fallzahl) machen ihn
  sichtbar; das fertige Skript verlagert den Aufwand zur Interpretation.
- **Tradeoff:** Die Bäckerei zeigt einen deutlichen Unterschied zwischen den
  Linien (X² ≈ 13,3, df = 3), nicht „alles in Ordnung" — nur so ändert der
  Versuch mit df den p-Wert sichtbar. Der Fall „alles in Ordnung" ist eine
  Frage im Verständnisblock. Die Zeit von 80 Minuten ist eine Schätzung.
- **Regel:** Prüfungsunterlagen zu praktischen R-Tests liegen in GRG-PMM-T
  unter `5ahwit/<Datum>__test/`: `angabe/` ist der Austeilordner, dazu
  Lösungsdatei, Punkteschlüssel und `_build_*`-Skripten. Vor der Prüfung
  darf nichts davon in GRG-PMM liegen. Die Angabe nennt keinen Ordnernamen,
  weil Net.FX die Dateien in ein Arbeitslaufwerk stellt.
- **Festlegungen der Lehrperson (2026-12-06):** keine KI-Werkzeuge, keine
  Zusammenarbeit, kein Notenschlüssel; die Noten setzt die Lehrperson nach
  den individuellen Punkten selbst.

## 2026-12-06: Prüfungsspezifisches Wissen künftig im Bündel von GRG-PMM-T (#61, GRG-PMM-T #9)
- **Choice:** Das private Test-Repo `GRG-PMM-T` führt ein eigenes Wissens-Bündel
  unter `docs/ai/`. Wissen zu Prüfungsbau, Prüfungsbetrieb und Prüfungs-Pitfalls
  wird ab jetzt dort geschrieben. Die früheren Einträge dazu in diesem Repo
  bleiben, wo sie sind; sie wurden nicht verschoben.
- **Reason:** Die beiden Repos sind aufeinander bezogen, aber eine Sitzung im
  Test-Repo fand das Wissen zum Test-Repo nur hier, und der Wissensdateien-Check
  lief dort nicht.
- **Tradeoff:** Einige Einträge stehen jetzt in beiden Repos. Geändert wird ein
  solcher Eintrag in GRG-PMM-T.
- **Grenze:** Dieses Repo ist öffentlich. Hier steht nur der Verweis auf das
  Bündel, niemals Prüfungsinhalte oder Lösungen.

## 2026-12-16: Docs-Sidebars aus Lesson-Manifest; Navigator wird Landing Page (#65)

- **Choice:** Die Lernplattform bekommt das Docs-Sidebar-Pattern — links die
  globale Lesson-Navigation, rechts das In-Page-TOC (h2+h3) — als zwei
  **klappbare Overlay-Panels** (natives `<dialog>` + `showModal()`, Standard
  zu, immer sichtbare Toggles in `.site-chrome`). Datenquelle für beide ist
  ein neues Lesson-Manifest `assets/lessons.js` (je Lesson `path`/`title`/
  `blurb`/`group`, ein Pfad pro Zeile, plus Gruppenliste mit Label/
  Reihenfolge); die Root-`index.html` wird zur Landing Page, deren Liste
  `assets/nav.js` aus dem Manifest rendert. Neue Lessons werden im selben
  Commit **im Manifest** eingetragen statt im Navigator-HTML; der
  `create-lesson`-Skill fasst die Pflicht konditional („Repo-Konvention
  gewinnt", opencode-helpers #166) — Schwester-Repos ohne Manifest behalten
  den Navigator-Weg.
- **Why:** (1) Beamer-Nutzung: `lesson.html` ist zugleich Präsentation —
  zugeklappte Panels halten die 42rem-Lesespalte frei; Overlay statt Push
  vermeidet die tables.js-Neumessung (misst nur bei resize/fonts.ready) und
  überlappt bei ≥1280 px nur den freien Rand. (2) Manifest statt Hand-Liste:
  eine Quelle für Landing, Sidebar und Scrollspy-Markierung;
  `check-links.sh` prüft die Manifest-Pfade (Existenz, Präfix-Bindung,
  Gegenprobe — ohne sie wäre eine vergessene Lesson unsichtbar UND
  sidebar-los). (3) Gating über dekodierten Pfadvergleich gegen
  `__SITE_ROOT__`: Landing und alle `unterricht/`-Seiten bekommen die
  Navigation, TOC und aktuelle-Lesson-Markierung nur bei exaktem
  Manifest-Treffer — Kohorten-/Selbststudium-Seiten bleiben unangetastet,
  `beispiele/<slug>`-Seiten bekommen den Rückweg ohne Sackgasse.
- **Tradeoff:** Die Landing-Liste erfordert JS (No-JS bekommt einen
  Hinweis); natives `<dialog>` setzt HTMLDialogElement voraus (Altbrowser
  bekommen bewusst das alte Layout ohne Panels); der mobile Scroll-Lock mit
  `overflow: hidden` ist auf iOS nicht wasserdicht (akzeptiert); das
  #46-Gate wurde auf relative Pfade eingeschränkt (Baseline: 3 legitime
  externe URL-Treffer, Formel in CONVENTIONS korrigiert).

## 2026-12-16: Binomial-Voraussetzungen und Schätzwert-Abschnitt in KM5-02 (#66)

- **Choice:** Der Schätzwert-Abschnitt (Parameter p vs. Schätzwert p̂) wird
  als neuer **Schritt 6** in die bestehende Lektion KM5-02 eingebaut;
  KM5-01 bekommt nur den Voraussetzungs-Verweis; keine neue Lesson, kein
  Manifest-Eintrag (`assets/lessons.js` unverändert).
- **Why:** KM5-02 trägt den Stoff bereits (Stichprobe 6/40 neben p = 0,10,
  Aufgabe 5a); die drei Voraussetzungen gehören in Schritt 1. Der Frage-Sieb
  hat den Ort bestätigt (Issue #66 lässt beide Orte zu).
- **Tradeoff:** KM5-02 wächst um einen kurzen Abschnitt und eine Quizfrage
  (`q12`) plus `q11` in Schritt 1; `q1` fragt jetzt drei statt zwei
  Bedingungen (3 richtig / 1 Distraktor — Format 2.1 erlaubt 0–4 richtig).
  Das Szenario „6 von 40" bleibt unverändert; die CSV-Float-Bereinigung
  (10,15 mm, 6 statt 4 außerhalb) läuft als HANDOFF-Folge-Task.

## 2026-12-27: Nachschlage-Seiten generiert, konkrete Video-Tipps pro Lesson (#68)

- **Choice:** Die kanonischen Markdown-Quellen bleiben, wo sie sind
  (`GLOSSAR.md` im Root, `lehrplan/ressourcen-youtube.md`). Ein
  Generator `Unterlagen/build-ressourcen.py` (Python-Stdlib, eigener
  Mini-Markdown-Parser) erzeugt daraus die deployten Seiten
  `unterricht/ressourcen/glossar.html` und
  `unterricht/ressourcen/videos.html` (Lesson-Bootstrap, `lesson.css`,
  `theme.js`); `--check` bricht bei Drift ab. `pages.yml` bleibt
  unverändert, weil `unterricht/` ohnehin deployt wird. Erreichbarkeit:
  statischer Block „Nachschlagen & Ressourcen“ auf der Landing Page und
  ein fester Block „Nachschlagen“ in Sidebar und TOC-Panel
  (`assets/nav.js`, auf Landing und allen `unterricht/`-Seiten).
  Zusätzlich bekommen 15 der 18 Lessons einen konkreten **Video-Tipp**
  im Lektüre-Callout (ein Video aus den Katalog-Kanälen, Titel + Kanal
  per YouTube-oEmbed bzw. `yt-dlp`-Metadaten verifiziert); keine
  Katalog-Duplizierung in den Lessons.
- **Why:** `lehrplan/` und der Root-`GLOSSAR.md` liegen außerhalb des
  deployten Sets und waren auf der Lernplattform unsichtbar. Der
  Generator hält die Pflege-Regel „neue Begriffe ins GLOSSAR“ und die
  Single-Source-of-Truth-Regel des Katalogs intakt, ohne HTML von Hand
  zu doppeln. Ein konkretes Video pro Lesson ist für Schüler:innen
  nützlicher als ein generischer Katalog-Link; der Katalog bleibt die
  Übersicht.
- **Tradeoff:** Nach jeder Quellen-Änderung muss der Generator laufen
  (`--check` prüft es). Absolute Video-URLs können verwaisen — dafür
  prüft `check-links.sh` die deployten Seiten mit. KM7-05 (Rscript/CLI),
  KM7-08 (Sankey) und SA-08 (Datenschutz) haben bewusst keinen
  Video-Tipp, weil kein passendes Video aus den Katalog-Kanälen
  existiert. `selbststudium/reference/glossar.html` bleibt außen vor
  (Selbststudium-Artefakt, eigener Zweck).
