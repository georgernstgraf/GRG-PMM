---
type: Domain Notes
title: DOMAIN — GRG-PMM
description: Fachliches Wissen — Lehrplanstruktur, Zeitmodell, Prüfungsbetrieb mit Net.FX
tags: [pmm, domain, lehrplan, pruefung]
generated: { by: opencode/knowledge-persistence, at: 2026-12-16T08:05:00Z }
status: stable
sources:
  - id: issue-59
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/59
    title: Praxistest 5AHWIT 2026-12-09 — Nacharbeit nach dem Test
---
# Domain Knowledge

Business rules and domain relationships not obvious from code.

## Curriculum Structure (BGBl. II Nr. 262/2015, Anlage 1.28)

### Entities
- **Jahrgang**: 5 years (I–V), each about 36-38 Wochenstunden
- **Kompetenzmodul (KM)**: Semester-based competency unit, KM 3 through KM 9 (year 1 and year 5 each treated as single block)
- **Fach**: 9 legally mandated specialized subjects in Abschnitt B, plus general subjects in Abschnitt A
- **Pflichtpraktikum**: 8 weeks before entering V. Jahrgang

### PMM Curriculum — Three Phases (JG1–JG5)

PMM (Prozessmanagement) spans all 5 years. The subject evolves through three distinct phases:

| Phase | Jahrgang | KM | Bereich | Content | R/Stats? |
|-------|----------|----|---------|---------|----------|
| **Process Mgmt** | JG1 | — | Prozessmanagement | Process fundamentals, quality concepts, process diagrams, CVP | no |
| **Process Mgmt** | JG2 | 3+4 | Prozessmanagement | Process maps, management systems (Lean, TQM, norms), risk analysis, KPIs | no |
| **Statistics** | JG3 | 5+6 | Statistische Methoden | Probability distributions, parameters/estimators, confidence intervals, lifetime distributions | **yes** |
| **Statistics + Environment** | JG4 | 7+8 | Stat. Methods + Umweltmgmt | Statistical tests, acceptance sampling, SPC, process capability; environmental audit, material flow, LCA | yes |
| **Statistics + Facility** | JG5 | 9 | Stat. Methods + Facility Mgmt | Design of experiments (DoE), reliability; facility management, energy management | yes |

**Key insight**: Statistics does NOT start in JG4 — it starts in JG3 (KM5). Students entering 4HWIT (JG4, KM7) should already have KM5+KM6 statistics. An entry test is needed to verify the previous teacher's coverage.

### Rules
- KM 3 = II. Jahrgang / 3. Semester; KM 9 = V. Jahrgang / 9.+10. Semester
- School-autonomous adaptations allowed within IV. Abschnitt, but no autonomous focus areas (Schwerpunktsetzungen)
- Business English: B1+ target by end of year 4, B2 by end of year 5 (GER)
- The name "Projektmanagement und Netzwerktechnik" does not appear in the legal curriculum — it is a school-level naming convention at HTL Spengergasse. It is also not listed on the public [spengergasse.at](https://www.spengergasse.at/?page_id=2153) page for Technisches Management.
- Relevance mapping: the legacy school-level name PMN suggests drawing from Informatik und Informationssysteme (Netzwerke, ERP, Informationssysteme); the legal subject is Prozessmanagement (PMM), Anlage 1.28 Abschnitt 5 — years 4 and 5

### School-Autonomous Stundentafel (spengergasse.at)

Key deviations from RIS in years 4 and 5:
- **Informatik und Informationssysteme**: 2h (IV), 3h (V) — no parenthesized Übungsanteile published
- **Anlagen- und Prüftechnik**: Reduced from 3h/6h to 1h/3h
- **Umwelttechnologie**: New subject, 2h (IV), 3h (V) — takes hours from Anlagen-/Prüftechnik
- Übungsanteile (Klammerwerte) in Prozessmanagement and Produktmanagement are integrated, not listed separately

### Time Model
- PMM: one Doppelstunde per week per class
- Theoretical: 18-20 Doppelstunden per semester
- Net (after admin/exams): ~15 Doppelstunden per semester
- Semester plan files should accommodate 15 thematic units each

## Prüfungsbetrieb mit Net.FX (te.comp lernsysteme GmbH)

Net.FX ist die Prüfungssoftware der Schule (Stand 2026-12-06, nach Herstellerdokumentation; Angaben zum Ablauf an der HTL Spengergasse stammen von der Lehrperson).

### Ablauf aus Sicht der Schüler:innen
- Anmeldung über den Net.FX-Client mit Benutzername und Kennwort der Lehrperson; danach startet das Gerät neu und meldet sich mit einem Net.FX-Testkonto an Windows an.
- Die Angabedateien liegen im **Arbeitslaufwerk** (an der Schule `Z:`); dort wird direkt gearbeitet, und alle Lösungsdateien müssen in diesem Laufwerk gespeichert werden.
- Abgabe über den Net.FX-Client mit „Test-Lösung abgeben"; die Dateien gehen an den Server bzw. die Lehrperson.

### Was das für Angaben bedeutet
- Das Testkonto ist ein eigenes Windows-Konto mit eigener Paketbibliothek. R-Arbeiten in Tests laufen mit **tidyverse** — es muss in diesem Konto vorbereitet und funktionsfähig sein (Check: `setup-check.R` im Testordner des Prüfungsrepos GRG-PMM-T). Dafür ist zwingend die **Vorbereitungsphase mit Internet** nötig: Ohne Internet kein tidyverse im Testkonto, ohne tidyverse fallen die R-Aufgaben aus. Die Vorbereitungsphase ist vor jedem Net.FX-Test mit R-Anteil einzuplanen, nicht optional.
- Internet und Programme lassen sich pro Test sperren. Hilfsmittel wie eine Lesson deshalb als Datei in den Angabeordner legen.
- Für Office gibt es eine vordefinierte Richtlinie „Prüfungen", die Office-Funktionen sperrt; welche Funktionen das an der Schule sind, ist nur im Probetest feststellbar.
- Ein Angabeordner funktioniert über Net.FX, wenn er keinen festen Ordnernamen voraussetzt und alle Skripte relative Pfade verwenden.

### Quellen
- Schüler-Ablauf: http://www.tecomp.at/hilfe/dienste/net.fx/student/byod_03.aspx
- Schnellstart für Lehrkräfte (inkl. Probetest): http://download.tecomp.at/files/dienste/docs/nfx-byod-teacher.pdf
- Installationsanleitung (Richtlinien, Testkonten): http://download.tecomp.at/files/dienste/docs/install_netfx.pdf
