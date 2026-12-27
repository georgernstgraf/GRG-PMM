# Aufgabe KM5-07 — Exponentialverteilung

Name: _____________ &nbsp;&nbsp;&nbsp; Abgabe: _____________

**Lektüre:** Navarro, [Learning Statistics with R](https://learningstatisticswithr.com/09-probability.html)
(Pflicht) — **Kap. 9, Probability**. Ergänzend: [NIST e-Handbook, Exponential Distribution](https://www.itl.nist.gov/div898/handbook/eda/section3/eda3667.htm).
Voraussetzung sind die Dichte-Idee aus
[Lektion KM5-06 — Normalverteilung und Standardisierung](../KM5-06-normalverteilung-und-standardisierung/lesson.html)
und die diskreten Verteilungen aus
[Lektion KM5-02 — Binomialverteilung und Annahmeschwelle](../KM5-02-binomialverteilung-und-annahmeschwelle/lesson.html).
Lies Kap. 9 vor der Aufgabe.

> **Setup-Ritual:** RStudio-Projekt `pmm-km5-07`, Skript `analyse.R`.

---

## Beispiel 1: Wartezeiten an der Hotline (Kernübung)

Die Hotline hat in acht Stunden 120 Anrufe protokolliert. Nimm an, die
Anrufe treffen mit konstanter Rate ein; die Wartezeit X bis zum nächsten
Anruf ist dann exponentialverteilt mit
λ = 120 / (8 · 60) = 0,25 pro Minute.

**a) Rate und Kenngrößen.** Berechne λ in R, die mittlere Wartezeit, die
Standardabweichung und den Median. Notiere die vier Werte.

```r
rate <- 120 / (8 * 60)
rate
1 / rate
qexp(0.5, rate = rate)
```

Rate λ: ________ pro Minute

Mittlere Wartezeit: ________ Minuten &nbsp;&nbsp; Standardabweichung: ________ Minuten

Median: ________ Minuten

Welche zwei Werte stimmen überein, und warum?

_________________________________________________

**b) Wahrscheinlichkeiten mit `pexp`.** Wie wahrscheinlich ist es, dass du
(i) höchstens 4 Minuten, (ii) mehr als 10 Minuten, (iii) zwischen 2 und 6
Minuten auf den nächsten Anruf wartest? Berechne alle drei.

```r
rate <- 120 / (8 * 60)
pexp(4, rate = rate)
pexp(10, rate = rate, lower.tail = FALSE)
pexp(6, rate = rate) - pexp(2, rate = rate)
```

(i) P(höchstens 4 Minuten): ________

(ii) P(mehr als 10 Minuten): ________

(iii) P(zwischen 2 und 6 Minuten): ________

Erkläre in einem Satz, warum `pexp(10, rate = rate)` nicht „mehr als 10
Minuten“ ist:

_________________________________________________

**c) Dichte und Einheiten.** Berechne `dexp(4, rate = rate)`. Ist das die
Wahrscheinlichkeit für genau 4 Minuten? Antworte in einem Satz. Berechne
außerdem die Wahrscheinlichkeit für „mehr als 10 Minuten“, indem du die
10 Minuten in Stunden umrechnest und die Rate pro Stunde (15) verwendest.

```r
rate <- 120 / (8 * 60)
dexp(4, rate = rate)
pexp(10 / 60, rate = 15, lower.tail = FALSE)
```

Dichte bei 4: ________

Wahrscheinlichkeit über 10 Minuten (in Stunden gerechnet): ________

Warum sind die beiden Größen nicht dasselbe?

_________________________________________________

---

## Beispiel 2: WÜ-Selbsttest — Rate, Dichte und Gedächtnislosigkeit

**a) Vier Aussagen — welche stimmen?** Kreuze an (0 bis 4 richtige
möglich). Löse zuerst ohne R.

- [ ] **A:** Bei einer Exponentialverteilung mit Rate λ = 0,25 pro Minute
  beträgt die mittlere Wartezeit 4 Minuten.
- [ ] **B:** `dexp(4, rate = 0.25)` gibt die Wahrscheinlichkeit aus, dass
  die Wartezeit genau 4 Minuten beträgt.
- [ ] **C:** Für jede stetige Verteilung gilt
  P(X > s + t | X > s) = P(X > t) für s, t ≥ 0.
- [ ] **D:** Die Dichte f(x) = λ·e^(−λx) kann für kleine x größer als 1
  sein.

**b) Von Hand rechnen.** Eine Maschine hat die Ausfallrate λ = 0,02 pro
Stunde. Berechne ohne R: (i) die mittlere Lebensdauer, (ii) die
Wahrscheinlichkeit, in den ersten 50 Stunden auszufallen, (iii) die
Wahrscheinlichkeit, 100 Stunden zu überleben, wenn sie bereits 50 Stunden
gelaufen ist. Begründe (iii) mit der Gedächtnislosigkeit.

