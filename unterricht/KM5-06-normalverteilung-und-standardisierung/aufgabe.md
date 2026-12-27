# Aufgabe KM5-06 — Normalverteilung & Standardisierung

Name: _____________ &nbsp;&nbsp;&nbsp; Abgabe: _____________

**Lektüre:** Navarro (englisch),
[Kap. 9 Introduction to probability](https://learningstatisticswithr.com/09-probability.html)
und
[Kap. 10 Estimating unknown quantities from a sample](https://learningstatisticswithr.com/10-estimation.html)
— lies beide Kapitel vor der Aufgabe. Kap. 9 erklärt die Normalverteilung,
die Dichtekurve und warum Wahrscheinlichkeiten Flächen sind; Kap. 10
verbindet das mit den Parameterschätzern aus KM5-05.

---

## Beispiel 1: Kernübung — Flächen und z-Werte an der Hülse

Maschine M3 fertigt Hülsen mit μ = 10,00 mm und σ = 0,15 mm. Die Toleranz
liegt bei 9,85 bis 10,15 mm.

**a) R-Ausgaben notieren.** Führe den Code aus und notiere die vier
gerundeten Werte:

```r
round(pnorm(10.15, mean = 10, sd = 0.15), 4)
round(pnorm(9.85, mean = 10, sd = 0.15), 4)
round(pnorm(10.15, 10, 0.15) - pnorm(9.85, 10, 0.15), 4)
round(pnorm(10.15, 10, 0.15, lower.tail = FALSE), 4)
```

- `pnorm(10.15, ...)` = ________
- `pnorm(9.85, ...)` = ________
- Fläche zwischen 9,85 und 10,15 mm = ________
- Fläche rechts von 10,15 mm = ________
- Welcher Anteil liegt außerhalb der Toleranz? ________

**b) Erklären.** In zwei Sätzen: `dnorm(10, 10, 0.15)` liefert rund 2,66.
Warum ist das keine Wahrscheinlichkeit, obwohl der Wert größer als 1 ist?
Was berechnet stattdessen `pnorm(10.15, 10, 0.15) - pnorm(9.85, 10, 0.15)`?

_________________________________________________

_________________________________________________

**c) Standardisieren.** Berechne z für 10,21 mm und für 9,85 mm mit
μ = 10,00 mm und σ = 0,15 mm. Welcher z-Wert bedeutet „genau eine
Standardabweichung über dem Mittel“?

```r
(10.21 - 10) / 0.15
(9.85 - 10) / 0.15
```

- z für 10,21 mm = ________ &nbsp;&nbsp; z für 9,85 mm = ________
- Eine Standardabweichung über dem Mittel entspricht z = ________

---

## Beispiel 2: WÜ-Selbsttest — Dichte, pnorm und qnorm

**a) Vier Aussagen — welche stimmen?** Kreuze an (0 bis 4 richtige möglich).
Löse zuerst ohne R.

- [ ] **A:** `dnorm(10, 10, 0.15)` gibt etwa 2,66 aus; das ist die Dichte
  an der Stelle 10 mm, keine Wahrscheinlichkeit.
- [ ] **B:** `pnorm(10.15, 10, 0.15, lower.tail = FALSE)` liefert die
  Wahrscheinlichkeit, dass eine Hülse höchstens 10,15 mm misst.
- [ ] **C:** Bei einer Normalverteilung ist die Wahrscheinlichkeit für genau
  10,000 mm gleich 0; Wahrscheinlichkeiten stecken in Intervallen (Flächen).
- [ ] **D:** `qnorm(0.95, 10, 0.15)` liefert 10,25 mm — 95 % der Hülsen
  liegen darunter.

**b) Abfüllanlage durchrechnen.** Eine Abfüllanlage füllt 500 g mit
σ = 8 g. Berechne zuerst z für 516 g, dann die Wahrscheinlichkeit, dass eine
Packung mehr als 516 g enthält. Welche Grenzen halten die mittleren 95 % der
Füllmengen?

```r
(516 - 500) / 8
pnorm(516, mean = 500, sd = 8, lower.tail = FALSE)
qnorm(c(0.025, 0.975), mean = 500, sd = 8)
```

