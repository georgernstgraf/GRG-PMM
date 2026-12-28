---
type: State
title: STATE — GRG-PMM
description: Aktueller Projektstatus — Fokus, abgeschlossene Zyklen, offene Punkte
tags: [pmm, status]
generated: { by: opencode/knowledge-persistence, at: 2026-12-28T08:55:00Z}
verified: { by: opencode/knowledge-persistence, at: 2026-12-28T08:55:00Z }
status: stable
sources:
  - id: issue-68
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/68
    title: Ressourcen auf der Lernplattform erreichbar machen — Video-Kanäle + Glossar, konkrete Video-Empfehlungen pro Lesson
  - id: issue-67
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/67
    title: Lernplattform — ☰ auf der Landing Page öffnet das Menü nicht (fehlender Null-Schutz in assets/nav.js)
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
  - id: issue-47
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/47
    title: Tote externe Links reparieren + Link-Check-Skript
  - id: issue-54
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/54
    title: KM7-02 — Excel-Handrechnung als Kopie, Beitragssummen in der Lesson
---

# Project State

Current status as of 2026-12-22.

## Current Focus
**KM5-Lektionen L05 + L06 gebaut (#71 — closing, 2026-12-27):**
`unterricht/KM5-06-normalverteilung-und-standardisierung/` (L05) und
`unterricht/KM5-07-exponentialverteilung/` (L06) sind im Manifest
(`group: "km5"`) gelistet und im `jg3-semesterplan-ws.md` verlinkt
(Lern-Lektionen-Tabelle vollständig 03–08); Glossar ergänzt;
`jg3-verlauf.html` in der SVN-Ablage auf ✅ für 05/06. Damit ist der
KM5-Lektionspfad (L03–L08) öffentlich komplett; offen bleibt nur L04
Abschnitt 3 (Poisson) im privaten Selbststudium.
**KM5-Lektionen L07 + L08 gebaut (#70 — closing, 2026-12-27):**
`unterricht/KM5-04-lage-und-streumasse/` (L07: Modus, Schiefe,
Robustheit, Streuungsmaße, eigener Datensatz `daten/wartezeiten.csv`) und
`unterricht/KM5-05-parameter-vs-schaetzwert/` (L08: μ/σ vs. x̄/s,
Erwartungstreue, Bessel n−1, GGZ, zwei R-Simulationen) sind im Manifest
(`group: "km5"`) gelistet und im `jg3-semesterplan-ws.md` verlinkt; Glossar
ergänzt; `jg3-verlauf.html` in der SVN-Ablage auf ✅. Offen in KM5 bleiben
L05 (Normalverteilung) und L06 (Exponentialverteilung).
**`selbststudium/` aufgelöst — privater Bestand in SVN (#69 — closing, 2026-12-27):**
Der private Selbststudium-Bestand (MISSION, RESOURCES, NOTES,
`learning-records/`, `prepared-lessons/`, `reference/`) liegt jetzt in
`~/svn/georg/Selbststudium-PMM/` (SVN r8103, inkl. eingefrorener
`assets/`-Kopie und eigenem `serve.sh`). Aus GRG-PMM entfernt: der Ordner
`selbststudium/` und `assets/style.css`; alle Verweise bereinigt
(AGENTS, README, lehrplan, Kohorten-README, workflows, `.gitignore`,
`GLOSSAR.md` → regenerierte `unterricht/ressourcen/glossar.html`,
`docs/ai`). Git-Historie bleibt öffentlich (bewusst). Nächster Schritt
laut Owner: L07 + L08 als öffentliche Lessons (`unterricht/KM5-04…`/`KM5-05…`).
**Nachschlage-Seiten + Video-Tipps auf der Lernplattform (#68 — closing, 2026-12-27):**
`Unterlagen/build-ressourcen.py` erzeugt aus `GLOSSAR.md` und
`lehrplan/ressourcen-youtube.md` die deployten Seiten
`unterricht/ressourcen/glossar.html` und `unterricht/ressourcen/videos.html`
(`--check` als Drift-Gate). Erreichbarkeit: Landing-Block „Nachschlagen &
Ressourcen“, fester „Nachschlagen“-Block in Sidebar und TOC-Panel
(`assets/nav.js`), `aria-current` auf der jeweiligen Ressourcen-Seite.
15 der 18 Lessons haben einen konkreten Video-Tipp im Lektüre-Callout
(Katalog-Kanal, URL + Titel + Kanal per oEmbed/yt-dlp verifiziert);
bewusst ohne: KM7-05, KM7-08, SA-08. Verifikation: Generator `--check` grün,
`node --check assets/nav.js`, `check-links.sh` 104 URLs — 103 OK, 1 WARN
(Harvard-403, bestehend), 0 FAIL; Headless-Chrome-Smoke über Landing,
KM7-02-Lesson und beide Ressourcen-Seiten (Nachschlagen-Links, Sidebar,
`aria-current`, Video-Tipp). Commit `1cfb489`.

**Lernplattform: ☰ auf der Landing Page öffnet das Menü (#67 — closing, 2026-12-22):**
`assets/nav.js` (`panelVerdrahten`) sichert den Zugriff auf das „andere" Panel
gegen `null` ab (`anderes && anderes.dialog && anderes.dialog.open`) — die
Landing Page übergab `{ dialog: null }`, der Klick auf ☰ warf deshalb einen
`TypeError` vor `showModal()`. Zwei Zeilen geändert, Code ab `(function () {`
byte-identisch mit GRG-SWP. Verifikation: statischer Diff leer, headless-Chrome
(CDP) lokal und live auf `https://georgernstgraf.github.io/GRG-PMM/`: Landing-☰
öffnet `#site-nav` (`open` + `:modal`, 18 Links, keine Konsolenfehler, Esc
schließt, Fokus zurück), Lesson-Seite (KM7-02) regressionsfrei (☰ und ≡,
Panel-Wechsel, Esc). Commit `0c3d877`; Pitfall in `PITFALLS.md`. Offene
HANDOFF-Tasks, die nicht zu #67 gehören, bleiben unberührt.

**KM5 Binomial: drei Voraussetzungen + Schätzwert-Abschnitt (#66 — closing, 2026-12-28):**
`KM5-02` lehrt die drei Voraussetzungen vollständig (zwei Ausgänge,
konstantes p, Unabhängigkeit), den Kurzpassus „ohne Zurücklegen →
hypergeometrisch (KM5-03)", die Quizfrage `q1` auf „drei Bedingungen"
umgebaut (3 richtig, 1 Distraktor) und neu `q11` (Los von 40, 10 ohne
Zurücklegen). Neuer Abschnitt „Schritt 6 — Parameter vs. Schätzwert: p und
p̂" zwischen Schritt 5 und „Jetzt du!" mit R-Einzeiler (`0.15`), Quizfrage
`q12`, Zusammenfassungszeile „p vs. p̂" und KM-Bezug im Lehrplan-Details;
`KM5-01` verweist auf KM5-02 Schritt 1; `KM5-02/aufgabe.md` Kapitel-Check
6c (p̂ aus der Einstiegsfrage, ausdrücklich Szenario). `GLOSSAR.md` um
„Binomial-Voraussetzungen" und p/p̂ erweitert; `PITFALLS.md`/`HANDOFF.md`
mit Float-Falle und Folge-Tasks; kein Manifest-Touch (bestehende Lesson).
Commits `9f415a5` (Inhalt), `9dfff11` (Wissen), `9c5187f` (Wortlaut
„p-Dach“ in Schritt 6), `2a3fc30` (Abschlussstand). Code-Review Runde 1
(`6ded48c`, `fe3df72`): toter EDPS-Link in SA-08 durch die EDPB-EDPS-Joint-
Opinion-Seite ersetzt (Default-Lauf `check-links.sh --strict` Exit 0,
77 OK / 0 WARN / 0 FAIL), KM5-02-Tafelzeilen per `<br>` umgebrochen
(kein innerer Querscroll), Float-Rezept in PITFALLS/HANDOFF/STATE auf
`round(abs(masse_mm - 10), 2) > 0.15` korrigiert. Code-Review Runde 2:
approved. Browser-Smoke am finalen Stand 30/30 grün (Headless-Chrome per
CDP: Quiz-Auswertung q1/q11/q12, Infokugel, TOC-Sprung, Dunkelmodus,
360 px, Druck, p̂-Darstellung). Details: DECISIONS 2026-12-16.

**Docs-Sidebars + Lesson-Manifest (#65 — closing, 2026-12-16):**
Die Lernplattform hat das Docs-Sidebar-Pattern (getbootstrap.com-Nachbau in
Vanilla, kein Framework): zwei klappbare Overlay-Panels — natives
`<dialog>` + `showModal()`, Standard zu, immer sichtbare Toggles — ☰
Lernplattform-Navigation aus dem neuen Manifest `assets/lessons.js`
(18 Lessons gruppiert, aktuelle markiert) auf Landing + allen
`unterricht/`-Seiten, ≡ In-Page-TOC (h2+h3, Anker synthetisiert,
Scrollspy, `.quiz-badge` gefiltert) nur bei exaktem Manifest-Treffer.
Die Root-`index.html` ist jetzt Landing Page, ihre Liste rendert
`assets/nav.js` aus dem Manifest; **Pflege-Regel: neue Lesson →
Manifest-Eintrag im selben Commit** (nicht mehr `index.html`).
`check-links.sh` prüft das Manifest (Existenz, Präfix-Bindung,
Gegenprobe). Skill-Seite konditional (opencode-helpers #166, `a92cbf0`).
Commits `8ccdd61`, `0bde36c`, `ca4a6ab`; Details: DECISIONS/CONVENTIONS
2026-12-16.

**YouTube-Kanal-Katalog (#63 — closing, 2026-12-16):**
Ergebnis der Kanal-Recherche ist zentral gesichert: neues Fach-Ebene-Dokument
`lehrplan/ressourcen-youtube.md` (Top 5: StatQuest, MarinStatsLectures,
Harvard Stat 110, jbstatistics, 3Blue1Brown; „Nahe dran" inkl. vonjd — Prof.
von Jouanne-Diedrich, Foren-Größe statt Kanal-Größe; deutschsprachige
Ergänzung; KM-Zuordnung). Die `ressourcen-matrix.md` trägt nur eine
Pointer-Zeile. Entscheidung: Katalog statt Matrix-Zeilen (DECISIONS
2026-12-16); Issue als Sub-Issue von #6 verlinkt, kein offener Nachfolgebedarf.

**Praxistest 5AHWIT am 2026-12-09 — gehalten, Nacharbeit erledigt
(GRG-PMM-T #8; #59 geschlossen):**
Der Test lief am 9.12. über Net.FX; die Angabe liegt ohne Lösung in
`5ahwit/2026-12-09__test/` und ist im Klassen-README verlinkt (`c2612c9`).
GRG-PMM #59 ist geschlossen; die T-Repo-Seite (GRG-PMM-T #8) separat
prüfen/schließen.

**Femizid-Projekt „Eine Frage, mehrere Antworten" (#57 abgeschlossen, 2026-12-04):**
Das Zusatzprojekt zu KM7-02 (`unterricht/KM7-02-chi-quadrat-test/beispiele/femizide/`)
hat neun Runbook-Schritte und eine Methodik-Seite `methodik.html`. Leitfrage:
„Wie viele Tatverdächtige welcher Staatsangehörigkeit — und was sagt das aus?"
Sieben Herangehensweisen (zählen, Nenner, Unsicherheit, Mindestgröße, Gruppen,
Alter bereinigen, Messinstrument/Zeitraum) liefern sieben Antworten; der rote
Faden ist die Methode, nicht die Schlagzeile. Neu: Nenner je Staat (freie
.ods-Tabelle der Statistik Austria, Jahresbeginn 2002–2026,
`daten/_build/build_nenner_land.py`), `daten/staatsang-mapping.csv`, Schritte
06–09, `set.seed` in Schritt 05, korrigierte Jahreszuordnung in Schritt 03.
Verifikation: `Rscript runbook.R` grün, Ergebnisse 01–05 unverändert, alle
Tabellenzahlen und Quiz-Markierungen von `methodik.html` in einer Blindprobe
bestätigt, `check-links.sh --strict` grün. Verlinkt aus KM7-02 (Lesson, Aufgabe)
und SA-08 (Lesson, Aufgabe); der Navigator bleibt unverändert. Commits
`a5c8ade`, `c33bb08`, `acb4c43`, `9677e39`. Offene Entscheidungen und die
Sichtung vor dem Unterrichtseinsatz stehen in `HANDOFF.md`.

**SA-08 „Wer darf die Daten sehen?" (#57 Etappe 5, 2026-12-04; #57 geschlossen):**
Erste schulautonome Lesson ohne R-Toolchain-Thema — Parallel-Lektion zu
KM7-02 und dessen Femizid-Zusatzprojekt. Ablage
`unterricht/SA-08-wer-darf-die-daten-sehen/` (`lesson.html` + `aufgabe.md`),
Navigator-Block „SA — Schulautonom: Daten, Recht & Gesellschaft",
GLOSSAR-Abschnitt „8. Daten, Recht & Kontrolle" (15 Begriffe). Inhalt: zwei
Rechte (Datenschutz, Informationsfreiheit), Zeitstrahl Österreich/EU,
ARGE DATEN, Rechte des Rechnungshofs nach dem **Rechnungshofgesetz 1948**
(§ 3 Abs. 2, § 4, § 3a), Statistikgeheimnis (§ 19 Abs. 2 BStatG), Ist-Stand,
aktuelle Debatte (Stand 4.12.2026, positionsbasiert ohne Bewertung).
Arbeitsweise: Recherche-Dossier mit Quellenmarkierungen (`[P]`/`[S]`/`[?]`)
→ Bau-Subagent → eigene Nachprüfung → Blindprobe-Subagent → Korrektur-Subagent.
Commits `7373f47`, `c92b766`. Nicht geprüft: Darstellung im Browser
(Quiz-Klickablauf, Dunkelmodus, Beamer). Unbelegt und deshalb nicht in der
Lesson: was Art. 10 EMRK schützt, Verhältnis Anzeigen- zu Kriminalstatistik,
Unterdrückung kleiner Zellen bei Statistik Austria, Beginn des Zeitstrahls
vor 1978. Offene Punkte stehen in `HANDOFF.md`.

**Nachtrag-Slot für Lessons + Femizid-Projekt (#56 geschlossen, #36 offen, 2026-11-27):**
Lessons dürfen nachträglich um Zusatzbeispiele wachsen — in **einem** Slot
`unterricht/<LESSON>/beispiele/<slug>/`, mit der Hellwig-Regel als Grenze
(*installationsfrei → Lesson, installierbar → `Projekte/`*). Regelwerk:
`CONVENTIONS.md` (Lektionsablage), `AGENTS.md` §10, ADR in `DECISIONS.md`,
`create-lesson`-Skill (opencode-helpers `7234ae1`). Erstanwendung:
`KM7-02-chi-quadrat-test/beispiele/femizide/` — zwei Rohdatensätze
(PKS-Beilage 17838/AB: 793 Zeilen; AÖF-Listen 2019–2026: 200 Zeilen),
`runbook.R` + fünf Skripte, drei Kreuztafeln, ein Anpassungstest — seit
2026-12-04 (#57) neun Schritte (dazu Nenner je Staat, Raten und Rangfolgen,
Stratifizierung, Messinstrumente) und die Methodik-Seite `methodik.html`.
`Rscript runbook.R` läuft grün: Herkunft × Delikt X² 13,678 / p 0,0011,
Bundesland × Jahr p 0,48 **mit** Voraussetzungsverstoß (23/45 Zellen < 5),
Beziehung × Herkunft p 0,26 (Fisher 0,24), Anpassungstest X² 199,1.

**Tote externe Links repariert + Link-Check-Skript (#47, 2026-11-08):**
Alle externen Link-Ziele in `unterricht/` per `curl` geprüft — eine tote URL,
18× in 6 Lessons: `learningstatisticswithr.com/book/` (404). Das Navarro-Buch
liegt seit der Quarto-Portierung am Site-Root, Kapitel als `NN-slug.html`;
alle Verweise zeigen jetzt auf die passende Kapitelseite (KM5-01/02/03 →
`09-probability.html`, KM7-01 → `13-ttest.html`, KM7-02 → `12-chisquare.html`,
KM7-03 → Kap. 11 + 13). Mitkorrigiert: der falsche deutsche Bortz-Titel in
5 Lessons, die Kapitelangabe in KM7-03 (Kap. 16 → 11) und 8 Treffer im
Kohorten-Archiv (`4ahwit-x/`, `4ahwit-y/`, `5ahwit/`). Neu:
`Unterlagen/check-links.sh` (getrackte `href`/`](…)`-Ziele, `--all`,
`--strict`; 403/429/5xx = WARN, 404/410/000 = FAIL, Exit 1) — Standardlauf
24 URLs grün, `--all` deckt zusätzlich zwei Altlasten in
`~/svn/georg/Selbststudium-PMM/RESOURCES.md` auf (Kaggle-R-Kurs weg, `adv-r`-DSL-Kapitel
verschoben), beide ersetzt. Offen: erfundener YouTube-Playlist-Link in
`~/svn/georg/Selbststudium-PMM/prepared-lessons/02-daten-einlesen-deskriptiv.html`.

**Lernplattform-Navigator gerettet (#45) und Pages-Inhalte gesäubert (#46), 2026-11-08:**
Die Startseite war auf jedem Aufrufweg (`/`, `/index.html`, Pages) unformatiert — die
Inline-Bootstrap-Probe in `index.html` definierte die innere Suchfunktion, rief sie aber
nie auf (`})})();` statt `})()})();`). Fix ist ein Zeichenpaar (`222cf38`); Pages-Sweep
danach 15/15 Seiten grün (Stylesheet, Badge, `__SITE_ROOT__`), Link-Sweep 0 × 404.
Parallel alle 19 Repo-Pfad-Referenzen in Lesson-Seiten durch deutsche Angaben ersetzt
(`2dfe1b9`): Semesterplan-Pfade → „Semesterplan 4. Klasse, Wintersemester“,
Steckbrief-Pfade → „KM7-Steckbrief“, zwei echte 404-Links (KM5-01, SA-03) zu Fließtext,
`JG3`/`JG4` → „3./4. Klasse“. Pages-Artefakt unverändert 45 Dateien. Details:
DECISIONS/CONVENTIONS/PITFALLS 2026-11-08.
**Tabellen mobil (#44, 2026-11-08):** `lesson.css` hat jetzt echte
Tabellen-Regeln (volles Gitter, Kopfzeile hinterlegt) und
`assets/tables.js` (neu, vom Loader auf jeder Seite geladen) hüllt jede
Tabelle in `.tabelle-scroll`: Der Querscroll bleibt in der Tabelle, die
Seite bleibt Viewport-breit. Vorher zog eine breite Tabelle die Seite auf
bis zu 495 px bei 360 px Gerätebreite — mobiles Chrome/Brave skalierte die
ganze Lesson herunter und ließ rechts einen leeren Streifen. Deckel
`max-width: 150%`, Randschatten als Scroll-Hinweis, `tabindex`/`region`
nur bei echtem Querscroll, Druck zurück auf `display:table` mit dunkleren
Linien. Verifiziert: Sweep über alle 14 Lessons bei 360/393 px, Touch-Swipe
per CDP, Desktop 900 px, Druck-Emulation; Quiz-Touch-Tests (#43) weiter
grün. Details: DECISIONS/PITFALLS 2026-11-08.

**Infokugeln touch-fähig (#43, 2026-11-08):** Die Quiz-Infokugeln waren auf
dem Handy nur über „wildes Herumrühren" erreichbar, weil Touch `mouseenter`
und `focus` **vor** `click` feuert und der Toggle die Blase damit sofort
wieder schloss. `assets/quiz.js` nutzt jetzt Pointer-Events mit
`pointerType`-Filter, `:focus-visible` für Tastaturfokus und einen
`document`-`pointerdown`-Listener zum Schließen bei Tap daneben;
`assets/lesson.css` vergrößert Kugel (1.75rem) und Trefferfläche auf
`@media (hover: none)` und unterdrückt iOS-Kontextmenü/Doppeltap-Zoom.
Verifiziert mit CDP-Touch-Test über zwei Lessons (KM7-02, SA-02) in beiden
Modi. Details: PITFALLS 2026-11-08.

**Quiz-Format 2.1 — Kern-Batch fertig (#42, 2026-11-07):** Skill und
Assets sind angeglichen (`data-richtig` je Option, `quiz.js` mischt
beim Laden, kein `data-loesung`, keine Stufen, kein Modal). Umgestellt
sind jetzt **10 Lessons**: KM6-01, KM7-01–03 (2.0-Zyklus) sowie
KM5-01 (10 Fragen + neues `aufgabe.md`), KM5-02 (2→10 Fragen), KM5-03
(13, Datenfehler `choose(36, 8)` korrigiert), KM7-04 (20), KM7-05 (16,
Schritt 1 neu abgedeckt), SA-04 (18) — der Sechser-Batch lief als
Subagent-Batch (Spec `/tmp/opencode/quiz21-spec.md`, je Lesson ein
Subagent mit eigenem Chrome-Port; Klicktest-Harness
`/tmp/opencode/quiz21-test.mjs`, beides ephemär). Jede Lesson doppelt
geprüft (Subagent-Port + Gegenprobe), alle Zahlen per `Rscript`.
Lehrplan-Details-Blöcke und Weiter-Links in den fünf neuen Lessons
ergänzt. **Ernte abgeschlossen (2026-11-07):** SA-00 neu gebaut
(lesson.html + aufgabe.md, 12 Fragen), SA-01–03 geerntet und auf 90 min
vertieft (SA-01 18, SA-02 17, SA-03 18 Fragen, alle 2.1), alle
`praesentation.html` gelöscht, `assets/slides.css` entfernt, Navigator
und alle Folien-Querverweise (KM7-04/05, SA-04-Footer, km7-verlauf,
4ahwit-x/README, 5ahwit-Kopie) auf lesson.html umgezogen, 20 neue
GLOSSAR-Einträge. Alle Folien-Behauptungen gegen Rscript geprüft — fünf
waren falsch/veraltet und wurden korrigiert (Details DECISIONS 2026-11-07).
Harness `sa-harvest-test.mjs` über alle 5 Lessons grün (statischer
Quiz-2.1-Vertragscheck; liegt ephemär in `/tmp/opencode/` wie schon
`quiz21-test.mjs`).

**Lektionsserie Datenaufbereitung (#37):** SA-04 „Daten einlesen II: die
raue Wirklichkeit" ist gebaut und committed (2026-10-19, `7f70261`) —
erste Lesson im neuen Format (`lesson.html` = Präsentation, `aufgabe.md`,
Tages-README-Vorlage, `daten/`-Unterordner mit rohem Übungsmaterial:
NASA-GISTEMP, OGD-Verurteilungen + Dimensions-Dateien, 2 erzeugte
Excel-Übungsdateien). Quiz-8-Fragen, Playwright-Klick-Test grün.
Offen: SA-05 (JSON & APIs), SA-06 (`unlist` & Konvertieren), SA-07
(Postgres, echter Schul-Server) — je eine Lesson pro Sitzung.
Lesson-Struktur-Doku (AGENTS/README/CONVENTIONS/ARCHITECTURE) auf
neues Format nachgezogen.

**SA-07-Datenbasis (2026-10-29, #37, Commit `0487102`):** Schul-Postgres
ist erreichbar (`pg_isready` grün, PostgreSQL 16.15). Neuer Ordner
`Projekte/boku/` — `psqlx` (psql-Wrapper auf `.env`/`PG*`, read-only
erzwungen, Passwort nie ausgegeben), `joins.md` (ER-Graph, 3 FKs, 6
verifizierte Abfragen, Fallstricke), `README.md`, `.env` (gitignored).
Datenbasis: `fish_catches` 464.654 · `samplings` 10.497 · `river_sites`
6.260 · `fish_species` 125, 1998–2024; 4-Tabellen-INNER-JOIN verlustfrei.

**Fragestellungen-Statistik (#36):** Neues Langprojekt
`Projekte/fragestellungen-statistik/` — aus KM7/KM9a abgeleitete
Fragestellungen mit kuratiertem Datenmaterial (Statistik Austria OGD,
Eurostat, Rdatasets/agridat). Erster Lauf committed (2026-10-19,
`c426fca`): 9 KM7- + 8 KM9a-Fragestellungen, 9 kuratierte CSVs mit
Metadaten, Rdatasets-Katalog als Suchwerkzeug; Rückverlinkung in
Ressourcen-Matrix und Semesterplänen. Erweiterung (2026-10-19,
`e168d49`): Themenfiles `klima-klimawandel.md` (GISTEMP-Trend,
GeoSphere-Stationen) und `corona-impfmythen.md` (Übersterblichkeit,
Base-Rate-Fehlschluss, Simpson-Paradox) + 3 weitere kuratierte CSVs
(tempanomalien-global, wochensterbefaelle-oesterreich,
covid-impfquote-vs-todesrate) — 12 CSVs gesamt. Dritte Erweiterung
(2026-10-19, `851578a`): Themenfile `datensaetze-im-widerspruch.md`
(statistische Praktiken-Checkliste, 4 Konflikt-Paare) + 3 CSVs
(tempanomalien-zwei-quellen, covid-at-gemeldet-vs-uebersterblichkeit,
arbeitslosigkeit-at-ilo) — 15 kuratierte CSVs gesamt.

**Kuriose Quellen (#36, 2026-10-21):** Themenfile
`kuriose-quellen.md` mit 16 Fragestellungen aus Alltag/Popkultur
(Vornamen, Hunde je Bezirk, Radverkehrszählstellen, Todesursachen,
Wiener-Linien-Takt, Wahlen, Spotify, Pizza, Billboard, LEGO,
Schokoladenduft-RCT, Schokoladenkuchen-DoE, Eurostat Zeitverwendung/
Apfelernte, Alkoholkonsum, JSON-APIs) + Ideen-Parkplatz. 7 neue
kuratierte CSVs mit Metadaten (`vornamen-oesterreich-top100`,
`schokoladenduft-buchladen`, `schokoladenkuchen-bruchwinkel`,
`pizza-verkauf-2015`, `billboard-top100-2000`, `spotify-songs`,
`lego-preise`) — 22 CSVs gesamt; Build `daten/_build/build_data4.R`;
alle per `Rscript` geprüft, Commit `5587a60`.

**Lernplattform (#27):** GitHub Pages liefert nur noch `index.html`, `assets/`
und `unterricht/` (`.github/workflows/pages.yml`, umgestellt von legacy
Branch-Deploy); Kohorten (`4ahwit-*`, `5ahwit`), das Selbststudium und
`lehrplan/` sind raus. Der Navigator `index.html` listet jetzt alle
`unterricht/`-Lessons (SA + KM5–KM7) und keine Kohorten-/Lehrplan-Links mehr.

**lehrplan Fach-/Zweig-Ebene (#21):** Das `lehrplan/`-Root trägt die
Fach-Ebene (`METADATA.md`, `RIS/`, `kompetenzmodule/`, `ressourcen-matrix.md`,
`r4ds-abdeckung.md` — formunabhängig); die Zweig-Ebene `lehrplan/pmm-hwit/`
bündelt Extrakt (`LEHRPLAN.md`), Rechtsstand (`RIS.md`), Klassen-Extrakte und
die Semesterpläne (`jg{3,4,5}-semesterplan-{ws,ss}.md`). Die Unterrichtsebene
führt nur noch flache Einheiten (`KM5-01`, `SA-00…SA-03`); der Ordner
`unterricht/HWIT-PMM/` ist entfallen. Die JG3-Selbststudiums-Map wurde als
`jg3-semesterplan-ws/ss.md` rückgepflegt. Der `lehrplan`-Skill wurde in
opencode-helpers (#92) entsprechend umgebaut (Fach-Ebene vs. Zweig-Ebene,
unterricht ohne Zweig-Fach-Ordner).

## Completed (this cycle)
- [x] 2026-12-27 — **Nachschlage-Seiten + Video-Tipps (#68, Commit
      `1cfb489`).** Generator `Unterlagen/build-ressourcen.py` (+ `--check`),
      `unterricht/ressourcen/{glossar,videos}.html`, Landing-Block +
      „Nachschlagen“ in Sidebar/TOC (`assets/nav.js`, `assets/lesson.css`),
      Video-Tipps in 15 Lessons, Matrix-Pointer auf `videos.html`,
      AGENTS/README/Doku nachgezogen.
- [x] 2026-12-22 — **Lernplattform: ☰ auf der Landing Page öffnet das Menü
      (#67, Commit `0c3d877`).** Null-Schutz in `assets/nav.js`
      (`panelVerdrahten`): beide Zugriffe auf das „andere" Panel prüfen
      `anderes && anderes.dialog && anderes.dialog.open`; Code ab
      `(function () {` byte-identisch mit GRG-SWP. Verifikation: statischer
      Diff leer, headless-Chrome (CDP) lokal (Port 8734) und live auf der
      Pages-URL — Landing-☰ öffnet `#site-nav` (`open` + `:modal`, 18 Links,
      keine Konsolenfehler, Esc schließt, Fokus zurück), KM7-02-Lesson
      regressionsfrei (☰ und ≡, Panel-Wechsel, Esc). Pitfall in PITFALLS.md.
- [x] 2026-12-16 — **Docs-Sidebars + Lesson-Manifest (#65, Commits
      `8ccdd61`, `0bde36c`, `ca4a6ab`).** Neue Assets `lessons.js`
      (Manifest) und `nav.js` (natives `<dialog>`: ☰ Navigation, ≡ TOC mit
      Scrollspy; Pfad-Gating — Landing + `unterricht/` bekommen die
      Navigation, TOC nur bei Manifest-Treffer; `beispiele/<slug>` bekommt
      den Rückweg ohne Sackgasse). Landing-`index.html` rendert aus dem
      Manifest; `check-links.sh` prüft Manifest-Pfade (Existenz, Präfix,
      Gegenprobe); Doku-Sync (AGENTS §2/§3a, CONVENTIONS inkl. #46-Gate
      relativ-only, ARCHITECTURE, DECISIONS-ADR, PITFALLS). Skill-Seite:
      Sub-Issue opencode-helpers #166 (konditionale Listungs-Pflicht,
      200 Tests grün). Verifikation: headless-Chrome-Smoke (Gating
      Landing/SA-08/methodik/Kohorte, TOC 27 Einträge bei SA-08,
      `:modal`-Top-Layer-Beweis, Fokus im Panel), Screenshots 1280/375,
      Manifest-Negativfälle, Gate relativ-only = 0 Treffer,
      `check-links --strict` 0 FAIL (2 dokumentierte WARNs), Pages-Deploy
      geprüft.
- [x] 2026-12-16 — **YouTube-Kanal-Katalog Statistik (#63, Commit
      `3f407da`).** `lehrplan/ressourcen-youtube.md` angelegt (Top 5 +
      Sonderinteresse + deutschsprachige Kanäle + KM-Zuordnung), Pointer in
      der Ressourcen-Matrix ergänzt, `check-links.sh --all` im eigenen
      Bereich grün. Als Sub-Issue von #6 verlinkt.
- [x] 2026-11-25 — **KM7-02: Excel-Handrechnung als bereinigte Kopie (#54,
      Commit `bf47e6c`).** Neue Formel-Tabelle
      `unterricht/KM7-02-chi-quadrat-test/daten/chi-quadrat-explained.xlsx`
      (leere R-Import-Sheets weg, Sheet `chi-quadrat`, Titelzeile, Anteile
      unter H0 als Prozent 3,45 %/96,55 %, gelbe Summenzeile 7,60/0,27,
      Zeile `X² = F7+H7`). `lesson.html` Schritt 2 rechnet jetzt beide
      Spalten vor: Summe „außerhalb" 1,28 + 1,34 + 4,98 = 7,60, zweiter
      Block „in Toleranz" 0,0456 + 0,0480 + 0,1778 = 0,2714, zusammen
      7,6000 + 0,2714 = 7,8714 (R: 7.871), plus Merk-Kasten „beobachtet 0 ⇒
      Beitrag = Erwartungswert". Der Satz „0,05 + 0,05 + 0,18" aus der
      Lesson wurde durch die exakten Werte ersetzt (Rundungsfalle, siehe
      PITFALLS). Issue geschlossen.
- [x] 2026-11-07 — **Quiz-2.1-Sechser-Batch** (#42, Subagent-Batch nach
      Context-Economy-Regel, Commits `8d1d60a` KM5-01 (+aufgabe.md),
      `9dd5a07` KM5-02 (2→10 Fragen), `6c696a6` KM5-03 (+Datenfehler
      choose(36,8)), `2435b74` KM7-04 (20 Fragen), `b255bdb` KM7-05
      (16, Schritt 1 neu), `e555c78` SA-04 (18)): je Lesson ein
      Hintergrund-Subagent mit Spec-File und eigenem Chrome-Port,
      Rückgabe nur Kurzberichte; Hauptsession machte Gegenprobe
      (Struktur-Grep + eigener Klicktest) und Commits. Nebeneffekt:
      opencode-helpers #126 — Context-Economy-Regel jetzt in
      AGENTS.global.md verankert (`5b1b749` dort).
- [x] #38 CLOSED 2026-10-29 — R-Postgres-Toolchain auf think repariert:
      `install.packages("RPostgres")` scheiterte an fehlendem `libpq-dev`
      (`fatal error: libpq-fe.h`, kein `pg_config`). `sudo apt install -y
      libpq-dev` (18.6, Ubuntu 26.04) → `DBI` 1.3.0 + `RPostgres` 1.4.10
      in der User-Lib; Smoke-Test `class(Postgres())` = `PqDriver`,
      `dbGetInfo()` meldet `client.version 18/6`. Vorbereitung für SA-07;
      Pitfall dokumentiert.
- [x] 2026-10-21 — Themenfile `kuriose-quellen.md` (#36, Commit `5587a60`):
      16 Fragestellungen aus kuriosen offenen Daten (F-C1…F-C16) —
      Wien/Österreich (Vornamen, Hunde, Radzählstellen, Todesursachen,
      Öffi-Takt, Wahlen), Popkultur (Spotify, Pizza, Billboard, LEGO,
      Schokoladen-RCT, Kuchen-DoE), Europa (Eurostat Zeitverwendung,
      Apfelernte, Alkohol), API-Spielwiese (SWAPI/PokéAPI/Open-Meteo);
      Ideen-Parkplatz mit 6 weiteren Funken. 7 kuratierte CSVs +
      Metadaten + `build_data4.R` (22 CSVs gesamt); alle Links per
      `curl` 200 (Wien-`gogv`-Downloads am 21.10. temporär 503),
      alle CSVs per `Rscript` eingelesen, Build deterministisch.
- [x] 2026-10-19 — Lektion **SA-04** „Daten einlesen II: die raue
      Wirklichkeit" (#37, Commit `7f70261`): 6 Schritte (readLines-Ritual,
      Preamble/`skip`, NA-Marker/char-Falle, `read_csv2`/`locale`, Excel
      Sheets/„n. gemessen", OGD-Codes + Joins + Aggregatzeilen), 3
      Vorhersage-Aufgaben, 3 typische Fehler, Quiz 8 Fragen (Rotation
      2·0·3·1·2·0·3·1), `aufgabe.md` mit Kontrollwerten (Anomalie 2024 =
      1.28 · LG-Summe 2024 = 45 958 · M3 n = 38), Tages-README-Vorlage,
      Navigator + 6 Glossar-Begriffe. `daten/` mit rohem Übungsmaterial
      (NASA gemeinfrei, StatA CC BY 4.0, 2 writexl-erzeugte Excels,
      Herkunft dokumentiert). Verifikation: R-Blöcke per `Rscript`,
      Live-Server 200er, **Playwright-Klick-Test** (falsch/richtig-
      Begründungen, Theme-Toggle). 🎓-Schutzkonvention ins
      Projekt-README; Lesson-Struktur-Doku überall nachgezogen.
- [x] 2026-10-19 — Projekt `fragestellungen-statistik` erster Lauf (#36, Commit
      `c426fca`): KM7-Map (9 Fragestellungen) + KM9a-Map (8) nach festem Format
      (Frage → Quelle → R-Weg → Aufgabenskizze → UE-Anker → Status); 9
      kuratierte CSVs (Eurostat nrg_pc_204 tidy, Verurteilungsstatistik-OGD
      tidy, AER cps1985/gss7402/houseprices, agridat cochran.factorial/
      chinloy.fractionalfactorial/cochran.latin/cox.stripsplit) je mit
      Metadaten-File, alle per `Rscript` einlesgeprüft; Rdatasets-Katalog
      (3.648 Einträge) in `daten/_index/`; alle externen Links per curl
      verifiziert (200). Ehrlichkeits-Regeln: Observationsdaten ≠
      Versuchsdaten → DoE via agridat, Annahmestichproben/RSM/FM-Instandhaltung
      als 🏭 Eigenmaterial markiert. Rückverlinkung: Ressourcen-Matrix,
      jg4/jg5-Semesterpläne, Root-README. Details: DECISIONS/PITFALLS.
- [x] 2026-10-19 — WÜ-Set für alle drei Klassen gebaut (GRG-PMM-T #5, Commit
      `a224ee0`): 4AHWIT-x 20.10. (Setup, SA-00, R-Basics, ggplot, Git, Block E
      R/R-GUI/RStudio — Live-Stoff vom 13.10.), 5AHWIT 21.10. (Setup, VS Code/
      Workspace, GitHub-Workflow, R-On-Ramp, Chi-Quadrat KM7-02), 4AHWIT-y
      23.10. (Setup, R-Grundlagen, Kennzahlen/Verteilungen, Binomialverteilung
      mit R, sd/var/n−1). Je 35 MC à 4 P + 3 FT à 15 P = 152 P; alle Zahlen per
      `Rscript` gegen `assets/betriebsdaten.csv`/`palmerpenguins` verifiziert.
      Kein Notenschlüssel in den Solutions (Lehrer-Wunsch: nur Punktezahl).
      Vorläufer WÜ 13.10. nie gehalten → GRG-PMM-T #4 geschlossen.
- [x] #34 CLOSED 2026-10-19 — Kohorten-READMEs: kanonische Aufgabenlisten auf
      „neueste oben, keine Lead-in-Zeile" umgestellt (x/y/5ahwit), Commit
      `0ee09e9`; Regel im `homework`-Skill verankert (opencode-helpers #113,
      Commit `7633210`, Issue geschlossen).
- [x] 2026-10-19 — Missing-Pull im GRG-PMM-Klon nachgeholt: `bc91c78` („aufg.",
      Lehrperson-Commit vom 16.10. aus der y-Stunde) war lokal nachzuziehen;
      darin dokumentiert: y arbeitet an KM5-01 (Binomial), Aufgabe „ALLE
      R-Sachen" ins persönliche Repo.
- [x] #33 CLOSED 2026-10-14 — Datenquellen-Sammlung für den Statistikunterricht
      gestartet: neues Top-Level-Verzeichnis `Projekte/datenquellen-statistikunterricht/`
      (`README.md` + erste Quellen-Datei `quellen/femizid-taeter-nationalitaet.md`)
      — Recherche zu „Femizid & Täter-Nationalität": Parlamentsanfragen PA 18374/J
      (PKS 2019–2023, disaggregiert Bundesland × Geschlecht × Alter × Nationalität)
      und PA 453/J (2024), Statistik-Austria-Prävalenzstudie 2021 (inkl. .ods-OGD),
      AÖF-Jahreslisten 2019–2025, BMJ-Studie/Koordinierungsstelle/Eurostat/UNODC;
      alle 24 Links per curl verifiziert (200); Methodik-Kapitel (Nennerproblem,
      kleine n, Simpson, Operationalisierung) als Unterrichtsanschlüsse.
      Root-README-Aufbau-Tabelle um `Projekte/` erweitert. Commit `2c59448`.
- [x] #32 CLOSED 2026-10-13 — Lesson `KM7-05` (Rscript & Kommandozeile): neue
      Prepared Lesson unter `unterricht/KM7-05-rscript-und-kommandozeile/` —
      Lektion = Präsentation, 7 Quizfragen (Rotation 2/0/3/1/2/0/3),
      7 Schritte (Console vs. Terminal, Rscript, frische Session, `-e`,
      `commandArgs()`, Exit-Code, Shebang), Callout „Exit-Code ≠ korrektes
      Ergebnis"; Navigator + 6 Glossar-Begriffe nachgezogen, Code per
      `Rscript` verifiziert. Bewusst kein Fenster-Recap (steht in KM7-04).
- [x] 2026-10-12 — Homework-Discovery PMM (PMMx/PMMy/PMM): README-Retrofit
      `## Aufgaben` (erste Sektion) in `4ahwit-x/` (2 Einträge: HÜ-Kontrolle
      22.9., SA-01 Selbststudium 6.10. → Index-Link auf
      `unterricht/SA-01-datenvisualisierung-ggplot/`), `4ahwit-y/` (4 Einträge:
      18.9. Repo-Anlage, 25.9. Betriebsdaten, 2.10. sd/var+n−1, 9.10.
      OpenCode-Prompt) und `5ahwit/` (2 Einträge: Setup-HÜ 23.9. — Evidenz
      `wiederholungswuensche.md`, KM7-02 Chi-Quadrat 30.9.). Neue
      `Aufgabe.md` in `4ahwit-y/20206-10-09_opencode/` (PROMPT.md/ANSWER.md);
      legacy `hausaufgabe.md` in `5ahwit/2026-09-30-chi-quadrat-test/`
      vollständig belassen. Generierte Aufgabe-Dateien bewusst
      **uncommitted** zur Review.
- [x] #30 CLOSED 2026-10-06 — Folien-Layout: `assets/slides.css` gibt den
      reveal.js-Folien einen schmalen, zentrierten Satzspiegel
      (`--pmm-slide-measure: 1000px`, Grundschrift 32px) wie die
      `lesson.html`-Seiten; alle 11 Präsentationen + Kohorten-Kopie headless
      gegen die 800px-Canvas-Höhe geprüft (max. 778px, keine Kürzung).
- [x] #29 CLOSED 2026-10-06 — Lesson `KM7-04` (RStudio, Projektordner, R-Skripte): neue
      Prepared Lesson (kohortenagnostisch) unter
      `unterricht/KM7-04-rstudio-projekt-und-skript/` — Lektion =
      Präsentation, 5 Quizfragen, Lektüre R4DS Kap. 2 + 6; Navigator-
      Eintrag + Glossar-Begriffe nachgezogen, Code per `Rscript` verifiziert.
- [x] #28 CLOSED 2026-10-06 — Lernplattform-Link (GitHub Pages) ganz oben ins
      `README.md` (SWP/WMC-Stil); Konvention repo-übergreifend in
      `CONVENTIONS.md` festgehalten.
- [x] #27 CLOSED 2026-10-05 — GitHub Pages als Lernplattform: neuer
      `pages.yml` (rsync von `index.html assets unterricht`, legacy
      Branch-Deploy abgelöst), `index.html` auf alle `unterricht/`-Lessons
      umgebaut (SA + KM5–KM7), keine Kohorten-/Lehrplan-Links; README/AGENTS/
      CONVENTIONS nachgezogen
- [x] #24 Quiz-Feedback reparieren: `assets/quiz.js` + `assets/theme.js` mit
      `readyState`-Guard (Loader injiziert die Assets asynchron nach
      `DOMContentLoaded`); `CONVENTIONS.md`-Drift (`.erklaerung`/`.hinweis`
      → `data-grund`/`.feedback`) behoben. Verifiziert per headless Chrome;
      Schwester-Fix in GRG-WMC (#6).
- [x] #21 lehrplan-Umbau: Fach-Ebene (Root) vs. Zweig-Ebene (`pmm-hwit/`);
      `unterricht/HWIT-PMM/` entfernt, Semesterpläne nach `lehrplan/pmm-hwit/`,
      JG3-Semesterpläne angelegt, Pfad-Referenzen + Doku (AGENTS/README/GLOSSAR/
      METADATA/docs/ai) gefixt; #19-Flachlage und #20-Planablage → HISTORY.
- [x] Units `unterricht/HWIT-PMM/{00…03}` → `unterricht/{SA-00…SA-03}`
      (verschoben + umbenannt; Präfix = zuständiges „Fach").
- [x] Lesson-HTMLs 01–03 in die Einheiten (`SA-0X/lesson.html`) überführt;
      Kicker (`Lektion SA-XX`), Links und „Aufgabe"-Abschnitt angepasst.
- [x] Kohorten-`prepared-lessons/` (x/y/5ahwit) gelöscht; alle Verweise
      repo-weit umgebogen (index, READMEs, Semesterplan, km7-verlauf, y-Datums-Lektion).
- [x] Neue Lektion `unterricht/KM5-01-binomialkoeffizient-pascalsches-dreieck/`
      (R-Werte und Quiz-Rotation D·C·B·A·D per `Rscript` verifiziert).
- [x] Skills (lehrplan + create-lesson; eine hardlinkte Datei in
      `opencode-helpers/skills/`) auf neue Ablage, KM-/SA-Präfix,
      Quiz ohne Grenze, 90-min-Pflicht umgestellt.
- [x] Doku: `AGENTS.md`, Root-`README.md`, `docs/ai/ARCHITECTURE.md`/
      `CONVENTIONS.md`/`DECISIONS.md`, `GLOSSAR.md`.
- [x] Struktur-Refactor (#19): zentraler `assets/`, generischer Loader +
      Badge, `prepared-lessons/`, Live-Server/GitHub Pages.

## Pending
- [ ] **Wissensüberprüfung 4AHWIT-x am 2026-10-13** (GRG-PMM-T #4): Exam + Lösungen committed; nach Prüfung reviewen/schließen.
- [ ] **SA-01–SA-03 inhaltlich auf 90 min vertiefen** (Teil der Überarbeitung).
- [ ] **Einstiegstest 4HWIT** korrigieren → Bonus-UE bzw. UE 4–5 anpassen.
- [ ] **Einstiegstest 5HWIT**: DOE-Block + Umwelt-Vorwissen auswerten.
- [ ] JG3 Phase 0: L04 Abschnitt 3 (Poisson) durcharbeiten, dann L04 ✅; danach L05+.

## Notes
- 2026-12-16: R-Installation auf den Schulgeräten durch die Lehrperson
  bestätigt (#14-Restpunkt erledigt; ON-Ramp-Lektionen SA-01–03 damit
  uneingeschränkt lauffähig).
- 2026-11-03: KM7-02-Erklärungen nachgeschärft (`4a5ae13`, #22); die
  Muster stehen jetzt als Abschnitt „Schülerperspektive" im
  create-lesson-Skill (opencode-helpers #123). Quiz-Format-2.0-
  Styling-Rework nachgezogen (`2e2fe73`, #40) — offen bleibt nur der
  manuelle Klick-Check der Lernquizze (HANDOFF).
- 2026-11-01: Ordnername `4ahwit-y/2026-10-09_opencode/` (früher `20206-…`) per
  `git mv` korrigiert, README-Link nachgezogen (#119); die frühere
  „eingefroren"-Regel ist aufgehoben (Pitfall siehe PITFALLS.md).
  `5ahwit/README.md` Sektion `## Hausaufgaben` verweist auf eine
  `hausaufgaben/`-Ablage, die (noch) nicht existiert — Klärung offen.
- R 4.5.x mit `tidyverse`, `palmerpenguins`; Verifikation per `Rscript`
  (Arbeitsverzeichnis = Repo-Root). Betriebsdaten `assets/betriebsdaten.csv`
  (nur M3 hat Ausschuss: 4 von 40 strikt außerhalb bei ±0,15 mm — plus 2
  Teile auf genau 10,15 mm, bei denen die Differenz zu 10 wegen der
  double-Darstellung `0.15000000000000036` ergibt, sodass der Float-Vergleich
  `abs(masse_mm - 10) > 0.15` sie mitzählt; korrekt ist die gerundete
  Differenz `round(abs(masse_mm - 10), 2) > 0.15` = 4 außerhalb; M1/M2
  sauber; KM5-02s „6 von 40" ist ein Szenario, nicht die CSV).
- Postgres-Zugriff in R steht seit 2026-10-29 (`DBI` 1.3.0, `RPostgres`
  1.4.10, `libpq` 18.6 via apt `libpq-dev`) — SA-07 kann gebaut werden.
  Server + Zugang sind bestätigt (`Projekte/boku/`, #37, `0487102`);
  Schema/Join-Graph in `Projekte/boku/joins.md`.
- Nutzung: `./serve.sh` → `http://localhost:8000/`; **kein `file://`** (Firefox).
- Web-Assets: ein Top-Level `assets/`; Bootstrap + Badge generisch (CONVENTIONS).

## Next Session Suggestion
JG3: L04 Abschnitt 3 (Poisson) teachen; SA-01–SA-03 auf 90 min vertiefen;
JG3-Semesterplan-Lektionen (05–15) bauen.
