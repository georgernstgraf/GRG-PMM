# Aufgabe KM5-04 — Lage- & Streumaße

Name: _____________ &nbsp;&nbsp;&nbsp; Abgabe: _____________

**Lektüre:** NIST/SEMATECH e-Handbook of Statistical Methods,
[Kap. 1.3.5.11 Measures of Skewness and Kurtosis](https://www.itl.nist.gov/div898/handbook/eda/section3/eda35b.htm)
(englisch) — lies das Kapitel vor der Aufgabe. Wiederholung:
[Lektion SA-03 — Daten einlesen & deskriptive Statistik](../SA-03-daten-einlesen-deskriptiv/lesson.html).
Die Daten liegen in `daten/wartezeiten.csv` neben der Aufgabe
(Herkunft und Zweck: `daten/README.md`). Arbeitsverzeichnis:
Lektionsordner (der Ordner, in dem `daten/` liegt).

**Abgabe nach Vorgabe deiner Lehrperson.**

---

## Beispiel 1: Der Wartezeit-Datensatz (Kernübung)

Lies die Datei in R ein:

```r
library(tidyverse)
warte <- read_csv("daten/wartezeiten.csv")
```

Die Kontrollwerte in Klammern dienen dir zum Selbstcheck — dein
R-Skript soll sie reproduzieren.

### 1a. Einlesen und Erstblick

- Wie viele Zeilen und Spalten hat die Datei? Welchen Typ haben `gruppe`
  und `dauer_min`?
- Wie viele Beobachtungen hat jede Gruppe?
  (Kontrollwerte: A 10 · B 10 · C 15)
- Bestimme den Modus von Gruppe C mit `table()`. Welcher Wert ist es, und
  wie oft kommt er vor? (Kontrollwert: 50, 4-mal)
- Was liefert `mode(warte$dauer_min)`? Warum ist das nicht der Modus?

### 1b. Lage, Schiefe, Ausreißer

- Berechne für jede Gruppe Mittelwert und Median.
  (Kontrollwerte: A 50 / 50 · B 50 / 50 · C 54,2 / 50)
- Welche Gruppe ist rechtssteil? Begründe mit der Schwanz-Regel in einem
  Satz.
- Entferne in Gruppe C den Wert 120 (`c_ohne <- c_werte[c_werte != 120]`)
  und vergleiche Mittelwert, Median, sd, IQR, Varianz und Spannweite mit
  und ohne 120.
  (Kontrollwerte: mean 54,2 → 49,5 · median 50 → 50 · sd 18,31 → 2,07 ·
  IQR 2,5 → 2,5 · var 335,31 → 4,27 · Spannweite 75 → 8)
- Welche Kennzahlen sind robust? Erkläre in zwei Sätzen, warum Median und
  IQR robust sind, sd und Spannweite aber nicht.

### 1c. Streuung vergleichen

- A und B haben beide Mittelwert 50. Berechne sd, IQR, Varianz und
  Spannweite beider Gruppen.
  (Kontrollwerte: A sd 1,15 · IQR 1,5 · var 1,33 · Spannweite 4 ·
  B sd 17,82 · IQR 17,5 · var 317,56 · Spannweite 60)
- Welche zwei Kennzahlen würdest du in der Schichtbesprechung berichten,
  wenn ein Ausreißer in den Daten steckt? Warum?
- Zeichne einen Boxplot je Gruppe
  (`ggplot(warte, aes(x = gruppe, y = dauer_min)) + geom_boxplot()`).
  Welcher Punkt fällt auf, und welche Box ist am breitesten?

### 1d. Vorhersage (ohne R — erst hinschreiben!)

Was passiert mit Mittelwert, Median, sd und IQR von Gruppe B, wenn du den
größten Wert 80 durch 100 ersetzt?

Vorhersage: _________________________________________________

Prüfe danach in R:

```r
b <- warte$dauer_min[warte$gruppe == "B"]
b_neu <- c(b[b != 80], 100)
c(mean = mean(b_neu), median = median(b_neu),
  sd = sd(b_neu), iqr = IQR(b_neu))
```

---

## Beispiel 2: Selbsttest im WÜ-Format

Vier Fragen, vier Optionen, **0 bis 4 richtig**. Erst alle Antworten
ankreuzen, dann die Musterlösung lesen.

**2.1** Welche Aussagen zum Modus sind richtig?

- [ ] In Gruppe C ist 50 der Modus, weil der Wert viermal vorkommt.
- [ ] In Gruppe B hat jeder Wert die Häufigkeit 1 — ein Modus sagt dort nichts aus.
- [ ] `mode(x)` liefert in R den häufigsten Wert einer Zahlenreihe.
- [ ] Der Modus lässt sich aus `summary()` direkt ablesen.

**2.2** Für Gruppe C gilt `mean = 54,2` und `median = 50`. Welche Aussagen
stimmen?

- [ ] Die Verteilung ist rechtssteil; der Ausreißer 120 zieht den Mittelwert nach oben.
- [ ] Der Median bleibt bei 50, weil die mittleren sortierten Werte um 50 liegen.
- [ ] Mittelwert größer als Median bedeutet linkssteile Verteilung.
- [ ] Der Ausreißer 120 liegt innerhalb der mittleren 50 % der Daten.

**2.3** Welche Aussagen über den Umgang mit dem Ausreißer 120 stimmen?

- [ ] Den Wert 120 löschen, weil er den Mittelwert stört.
- [ ] Den Wert 120 durch den Mittelwert 54,2 ersetzen.
- [ ] Den Wert 120 durch 50 ersetzen, weil 50 der Modus ist.
- [ ] Den Wert 120 ignorieren und weiter nur den Mittelwert 54,2 berichten.

**2.4** Welche Aussagen zu den Streuungsmaßen stimmen?

- [ ] `var(x)` hat die Einheit Minuten², `sd(x)` wieder Minuten.
- [ ] Zwei Gruppen mit gleichem Mittelwert 50 können verschiedene IQRs haben.
- [ ] Die Spannweite hängt nur von Minimum und Maximum ab und ist deshalb empfindlich.
- [ ] IQR = Max − Min.

### Musterlösung

| Frage | Lösungsmenge | Kurzbegründung |
|---|---|---|
| 2.1 | 1, 2 | 50 kommt in Gruppe C viermal vor; in Gruppe B sind alle Werte verschieden. `mode()` liefert den Datentyp, `summary()` zeigt keinen Modus. |
| 2.2 | 1, 2 | 54,2 > 50 heißt rechtssteil; 120 zieht den Mittelwert, der Median bleibt bei 50. Mittel > Median ist nicht linkssteil, und 120 gehört nicht zu den mittleren 50 %. |
| 2.3 | keine | Ausreißer nicht reflexhaft löschen, ersetzen oder ignorieren: erst die Ursache prüfen und Median + IQR plus Ausreißer getrennt berichten. |
| 2.4 | 1, 2, 3 | `var` liefert min², `sd` min; A und B haben Mittel 50, aber IQR 1,5 vs. 17,5; Spannweite = Max − Min ist empfindlich. IQR = Q3 − Q1, nicht Max − Min. |

---

## Beispiel 3: Transfer — eine Gehaltsreihe

Ein Betrieb hat zehn Beschäftigte. Monatsgehälter in Euro:

```r
gehalt <- c(2400, 2500, 2500, 2500, 2500, 2600, 2600, 2700, 2800, 18000)
```

### 3a. Kennzahlen und Schiefe

- Berechne Mittelwert, Median, Modus, sd, IQR und Spannweite.
  (Kontrollwerte: mean 4 110 · median 2 550 · Modus 2 500 (4-mal) ·
  sd 4 881,81 · IQR 175 · Spannweite 15 600)
- Ist die Verteilung symmetrisch, rechtssteil oder linkssteil? Begründe
  mit dem Vergleich von Mittelwert und Median.
- Welche Zahl beschreibt das typische Gehalt besser? Warum?

### 3b. Ein Satz für die Belegschaft

Der Chef sagt: „Das Durchschnittsgehalt ist 4 110 €.“ Formuliere eine
fachlich korrekte Antwort in zwei bis drei Sätzen. Nenne mindestens drei
Kennzahlen (Median, IQR, Ausreißer) und erkläre, warum der Mittelwert
allein irreführt.

### 3c. Was wäre, wenn … (Vorhersage zuerst!)

Ersetze in `gehalt` den Wert 18 000 durch 3 000. Sage zuerst vorher, was
mit Mittelwert, Median, sd, IQR und Spannweite passiert, und prüfe dann:

```r
gehalt_neu <- c(gehalt[gehalt != 18000], 3000)
c(mean = mean(gehalt_neu), median = median(gehalt_neu),
  sd = sd(gehalt_neu), iqr = IQR(gehalt_neu),
  spanne = diff(range(gehalt_neu)))
```

Kontrollwerte: mean 2 610 · median 2 550 · sd 179,20 · IQR 175 ·
Spannweite 600. Welche Kennzahl hat sich kaum verändert, welche springt?
