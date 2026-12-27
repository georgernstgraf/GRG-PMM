---
type: Conventions
title: CONVENTIONS — GRG-PMM
description: Fortlaufende Regeln — Naming, Language, Git, Repo-Struktur, Quizzes, Lernplattform, Assets, Tabellen, Datenquellen
tags: [pmm, konventionen, pages, lessons]
generated: { by: opencode/knowledge-persistence, at: 2026-12-27T12:00:00Z}
verified: { by: opencode/knowledge-persistence, at: 2026-12-27T12:00:00Z }
status: stable
sources:
  - id: issue-68
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/68
    title: Ressourcen auf der Lernplattform erreichbar machen — Video-Kanäle + Glossar, konkrete Video-Empfehlungen pro Lesson
  - id: issue-65
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/65
    title: Lernplattform — Docs-Sidebars, Lesson-Manifest, Landing-Navigator
  - id: issue-46
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/46
    title: Lessons — Repo-Pfade durch deutsche Angaben ersetzen
---

# Conventions

Coding patterns, naming rules, and style agreements for this project.
Follow these without question. Do not deviate unless explicitly told.

## Naming
- Class lesson folders: `YYYY-MM-DD_thema/` (lowercase, hyphens for multi-word names)
- Legal PDFs: `YYYY-MM-DD_BGBl-II-NNN_Anlage-X.XX_…pdf`
- Readable, descriptive names; no abbreviations unless domain-standard

## Language
- Teaching materials: German
- Code comments: German
- Commit messages: German
- AGENTS.md and technical docs: English
- `docs/ai/` knowledge files: English

