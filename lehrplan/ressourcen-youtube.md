# Video-Kanal-Katalog Statistik — YouTube-Empfehlungen

**Zweck:** Zentraler Katalog der empfohlenen Statistik-YouTube-Kanäle, ab
KM5-Basis (Verteilungen, Parameterschätzer) bis sehr fortgeschritten (Bayes,
MCMC, ML). Hier steht *welche Kanäle es gibt* (Spanne, Community-Urteil,
Einstiegs-Playlists); die Zuordnung *Medium → Lehrstoff-Key* bleibt in
[`ressourcen-matrix.md`](ressourcen-matrix.md) (dort nur ein Pointer auf
diesen Katalog — Kanäle spannen mehrere KM, Lizenzprüfung entfällt beim
bloßen Verlinken).

Erstellt: 2026-12-16 · Issue: [#63](https://github.com/georgernstgraf/GRG-PMM/issues/63)
(Sub-Issue von #6) · Recherche: House-Search `deepseek_search`, Quellenarten:
Reddit/Foren-Zitate über Aggregatoren, Hacker News, Kaggle-Diskussionen,
LinkedIn-Fachposts, kuratierte Uni-Ressourcenlisten (GMU Infoguide,
Morrison-Lab, Statology, learnwithpath).

## Top 5

### 1. StatQuest with Josh Starmer — Basis bis sehr fortgeschritten

- **Kanal:** <https://www.youtube.com/@statquest>
- **Spanne:** Histogramm/Mittelwert/Normalverteilung → Konfidenzintervalle,
  t-Test, Regression, MLE → MCMC, Bayes, neuronale Netze. Deckt KM5 bis weit
  über KM9.
- **Community:** In Data-Science-Threads meistgenannter Statistik-Kanal —
  Zitate: „life saver", „second to none", „the MVP for absolute beginners";
  Hacker News: „To this day I haven't found a teacher who could express
  complex ideas as clearly and concisely as Starmer does". Einhelliger
  Einwand: Konzept-Bibliothek statt kompletter Kurs — Aufgaben daneben nötig.
- **Einstieg:** Playlist *Statistics Fundamentals*.

### 2. MarinStatsLectures (Mike Marin, UBC) — Basis bis Mittelstufe, mit R

- **Kanal:** <https://www.youtube.com/@marinstatslectures>
- **Spanne:** Deskriptive Statistik, Verteilungen (KM5) → Inferenz (KM6) →
  Regression (KM7), durchgehend mit R-Demos; echte UBC-Vorlesungen (SPPH400).
- **Community:** In Lern-Roadmaps fast immer neben Khan Academy und StatQuest
  gelistet; Uni-Kurs-Herkunft und konzeptioneller (statt formelgetriebener)
  Stil werden hervorgehoben (Statology „7 Best", diverse GitHub-Roadmaps).
- **Einstieg:** Playlist *Statistics Course for Beginners*.
- **Anmerkung:** R-Fokus passt direkt zum PMM-Unterricht — Erst-Kandidat.

### 3. Harvard Stat 110 (Joe Blitzstein) — sehr fortgeschritten

- **Kanal:** <https://www.youtube.com/@harvard>(Playlist *Stat 110*) ·
  Kursseite: <https://projects.iq.harvard.edu/stat110/home>
- **Spanne:** Vollständige Wahrscheinlichkeitsvorlesung (34 Vorträge) inkl.
  Buch (Blitzstein & Hwang, frei) — die rigorose Basis hinter KM6/KM9
  (Schätzen, Verteilungstheorie, Bayes).
- **Community:** Seltene Foren-Einstimmigkeit: „the single best probability
  course on the internet", „the gold-standard probability course, free"
  (Roadmaps, LinkedIn, Reddit); gelobt werden die „story proofs" (Intuition
  vor Formalismus).
- **Einstieg:** Lecture 1 (Probability and Counting).

### 4. jbstatistics (Jeremy Balka) — Basis bis Mittelstufe, prüfungsnah

- **Kanal:** <https://www.youtube.com/@jbstatistics>
- **Spanne:** Verteilungen, Stichprobenverteilungen, Konfidenzintervalle,
  Hypothesentests, ANOVA, Regression — die Mechanik von KM5–KM7.
- **Community:** Uni-Kanallisten: „concise, accurate introductory probability
  and inference" (Morrison-Lab, GMU Infoguide); Nutzer nutzen ihn, um „the
  mechanics behind confidence intervals, hypothesis tests, ANOVA or
  regression" festzuzurren.
- **Einstieg:** Playlist *Confidence Intervals* oder *Hypothesis Testing*.

### 5. 3Blue1Brown (Grant Sanderson) — Intuition, Basis bis fortgeschritten

- **Kanal:** <https://www.youtube.com/@3blue1brown>
- **Spanne:** Animiertes Konzeptverständnis: Bayes („the geometry of changing
  beliefs"), CLT, z-Scores, „What even IS probability?".
- **Community:** Reddit/Astral Codex Ten: „it does a great job introducing
  ideas like Bayes theorem at an intro college level" — der Bayes-Video-
  Goldstandard. Vorbehalt: kein vollständiger Kurs, sondern der
  Intuition-Builder *neben* einem der anderen vier.
- **Einstieg:** Video *Bayes theorem, the geometry of changing beliefs*.

## Nahe dran / Sonderinteresse

| Kanal | Spanne | Community-Stimme |
|---|---|---|
| [zedstatistics](https://www.youtube.com/@zedstatistics) (Justin Zeltzer) | Basis–Mittel, stark bei Regression/Ökonometrie (KM7) | Kaggle/LinkedIn: „made me learn statistics in a very easy way"; „Teach me STATISTICS in half an hour" wird überall empfohlen |
| [Brandon Foltz](https://www.youtube.com/@BrandonFoltz) (Statistics 101) | Basis–GLM, langsam & geduldig | Uni-Listen: „traditional, slow, and encouraging professor"; Achtung: letzte Aktivität 1–3 Jahre zurück |
| [vonjd](https://www.youtube.com/user/vonjd) — Prof. Holger von Jouanne-Diedrich | Einzelfälle: Quant Finance, KI, R (deutsch) | Keine Kanal-Reputation, aber Foren-Größe: Top-Nutzer Quant StackExchange (User #12), Autor des OneR-R-Pakets, Blog *Learning Machines* (blog.ephorie.de; Kategorien Statistics/Learning R). Kanal klein & episodisch („Reich durch Mathe", KI-Vortrag) — Einzellinks lohnen, kein Kursersatz |

## Deutschsprachige Ergänzung (Software-orientiert)

- **Statistik am PC** (Björn Walther) — <https://www.youtube.com/@StatistikamPC_BjoernWalther>:
  größter deutschsprachiger Statistikkanal (~800 Tutorials, R/SPSS/Excel);
  in Uni-Wikis (Hildesheim) und Literaturlisten verlinkt.
- **DATAtab Deutsch** — kurze Konzeptclips, deutsche Auskopplung des
  Software-Anbieters (seit 2023).
- **Statistik-Akademie** (Daniela Keller) — deutsch, Grundlagen; in
  Uni-Literaturlisten (Göttingen) empfohlen.

## Zuordnung zu Kompetenzmodulen (grob)

| Stufe | Kanäle |
|---|---|
| KM5 (Verteilungen, Schätzer) | MarinStatsLectures, jbstatistics, StatQuest (*Statistics Fundamentals*) |
| KM6 (Inferenz, Darstellung) | jbstatistics, StatQuest, MarinStatsLectures |
| KM7 (Tests, Regression) | StatQuest, zedstatistics, Brandon Foltz |
| KM9/fortgeschritten (Bayes, MCMC, ML) | Stat 110, StatQuest, 3Blue1Brown |

## Pflege

Neue Kanäle oder Playlist-Änderungen: **nur hier** eintragen — die Matrix
bekommt keine KM-Zeilen dazu, nur diesen einen Pointer. Kanalaktivität
prüfen (Beispiel: Brandon Foltz dormat), bevor ein Kanal in eine Lesson
eingebaut wird.
