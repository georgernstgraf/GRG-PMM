---
type: Architecture
title: ARCHITECTURE — GRG-PMM
description: Lebende Strukturkarte — Verzeichnislayout, HTML-Seitenaufbau, Wissensdateien, wichtigste Flüsse
tags: [pmm, architecture, structure]
generated: { by: opencode/knowledge-persistence, at: 2026-12-27T09:08:43Z}
status: stable
sources:
  - id: issue-68
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/68
    title: Ressourcen auf der Lernplattform erreichbar machen — Video-Kanäle + Glossar, konkrete Video-Empfehlungen pro Lesson
  - id: issue-65
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/65
    title: Lernplattform — Docs-Sidebars, Lesson-Manifest, Landing-Navigator
  - id: issue-63
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/63
    title: YouTube-Kanal-Katalog Statistik: lehrplan/ressourcen-youtube.md + Pointer in der Ressourcen-Matrix
  - id: issue-61
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/61
    title: Querverweis auf das Wissens-Bündel in GRG-PMM-T
  - id: issue-60
    resource: https://github.com/georgernstgraf/GRG-PMM/issues/60
    title: Wissensdateien — okf-check schlägt fehl (OKF-Vorspann nachgezogen)
---

# Architecture

Living structural map of the system as of 2026-10-29.
Overwritten when structural changes occur during a session.

## Overview

GRG-PMM is a teaching repository for the subject Prozessmanagement (PMM, Maturafach) at HTL Spengergasse, Abteilung Wirtschaftsingenieure (Technisches Management & Umwelt). Its `lehrplan/` follows the skill convention with a **Fach-Ebene** at the root (METADATA, RIS, KM-Steckbriefe, KM-keyed resources) and a **Zweig-Ebene** `pmm-hwit/` (extract, class extracts, semester plans); `unterricht/` holds only flat prepared units. A single shared asset folder (`assets/`) and a self-study workspace (`selbststudium/`) for Georg's R/statistics learning path round it out. All HTML pages load assets through a generic inline bootstrap (repo-name-agnostic) and run via a local **live server** or GitHub Pages (no `file://`).

## Directory Layout

