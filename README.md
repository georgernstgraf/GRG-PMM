# GRG-PMM

**Prozessmanagement (PMM) — Maturafach der Wirtschaftsingenieure**  
HTL Spengergasse — Abteilung Technisches Management & Umwelt

> **Lernplattform (GitHub Pages):** <https://georgernstgraf.github.io/GRG-PMM/> —
> veröffentlicht werden nur die vorbereiteten Lektionen aus
> [`unterricht/`](./unterricht/) (flache Ordner `<PREFIX>-<NN>-<slug>/` mit `lesson.html`).

---

## Beurteilung

Die Note setzt sich aus drei gleich gewerteten Bereichen zusammen:

| Bereich | Gewicht |
|---|---|
| PLF (Praxis-Leistungs-Feststellung) | 1/3 |
| Hausübungen | 1/3 |
| Mitarbeit | 1/3 |

Mitarbeit umfasst auch Schulübungen und Stundenwiederholungen; deren Qualität und
Intensität werden von der Lehrperson beurteilt.

## Hausübungen

- **Abgabe:** spätestens am nächsten Unterrichtstag **00:00 Uhr** (in der Regel eine Woche später).
- **Nachreichung:** jederzeit möglich – die erreichte Punktezahl zählt **75 %**.
- **Cutoff:** Genau **eine Woche vor dem Notenschluss, 00:00 Uhr**, ist Endtermin.
  Danach werden die Repos automatisiert ausgewertet.

---

## Übersicht

PMM ist das Maturafach der WIT-Abteilung. Es verbindet **statistische Datenanalyse mit R** und **betriebliches Umwelt- und Facility Management** zur ganzheitlichen Prozessoptimierung.

| Themenfeld | Inhalte |
|------------|---------|
| Statistische Methoden | Hypothesentests, SPC, Prozessfähigkeit, Versuchsmethodik (DOE), Zuverlässigkeit |
| Umweltmanagement | ISO 14001, Ökobilanz (LCA), Stoffflussanalyse, Umweltrecht |
| Facility Management | DIN EN 15221, Instandhaltung, Energiemanagement (ISO 50001) |
| Werkzeug | R / RStudio — von deskriptiver Statistik bis zur industriellen Versuchsplanung |

Der Lehrplan folgt **BGBl. II Nr. 262/2015, Anlage 1.28, Abschnitt 5** — rechtliche Grundlage für den gesamten Unterricht.

---

## Aufbau

| Verzeichnis | Inhalt |
|-------------|--------|
| `lehrplan/` | Lehrplan-Konvention, **Fach-Ebene** (Root): `METADATA.md`, `RIS/`, `kompetenzmodule/`, KM-keyed Ressourcen (`ressourcen-matrix.md`, `r4ds-abdeckung.md`) |
| `lehrplan/RIS/` | Gesetzestext-PDFs (BGBl. II Nr. 262/2015, ISO-Datum-Präfix) |
| `lehrplan/pmm-hwit/` | **Zweig-Ebene**: `LEHRPLAN.md` (Extrakt), `RIS.md`, Klassen-Extrakte `4HWIT/`+`5HWIT/`, Semesterpläne `jg{3,4,5}-semesterplan-{ws,ss}.md` |
| `unterricht/` | Vorbereitete Einheiten (flach): `<PREFIX>-<NN>-<slug>/` mit `lesson.html` (zugleich Präsentation), `aufgabe.md` + Tages-README-Vorlage, optionaler `daten/`-Unterordner für Schüler-Downloads (`KM<#>` = Kompetenzmodul, `SA` = schulautonom); `ressourcen/` mit den generierten Nachschlage-Seiten (Glossar, Video-Kanäle, #68) |
| `assets/` | **Ein zentraler Ordner** für CSS/JS/Daten, die alle Seiten referenzieren (Loader, Theme, Quiz, `betriebsdaten.csv`) |
| `4ahwit-x/`, `4ahwit-y/`, `5ahwit/` | Kohorten-Ablagen (klein, Repo-Root): Klassen-Hub, Datums-Ordner (`YYYY-MM-DD__thema/`), Teach-Workspace |
| `selbststudium/` | Lern-Workspace der Lehrperson (R/Statistik): `prepared-lessons/`, `reference/`, `learning-records/` |
| `index.html` | Einstiegsseite für GitHub Pages / lokalen Server |
| `serve.sh` | Startet den lokalen Live-Server (Repo-Root) |
| `GLOSSAR.md` | Abkürzungen & Fachbegriffe (AQL, DoE, R4DS, KM, …) |
| `Unterlagen/` | Thematische Referenzmaterialien und Skripten |
| `docs/` | Zentrale Dokumente (Projektangaben, AI-Wissensdateien) |
| `Projekte/` | Langfristige Vorhaben: [`fragestellungen-statistik/`](./Projekte/fragestellungen-statistik/) — Fragestellungen + kuratiertes Datenmaterial für KM7/KM9a (Statistik Austria OGD, Eurostat, Rdatasets); [`femizid-taeter-nationalitaet.md`](./Projekte/femizid-taeter-nationalitaet.md) — Detail-Recherche Kriminalstatistik/Chi² |

### Nutzung (lokal & GitHub Pages)

Die HTML-Seiten laufen über einen **Live-Server** (nicht `file://`):

```sh
./serve.sh          # → http://localhost:8000/
```

Online werden die Seiten über GitHub Pages ausgeliefert — als **Lernplattform**
werden dabei **nur** `index.html`, `assets/` und `unterricht/` veröffentlicht
(`.github/workflows/pages.yml`); Kohorten- und Planungsordner bleiben außen vor.
Die Asset-Pfade werden zur Laufzeit generisch über `assets/loader.js` aufgelöst
— ohne Repo-Namen, sodass die Struktur auch in anderen Repos funktioniert.

### Rechtliche Grundlagen

| Datei | Beschreibung |
|-------|-------------|
| `lehrplan/RIS/2015-09-17_Lehrplan_TechnischesManagement.pdf` | Fachspezifischer Lehrplan (RIS Anlage 1.28, 33 S.) |
| `lehrplan/RIS/2015-09-17_BGBl-II-262_Anlage-1_Allgemeiner-Teil-HTL.pdf` | Allgemeiner Teil aller HTL-Lehrpläne |
| `lehrplan/METADATA.md` | RIS-Verweise, Änderungshistorie, schulautonome Stundentafel |

---

## Klassen

| Klasse | Wintersemester | Sommersemester |
|--------|----------------|----------------|
| 4HWIT | Statistische Tests, Stichprobenprüfung, Umwelt-Grundlagen | SPC, Prozessfähigkeit, Umweltrecht & -methoden |
| 5HWIT | Industrielle Versuchsmethodik (DOE), Facility Management | Zuverlässigkeit, Energiemanagement, Maturavorbereitung |

> **Hinweis:** Dieses Repository ist öffentlich. Es enthält **keine** Test-Angaben.