- Mittlere Lebensdauer: ________ Stunden
- P(Ausfall in den ersten 50 Stunden): ________
- P(überlebt 100 Stunden | läuft seit 50 Stunden): ________

Begründung zu (iii):

_________________________________________________

**c) R-Gegenprobe.** Prüfe (ii) und (iii) mit `pexp` und begründe den
Unterschied zu einer Normalverteilung in einem Satz.

```r
pexp(50, rate = 0.02)
pexp(100, rate = 0.02, lower.tail = FALSE) /
  pexp(50, rate = 0.02, lower.tail = FALSE)
```

`pexp(50, rate = 0.02)` = ________ &nbsp;&nbsp; Quotient = ________

**Musterlösung:**

- **a)** Richtig sind **A und D**. B ist falsch: `dexp()` liefert eine
  Dichtehöhe, keine Wahrscheinlichkeit; weil die Wartezeit stetig ist, gilt
  P(X = 4) = 0. C ist falsch: Unter den stetigen Verteilungen ist die
  Exponentialverteilung die einzige mit der Gedächtnislosigkeit; für die
  Normalverteilung gilt sie nicht. D ist richtig: `dexp(0, rate = 2)` ist 2;
  Dichten dürfen größer als 1 sein, erst die Fläche ergibt eine
  Wahrscheinlichkeit.
- **b)** (i) 1 / 0,02 = 50 Stunden. (ii) 1 − e^(−0,02·50) = 1 − e^(−1)
  ≈ 0,6321. (iii) P(X > 100 | X > 50) = P(X > 50) = e^(−1) ≈ 0,3679 — die
  letzten 50 Stunden ohne Ausfall ändern nichts an der Restwahrscheinlichkeit.
- **c)** `pexp(50, rate = 0.02)` = 0,6321; der Quotient ist 0,3679 = e^(−1).
  Bei einer Normalverteilung wäre der Quotient nicht gleich P(X > 50), weil
  dort die Restwahrscheinlichkeit vom bereits erreichten Wert abhängt.

---

## Beispiel 3: Transfer — Ausfälle einer Anlage und eine neue Rate

Eine Anlage fällt mit konstanter Rate λ = 0,02 pro Stunde aus. Die
Wartezeit bis zum nächsten Ausfall ist exponentialverteilt.

**a) Neue Situation vorhersagen.** Beantworte zuerst ohne R: Wie groß ist
die mittlere Lebensdauer? Wie wahrscheinlich ist ein Ausfall in den ersten
50 Stunden? Wie wahrscheinlich ist es, dass die Anlage noch mindestens
100 Stunden läuft? Rechne dann nach.

```r
set.seed(2025)
ausfall <- rexp(5000, rate = 0.02)
mean(ausfall)
sd(ausfall)
median(ausfall)
pexp(50, rate = 0.02)
pexp(100, rate = 0.02, lower.tail = FALSE)
```

Mittlere Lebensdauer (Theorie): ________ Stunden

Mittelwert der Simulation: ________ Stunden &nbsp;&nbsp; Median der Simulation: ________ Stunden

P(Ausfall bis 50 Stunden): ________ &nbsp;&nbsp; P(Laufzeit über 100 Stunden): ________

**b) Rate umrechnen.** Ein Kollege rechnet mit der Rate pro Tag statt pro
Stunde. Rechne λ = 0,02 pro Stunde in eine Rate pro Tag um und berechne
damit die Wahrscheinlichkeit, dass die Anlage mindestens 2 Tage
(48 Stunden) ohne Ausfall läuft. Vergleiche mit der Rechnung in Stunden.

```r
rate_tag <- 0.02 * 24
round(pexp(2, rate = rate_tag, lower.tail = FALSE), 4)
round(pexp(48, rate = 0.02, lower.tail = FALSE), 4)
```

Rate pro Tag: ________ pro Tag

P(mindestens 2 Tage): ________ &nbsp;&nbsp; P(mindestens 48 Stunden): ________

Warum müssen beide Ergebnisse gleich sein? Welche Einheit müsste `x` in
`pexp()` haben, wenn `rate` die Rate pro Tag ist?

_________________________________________________

**c) Modell bewerten.** Die Anlage zeigt nach 500 Betriebsstunden
zunehmend Verschleiß: Die Ausfallrate steigt mit dem Alter. Erkläre in
2–3 Sätzen, warum die Exponentialverteilung hier nicht mehr passt und
welche Eigenschaft der Anlage du im Modell ändern müsstest. Nenne den
Ausblick aus der Lektion (Weibull, KM6/KM9b).

_________________________________________________
