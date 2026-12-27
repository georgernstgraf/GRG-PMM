---
type: Handoff
title: HANDOFF — GRG-PMM
description: Offene Aufgaben — was die nächste Sitzung zuerst erledigen muss
tags: [pmm, handoff]
generated: { by: opencode/knowledge-persistence, at: 2026-12-27T12:00:00Z}
status: stable
sources:
  - id: issue-66
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/66
    title: KM5 Binomial — drei Voraussetzungen explizit lehren + Schätzwert-Aspekt ergänzen
  - id: issue-65
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/65
    title: Lernplattform — Docs-Sidebars, Lesson-Manifest, Landing-Navigator
---
# Handoff

## Open Tasks

### Dunkelmodus: Link-Kontrast in allen Lessons zu schwach (#66)
**Priority:** low (Lesbarkeit, betrifft alle Lessons)
**Context:** `assets/lesson.css` setzt keine eigene `a`-Farbe; im
Dunkelmodus fallen Links deshalb auf die Browser-Default-Farbe zurück
(Kontrast ca. 3,5:1 gegen `--paper #1b1b18`, unter WCAG AA 4,5:1). Betrifft
alle Lessons der Lernplattform, nicht nur #66; im #66-Smoke aufgefallen.
**Action:** Eine gemeinsame `a`-Farbe für `:root[data-theme="dark"]` in
`assets/lesson.css` ergänzen (z. B. helles `--accent`-Derivat mit ≥4,5:1)
und den Kontrast einmal per CDP über eine Lesson messen.

### Beamer-Sicht Schritt 6 (Parameter vs. Schätzwert) vor dem ersten Einsatz (#66, Issue geschlossen)
**Priority:** medium (vor dem ersten Einsatz im Unterricht)
**Context:** Der neue Abschnitt „Schritt 6 — Parameter vs. Schätzwert: p und p̂"
in KM5-02 wurde per Headless-Chrome-Smoke und statischem Beamer-Check geprüft
(Quiz-Klick, Dunkelmodus, 360-px-Overflow, TOC, Druck, p̂-Rendering). Die
Sicht am echten Beamer — projizierbare Schriftgröße, Kontraste, das
p-Dach (p̂) mit Combining Circumflex — kann nur die Lehrperson beurteilen.
**Action:** Seite vor dem ersten Einsatz am Beamer ansehen; auffällige
Abweichungen als Folge-Task melden.

