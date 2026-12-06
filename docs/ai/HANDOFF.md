---
type: Handoff
title: HANDOFF — GRG-PMM
description: Offene Aufgaben — was die nächste Sitzung zuerst erledigen muss
tags: [pmm, handoff]
generated: { by: opencode/knowledge-persistence, at: 2026-12-06T10:12:46Z }
status: stable
sources:
  - id: issue-59
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/59
    title: Praxistest 5AHWIT 2026-12-09 — Nacharbeit nach dem Test
---
# Handoff

## Open Tasks

### 5AHWIT: Praxistest 9. 12. — nach dem Test nachziehen (#59)
**Priority:** high (nach dem Test am 2026-12-09)
**Context:** Der Test liegt im privaten Prüfungsrepo (GRG-PMM-T #8,
`5ahwit/2026-12-09__test/`, Stand `91c4361`): 80 Minuten, 40 Punkte, vier
Aufgaben — Bäckerei in R, dieselbe Auswertung in Excel von Hand,
Zusammenhang von X², df und p-Wert, Studierendaten (Eurostat) interpretieren.
Er wird über Net.FX im Arbeitslaufwerk `Z:` bearbeitet; die Lesson KM7-02
liegt als lokale Kopie bei (`angabe/lektion-km7-02/`). Vor dem Test steht eine
Vorbereitungsphase mit Internet; `vorbereitung/setup-check.R` prüft, ob
`tidyverse` im Net.FX-Konto funktioniert. Festgelegt durch die Lehrperson am
2026-12-06: keine KI-Werkzeuge, keine Zusammenarbeit, kein Notenschlüssel
(die Noten setzt die Lehrperson nach den Punkten selbst).
Nicht geprüft: die Excel-Datei in Excel oder LibreOffice, der Ablauf in
Net.FX selbst, und es fehlt eine Blindprobe aus Schülerperspektive.
**Action:** Nach dem Test die Angabe ohne Lösung nach
`5ahwit/2026-12-09__test/` kopieren, die Klassen-README verlinken und
`check-links.sh` laufen lassen (#59); danach GRG-PMM-T #8 schließen. Vor dem
Test nichts davon in dieses Repo — die Klasse hat es geklont.

### SA-08 „Wer darf die Daten sehen?": offene Punkte nach dem Bau (#57, Issue geschlossen)
**Priority:** medium (vor dem ersten Einsatz im Unterricht)
**Context:** Lesson gebaut und nach Blindprobe korrigiert (`7373f47`, `c92b766`).
Offen: (a) Browser-Prüfung — Quiz-Klickablauf, Dunkelmodus, Beamer-Darstellung
wurden nie angesehen; (b) zwei Stellen bleiben bewusst offen, weil das
Recherche-Dossier sie nicht belegt: was Art. 10 EMRK schützt, und ob die
„Polizeiliche Anzeigenstatistik" eine andere Statistik ist als die
„Polizeiliche Kriminalstatistik" aus KM7-02; (c) der Zeitstrahl beginnt erst
1978 (Verschwiegenheitspatent 1793, Amtsgeheimnis 1925, erste Sitzung der
Datenschutzkommission 1979 unbelegt); (d) der Block zur Kriminalstatistik in
Schritt 8 (47,7 % ausländische Staatsbürger unter den Tatverdächtigen,
Polizeiliche Anzeigenstatistik 2025) ist politisch heikel und von der
Lehrperson vor dem Einsatz zu sichten.
**Action:** (a)–(c) bei Gelegenheit nachziehen, (d) mit der Lehrperson klären.
Dossier und Auftragsdateien lagen in `/tmp/pmm-57/` (flüchtig).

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

### Erfundener YouTube-Link in Selbststudium-Lesson 02 (#47)
**Priority:** low
**Context:** `Unterlagen/check-links.sh --all` meldet als einzigen echten
404 `https://www.youtube.com/playlist?list=PL8+z9X2Mm7m9z2Mm8mD_8Qz3Q3J3J3J3`
in `selbststudium/prepared-lessons/02-daten-einlesen-deskriptiv.html:558`
(Primärquellen-Callout, „Statistik mit R — YouTube-Kurs"). Die ID ist
offensichtlich erfunden, nicht nur verschoben.
**Action:** Entweder durch einen real existierenden deutschsprachigen
R-/Statistik-Kurs ersetzen (Link vor dem Einbau per `check-links.sh` prüfen)
oder den Satz streichen — nicht auf Verdacht raten.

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

### 5AHWIT: R-Installation auf Schul-Laptops bestätigen (#14-Fortsatz)
**Priority:** high (vor der nächsten 5AHWIT-DS)
**Context:** Setup-Log (2026-09-09) nennt nur git/VS Code — R/RStudio
nicht bestätigt. Die On-Ramp-Lektionen (`unterricht/SA-01…SA-03`) setzen R voraus.
**Action:** In der DS klären (oder `selbststudium/reference/r-setup-linux.html`
als HÜ-Anhang mitgeben).

### Einstiegstest 4HWIT — nach Korrektur KM7-Plan adaptieren
**Priority:** medium
**Context:** 4HWIT 50/200, 5HWIT 60/240 mit Block 6 Umweltmanagement.
Auswertung 4AHWIT liegt in `4ahwit-y/2026-09-11__einstiegstest/`.
**Action:** Mit dem `knowledge-assessment`-Skill korrigieren; bei
KM6-Lücken Bonus-UE aktivieren.

### JG3-Lern-Tracks (Phase 0) fortsetzen
**Priority:** high
**Context:** Georg lernt JG3-Vorwissen (KM5+KM6) selbst. Track 1 L03 ✅,
L04 Binomial ✅ + Hypergeometrisch ✅ (LR 08/09); Poisson offen.
Didaktik-Präferenzen: kleine Häppchen, komplette Angabe bei jeder
Wiederholung, keine neuen Begriffe ungeklärt in Aufgaben, kein LaTeX im
Chat (teach-Skill).
**Action:** L04 Abschnitt 3 (Poisson) teachen — Einstieg über „Ereignisse
pro Einheit statt Stücke pro Los"; LR schreiben, `jg3-verlauf.html`
auf ✅; danach L05 bauen.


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
