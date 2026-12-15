# Klassenanalyse — Praxistest PMM, 5AHWIT, 2026-12-09

**Grundlage:** 17 Abgaben, bewertet gegen die Lösungsdatei; Gesamtpunkte 40
(Aufgabe 1: 8, Aufgabe 2: 12, Aufgabe 3: 8, Aufgabe 4: 12). Die Punktespanne
reicht von 2 bis 29 Punkten, der Durchschnitt liegt bei 20,2, der Median bei
20 Punkten. Zwei Abgaben enthalten keine verwertbare Arbeit.

## Überblick

Die technische Arbeit ist deutlich stärker als die Deutung. Aufgabe 2 (Excel
von Hand) ist mit durchschnittlich 10,2 von 12 Punkten der beste Teil des
Tests; 14 von 17 Abgaben haben die Mappe vollständig und richtig gerechnet.
Aufgabe 1 liegt bei 6,2 von 8 Punkten. Aufgabe 3 fällt auf 2,1 von 8 und
Aufgabe 4 auf 1,7 von 12 ab — beide Aufgaben verlangen kein neues Wissen,
sondern das Ablesen und Deuten der eigenen Ausgabe.

Der Bruch liegt zwischen „rechnen" und „lesen": Wer die Zahlen erzeugt hat,
hat sie häufig nicht interpretiert. Sieben Abgaben haben `studierende.R`
ausgeführt, aber keine davon hat alle vier Frageteile vollständig beantwortet.

## Häufigste Fehler

| Stelle | Betroffene | Typischer Fehler |
|---|---:|---|
| A3 komplett | 7 | Antwortblöcke leer, obwohl die Zahlen in der eigenen Mappe stehen (B32, B33, B34, B36, B37) |
| A4 Ausführen | 10 | `studierende.R` nicht ausgeführt — die vier Abschnitte fehlen deshalb |
| A4 4b | 3 | drei richtige Residuenwerte genannt, aber ohne Fachrichtung und ohne Richtung |
| A3 3b | 3 | X² bei verdoppelten Zahlen falsch (2,37 bzw. 445 statt 26,66) |
| A3 3c | 3 | H₀ verworfen statt beibehalten, obwohl p = 0,55 über 0,05 liegt |
| A3 3d | 6 | die beiden Gründe (Fallzahl, Zellenzahl) nicht genannt |
| A4 4a | 3 | Pädagogik (70,5 %) als höchsten Frauenanteil genannt statt Gesundheit und Soziales (76,9 %) |
| Dateiname | 10 | Skript heißt nicht `analyse.R` (`Analyse.R`, `analyse1.R`, `Aufgabe 1.R`, …) |
| `.Rproj` | 5 | keine Projektdatei abgegeben, teils nur Windows-Reste von `Z:`-Pfaden |
| Werte-Schreibweise | 5 | `"außerhalb"`/`"in toleranz"`/`"ausserhab"` statt `"ausserhalb"`/`"in_Toleranz"` |

Zwei Muster fallen auf:

1. **Verdoppeln ohne Formeln.** Wer die acht Beobachtungen verdoppelt, aber die
   Summen als feste Zahlen stehen lässt, bekommt ein X² von 445 statt 26,66,
   weil Excel mit den alten Erwartungswerten weiterrechnet. Der Fehler ist
   didaktisch wertvoll: er zeigt genau, warum X² ohne die Randsummen nicht
   funktioniert.
2. **Zahl gelesen, Deutung nicht geschrieben.** Die p-Werte, Residuen und
   Frauenanteile stehen in vielen Mappen richtig, aber die Antwortblöcke
   bleiben leer. Der Punkteschlüssel vergibt die Punkte für die Sätze, nicht
   für die Zellen.

## Empfehlungen für den Unterricht

1. **Die eigene Ausgabe lesen üben.** Eine kurze Übung: Konsole mit vier
   Abschnitten, dazu vier Fragen, die nur mit den sichtbaren Zahlen zu
   beantworten sind. Genau das ist Aufgabe 4.
2. **Die Entscheidungsregel automatisieren.** „p kleiner als 0,05 heißt H₀
   verwerfen, p größer als 0,05 heißt H₀ beibehalten" als Merksatz, dann die
   Folgerung in einem Satz: kein Beleg für einen Unterschied, aber auch kein
   Beweis für Gleichheit.
3. **X² und Fallzahl trennen.** Das Verdoppelungsexperiment einmal mit und
   einmal ohne Formeln in den Randsummen durchführen — 26,66 gegen 445 macht
   den Unterschied unmittelbar sichtbar.
4. **Die Residuentabelle als Tabelle lesen.** Zu einer Zelle gehören vier
   Angaben: Fachrichtung, Spalte, Wert und Richtung. Ohne die Richtung ist die
   Zahl nicht interpretiert.
5. **Dateikonventionen sind Teil der Aufgabe.** Nur 7 von 17 Abgaben hatten
   `analyse.R` und eine `.Rproj`-Datei. Ein Abgaberitual (Projekt anlegen,
   Skript benennen, beides prüfen) verhindert formale Punktverluste.
6. **Werte wörtlich übernehmen.** Die Spalte `is_ok` und ihre beiden Werte
   stehen in der Angabe; fünf Abgaben haben sie umbenannt oder anders
   geschrieben.
7. **Absolute Pfade vermeiden.** Mehrere Skripte lesen über `Z:/angabe/...`.
   Das ist im Testbetrieb verständlich, macht die Abgabe aber auf jedem anderen
   Rechner unbrauchbar; relative Pfade sind Teil des Handwerks.

## Formales

- **Keine verwertbare Abgabe:** zwei Fälle (unveränderte Excel-Vorlage, kein
  Skript, keine Antworten). Eine davon hat immerhin `studierende.R` ausgeführt.
- **Abgabeform:** Skripte lagen teils auf der Ordnerebene, teils in `angabe/`.
  Gewertet wurde beides; die `.Rproj`-Datei musste im Abgabeordner liegen.
- **Halbpunkte:** In Aufgabe 4d sind halbe Punkte vorgesehen (je 0,5 P pro
  Erklärung); sie stehen so in den Punkte-Sidecars.
- **Unlesbare xlsx:** Das unveränderte Angabe-Template ist für `openpyxl`
  defekt (fehlendes `xl/drawings/drawing1.xml`). Die beiden betroffenen
  Abgaben wurden über den Rohinhalt geprüft; es waren keine Zellwerte
  vorhanden. Ein Werkzeugfehler wurde nicht als Schülerfehler gewertet.

## Prompt Injection Attempts

Keine Vorfälle. Es wurden keine Versuche festgestellt, die Bewertung durch
eingeschleuste Anweisungen zu beeinflussen.