## Git
- Every commit must reference a GitHub issue number (e.g., `Thema: Beschreibung (#1)`)
- Use the `issue-workflow` skill for all commits
- No commit of temporary files, IDE directories, or binary artifacts
- Office-Lockdateien werden **projektweit** ignoriert (`.~lock.*#` für LibreOffice, `~$*` für MS Excel), nie pfadgenau — echte `.xlsx`-Lehrmaterialien bleiben getrackt (#55)
- Push only the current branch

## Repo Structure
- Legal documents: `lehrplan/RIS/` (RIS law-text PDFs only, ISO-date prefix)
- Knowledge persistence: `docs/ai/`
- Reference materials: `Unterlagen/`
- Long-running projects: `Projekte/<slug>/` mit eigener `README.md`; Datenprojekt-Schema nach `Projekte/fragestellungen-statistik/` (#36): ein File pro KM (`km7.md`, `km9a.md`, …) + `daten/<name>.csv` mit `<name>.md`-Metadaten (Quelle, Lizenz, Stand, R-Einlesen); kuratiertes CSV erst nach `Rscript`-Einlese-Check. Einzelne Quellen-Vertiefungen liegen als eigenes File direkt in `Projekte/` (z. B. `femizid-taeter-nationalitaet.md`)
- Class extracts: `lehrplan/pmm-hwit/4HWIT/`, `lehrplan/pmm-hwit/5HWIT/`
- KM-Steckbriefe (didaktisch): `lehrplan/kompetenzmodule/`
- Each class folder may have its own `README.md`
- UE material style: `docs/stil-leitfaden.md` (R4DS-Stimme, #6)

## Date Format
- All dates in filenames: ISO 8601 (`YYYY-MM-DD`)

## Quizzes & Prüfungsfragen (Answers gut mischen)
Answers in every quiz or exam MUST be well-shuffled. Never leave a predictable
pattern a student could exploit. Specifically:

- **Vary the correct-option position.** The correct letter (A/B/C/D) must cycle
  through all positions across consecutive questions — never cluster on one
  letter (the classic bug: "D is always wrong" or "C is always right").
- **Vary the number of correct answers** in multiple-correct questions (1–4
  correct, not always exactly 3). Include at least a few 1-correct, 2-correct,
  and 4-correct (all correct) questions across a longer exam.
- **Shuffle option order per question**, not just the distractor list. Place
  the single wrong option at different positions (A, B, C, D) across questions.
- **Verify after generation.** For generated exam files, run a consistency
  check (e.g. Python) that the correct-answer positions are distributed across
  A/B/C/D and the correct-count varies — before committing.

Applies to: `knowledge-exam` outputs (Multiple-Correct, `*_solutions.md`) AND
teach-skill lesson quizzes (`quiz.js`, single-correct) in the private self-study workspace (`~/svn/georg/Selbststudium-PMM/`).

## Glossar & UE-Verweise (#6)

- `GLOSSAR.md` (Root) ist die zentrale Abkürzungs-/Begriffsdatei. Neue
  Begriffe bei erster Verwendung dort eintragen (passende Domänen-Tabelle,
  3 Spalten: Begriff | Bedeutung | Kurzerklärung mit Kontext).
- **UE-Verweise immer vollqualifiziert:** `UE n (KMx, Klasse WS/SS)` —
  UE-Nummern sind nur innerhalb eines Semesterplans eindeutig
  (UE 5 in KM7 ≠ UE 5 in KM9a). Einträge ohne konkrete UE (noch nicht
  geplante Semester) nennen nur das KM (`KM8`, `KM9b`).
- Gilt repo-weit: Glossar, Semesterpläne, KM-Steckbriefe, Knowledge-Files.

## Open-Source-Lehrmaterial & Lizenzen (#6)

- **"Link, don't copy".** Lektüre wird immer per URL/Kapitelangabe zugewiesen,
  nie in eigene Dateien kopiert.
- **R4DS 2e = CC BY-NC-ND 3.0.** Eigene Materialien müssen Original-Text auf
  Deutsch sein: die Didaktik (Frage → Ziel → Aufbau → Übung → Fehler →
  Ausblick) wird übernommen, der Buch-Wortlaut nie übersetzt oder adaptiert.
- Verifizierte Lizenzen des Material-Kanons: palmerpenguins CC0 1.0 ·
  ModernDive CC BY-NC-SA 4.0 · Navarro LSR CC BY-SA 4.0 · NIST e-Handbook
  US-Gov (Zitat mit Quellenangabe). Kanon + Abdeckung:
  `lehrplan/r4ds-abdeckung.md`.
- Bei jeder UE, die auf Buchkapitel aufbaut: Lektüre-Box mit
  Kapitel-Verlinkung (englisch) am Folienanfang bzw. Lektionsanfang.

## Kohorten-Ablagen am Repo-Root (#13)
- Klein geschriebene Klassenordner am Repo-Root = Kohorten-Ablagen
  (`5ahwit/`, `4ahwit-x/`, `4ahwit-y/`); GROSSBUCHSTABEN unter
  `lehrplan/pmm-hwit/` (Zweig-Ebene) = Lehrplan-Extrakte. Nie mischen.
- **Kohorten-README `## Aufgaben` (2026-10-19, #34):** Liste läuft **neueste
  oben** (absteigend nach ISO-Datum), **ohne Lead-in-Zeile** — `## Aufgaben`
  und direkt darunter der erste Eintrag. Kanonische Regel im `homework`-Skill
  (opencode-helpers #113); bestehende aufsteigende Listen einmalig komplett
  drehen, einzelne Einträge nie umformulieren oder löschen.
- Kohorten-Teilungen großer Klassen: Suffix `-x`/`-y`.
- Kohorten-Dirs dürfen nur kohorten-spezifisches Material halten;
  gemeinsames Material bleibt unter `unterricht/` (vorbereitete Einheiten)
  bzw. `lehrplan/pmm-hwit/` (Semesterpläne).
- **Master/Kopien-Modell (#14):** `unterricht/` hält die Master-Einheiten
  (`lesson.html` = Lektion und Präsentation in einem, `aufgabe.md`) —
  Kohorten-Abweichungen werden als **Kopien im Kohortenordner** gepflegt
  (z. B. `hausaufgaben/`), Master-Dateien werden nie direkt angefasst.
- Teach-Workspace-Layout: 4ahwit-x/y halten die Workspace-Dateien am
  Ordner-Root (MISSION, RESOURCES, NOTES); 5ahwit nutzt das SWP-Muster
  (nach `GRG-SWP/3ahwii/teach/`): alles unter `teach/`
  (`MISSION.md`, `RESOURCES.md`, `NOTES.md`, `reference/`,
  `learning-records/`) plus Klassenhub-README mit UE-Tabelle.
- **Lektionsablage (2026-09-28, #20; aktualisiert 2026-10-19, #37;
  Umbau 2026-11-02, #40):**
  vorbereitete (undatierte) Einheiten liegen **flach** unter
  `unterricht/` als `<PREFIX>-<NN>-<slug>/` (`KM<#>` =
  Kompetenzmodul, `SA` = schulautonom; `<NN>` läuft pro KM) mit
  `lesson.html` (zugleich Präsentation, kein separater Foliensatz) und
  `aufgabe.md` (Beispiel 1–3, je ≥ 2 Teilaufgaben); eine
  Tages-README-Vorlage gibt es **nicht** mehr — die Lehrperson pflegt das
  Kohorten-README selbst. Optionaler `daten/`-Unterordner für
  Schüler-Downloads (nur `unterricht/` wird deployt; Übungs-Rohmaterial
  bleibt roh, 🎓). Semesterpläne bleiben in `lehrplan/pmm-hwit/`; die
  Kohorten-`prepared-lessons/` wurden aufgelöst. Terminierte/abgehaltene
  Lektionen liegen im Datums-Ordner
  `<klasse>/YYYY-MM-DD__thema/lesson.html`; das README dazu schreibt die
  Lehrperson.
- **Lesson-Nachtrag `beispiele/<slug>/` (2026-11-27, #56):** Eine gebaute
  Lesson darf **nachträglich** um Zusatzbeispiele/Projekte erweitert werden.
  Ablage ist dafür **ein** fester Slot je Lesson:
  `unterricht/<LESSON>/beispiele/<slug>/` — self-contained mit eigener
  `README.md` (Auftrag, Ausführung, erwartetes Ergebnis), eigenem `daten/`
  (inkl. `daten/README.md`: Quelle, Stand, Lizenz) und bei R zusätzlich
  `.here` (ankert `here::here()` im Projekt) sowie `runbook.R` mit
  `source(here::here("R", "01_….R"))`. Es gilt die **Hellwig-Regel:**
  *installationsfrei → darf in die Lesson, installierbar → muss nach
  `Projekte/<km#>-<NN>-<slug>/`.* Installationsfrei heißt: nur Skripte
  (R/Python/SQL) + Daten + Markdown, **keine** Manifeste (`package.json`,
  `renv.lock`, `requirements.txt`), kein Build, kein Server. Der Slot ist
  **verlinkungspflichtig**: ein Satz + relativer Link in `lesson.html`, ein
  Aufgabenblock in `aufgabe.md`; die Listung der Lernplattform (Manifest
  `assets/lessons.js` bzw. Root-`index.html`) bleibt unverändert — der Slot
  ist Zusatzprojekt, keine Lesson. Keine fremden PDFs ins Repo —
  nur Fakten-CSVs plus Quellenlink im `daten/README.md`; keine
  personenbezogenen Daten. Ein Nachtrag braucht **keine neue Entscheidung**,
  nur die Checkliste in `DECISIONS.md` („Nachträge zu Lessons").
  Eine HTML-Seite im Slot (z. B. `methodik.html`) nutzt den gemeinsamen
  Bootstrap und das Quiz-Format 2.1, ist von der `README.md` des Slots, aus
  `lesson.html` und aus `aufgabe.md` verlinkt und bleibt aus Navigator und
  Manifest; `assets/nav.js` gibt ihr nur die Navigation als Rückweg — kein
  TOC und keine Manifest-Markierung (#65).
  ihre Zahlen sind statisch und werden vor dem Commit gegen einen frischen
  Skript-Lauf geprüft (#57, 2026-12-04).
- **lehrplan-Ebenen (2026-09-29, #21):** **Fach-Ebene** am `lehrplan/`-Root =
  `METADATA.md`, `RIS/`, `kompetenzmodule/` (KM-Steckbriefe) und KM-keyed
  Ressourcen (`ressourcen-matrix.md`, `r4ds-abdeckung.md`) — formunabhängig.
  **Zweig-Ebene** `lehrplan/pmm-hwit/` = `LEHRPLAN.md`, `RIS.md`, Klassen-
  Extrakte, Semesterpläne. Die Unterrichtsebene trägt **keine** Zweig-Fach-Ebene.
- Lektionen sind self-contained HTML ohne CDN-Abhängigkeiten (Offline-fähig
  auf Schul-Laptops); Quiz-Antworten mit gleicher Wortzahl.
- Quiz-Richtige-Position rotiert (CONVENTIONS Answer-Shuffling gilt auch
  für Kohorten-Lektionen und alle Prepared Lessons).
- Hell/Dunkel-Umschalter über das gemeinsame `assets/theme.js` (alle
  Klassen-Lektionen). Kohorten-spezifische Aufhol-/Recap-Lektionen dürfen
  direkt in der Zielkohorte entstehen (im README kennzeichnen).

## Lernplattform (GitHub Pages, #27, 2026-10-05)
- **Deployter Pfad-Bestand ist die einzige referenzierbare Welt (#46, 2026-11-08):** Lesson-Seiten
  (`index.html` + `unterricht/`) dürfen nur auf Pfade zeigen, die im Pages-Artefakt liegen
  (aktuell 45 Dateien: `index.html`, `assets/`, `unterricht/`). Pfade zu `lehrplan/`,
  `Projekte/`, `docs/`, `Unterlagen/` lösen auf Pages nie auf (404).
  Prüfung vor dem Commit: `grep -rE 'lehrplan/|Projekte/|docs/|Unterlagen/' unterricht --include='*.html' | grep -vE 'https?://'` → 0 Treffer (nur relative Pfade zählen; Zeilen mit externen URLs sind legitime Fremdverweise — Baseline waren 3 Treffer, 2026-12-16, #65); nach dem Deploy Link-Sweep gegen Pages (0 × 404).
- GitHub Pages ist die **Lernplattform**: veröffentlicht wird **nur `unterricht/`**
  (+ zentrales `assets/` + Navigator `index.html`) über
  `.github/workflows/pages.yml` (rsync). Kohorten-Ordner (`4ahwit-*`, `5ahwit`),
  `lehrplan/`, `Unterlagen/` usw. werden **nicht** deployt.
- **Lesson-Manifest als Single Source of Truth (#65, 2026-12-16):** Die Root-`index.html`
  listet nichts mehr von Hand — sie ist die Landing Page; `assets/nav.js` rendert
  ihre Liste aus dem Manifest `assets/lessons.js` (je Lesson `path`/`title`/
  `blurb`/`group`, ein Pfad pro Zeile — grep-freundlich für `check-links.sh`;
  Gruppen mit Label/Reihenfolge in `window.SITE.lessonGroups`). Neue Lessons
  werden im selben Commit **im Manifest** eingetragen (nur `unterricht/`-
  Ziele; Gruppen ergänzen, nicht umsortieren). Der bisherige „im Navigator
  eintragen"-Weg gilt nur noch in Repos ohne Manifest (Skill-Regel
  „Repo-Konvention gewinnt", opencode-helpers #166).
- **SA-Blöcke nach Thema, nicht nur nach Präfix (#57, 2026-12-04):** Der Block
  „SA — Schulautonom: R-Grundlagen" führt SA-00–SA-04 (R-Toolchain). Lessons ohne
  R-Toolchain-Thema kommen in den eigenen Block
  „SA — Schulautonom: Daten, Recht & Gesellschaft" (erster Eintrag: SA-08). Die
  SA-Nummer läuft über beide Blöcke fort; SA-05–SA-07 sind für die
  Datenaufbereitungs-Reihe (#37) vorgemerkt.
- **README-Top-Link (#28, 2026-10-06):** Jedes Unterrichtsrepo verlinkt die
  Lernplattform ganz oben im Projekt-`README.md` als Blockquote
  `> **Lernplattform (GitHub Pages):** <URL> — veröffentlicht werden nur die
  vorbereiteten Lektionen aus [\`unterricht/\`](../../unterricht/) …` (Stil GRG-SWP/
  GRG-WMC; GRG-INFI nutzt eine kompaktere Variante). Gilt repo-übergreifend
  für alle Unterrichtsrepos, nicht nur GRG-PMM.

## Shared Assets & HTML-Bootstrap (#19, 2026-09-27)
- **Genau ein** Top-Level-Ordner `assets/` im Repo. Keine eigenen
  `assets/`-Ordner in Kohorten/Workspaces mehr; CSS, JS und Datensätze
  (`betriebsdaten.csv`) liegen dort.
- Jede HTML-Seite trägt im `<head>` die **generische Inline-Bootstrap**, die
  die Ahnen-Verzeichnisse abläuft und `assets/loader.js` findet. Der Loader
  leitet den Root aus seiner eigenen URL ab (kein Repo-Name im Code) und
  injiziert `data-css`/`data-js` sowie immer `site.js`, `tables.js`,
  `github-pages-link.js`, `lessons.js` und `nav.js` (Daten vor Logik, #65).
- Jede Seite trägt den Badge „Auf GitHub Pages ansehen" (fixiert,
  `no-print`); die Basis-URL steht einmalig in `assets/site.js`.
- **Nicht-Asset-Links bleiben relativ** und dürfen nicht über `<base>` oder
  root-absolute Pfade geführt werden.
- Nutzung ausschließlich über den **Live-Server** (`./serve.sh`) oder
  GitHub Pages — **kein `file://`** (Firefox blockiert `file://`-Subressourcen
  aus Eltern-/Geschwisterverzeichnissen; siehe PITFALLS).
- Quiz-Markup ist vereinheitlicht (Format 2.1, #42): `<div class="quiz"
  data-titel="Quiz: <thema-slug>">` mit je Frage `<fieldset class="frage">`,
  Frage im `<legend class="frage-text">`, vier Checkbox-Optionen in
  `.optionen` (lesson-präfixierter `name`, je Option `data-grund`). Die
  Lösungsmenge steht **je Option** als `data-richtig` am Input — **kein
  `data-loesung`, keine Positionskodierung**: `quiz.js` mischt die
  Optionen beim Laden (Fisher-Yates), Reihenfolge und `value` sind
  bedeutungslos. **Keine Stufen** (`data-stufe`, `niveau`) und **kein
  Show-Modal**; ein „Überprüfen"-Button je Frage, Infokugel je Option,
  Färbung je Option, versteckte `aria-live`-Statuszeile.
  **Infokugel-Bedienung:** Desktop öffnet per Hover (`pointerenter` mit
  `pointerType === "mouse"`), Touch per Tap — der Tap toggelt und lässt die
  Blase offen (zweiter Tap oder Tap daneben schließt). Tastatur öffnet über
  `:focus-visible`. Kein `mouseenter`/`mouseleave` mehr (siehe PITFALLS,
  Touch-Doppeleffekt), keine Long-Press-Variante: die Begründungen sind
  mehrzeilig und müssen ohne gehaltenen Finger lesbar sein. Auf Touch
  (`@media (hover: none)`) ist die Kugel größer (1.75rem) und hat eine
  unsichtbare Trefferfläche (2.5rem × 2.25rem), Desktop bleibt bei 1.25rem.
  Der Radio-Altmodus bleibt in `quiz.js` für alte Kohorten-Kopien lesbar,
  wird aber nicht mehr neu gebaut.
- Initialisierung in über `loader.js` geladenen Skripten (`quiz.js`,
  `theme.js`, `tables.js`, …) läuft über einen **`readyState`-Guard**, nicht
  über einen bloßen `DOMContentLoaded`-Listener:
  `if (document.readyState === "loading") { document.addEventListener("DOMContentLoaded", start); } else { start(); }`
  — der Loader injiziert die Skripte asynchron nach dem Parsen (siehe PITFALLS).

## Tabellen (#44, 2026-11-08)

- **Volles Gitter:** `th`/`td` tragen `1px solid var(--line)`, die Kopfzeile
  ist mit `var(--code-bg)` hinterlegt und mit `2px solid var(--muted)`
  abgesetzt; mobil (≤480px) kompaktere Zellen. Kein Zebra-Streifen.
- **Querscroll nur in der Tabelle:** `assets/tables.js` (vom Loader auf
  jeder Seite geladen) hüllt jede `<table>` in `div.tabelle-scroll`.
  Die Hülle scrollt waagrecht (`overscroll-behavior-x: contain`), die
  Tabelle behält ihre natürlichen Spaltenbreiten:
  `width: max-content; min-width: 100%; max-width: 150%`. Der Deckel bei
  150 % verhindert, dass textlastige Tabellen mehrere Bildschirme breit
  werden — sie brechen dann um.
- **Nie die Seite scrollen lassen:** Eine überbreite Tabelle darf
  `documentElement.scrollWidth` nicht vergrößern; sonst verkleinert der
  mobile Browser die ganze Lesson (Schrift!) und rechts bleibt ein leerer
  Streifen (siehe PITFALLS). Prüfbefehl-Skizze: bei 360 px Breite muss
  `documentElement.scrollWidth === window.innerWidth` gelten.
- **Affordanz:** `.tabelle-scroll.ist-breit` (nur wenn wirklich scrollbar)
  malt einen Randschatten und setzt `tabindex="0"` + `role="region"` —
  Android zeigt Scrollbalken nur während des Scrollens. Nicht scrollende
  Tabellen bekommen keinen Tab-Stopp.
- **Druck:** `@media print` setzt `display: table`, `width: 100%`,
  `overflow: visible` und dunklere Linien (`#8a8a8a`) — sonst schneidet der
  Querscroll die rechten Spalten ab.
- Die Selbststudium-/Referenzseiten (privat in `~/svn/georg/Selbststudium-PMM/`)
  nutzen ihren eingefrorenen `assets/style.css`-Abzug mit einfachen
  Trennlinien; das Gitter gilt nur für die Lernplattform.

## Abgedruckter Code-Output (#53, 2026-11-20)

- **Der gezeigte Output muss aus dem gezeigten Code stammen** — wörtlich aus
  einem echten Lauf, nie aus dem Gedächtnis und nie „schöner" formatiert.
  Fundstelle #53: `aufgabe.md` druckte unter `tab` eine Zeile `Sum 4 112`,
  die nur `addmargins()` erzeugt; die 112 wurde daraufhin für die Gesamtzahl
  gehalten.
- **Kreuztabellen-Beispiele zeigen die Randsummen** (`addmargins(tab)`) und
  benennen die Gesamtsumme im Eck ausdrücklich („116 — nicht 112"). Der
  Chi-Test rechnet mit allen auswertbaren Fällen; die NA-Fälle fehlen in der
  Tabelle, sie werden nicht „abgezogen" — `table()` lässt sie weg.
- Die führende Leerzeile der R-Ausgabe (bei `print()` einer Tabelle) wird beim
  Abdruck weggelassen, der Rest ist zeichengleich.

## Folien / reveal.js — BEENDET (#42, 2026-11-07)

> Alle `praesentation.html`-Dateien sind gelöscht, `assets/slides.css`
> entfernt. Die `lesson.html` ist die einzige Präsentationsform
> (Grundregel 6); Seeleute, die alte Foliendateien suchen, finden sie in
> der Git-Historie. Kein reveal.js, kein CDN, keine Folien-Links im
> Navigator.

## Offene Daten beschaffen (#36)
- **data.gv.at ist seit dem Portal-Umbau eine SPA:** Die alte
  CKAN-API (`/katalog/api/3/action/package_search`) liefert HTML.
  Katalogsuche über `https://www.data.gv.at/api/hub/search/search?q=<begriff>`
  (Parameter heißt `q`, nicht `query`), Details je Datensatz über
  `/api/hub/search/datasets/<id>` — dort stehen `distributions` mit
  `access_url`, Format und Lizenz.
- **Statistik Austria OGD:** Datensatz-Code aus dem Katalog
  (`https://data.statistik.gv.at/web/catalog.jsp`), Daten-CSV unter
  `https://data.statistik.gv.at/data/<CODE>.csv`, Dimensions-Files unter
  `.../<CODE>_C-<DIM>-0.csv` (Semikolon, kodierte Codes).
- **Rdatasets-Kopien:** kuratierte CSVs aus Rdatasets werden 1:1
  übernommen (Original-Spaltennamen inkl. `rownames`); die
  `<name>.md`-Metadaten nennen Paket, Lizenz, Original-URL und
  Kontrollwerte. Kein Umbenennen — sonst brechen Doku-Links und
  `Rscript`-Vergleiche.

## Datenbank-Zugang (psqlx, #37, 2026-10-29)
- **Ein Wrapper pro Datenbank-Projekt:** `Projekte/boku/psqlx` sourcet die
  `.env` im eigenen Ordner (`PSQLX_ENV` überschreibt den Pfad) und
  `exec`t `psql --no-password "$@"` — kein Argument-Parsing, keine
  eingebetteten Zugangsdaten, keine Connection-URI im Skript.
- **Zugangsdaten nur in `.env`** (`PG*` + Alias `READONLY_DB_PASSWORD`),
  mode 600, `.env` global in der Root-`.gitignore` (public repo). Doku
  nennt Variablennamen, nie Host oder Account.
- **Read-only ist doppelt gesichert:** Account-Rechte + `PGOPTIONS=-c
  default_transaction_read_only=on`; `PSQLX_RW=1` hebt nur die
  Session-Sperre auf (ohne Schreibrechte am Account bleibt es read-only).
- **Immer `PGCONNECT_TIMEOUT` setzen** (im Wrapper: 10 s): ohne Timeout
  hängt libpq bei einem toten Host unbegrenzt, statt schnell zu scheitern.
- **SQL-Beispiele in `joins.md` werden vor dem Commit ausgeführt**, nicht
  nur geschrieben — bei nicht erreichbarem Server ersatzweise gegen einen
  Wegwerf-Datenträger (`BEGIN; create temp table …; ROLLBACK;`), damit
  Syntax und Spaltenauflösung belegt sind.
- **Schema-Erkundung liefert nach `joins.md`:** FK-Graph aus
  `pg_constraint`, Kardinalitäten per `count(*)`-Gegenprobe (INNER-JOIN
  muss die Basistabelle verlustfrei reproduzieren), dazu eine
  Fallstricke-Tabelle. Neue Erkenntnisse gehören dort hin, nicht in
  Chat-Protokolle.
- **bash-Wrapper werden mit `shellcheck` geprüft**, bevor sie committet
  werden (`shellcheck psqlx` muss still bleiben).
- **R-Skripte parsen `.env` nicht** — sie erwarten exportierte `PG*`-Variablen
  (`source .env && Rscript …`) und brechen mit Hinweis ab, wenn eine fehlt.
  Asymmetrie bewusst: `psqlx` sourcet selbst, R-Skripte nicht.
- **R-Skripte rendern nur mit `OUT=`** (ggsave) oder interaktiv (RStudio);
  in einer `Rscript`-Session ohne `OUT` wird nichts geschrieben, damit kein
  `Rplots.pdf` im Arbeitsverzeichnis landet.
- **Rückgabewerte aus SQL vor dem Plotten typisieren:** `count(*)` kommt als
  `integer64`, `as.numeric()` verhindert stille Formatierungsfehler.

## Lesson-Sprache: deutsche Angaben statt Repo-Pfade (#46, 2026-11-08)
- Repo-interne Pfade erscheinen auf Lernplattform-Seiten **nie** — nicht als Link,
  nicht als Pfad, nicht als `<code>`; stattdessen deutsche, für Schüler:innen lesbare Angaben.
- Kanonische Formulierungen: `lehrplan/pmm-hwit/jgN-semesterplan-{ws,ss}.md` →
  „Semesterplan <N>. Klasse, <Winter|Sommer>semester“ (das Wort „Semesterplan“ nicht
  doppeln, wenn es im Satz schon steht); `lehrplan/kompetenzmodule/kmN.md` →
  „KM<N>-Steckbrief“; interne Bau-Skripte → „Bau-Skripte hinter den Übungsmaterialien“.
- Jahrgangsangaben in Lesson-Prosa: „3./4./5. Klasse“ („4. Jahrgang“ ist ebenfalls
  etabliert) — **keine** `JG<N>`-Kürzel auf Lernplattform-Seiten.

## Nachschlage-Seiten & Video-Tipps (#68, 2026-12-27)
- **Quellen bleiben Markdown, Seiten werden generiert:**
  `GLOSSAR.md` und `lehrplan/ressourcen-youtube.md` sind die kanonischen
  Quellen; `Unterlagen/build-ressourcen.py` erzeugt daraus
  `unterricht/ressourcen/glossar.html` und `unterricht/ressourcen/videos.html`.
  Generierte Seiten **nie direkt bearbeiten** — Quelle ändern, dann
  `python3 Unterlagen/build-ressourcen.py` laufen lassen;
  `python3 Unterlagen/build-ressourcen.py --check` muss grün sein.
- Die beiden Ressourcen-Seiten sind **keine Lessons**: kein Eintrag in
  `assets/lessons.js`, kein `lesson.html`-Name. Verlinkt werden sie fest
  über `assets/nav.js` (Sidebar + TOC-Panel, „Nachschlagen“) und über den
  statischen Block auf `index.html`.
- **Video-Tipp in einer Lesson:** genau ein konkretes Video aus einem
  Kanal des Katalogs, direkt verlinkt (`https://www.youtube.com/watch?v=…`),
  mit Titel, Kanal und Ein-Satz-Begründung im Lektüre-Callout; URL vor
  dem Eintrag per oEmbed verifizieren. Nur eintragen, wenn das Video
  wirklich passt — sonst lieber keiner. Keine Kanal-Listen in Lessons.
- **Ausnahme zur Lesson-Sprache (#46):** Die generierten
  Nachschlage-Seiten geben ihre Markdown-Quellen 1:1 wieder und dürfen
  daher Repo-Pfade wie `lehrplan/…` oder `unterricht/…` enthalten.