- z = ________
- P(X > 516 g) = ________
- Mittlere 95 %: ________ bis ________ g

**Musterlösung:**

- **a)** Richtig sind **A, C und D** (drei richtige). B ist falsch:
  `lower.tail = FALSE` liefert die rechte Fläche P(X > 10,15) = 0,1587.
  „Höchstens 10,15 mm“ wäre `pnorm(10.15, 10, 0.15)` = 0,8413.
- **b)** z = (516 − 500) / 8 = 2. Damit ist
  P(X > 516) = `pnorm(2, lower.tail = FALSE)` = 0,0228, also etwa 2,28 %.
  Die mittleren 95 % liegen zwischen 484,32 g und 515,68 g.
- **Erklärung zu B:** `lower.tail = FALSE` dreht die Fläche um und liefert
  die Wahrscheinlichkeit oberhalb der Grenze; „höchstens“ braucht die
  Standardrichtung von `pnorm`.

---

## Beispiel 3: Transfer — Dichtringe und Getränkeflaschen

Eine neue Anlage fertigt Dichtringe mit Innendurchmesser 25,00 mm und
σ = 0,20 mm. Eine zweite Anlage füllt Getränkeflaschen mit 750 ml und
σ = 5 ml. Bei der Qualitätskontrolle fallen ein Dichtring mit 25,52 mm und
eine Flasche mit 762 ml auf.

**a) z-Werte vergleichen.** Berechne für beide Abweichungen den z-Wert und
die Wahrscheinlichkeit, dass ein Wert mindestens so weit über dem Mittel
liegt (`pnorm(..., lower.tail = FALSE)`). Welche Abweichung ist relativ
außergewöhnlicher? Begründe mit den z-Werten.

```r
(25.52 - 25) / 0.20
(762 - 750) / 5
pnorm(25.52, mean = 25, sd = 0.20, lower.tail = FALSE)
pnorm(762, mean = 750, sd = 5, lower.tail = FALSE)
```

- z Dichtring = ________ &nbsp;&nbsp; z Flasche = ________
- P(Dichtring ≥ 25,52 mm) = ________ &nbsp;&nbsp;
  P(Flasche ≥ 762 ml) = ________
- Relativ außergewöhnlicher: ________

_________________________________________________

**b) Simulation und Grafik.** Simuliere 2000 Dichtringe mit
`set.seed(2026)` und `rnorm(2000, mean = 25, sd = 0.20)`. Berechne den Anteil
innerhalb ±1σ (24,80 bis 25,20 mm) sowie `sd()`. Vergleiche mit der
68-95-99,7-Regel. Ergänze die Grafik um Histogramm und Dichtekurve (die
beiden `geom_*`-Schichten fehlen noch):

```r
library(tidyverse)

set.seed(2026)
ringe <- rnorm(2000, mean = 25, sd = 0.20)
round(mean(abs(ringe - 25) <= 0.20), 3)
round(sd(ringe), 3)

daten <- data.frame(durchmesser = ringe)
ggplot(daten, aes(x = durchmesser)) +
  # Hier fehlen geom_histogram(aes(y = after_stat(density)), ...)
  # und stat_function(fun = dnorm, args = list(mean = 25, sd = 0.20))
  labs(x = "Durchmesser in mm", y = "Dichte") +
  theme_minimal()
```

- Anteil innerhalb ±1σ = ________ &nbsp;&nbsp; `sd(ringe)` = ________
- Passt das zur 68-95-99,7-Regel? ________

_________________________________________________

**c) Quantile und Abgrenzung.** Für die Flaschanlage: Welche Füllmenge
unterschreiten nur 2,5 % der Flaschen? Welche Grenzen halten die mittleren
99 %? Berechne mit `qnorm`. Erkläre außerdem in einem Satz, warum man für
die *Anzahl* der Flaschen unter einer Mindestfüllmenge (z. B. 745 ml) die
Binomialverteilung braucht.

```r
qnorm(0.025, mean = 750, sd = 5)
qnorm(c(0.005, 0.995), mean = 750, sd = 5)
```

- Untere 2,5-%-Grenze: ________ ml
- Mittlere 99 %: ________ bis ________ ml

Warum Binomialverteilung für die Anzahl? _______________________________

_________________________________________________
