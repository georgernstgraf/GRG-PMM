/* =========================================================================
   GRG-PMM — Lesson-Manifest (Single Source of Truth für die Navigation, #65).

   Enthält alle Lessons der Lernplattform, gruppiert wie die Landing Page.
   Felder je Lesson:
     path  — Pfad unterhalb des Repo-Roots. Bewusst **genau ein Pfad pro
             Zeile** in doppelten Anführungszeichen: Unterlagen/check-links.sh
             extrahiert die Pfade per grep und prüft Existenz + Gegenprobe
             (jede Lesson im Manifest, jeder Manifest-Pfad existiert).
     title — Titel der Lesson (so wie im bisherigen Navigator).
     blurb — Ein-Zeiler „Worum geht's“ (leer, wenn die Lesson keinen hat).
     group — Kennung aus window.SITE.lessonGroups (Reihenfolge dort = Anzeige).

   Wird von assets/loader.js VOR assets/nav.js geladen (Daten vor Logik).
   Die Root-index.html rendert ihre Liste aus diesem Manifest; die Sidebar
   in assets/nav.js markiert die aktuelle Lesson per exaktem Pfadvergleich.
   beispiele/<slug>/-Nachträge bleiben bewusst draußen — sie sind Zusatz-
   projekte, keine Lessons (CONVENTIONS #56).
   ========================================================================= */
window.SITE = window.SITE || {};

window.SITE.lessonGroups = [
  { id: "sa-r", label: "SA — Schulautonom: R-Grundlagen" },
  { id: "sa-recht", label: "SA — Schulautonom: Daten, Recht & Gesellschaft" },
  { id: "km5", label: "KM5 — Zählen & Verteilungen" },
  { id: "km6", label: "KM6 — Daten visualisieren" },
  { id: "km7", label: "KM7 — Testen & Entscheiden" }
];

window.SITE.lessons = [
  { path: "unterricht/SA-00-was-kann-r/lesson.html", title: "Was kann R?", blurb: "Einstieg: Konsole vs. Skript, R rechnet/liest/zeigt/rechnet, erster t.test", group: "sa-r" },
  { path: "unterricht/SA-01-datenvisualisierung-ggplot/lesson.html", title: "Daten visualisieren", blurb: "ggplot: Geometrie, Mapping, Facetten — R4DS Kap. 1/2", group: "sa-r" },
  { path: "unterricht/SA-02-daten-transformieren-dplyr/lesson.html", title: "Daten transformieren", blurb: "dplyr: fünf Verben, Pipe, group_by/summarise — R4DS Kap. 3/4/6", group: "sa-r" },
  { path: "unterricht/SA-03-daten-einlesen-deskriptiv/lesson.html", title: "Daten einlesen & deskriptiv", blurb: "read_csv, EDA, Lagemaße/Streuung, Boxplot — R4DS Kap. 7/10", group: "sa-r" },
  { path: "unterricht/SA-04-daten-einlesen-raue-wirklichkeit/lesson.html", title: "Daten einlesen II: die raue Wirklichkeit", blurb: "CSV/Excel aus der Wildbahn: Preamble, NA-Marker, Semikolon, kodierte Amtstabellen", group: "sa-r" },
  { path: "unterricht/SA-08-wer-darf-die-daten-sehen/lesson.html", title: "Wer darf die Daten sehen?", blurb: "Datenschutz, Informationsfreiheit und Rechnungshof: wer darf welche Daten sehen — Zeitstrahl zum IFG, Statistikgeheimnis, kleine Zellen in Kreuztabellen", group: "sa-recht" },
  { path: "unterricht/KM5-01-binomialkoeffizient-pascalsches-dreieck/lesson.html", title: "Binomialkoeffizient & Pascalsches Dreieck", blurb: "", group: "km5" },
  { path: "unterricht/KM5-02-binomialverteilung-und-annahmeschwelle/lesson.html", title: "Binomialverteilung & Annahmeschwelle", blurb: "", group: "km5" },
  { path: "unterricht/KM5-03-ziehen-ohne-zuruecklegen/lesson.html", title: "Ziehen ohne Zurücklegen", blurb: "", group: "km5" },
  { path: "unterricht/KM5-04-lage-und-streumasse/lesson.html", title: "Lage- & Streumaße", blurb: "Modus, Schiefe, Robustheit und Streuungsmaße im Vergleich — Festigung zu SA-03", group: "km5" },
  { path: "unterricht/KM5-05-parameter-vs-schaetzwert/lesson.html", title: "Parameter vs. Schätzwerte", blurb: "μ/σ vs. x̄/s, Erwartungstreue, Bessel n−1, Gesetz der großen Zahlen — mit R-Simulationen", group: "km5" },
  { path: "unterricht/KM5-06-normalverteilung-und-standardisierung/lesson.html", title: "Normalverteilung & Standardisierung", blurb: "Dichte als Fläche, 68-95-99,7, z-Transformation, pnorm/qnorm — normal vs. binomial", group: "km5" },
  { path: "unterricht/KM5-07-exponentialverteilung/lesson.html", title: "Exponentialverteilung", blurb: "Rate λ, Wartezeit 1/λ, pexp/qexp/rexp, Gedächtnislosigkeit — von Poisson zu den Ausfallzeiten", group: "km5" },
  { path: "unterricht/KM6-01-boxplot-und-grafikwahl/lesson.html", title: "Boxplot & Grafikwahl", blurb: "", group: "km6" },
  { path: "unterricht/KM7-01-mittelwertsvergleich-t-test/lesson.html", title: "Mittelwertsvergleich (t-Test)", blurb: "", group: "km7" },
  { path: "unterricht/KM7-02-chi-quadrat-test/lesson.html", title: "Chi-Quadrat-Test", blurb: "", group: "km7" },
  { path: "unterricht/KM7-03-teststaerke-und-stichprobenumfang/lesson.html", title: "Teststärke & Stichprobenumfang", blurb: "", group: "km7" },
  { path: "unterricht/KM7-04-rstudio-projekt-und-skript/lesson.html", title: "RStudio, Projektordner & R-Skripte", blurb: "", group: "km7" },
  { path: "unterricht/KM7-05-rscript-und-kommandozeile/lesson.html", title: "Rscript & die Kommandozeile", blurb: "", group: "km7" },
  { path: "unterricht/KM7-06-strompreise-verteilung/lesson.html", title: "Strompreise: Verteilung beschreiben", blurb: "Eurostat-Daten, Schnitt wählen, Streuungsmaße, Normalverteilung prüfen", group: "km7" },
  { path: "unterricht/KM7-07-strompreise-mittelwertsvergleich/lesson.html", title: "Strompreise: Österreich testen", blurb: "Einstichproben-t-Test, Effektgröße, gepaarte Bänder → Wilcoxon", group: "km7" },
  { path: "unterricht/KM7-08-sankey-stofffluesse/lesson.html", title: "Sankey-Diagramm: Wohin fährt Österreichs Müll?", blurb: "gerichteter gewichteter Graph, networkD3, Eurostat-Abfalldaten 2024, Bilanzprüfung", group: "km7" }
];
