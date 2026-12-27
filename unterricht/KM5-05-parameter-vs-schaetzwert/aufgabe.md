# Aufgabe KM5-05 — Parameter vs. Schätzwerte

Name: _____________ &nbsp;&nbsp;&nbsp; Abgabe: _____________

**Lektüre:** ModernDive (englisch),
[Kap. 7 Sampling](https://moderndive.com/7-sampling.html) — lies das Kapitel
vor der Aufgabe. Es zeigt, wie Stichproben streuen und warum ein Schätzwert
nie mit dem wahren Parameter verwechselt werden darf.

---

## Beispiel 1: Erwartungstreue im Simulationsexperiment

**a) Kernübung — Simulation aus der Lektion nachrechnen.** Führe den Code
aus und notiere die drei gerundeten Werte:

```r
set.seed(2026)
mu <- 10
sigma <- 2
n <- 10
R <- 5000
stichproben <- replicate(R, rnorm(n, mean = mu, sd = sigma))
xbar <- colMeans(stichproben)
s2 <- apply(stichproben, 2, var)
s2_naiv <- apply(stichproben, 2,
                 function(x) mean((x - mean(x))^2))
round(c(mean_xbar = mean(xbar),
        mean_s2 = mean(s2),
        mean_s2_naiv = mean(s2_naiv)), 3)
```

- `mean(xbar)` = ________ &nbsp; Vergleich mit μ = 10: ________
- `mean(s2)` = ________ &nbsp; Vergleich mit σ² = 4: ________
- `mean(s2_naiv)` = ________

**b) Erklären.** In zwei Sätzen: Was bedeutet „erwartungstreu“? Warum ist
`mean(s2_naiv)` trotzdem systematisch kleiner als 4, obwohl die Stichproben
aus einer Verteilung mit σ² = 4 stammen?

_________________________________________________

**c) Formel prüfen.** Berechne den erwarteten Wert der naiven Varianz für
n = 10 mit dem Faktor (n − 1)/n. Wie gut passt dein Ergebnis aus a) dazu?
Was passiert mit dem Faktor, wenn n = 100 ist?

_________________________________________________

---

## Beispiel 2: WÜ-Selbsttest — Begriff und Bessel-Korrektur

**a) Vier Aussagen — welche stimmen?** Kreuze an (0 bis 4 richtige
möglich). Löse zuerst ohne R.

- [ ] **A:** x̄ ist ein Schätzwert für den unbekannten Parameter μ.
- [ ] **B:** `sd(x)` teilt die quadrierten Abweichungen durch n, deshalb
  ist s erwartungstreu.
- [ ] **C:** Erwartungstreue bedeutet, dass jede einzelne Stichprobe den
  Parameter exakt trifft.
- [ ] **D:** Das Gesetz der großen Zahlen beschreibt den laufenden
  Mittelwert einer wachsenden Stichprobe.

**b) Von Hand rechnen.** Gegeben ist `x <- c(2, 4, 4, 4, 6)`. Berechne
zuerst Mittelwert und Summe der quadrierten Abweichungen. Teile dann
einmal durch n = 5 und einmal durch n − 1 = 4. Welche Zahl gibt `var(x)`
aus, und welche liefert `mean((x - mean(x))^2)`?

- Mittelwert: ________
- Summe der quadrierten Abweichungen: ________
- Division durch n: ________ &nbsp;&nbsp; Division durch n − 1: ________
- `var(x)` = ________ &nbsp;&nbsp; `mean((x - mean(x))^2)` = ________

**Musterlösung:**

- **a)** Richtig sind **A und D**. B ist falsch: `sd(x)` teilt durch
  n − 1; die Division durch n wäre die naive Variante und würde die
  Varianz unterschätzen. C ist falsch: Erwartungstreue gilt im Mittel über
  viele Stichproben, nicht für jede einzelne. D ist richtig: Die GGZ
  betrachtet eine wachsende Stichprobe und ihren laufenden Mittelwert.
- **b)** Mittelwert 4; Abweichungen −2, 0, 0, 0, 2; Summe der Quadrate 8.
  Division durch 5 ergibt 1,6, Division durch 4 ergibt 2. `var(x)` = 2,
  `mean((x - mean(x))^2)` = 1,6.

---

## Beispiel 3: Transfer — Abfüllanlage mit unbekanntem μ

Eine Abfüllanlage soll 500 g Kaffeepackungen füllen. Die wahre Mitte μ
und die wahre Streuung σ sind unbekannt. Angenommen, eine Stichprobe von
25 Packungen liefert x̄ = 498,4 g und s = 7,8 g.

**a) Neue Simulation.** Simuliere 2000 Stichproben vom Umfang n = 25 aus
einer Normalverteilung mit μ = 500 und σ = 8. Berechne den Mittelwert der
2000 Stichprobenmittel, den Mittelwert von `s²` und den Mittelwert der
naiven Varianz. Vergleiche mit μ = 500 bzw. σ² = 64.

```r
set.seed(42)
mu <- 500
sigma <- 8
n <- 25
R <- 2000
stichproben <- replicate(R, rnorm(n, mean = mu, sd = sigma))
xbar <- colMeans(stichproben)
s2 <- apply(stichproben, 2, var)
s2_naiv <- apply(stichproben, 2,
                 function(x) mean((x - mean(x))^2))
round(c(mean_xbar = mean(xbar),
        mean_s2 = mean(s2),
        mean_s2_naiv = mean(s2_naiv)), 2)
```

**b) Formel vorhersagen.** Wie groß ist die erwartete naive Varianz bei
n = 25 und σ² = 64? Berechne mit dem Faktor (n − 1)/n. Weicht dein
Simulationswert nur zufällig ab oder systematisch?

_________________________________________________

**c) Laufender Mittelwert.** Ziehe eine einzige wachsende Stichprobe aus
derselben Verteilung und berechne den laufenden Mittelwert. Ab welcher
Größenordnung pendelt er sich bei μ = 500 ein? Warum ist das kein
Widerspruch dazu, dass eine einzelne kleine Stichprobe x̄ = 498,4 g
liefern kann?

```r
set.seed(43)
gross <- rnorm(2000, mean = 500, sd = 8)
laufend <- cumsum(gross) / seq_len(2000)
round(laufend[c(10, 100, 500, 2000)], 2)
```

**d) Bewerten.** Kannst du aus den 25 Packungen (x̄ = 498,4 g) schließen,
dass die Maschine systematisch zu wenig abfüllt? Beantworte in 2–3 Sätzen
und verwende die Begriffe Parameter, Schätzwert und Erwartungstreue.
Welche Information fehlt dir für eine belastbare Entscheidung?

_________________________________________________