| Path | Purpose |
|------|---------|
| `lehrplan/` | Curriculum layer — **Fach-Ebene** (root): `METADATA.md` (legal basis, RIS refs, amendment history, class mapping), `RIS/` (RIS law-text PDFs only, ISO-date prefix), `kompetenzmodule/` (didactic KM-Steckbriefe km3–km9b), `ressourcen-matrix.md`, `ressourcen-youtube.md` (video-channel catalog, #63), `r4ds-abdeckung.md` (KM-keyed resources) |
| `lehrplan/pmm-hwit/` | Curriculum layer — **Zweig-Ebene**: `LEHRPLAN.md` (full extract JG1–JG5), `RIS.md` (legal status/amendments), `4HWIT/`+`5HWIT/` (class extracts), semester plans `jg{3,4,5}-semesterplan-{ws,ss}.md` (`jg3` = Vorwissen-/Selbststudiums-Planung) |
| `unterricht/` | Teaching layer: prepared units **flat at root** as `<PREFIX>-<NN>-<slug>/` (`KM<#>` = Kompetenzmodul, `SA` = schulautonom; `<NN>` runs per KM) each with `lesson.html` (= presentation, no separate deck), `aufgabe.md` (Beispiel 1–3), optional `daten/` subfolder for student downloads (#37); no day-README template since #40. Plus `ressourcen/` with the generated reference pages `glossar.html` (from `GLOSSAR.md`) and `videos.html` (from `lehrplan/ressourcen-youtube.md`) — not in the lesson manifest (#68). **No Zweig-Fach folder** — plans live in `lehrplan/pmm-hwit/` |
| `assets/` | **Single shared asset folder** (repo root): `lesson.css`, `style.css`, `theme.js`, `quiz.js` (Lernquiz Format 2.1 + Radio-Altmodus), `tables.js` (Tabellen-Querscroll, hüllt jede Tabelle in `.tabelle-scroll`), `lessons.js` (Lesson-Manifest — Single Source of Truth für Landing-Liste + Sidebars, #65), `nav.js` (Docs-Sidebars: ☰ Navigation + ≡ In-Page-TOC, native `<dialog>`-Panels, #65; fester „Nachschlagen“-Block für Glossar + Video-Kanäle, #68), `loader.js` (root resolver + injector), `site.js` (per-repo config: Pages base + badge label), `github-pages-link.js` (badge), `betriebsdaten.csv` |
| `4ahwit-x/`, `4ahwit-y/` | Root cohort folders (lowercase = cohort storage). Hub `README.md` + `MISSION/RESOURCES/NOTES.md`, `YYYY-MM-DD__thema/lesson.html` (dated lessons). Undated lessons are canonical under `unterricht/`; cohort `prepared-lessons/` dissolved 2026-09-28 (#20) |
| `5ahwit/` | Root cohort folder in SWP pattern: hub-README + `teach/` (`MISSION/NOTES/RESOURCES`, `reference/`, `learning-records/`), `hausaufgaben/`, date folders; R-On-Ramp lessons referenced from `unterricht/SA-01…SA-03` |
| `selbststudium/` | Self-study workspace (teach skill): `MISSION.md`, `RESOURCES.md`, `NOTES.md`, `prepared-lessons/` (two-digit), `reference/` (glossar, jg3-/km7-verlaufsmap, r-setup), `learning-records/` |
| `index.html` | Landing page for GitHub Pages / local server; the lesson list renders from the manifest `assets/lessons.js` via `assets/nav.js` (#65); static block „Nachschlagen & Ressourcen“ links Glossar and video catalog (#68) |
| `serve.sh` | Local live server (repo root) |
| `.nojekyll` | Bypass Jekyll on GitHub Pages |
| `docs/ai/` | Structured knowledge files for AI agent persistence |
| `Unterlagen/` | Teaching reference materials and scripts (`check-links.sh`, `build-ressourcen.py` generator for the reference pages, #68) |
| `Projekte/` | Long-running projects, one folder per project; data-project scheme per `fragestellungen-statistik/` (#36): one file per KM (`km7.md`, `km9a.md`), cross-cutting theme files (`klima-klimawandel.md`, `corona-impfmythen.md`, `datensaetze-im-widerspruch.md`, `kuriose-quellen.md`) + curated `daten/<name>.csv` with `<name>.md` metadata (source, license, R read-check) + `daten/_index/datasets.csv` (Rdatasets catalog as search tool) + `daten/_build/build_data*.R` (deterministic build scripts); single deep-dive source files sit directly in `Projekte/` (`femizid-taeter-nationalitaet.md`) |
| `Projekte/boku/` | Database project for the school Postgres (`clx`, BOKU fish survey, read-only): `psqlx` (psql wrapper sourcing `.env` with `PG*` vars, forces `default_transaction_read_only`, never prints the password), `.env` (credentials, mode 600, gitignored), `joins.md` (ER graph, 3 FKs, verified queries, data-quality pitfalls), `README.md`; R artefacts `.RData`/`.Rhistory` remain local |
| *(kein `.opencode/`)* | Skills live in `opencode-helpers/skills/`, symlinked via `~/.config/opencode/skills` |

## HTML Page Anatomy (all pages)

1. Generic inline bootstrap in `<head>` (walks ancestor dirs, probes `assets/loader.js`; no repo name).
2. `assets/loader.js` resolves the root from its own URL, injects `data-css`/`data-js`, plus `site.js`, `tables.js` (Tabellen-Querscroll), `github-pages-link.js`, `lessons.js` (manifest) and `nav.js` (docs panels — data before logic, #65).
3. Badge „Auf GitHub Pages ansehen" (fixed, `no-print`).
4. Docs-Sidebars (`assets/nav.js`, #65): two collapsible panels (native `<dialog>` + `showModal()`, default closed, always-visible toggles in `.site-chrome`) — ☰ lesson navigation (landing + every `unterricht/` page) and ≡ in-page TOC (h2/h3, synthesized anchors, scrollspy) only on exact manifest match; cohort/self-study pages untouched via path gating. Both panels carry the fixed „Nachschlagen“ block (Glossar, Video-Kanäle, #68).
5. All **non-asset** links stay relative; no `<base>`.
6. Generated reference pages (`unterricht/ressourcen/*.html`, #68) use the same bootstrap and `theme.js`, are not in the manifest, and are rebuilt from Markdown by `Unterlagen/build-ressourcen.py`.

## Knowledge Files (`docs/ai/`)

| File | Purpose | Update mode |
|------|---------|------------|
| HANDOFF.md | Open tasks for next session | Overwrite |
| DECISIONS.md | Active decisions still in force | Append; prune superseded → HISTORY.md |
| ARCHITECTURE.md | Living structural map | Overwrite |
| CONVENTIONS.md | Ongoing rules to follow | Append |
| PITFALLS.md | Hard-won failure knowledge | Append |
| DOMAIN.md | Business/domain rules | Append |
| STATE.md | Current project status | Overwrite |
| HISTORY.md | Superseded entries archive | Append-only |

## Schwester-Repo GRG-PMM-T (privat)

[GRG-PMM-T](https://github.com/georgernstgraf/GRG-PMM-T) holds the tests and
exams of the subject (Wissensüberprüfungen, Einstiegstests, praxistests):
exam files, solutions, submissions and gradings. It carries its own knowledge
bundle under `docs/ai/`; exam-specific knowledge (building exams, exam
procedure, pitfalls) is written there. This repository is public: it links to
that bundle and never mirrors exam content or solutions. The one exception is
the assignment folder of a praxistest, copied here without solutions after the
test.

## Top-Level Files

| File | Purpose |
|------|---------|
| `README.md` | Public overview, directory table, usage (serve.sh/Pages), RIS references |
| `GLOSSAR.md` | Abbreviations & domain terms with repo context; canonical source for the generated `unterricht/ressourcen/glossar.html` (#68) |
| `AGENTS.md` | AI agent guidelines, directory structure, issue workflow, knowledge persistence |
| `index.html` | Pages landing page |
| `serve.sh` | Local live server |
| `.nojekyll` | Jekyll bypass |

## Key Flows

- Lehrplan (`lehrplan/`) → KM-Steckbriefe (`lehrplan/kompetenzmodule/`) → Semesterpläne (`lehrplan/pmm-hwit/jg<N>-semesterplan-*.md`) → prepared units (`unterricht/<PREFIX>-<NN>-<slug>/lesson.html`)
- Semesterpläne → Selbststudium-Lektionen (`selbststudium/prepared-lessons/`) → Learning Records (`learning-records/`)
- Semesterplan JG4-WS → prepared units (`unterricht/SA-…`, `unterricht/KM5-…`) ↔ dated cohort lessons (`<klasse>/YYYY-MM-DD__thema/lesson.html`)
- **Master/Kopien (#14):** Master units under `unterricht/` → cohort-specific copies/adaptions in the cohort folder (e.g. `5ahwit/hausaufgaben/`); cohort `prepared-lessons/` dissolved 2026-09-28 (#20)
- All HTML → shared `assets/` via inline bootstrap; badge via `assets/site.js`
- Open-Source material canon (`lehrplan/r4ds-abdeckung.md`, `RESOURCES.md`) → reading assignments („link, don't copy", #6)
- `GLOSSAR.md` + `lehrplan/ressourcen-youtube.md` → `Unterlagen/build-ressourcen.py` → `unterricht/ressourcen/{glossar,videos}.html` → deployed via `pages.yml`; linked from landing page and sidebar (#68)