### KM5-02 Aufgabe 5a / KM5-03 lesson.html:36–41 — Float-Vergleich und 6-vs-4, Hinweis-Callout wie in SA-03 (#66, Issue geschlossen)
**Priority:** medium
**Context:** `abs(masse_mm - 10) > 0.15` auf `assets/betriebsdaten.csv` zählt
die beiden 10,15-mm-Teile mit (die Differenz `10.15 - 10` ergibt wegen der
double-Darstellung `0.15000000000000036`) → 6 statt 4 außerhalb (DECISIONS
#42: 10,15 mm ist in Toleranz; Float-Falle in PITFALLS). KM5-03
(`lesson.html:36–41`) rechnet mit 4 von 40 außerhalb, KM5-02 Aufgabe 5a mit
den 6 aus dem Float-Vergleich; „6 von 40" in KM5-02 ist das Szenario der
Einstiegsfrage.
**Action:** Aufgabe 5a auf `round(abs(masse_mm - 10), 2) > 0.15` (ergibt 4)
umstellen und den Widerspruch 6-vs-4 zwischen KM5-02 und KM5-03 klären;
Hinweis-Callout wie in SA-03 ergänzen. Eigener Folge-Task, nicht Teil von #66.

### SA-08 „Wer darf die Daten sehen?“: offene Punkte nach dem Bau (#57, Issue geschlossen)
**Priority:** medium (vor dem ersten Einsatz im Unterricht)
**Context:** Lesson gebaut und nach Blindprobe korrigiert (`7373f47`, `c92b766`).
Offen: (a) Browser-Prüfung — Quiz-Klickablauf, Dunkelmodus, Beamer-Darstellung
und die Docs-Sidebars (#65: ☰/≡ öffnen/schließen, Scrollspy-Markierung,
Drawer bei Handy-Breite) wurden nie interaktiv im echten Browser angesehen; (b) zwei Stellen bleiben bewusst offen, weil das
Recherche-Dossier sie nicht belegt: was Art. 10 EMRK schützt, und ob die
„Polizeiliche Anzeigenstatistik" eine andere Statistik ist als die
„Polizeiliche Kriminalstatistik" aus KM7-02; (c) der Zeitstrahl beginnt erst
1978 (Verschwiegenheitspatent 1793, Amtsgeheimnis 1925, erste Sitzung der
Datenschutzkommission 1979 unbelegt); (d) der Block zur Kriminalstatistik in
Schritt 8 (47,7 % ausländische Staatsbürger unter den Tatverdächtigen,
Polizeiliche Anzeigenstatistik 2025) ist politisch heikel und von der
Lehrperson vor dem Einsatz zu sichten.
**Action:** (a)–(c) bei Gelegenheit nachziehen, (d) mit der Lehrperson klären.
Der tote EDPS-Link im Zeitstrahl (`https://www.edps.europa.eu/node/14752_de`,
HTTP 500) ist 2026-12-16 durch die EDPB-EDPS-Stellungnahme selbst ersetzt
(`edpb.europa.eu`, Joint Opinion 2/2026) — `check-links.sh --strict` ist
wieder grün. Dossier und Auftragsdateien lagen in `/tmp/pmm-57/` (flüchtig).

### `methodik.html` des Femizid-Projekts: Sichtung und Browser-Prüfung vor dem Einsatz (#57, Issue geschlossen)
**Priority:** medium (vor dem ersten Einsatz im Unterricht)
**Context:** Die Seite `unterricht/KM7-02-chi-quadrat-test/beispiele/femizide/methodik.html`
(`9677e39`) zeigt Raten von Tatverdächtigen je Staatsangehörigkeit — bewusst
mit Intervallen, Nenner und Grenzen, aber politisch sensibel. Geprüft sind
alle Tabellenzahlen gegen die Ausgabedateien und alle Quiz-Markierungen
(Blindprobe). Nicht geprüft: Darstellung im Browser (Quiz-Klickablauf,
Dunkelmodus, Beamer, schmales Leerzeichen als Tausendertrennzeichen).
**Action:** Vor dem Einsatz im Unterricht lesen; bei Änderungen an Skripten
die Zahlen auf der Seite mit einem frischen `Rscript runbook.R` nachziehen.

### Femizid-Projekt: zwei Entscheidungen der Lehrperson (#57, Issue geschlossen)
**Priority:** low
**Context:** (a) `daten/herkunft-mapping.csv` führt die Schweiz als
Drittstaat, die Statistik Austria in der Gruppe EU-, EFTA-Staaten. Die
Tafeln aus Schritt 04 und die Raten aus Schritt 07 folgen damit
unterschiedlichen Regeln. Nicht geändert, weil sich sonst die Ergebnisse
der Tafeln 1 und 3 ändern (X² 13,678 / 5,2967 stehen in Lesson, Aufgabe und
`STATE.md`). (b) Die PKS-Beilage endet 2023; die Zeitreihe in Schritt 09
hat für 2024/2025 nur AÖF-Werte.
**Action:** (a) Regel festlegen und Mapping oder Doku anpassen;
(b) bei Bedarf neuere Beilage beschaffen (`daten/_build/build_pks.py`).

### Rechner claw: `/tmp/opencode` nicht schreibbar, `odfpy` fehlt (Host-Thema)
**Priority:** low
**Context:** Beobachtet 2026-12-04 auf claw: `/tmp/opencode` gehört dem User
`catchlogx` (sticky bit), für `georg` nicht beschreibbar — die
Agent-Umgebung nennt den Ordner trotzdem als Arbeitsverzeichnis. Gearbeitet
wurde unter `/tmp/pmm-57/`. Außerdem ist `odfpy` nicht installiert; das
bestehende `daten/_build/build_nenner.py` im Femizid-Projekt braucht es (das
neuere `build_nenner_land.py` kommt mit der Standardbibliothek aus).
**Action:** Gehört in die Host-Kenntnisse unter `~/svn/georg/docs/ai/`
(dort eintragen); dort klären, ob `/tmp/opencode` für `georg` geöffnet oder
der Hinweis in der Umgebung korrigiert wird.

### `chi-quadrat-explained.xlsx` liegt im Lesson-Root statt in `daten/` (#54)
**Priority:** low
**Context:** `lesson.html` verlinkte `daten/chi-quadrat-explained.xlsx`,
die Datei liegt aber direkt in `KM7-02-chi-quadrat-test/` — auf der
Lernplattform war das ein 404. Der Link zeigt seit 2026-11-27 auf den
tatsächlichen Ort; **verschoben** wurde die Datei nicht, weil sie beim
Bearbeiten in LibreOffice geöffnet war (`soffice`, Lock-Datei aktiv).
**Action:** Wenn niemand mehr daran arbeitet: `git mv` nach `daten/` und den
Link in `lesson.html` zurückdrehen — dann stimmt die Ablage wieder mit der
Konvention „Schüler-Downloads nach `daten/`" überein.

### Lektionsserie Datenaufbereitung: SA-05–SA-07 (#37)
**Priority:** medium (Reihe läuft nach Bedarf, eine Lesson pro Sitzung)
**Context:** SA-04 gebaut (`7f70261`). Offen: **SA-05** JSON & APIs
(`jsonlite`, Eurostat/OGD live, echte API-Rohantworten als Übungsmaterial —
Kopien liegen in `/tmp/opencode/`, ggf. frisch ziehen), **SA-06**
Aufbereitung `unlist()` & Konvertieren (JSON-STAT → tidy, Technik aus
`daten/_build/build_data.R` als Lernstoff), **SA-07** Postgres
(`DBI`/`RPostgres`, echter Schul-Server laut Lehrer-Angabe). Format:
neues Lesson-Layout (`lesson.html` = Präsentation, `aufgabe.md`,
Vorlage, optionaler `daten/`-Ordner, 🎓 Rohmaterial bleibt roh).
Materialbasis: echte (raue) Projektdaten.
Toolchain für SA-07 steht seit 2026-10-29 (#38): `libpq-dev` installiert,
`DBI` 1.3.0 + `RPostgres` 1.4.10 in der User-Lib, `Postgres()`-Smoke-Test
grün. **Datenzugang geklärt (2026-10-29, `0487102`):** Server erreichbar,
read-only Account, Schema + fertige Joins in `Projekte/boku/joins.md`,
Erkundung per `Projekte/boku/psqlx` (sourcet `.env`). Für SA-07 noch zu
tun: Lesson inkl. `daten/`-Ordner bauen — der Join-Graph aus `joins.md`
ist der Lernstoff (siehe auch #37-Kommentar vom 2026-10-29).

### Fragestellungen-Statistik (#36) — Weiterführung nach erstem Lauf
**Priority:** low (Langprojekt, kein Termin)
**Context:** Erster Lauf (KM7+KM9a) ist committed (`c426fca`); Themen
Klima/Klimaerwärmung und Impfungen/Corona-Mythen sind ergänzt
(`e168d49`: klima-klimawandel.md, corona-impfmythen.md + 3 CSVs, 12
kuratierte CSVs gesamt). Vierte Erweiterung (`5587a60`, 2026-10-21):
`kuriose-quellen.md` (F-C1…F-C16) + 7 CSVs (22 gesamt);
`build_data4.R`. Offen: Eigenmaterial-Blöcke
(Annahmestichproben ISO-Tabellen/Simulation, RSM-sequenziell,
FM-Instandhaltung), Eurostat-CSVs vor Unterricht frisch ziehen
(`lastTimePeriod=3`-Filter veraltet), altersstratifizierte AT-Impfdaten
(F-C3) bei Aufgaben-Bau kuratieren, GeoSphere-Stations-CSV (F-K3) bei
Aufgaben-Bau ziehen, AMS-Zeitreihe (nationale Quote, F-W3) bzw.
PKS-Anzeigen-Reihe (F-W4) aus PDFs kuratieren, Wien-`gogv`-Downloads
(Hunde, Radzählstellen) nach 503 wieder prüfen und ggf. kuratieren,
Ideen-Parkplatz aus `kuriose-quellen.md` ausformulieren, KM8/KM9b bei der
SS-2027-Planung ergänzen.
Konvention: `Projekte/fragestellungen-statistik/README.md`.

### 5AHWIT: DS-Stoff 7.10. + 14.10. nur in Erinnerung, nicht im Repo
**Priority:** medium
**Context:** Bei der Stoff-Recherche für die 5AHWIT-WÜ fehlt der Beleg für
die DS 7.10. und 14.10. — im Repo steht nur die Überschrift
`2026-10-14_chi_quadrat_schulübung`. Lehrer-Angabe mündlich: dort lief
Chi-Vertiefung/Setup; konkretes Thema für 7.10. nie genannt.
**Action:** Verlauf in `5ahwit/README.md` nachziehen (Tagesordner oder
README-Absatz), sonst bleibt jede spätere Recherche (Prüfungen, WÜ) für
diese Termine lückenhaft.

### Andere Repos auf die neue lehrplan-Ordnung ziehen (opencode-helpers #92)
**Priority:** medium
**Context:** Der `lehrplan`-Skill (opencode-helpers #92) verlangt jetzt
Fach-/Zweig-Ebene und keine `unterricht/<ZWEIG>-<FACH>/`-Ordner. Andere Repos
tragen noch das alte Layout: GRG-INFI (`unterricht/HWII-INFI/`,
`infi-hwii/kompetenzmodule/`), GRG-WMC (`unterricht/WMC/` — dokumentierte
Ausnahme für form-übergreifende Planung), GRG-SWP.
**Action:** Pro Repo als Befund melden, dann nach Rücksprache migrieren
(`kompetenzmodule/` ans `lehrplan/`-Root, Planung in `lehrplan/<fach>-<zweig>/`).

### SA-01–SA-03 inhaltlich auf 90 min vertiefen (#20-Fortsatz)
**Priority:** medium
**Context:** Die R-Toolchain-Lektionen wurden bei der Migration überführt und
formell angepasst (Kicker/Links/Aufgabe), ihr Umfang ist aber noch keine
Doppelstunde.
**Action:** Bei nächster Gelegenheit mit `create-lesson` vertiefen (mehr
Aufbauschritte/Übungen), Quizfragen ergänzen.

### Einstiegstest 4HWIT — nach Korrektur KM7-Plan adaptieren
**Priority:** medium
**Context:** 4HWIT 50/200, 5HWIT 60/240 mit Block 6 Umweltmanagement.
Auswertung 4AHWIT liegt in `4ahwit-y/2026-09-11__einstiegstest/`.
**Action:** Mit dem `knowledge-assessment`-Skill korrigieren; bei
KM6-Lücken Bonus-UE aktivieren.

### JG3-Lern-Tracks (Phase 0) fortsetzen
**Priority:** high
**Context:** Georg lernt JG3-Vorwissen (KM5+KM6) selbst. Seit 2026-12-27
(#69) liegt der komplette Selbststudium-Bestand privat in
`~/svn/georg/Selbststudium-PMM/` (MISSION, RESOURCES, NOTES,
`learning-records/`, `prepared-lessons/`, `reference/jg3-verlauf.html`,
`km7-verlauf.html`, eingefrorene `assets/`-Kopie, eigener `serve.sh`);
nicht mehr im öffentlichen GRG-PMM-Repo. Track 1 L03 ✅, L04 Binomial ✅ +
Hypergeometrisch ✅ (LR 08/09); Poisson offen.
Didaktik-Präferenzen: kleine Häppchen, komplette Angabe bei jeder
Wiederholung, keine neuen Begriffe ungeklärt in Aufgaben, kein LaTeX im
Chat (teach-Skill).
**Action:** L05–L08 sind als öffentliche Prepared Lessons gebaut
(`unterricht/KM5-06-normalverteilung-und-standardisierung/`,
`KM5-07-exponentialverteilung/` #71; `KM5-04-lage-und-streumasse/`,
`KM5-05-parameter-vs-schaetzwert/` #70); `jg3-verlauf.html` in der
SVN-Ablage steht für 05–08 auf ✅. Offen bleibt L04 Abschnitt 3 (Poisson)
teachen — LR und `jg3-verlauf.html` in der SVN-Ablage pflegen.

### Kommentar in `opencode-helpers/skills/lernplattform/SKILL.md` nachziehen (Observed Drift, #69)
**Priority:** low
**Context:** Der Gating-Absatz (Z. ~91–92) nennt noch
„Selbststudium- und Referenzseiten"; die Selbststudium-Seiten sind seit
#69 nicht mehr im Repo. `assets/nav.js` (Kommentar) und `assets/style.css`
(entfernt) sind bereits bereinigt.
**Action:** In `opencode-helpers` den Kommentar auf „Kohorten- und
Referenzseiten" kürzen, Commit + Push mit Issue-Referenz.


## Erledigt (dieser Zyklus)
- **GRG-PMM #53 (2026-11-20):** KM7-02 — Kreuztabellen-Beispiele zeigen jetzt
  Randsummen (`addmargins`), Callout „116 — nicht 112", Zeilensummen in
  Schritt 1 vor gerechnet, `aufgabe.md` 1a mit korrektem, reproduzierbarem
  Output, neue Quizfrage q5 (112-Verwechslung; Fragen q5–q24 → q6–q25
  umnummeriert), CONVENTIONS-Abschnitt „Abgedruckter Code-Output".
  Issue geschlossen. #52 (`tab` als Name vs. Wert) bleibt offen.
- **GRG-PMM-T #5 (2026-11-07):** Alle drei WÜ korrigiert — 4ahwit-x/2026-10-20
  (14), 5ahwit/2026-10-21 (17), 4ahwit-y/2026-10-23 (12): je Schüler
  grading.md + email.json, Aggregate CLASS.md/GRADINGS.md/EMAIL.json.
  Commits `4a44e37`, Noten-TSV `4a4546d`/`5b8d604` (#121). E-Mail-Payloads
  liegen bereit je Klassenordner — Versand ist Sache der Lehrperson.
  Issue geschlossen, Handoff-Eintrag entfernt.
- **#42 komplett (2026-11-07):** Quiz-Format 2.1 in allen 11 Quiz-Lessons; SA-00–03 geerntet (SA-00 Neubau 90 min, SA-01–03 vertieft), alle `praesentation.html` gelöscht, `assets/slides.css` entfernt, Navigator + Folien-Querverweise (KM7-04/05, SA-04-Footer, km7-verlauf, 4ahwit-x/README, 5ahwit-Kopie) auf lesson.html, 20 GLOSSAR-Einträge, Docs angepasst. Alle Folien-Behauptungen per Rscript geprüft, fünf falsche korrigiert (342 statt 344 Punkte, Ausreißer-Demo 10.0475, ggplot2 4.0.3 „group_by ohne summarise" = 1 Panel, dplyr-Fehlermeldung, 8 statt 11 Spalten). **Beobachtung:** SA-04-Quiz hat fast nur 1-richtig-Verteilung (18 Fragen, einmal 2) — falls je nachgebessert.
- **GRG-PMM #40 (Nachtrag):** Quiz-Format-2.0-Styling-Rework
  (`assets/lesson.css` + `assets/quiz.js`) committed und gepusht
  (`2e2fe73`, 2026-11-03) — war aus der #40-Session uncommitted liegen
  geblieben. Wiederholungsmaterial `5ahwit/2026-11-04_wh_chi2/`
  (basics.R + CSV) mitgenommen (`5b862ce`).
- **GRG-PMM #22 (Teil):** KM7-02-Erklärungen nachgeschärft (`4a5ae13`,
  2026-11-03): M3-Zellbeitrag aufgedröselt, „alle sechs Zellen"-Präzisierung,
  Merke-Callout „hier keimt die Warning" (Vorwärtsverweis auf Schritt 5),
  df-Abschnitt vertieft (Frei/Fest-Gitter + Kalibrierungssatz). Die Muster
  flossen verallgemeinert als Abschnitt „Schülerperspektive
  (Erklärungsempathie)" in den create-lesson-Skill (opencode-helpers #123,
  Commit `d93acb0`).
- **GRG-PMM #36:** Themenfile `kuriose-quellen.md` (16 Fragestellungen
  F-C1…F-C16 + Ideen-Parkplatz) und 7 kuratierte Alltagsdatensätze
  (Vornamen Top 100, Schokoladenduft-RCT, Schokoladenkuchen-DoE, Pizza,
  Billboard, Spotify, LEGO) mit Metadaten und `build_data4.R`; alle
  Links per `curl`, alle CSVs per `Rscript` geprüft. Commit `5587a60`.
- **GRG-PMM #32:** neue Prepared Lesson `KM7-05` „Rscript und die
  Kommandozeile" (Terminal, frische Session, `commandArgs()`, Exit-Code,
  Shebang; Callout „Exit-Code ≠ korrektes Ergebnis"); Navigator + Glossar
  nachgezogen; Code per `Rscript` verifiziert. Kein Fenster-Recap — das
  bleibt in KM7-04. Commit `9a37080`.
- **GRG-PMM #29:** neue Prepared Lesson `KM7-04` „RStudio, Projektordner
  und R-Skripte" (kohortenagnostisch, Werkzeug-/Workflow-Grundlage zu KM7,
  verwandt mit SA-00); `index.html`-Navigator + Glossar nachgezogen;
  Code gegen `assets/betriebsdaten.csv` per `Rscript` verifiziert.
- **opencode-helpers #92:** lehrplan-Skill auf Fach-/Zweig-Ebene umgebaut —
  Fach-Ebene am Root (inkl. KM-keyed Ressourcen), Planung in
  `<fach>-<zweig>/`, `unterricht/` ohne Zweig-Fach-Ordner, WMC-Ausnahme
  erweitert, Restfall-Regel für Mehr-Fächer-Repos. Commits `0228710`,
  `adb16af`; Tests grün (70).
- **GRG-PMM #21:** `lehrplan/pmm-hwit/` (Extrakt, Klassen-Extrakte,
  Semesterpläne), Fach-Ebene am Root, `unterricht/HWIT-PMM/` entfernt,
  JG3-Semesterpläne (`jg3-semesterplan-ws/ss.md`) rückgepflegt.
- **GRG-PMM #20:** kanonische `unterricht/`-Struktur — flache Einheiten
  `SA-00…SA-03` (R-Toolchain, schulautonom), Semesterpläne in
  `lehrplan/pmm-hwit/`, Kohorten-`prepared-lessons/` aufgelöst (x/y/5ahwit),
  Lesson-HTMLs in die Einheiten überführt, neue `KM5-01`-Lektion
  (Binomial/Pascalsches Dreieck), Skills (lehrplan + create-lesson) und Doku
  angeglichen. Details: STATE.md / DECISIONS.md.
- #19 Struktur-Refactor: `prepared-lessons/`, zentrales `assets/`, Loader +
  Badge, lehrplan flach, Quiz vereinheitlicht, Toggle überall, Drift-Fix,
  `km7-verlauf.html` aktualisiert.
- **GitHub Pages aktiviert** (Branch `main` / root), live unter
  https://georgernstgraf.github.io/GRG-PMM/.

## Blocked / Waiting
- **Phase 6 (#6):** ❌ ABGEBROCHEN (O'Reilly-Verlagsdeal mit deutschem
  Verlag; keine Community-Übersetzung). Thread geschlossen (2026-07-23).
- ~~`tidyverse`-Meta-Paket~~ → ERLEDIGT (2026-09-16).
