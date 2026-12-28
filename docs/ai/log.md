# Persistence Log

## 2026-12-28
* **Update (#66)**: [STATE.md](STATE.md) — #66-Eintrag auf Abschlussstand gebracht (Commits `2a3fc30`, `6ded48c`, `fe3df72`; Code-Review Runde 2 approved; Default-Lauf `check-links.sh --strict` Exit 0, 77 OK / 0 WARN / 0 FAIL); `generated.at`/`verified.at` nachgezogen.
* **Update (#66, Nachtrag)**: [HANDOFF.md](HANDOFF.md) — fehlende Log-Zeile zu `fe3df72` nachgetragen: SA-08-Punkt (e) auf EDPB-Link-Ersatz statt „HTTP 500“ aktualisiert, neuer Task „Dunkelmodus: Link-Kontrast“.
* **Update (#66, Nachtrag)**: [PITFALLS.md](PITFALLS.md) — fehlende Log-Zeile zu `fe3df72` nachgetragen: Float-Eintrag mit dem korrekten Rezept `round(abs(masse_mm - 10), 2) > 0.15` (Differenz runden, nicht den Messwert).

## 2026-12-27
* **Creation (#68)**: `Unterlagen/build-ressourcen.py` + `unterricht/ressourcen/{glossar,videos}.html` — Generator aus `GLOSSAR.md` bzw. `lehrplan/ressourcen-youtube.md` (nicht Teil des OKF-Bundles, hier nur zur Nachvollziehbarkeit im Log).
* **Update (#68)**: [DECISIONS.md](DECISIONS.md) — ADR „Nachschlage-Seiten generiert, konkrete Video-Tipps pro Lesson“; `sources` um #68 erweitert.
* **Update (#68)**: [CONVENTIONS.md](CONVENTIONS.md) — Abschnitt „Nachschlage-Seiten & Video-Tipps“ (Generator-Pflege, kein Manifest, Video-Tipp-Regeln, Ausnahme zur Lesson-Sprache); `sources` um #68 erweitert.
* **Update (#68)**: [ARCHITECTURE.md](ARCHITECTURE.md) — `unterricht/ressourcen/`, `build-ressourcen.py`, Landing-/Sidebar-Verlinkung, Page-Anatomy und Key-Flows ergänzt; `sources` um #68 erweitert.
* **Update (#68)**: [STATE.md](STATE.md) — Current Focus und Completed-Bullet für #68 ergänzt; `sources` um #68 erweitert.

## 2026-12-22
* **Update (#67)**: [PITFALLS.md](PITFALLS.md) — 1 Eintrag (Null-Schutz für das „andere" Panel: Ursache, Symptom, Prüfbefehl); `sources` um #67 erweitert.
* **Update (#67)**: [STATE.md](STATE.md) — #67-Eintrag (closing) in Current Focus und Completed-Bullet; `sources` um #67 erweitert.

## 2026-12-16
* **Update (#66)**: [STATE.md](STATE.md) — #66-Eintrag um Fix-Commit `9c5187f` und den wiederholten Browser-Smoke ergänzt.
* **Update (#66)**: [HANDOFF.md](HANDOFF.md) — SA-08-Aufgabe um Punkt (e) ergänzt (EDPS-Link liefert HTTP 500, strikter Default-Link-Check rot).
* **Update (#66)**: [PITFALLS.md](PITFALLS.md) — 1 Eintrag (Quiz-Auswertung je Option, Prüf-Button je Frage, Theme-Schalter).
* **Update (#65)**: [STATE.md](STATE.md) — Current Focus um #65 (closing) erweitert, Completed-Bullet ergänzt; `sources` um #65 erweitert.
* **Update (#65)**: [HANDOFF.md](HANDOFF.md) — SA-08-Browser-Prüfung um die Docs-Sidebars (☰/≡, Drawer) erweitert; `sources` um #65 erweitert.
* **Update (#65)**: [CONVENTIONS.md](CONVENTIONS.md) — 4 Änderungen: #46-Gate relativ-only (Drift: 3 legitime externe Treffer statt „0"), Pflege-Regel Lesson-Manifest statt Navigator-HTML, beispiele-Slot aus Navigator+Manifest, Loader-Always-Liste; `sources` um #65 erweitert.
* **Update (#65)**: [DECISIONS.md](DECISIONS.md) — ADR „Docs-Sidebars aus Lesson-Manifest; Navigator wird Landing Page"; `sources` um #65 erweitert.
* **Update (#65)**: [ARCHITECTURE.md](ARCHITECTURE.md) — Asset-Tabelle um `lessons.js`/`nav.js`, `index.html` als manifest-gerenderte Landing Page, Page-Anatomy um Docs-Sidebars; `sources` um #65 erweitert.
* **Update (#65)**: [PITFALLS.md](PITFALLS.md) — 2 Einträge (Druck mit offenem Panel/Scroll-Lock-Sprung; Headless-Screenshot malt fixe Elemente über den Modal-Top-Layer); `sources` um #65 erweitert.
* **Update (#59)**: [DOMAIN.md](DOMAIN.md) — Abschnitt „Prüfungsbetrieb mit Net.FX" nachgeschärft: Vorbereitungen brauchen tidyverse (Check `setup-check.R`), und die Vorbereitungsphase braucht Internet — ohne Internet kein tidyverse im Net.FX-Testkonto (Festlegung der Lehrperson, 2026-12-16).
* **Update (#14)**: [HANDOFF.md](HANDOFF.md) — erledigten Auftrag „R-Installation auf Schul-Laptops bestätigen" entfernt (durch die Lehrperson bestätigt; Issue #14 ohnehin geschlossen).
* **Update (#14)**: [STATE.md](STATE.md) — Pending-Bullet „R/RStudio auf Schul-Laptops" entfernt; Notes-Eintrag zur Bestätigung ergänzt.
* **Update (#64)**: [HANDOFF.md](HANDOFF.md) — erledigten Eintrag „Erfundener YouTube-Link in Selbststudium-Lesson 02" entfernt (ersetzt durch die verifizierte Playlist „Statistik in R", Commit `92f17e9`).
* **Update (#63)**: [DECISIONS.md](DECISIONS.md) — Entscheidung „YouTube-Kanäle zentral katalogisiert, nicht in der Matrix"; `sources` um #63 erweitert.
* **Update (#63)**: [PITFALLS.md](PITFALLS.md) — 1 Eintrag (Links auf das private GRG-PMM-T FAILen im `check-links.sh --all` erwartbar); `sources` um #63 erweitert.
* **Update (#63)**: [ARCHITECTURE.md](ARCHITECTURE.md) — Fach-Ebene-Tabelle um `ressourcen-youtube.md` ergänzt; `sources` um #63 erweitert.
* **Update (#63)**: [STATE.md](STATE.md) — Current Focus: YouTube-Kanal-Katalog (#63 closing); Praxistest-Absatz auf „gehalten, Nacharbeit erledigt" gestellt (#59 geschlossen); Completed-Bullet ergänzt.
* **Update (#63)**: [HANDOFF.md](HANDOFF.md) — erledigten Top-Auftrag „Praxistest 9. 12. nachziehen" entfernt (#59 geschlossen, Nacharbeit in `c2612c9`); `sources`-Verweis auf #59 entfernt.

## 2026-12-06
* **Update (#61)**: [DECISIONS.md](DECISIONS.md) — 1 Entscheidung (prüfungsspezifisches Wissen künftig im Bündel von GRG-PMM-T); `sources`-Block, der seit `7ebae34` im Text stand, in den Vorspann überführt.
* **Update (#61)**: [PITFALLS.md](PITFALLS.md) — `sources`-Block, der seit `7ebae34` im Text stand, in den Vorspann überführt; keine inhaltliche Änderung.
* **Update (#61)**: [ARCHITECTURE.md](ARCHITECTURE.md) — Abschnitt „Schwester-Repo GRG-PMM-T" ergänzt.
* **Update (#61)**: `AGENTS.md` — Abschnitt 8 verweist auf das Bündel in GRG-PMM-T und auf `okf-check`.
* **Update (#60, 09:19 UTC)**: [ARCHITECTURE.md](ARCHITECTURE.md) — OKF-Vorspann ergänzt (Body unverändert).
* **Update (#60)**: [HISTORY.md](HISTORY.md) — OKF-Vorspann ergänzt (Body unverändert).
* **Update (#60)**: [CONVENTIONS.md](CONVENTIONS.md) — Link `unterricht/` von `docs/ai/` aus korrigiert (`../../unterricht/`).
* **Update (#60)**: [index.md](index.md) — Hinweise „legacy, no frontmatter yet" entfernt; `okf-check` läuft mit Exit 0.
* **Update**: [HANDOFF.md](HANDOFF.md) — Aufgabe „Praxistest 5AHWIT 9. 12." auf den aktuellen Stand gebracht (vier Aufgaben, Net.FX, Vorbereitungsphase, Festlegungen der Lehrperson); OKF-Vorspann ergänzt. (#59)
* **Update**: [PITFALLS.md](PITFALLS.md) — 7 Einträge zum Praxistest-Bau (Semikolon ohne Dezimalkomma, Grenzwerte durch Runden, redundanter NA-Zweig, Excel auf claw, fehlerhafte Langdateien, Fehler im Prüfprogramm, Eurostat-Schnittstelle).
* **Update**: [DECISIONS.md](DECISIONS.md) — Entscheidung „Praxistest 5AHWIT 2026-12-09 — vier Aufgaben, Ausführung über Net.FX".
* **Update**: [STATE.md](STATE.md) — Current Focus: Praxistest 5AHWIT am 2026-12-09.
* **Update**: [DOMAIN.md](DOMAIN.md) — Abschnitt „Prüfungsbetrieb mit Net.FX"; OKF-Vorspann ergänzt.
## 2026-12-04
* **Update**: [STATE.md](STATE.md) — Current Focus: Femizid-Projekt „Eine Frage, mehrere Antworten" (#57 abgeschlossen): Schritte 06–09, Nenner je Staat, `methodik.html`, Verifikation.
* **Update**: [HANDOFF.md](HANDOFF.md) — erledigte Tiefenanzeige entfernt; 3 neue Aufgaben: Sichtung/Browser-Prüfung `methodik.html`, zwei Entscheidungen der Lehrperson (Schweiz-Mapping, PKS ab 2024), Host-Befund `/tmp/opencode`/`odfpy`.
* **Update**: [PITFALLS.md](PITFALLS.md) — 6 Einträge (`str_count` zählt Treffer; `parse_number` bei Tausender-Leerzeichen; `set.seed` für simulierte p-Werte; Medienbericht-Datum in Freitextzelle; Zahlen in Subagenten-Berichten nachrechnen; `WARN [429]` beim Link-Check).
* **Update**: [DECISIONS.md](DECISIONS.md) — Entscheidung „Femizid-Auswertung zeigt Herangehensweisen statt eines Rankings".
* **Update**: [CONVENTIONS.md](CONVENTIONS.md) — HTML-Seite im Nachtrag-Slot (Bootstrap, Quiz 2.1, Verlinkung, kein Navigator-Eintrag). (#57 Abschluss)
* **Update**: [STATE.md](STATE.md) — Current Focus: SA-08 „Wer darf die Daten sehen?" gebaut (#57 Etappe 5), Arbeitsweise, offene Punkte.
* **Update**: [HANDOFF.md](HANDOFF.md) — 2 Aufgaben: offene Punkte zu SA-08 (Browser-Prüfung, unbelegte Stellen, Sichtung Kriminalstatistik-Block); mögliche falsche Tiefenanzeige in `beispiele/femizide/R/01_einlesen.R`.
* **Update**: [PITFALLS.md](PITFALLS.md) — 3 Einträge (EUR-Lex-ELI-Links; `check-links.sh` sieht nur getrackte Dateien; Blindprobe bei Rechtsstoff).
* **Update**: [CONVENTIONS.md](CONVENTIONS.md) — Navigator: zwei SA-Blöcke nach Thema (#57).
* **Update**: `AGENTS.md` — Drift behoben: keine Tages-README-Vorlage in Lessons.

## 2026-11-27
* **Update**: [CONVENTIONS.md](CONVENTIONS.md) — Git-Regel: Office-Lockdateien projektweit statt pfadgenau ignorieren (`.~lock.*#`, `~$*`); echte `.xlsx`-Lehrmaterialien bleiben getrackt (#55).

## 2026-11-25
* **Update**: [PITFALLS.md](PITFALLS.md) — 2 Einträge (Rundungsfalle bei kleinen Chi-Quadrat-Beiträgen; xlsx mit openpyxl bauen, gecachte Werte per LibreOffice-Recalc, Fit-to-Page) (#54).
* **Update**: [STATE.md](STATE.md) — Completed-Eintrag KM7-02: bereinigte Excel-Kopie + Beitragssummen in der Lesson (#54).

## 2026-11-08
* **Update**: [PITFALLS.md](PITFALLS.md) — 2 Einträge (Navarro-`/book/` tot + Kapitel-URL-Schema; Link-Check nur auf echten Link-Zielen, WARN-Semantik, Retry-Loop) (#47).
* **Update**: [STATE.md](STATE.md) — Current Focus um #47 ergänzt (Link-Reparatur, `Unterlagen/check-links.sh`).
* **Creation**: [index.md](index.md) und [log.md](log.md) angelegt (OKF-Bundle-Verwaltung).
* **Update**: [PITFALLS.md](PITFALLS.md) — 2 Einträge (Parsen ≠ Ausführen; Debug-Port-Besitz vor CDP-Messungen), OKF-Envelope ergänzt (#45).
* **Update**: [CONVENTIONS.md](CONVENTIONS.md) — deployter Pfad-Bestand als einzige referenzierbare Welt + Lesson-Sprache („4. Klasse“ statt Repo-Pfade/JGx), OKF-Envelope ergänzt (#46).
* **Update**: [DECISIONS.md](DECISIONS.md) — Entscheidung „Pages bleibt strikt die Lernplattform; Lessons ohne Repo-Pfade“, OKF-Envelope ergänzt (#45/#46).
* **Update**: [STATE.md](STATE.md) — Current Focus um #45/#46 ergänzt, OKF-Envelope ergänzt.
