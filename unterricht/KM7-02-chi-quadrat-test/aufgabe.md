# Aufgabe KM7-02 — Der Chi-Quadrat-Test

**Lektüre:** Navarro, [Learning Statistics with R](https://learningstatisticswithr.com/12-chisquare.html)
(Pflicht) — **Kap. 12, Chi-Quadrat-Tests**. Voraussetzung ist
[Lektion KM5-02](../KM5-02-binomialverteilung-und-annahmeschwelle/lesson.html)
(Binomialverteilung) — der Anpassungstest ist ihre Anwendung.

> **Setup-Ritual:** RStudio-Projekt `pmm-km7-02`, Skript `analyse.R`.
> **Daten:** `daten/betriebsdaten.csv` (aus `assets/betriebsdaten.csv` ins
> Projekt kopiert) — Sollmaß 10,00 mm, Toleranz ± 0,15 mm. Gültige
> Messungen: 116 (vier fehlen und werden NA).

---

## Beispiel 1: Die Chi-Tests an den Betriebsdaten

### 1a. Der Datensatz

```r
library(tidyverse)
daten <- read_csv("daten/betriebsdaten.csv") |>
  mutate(iok = if_else(is.na(masse_mm), NA,
              if_else(round(abs(masse_mm - 10), 10) > 0.15,
                      "ausserhalb", "in_Toleranz")))
tab <- table(daten$maschine, daten$iok)
tab
addmargins(tab)      # dieselbe Tabelle mit Randsummen
```

```
     ausserhalb in_Toleranz
  M1          0          37
  M2          0          39
  M3          4          36
```

```
      ausserhalb in_Toleranz Sum
  M1           0          37  37
  M2           0          39  39
  M3           4          36  40
  Sum          4         112 116
```

> **Lies die Gesamtsumme an der richtigen Stelle:** unten rechts stehen
> **116** (alle auswertbaren Messungen). Die **112** in derselben Zeile ist
> die *Spaltensumme* „in Toleranz" (37 + 39 + 36), die **4** die
> Spaltensumme „ausserhalb". Die vier fehlenden Messungen stehen gar nicht
> in der Tabelle — `table()` lässt sie weg.

### 1b. Vorhersagen (ohne R — erst hinschreiben!)

1. Wie viele Messungen wertet der Test insgesamt aus? Warum nicht 120 — und
   warum ist die 112 aus der Spalte „in Toleranz" nicht die Gesamtzahl?
2. Wie viele Ausschusteile wären bei **Unabhängigkeit** (H0) in Zeile M1
   zu erwarten? Rechne die Formel von Hand:
   erwartet = (Zeilensumme · Spaltensumme) / Gesamtsumme.
3. Wie viele der sechs Zellen liegen erwartungsgemäß unter 5? Die Regel
   verlangt mindestens 80 % ≥ 5. Ist sie hier erfüllt? Welches
   Testverfahren folgt daraus?

### 1c. Die Teststatistik von Hand

Berechne den Beitrag jeder der drei Zellen in der Spalte „außerhalb":

| Zelle | beobachtet | erwartet | Beitrag |
|-------|-----------|----------|---------|
| M1 außerhalb | | | |
| M2 außerhalb | | | |
| M3 außerhalb | | | |

Vergleiche mit R und begründe, welche Zelle den größten Beitrag liefert —
ist es die mit der größten relativen Abweichung oder die mit dem kleinsten
Nenner?

```r
erwartet <- outer(rowSums(tab), colSums(tab)) / sum(tab)
round((tab - erwartet)^2 / erwartet, 4)
```

### 1d. Unabhängigkeitstest

```r
chisq.test(tab)
fisher.test(tab)
```

- X², df, p-Wert (Chi), p-Wert (Fisher)?
- Warum weichen die beiden p-Werte leicht ab?
- Wie berechnet man die df? Zeige Formel und Zahlen.
- R gibt eine Warnung aus. Schreib sie wörtlich auf.
- Übersetze den Chi-p-Wert in einen deutschen Satz, in dem die Zahl 0,0195
  vorkommt. Was folgt daraus für H0?

### 1e. Anpassungstest

Der Kunde gibt eine Sollquote von **10 % Ausschuss** vor. Rechne den
Anpassungstest für alle drei Maschinen:

```r
quoten <- daten |> filter(!is.na(masse_mm)) |>
  group_by(maschine) |>
  summarise(n = n(), aus = sum(iok == "ausserhalb"),
            .groups = "drop") |>
  mutate(in_toleranz = n - aus)

lapply(split(quoten, quoten$maschine), function(q) {
  suppressWarnings(
    chisq.test(c(q$in_toleranz, q$aus), p = c(0.9, 0.1)))
})
```

| Maschine | beobachtet | erwartet | X² | p-Wert |
|----------|-----------|----------|--------|--------|
| M1 | 37 / 0 | 37 / 3,7 | | |
| M2 | 39 / 0 | 39 / 3,9 | | |
| M3 | 36 / 4 | 36 / 4,0 | | |

Welche Maschinen fallen statistisch auf, in **welche Richtung** weichen sie
ab — und wie erkennst du das, wenn der Test nur einen p-Wert liefert?
Erkläre in drei Sätzen, warum ein Anpassungstest gegen eine Sollverteilung
**kein** Güteurteil über den Prozess ist.

### 1f. Voraussetzungen prüfen

1. Welche der sechs erwarteten Häufigkeiten liegen unter 5? Wie viele
   Prozent der Zellen sind das?
2. Ist die 80-%-Regel erfüllt? Was bedeutet das für die Verlässlichkeit von
   `p = 0,0195`?
3. R warnt auch beim Anpassungstest. Führe ihn ohne `suppressWarnings()`
   aus, notiere den Wortlaut und begründe, was daraus für alle p-Werte aus
   1e folgt.

### 1g. Kapitel-Check (Navarro Kap. 12)

1. Nenne die **drei** Voraussetzungen des Chi-Quadrat-Tests und prüfe,
   welche in diesem Datensatz erfüllt sind.
2. Erkläre den Unterschied zwischen Unabhängigkeitstest und
   Anpassungstest: Welche Frage stellt welcher, und wie wird der Unterschied
   in R am Aufruf sichtbar?
3. Ein Kollege sagt: „Der Chi-Test sagt, dass M3 schlecht ist, weil
   0,0195 < 0,05." Hat er recht? Begründe in zwei Sätzen — denke an die
   Richtung und daran, was ein Anpassungstest gerade **nicht** kann.

### 1h. Ergebnis sichern

Die Kreuztabelle soll als Datei abgegeben werden — nicht als Screenshot.

```r
# Testform -> Dateiform: Labels werden eine Spalte
urxn <- as.data.frame.matrix(tab) |>
  rownames_to_column("maschine")

dir.create("ergebnisse", showWarnings = FALSE)
write_csv(urxn, "ergebnisse/kreuztabelle.csv")
```

1. Öffne die Datei im Editor. Steht `maschine` als erste Spalte drin, und
   stimmen die sechs Zahlen?
2. Warum scheitert `write_csv(tab, "tab.csv")`, und warum verliert
   `write.csv(tab, "tab.csv", row.names = FALSE)` die Maschinen **ohne**
   Fehlermeldung?
3. Lies die Datei zurück, mach die Labelspalte zu Zeilennamen
   (`column_to_rownames()`) und teste erneut. Kommt `X-squared = 7.871`
   heraus?
4. Zusatz: Schreibe das Testergebnis als einzeilige CSV
   (`broom::tidy(res)`) und die erwarteten Häufigkeiten als
   `ergebnisse/erwartet.csv`. Was fehlt in der Datei, wenn du
   `row.names = FALSE` vergisst?

---

## Beispiel 2: Selbsttest im WÜ-Format

Acht Fragen, vier Optionen, **0 bis 4 richtig**. Erst alle Antworten
ankreuzen, dann die Musterlösung lesen.

**2.1** Worauf arbeitet der Chi-Quadrat-Test?

- [ ] Auf Häufigkeiten in Kategorien
- [ ] Auf Messwerten wie `masse_mm`
- [ ] Auf Prozentzahlen ohne Fallzahl
- [ ] Auf Mittelwerten zweier Gruppen

**2.2** Wie lautet die erwartete Häufigkeit einer Zelle unter H0?

- [ ] (Zeilensumme · Spaltensumme) / Gesamtsumme
- [ ] (beobachtet − erwartet)² / erwartet
- [ ] Gesamtsumme / Anzahl der Zellen
- [ ] Spaltensumme / Zeilensumme

**2.3** Eine 3×2-Tabelle hat wie viele Freiheitsgrade?

- [ ] 2
- [ ] 6
- [ ] 5
- [ ] 3

**2.4** `chisq.test()` liefert `X² = 7,871`, `df = 2`, `p = 0,0195`. Welche
Aussagen sind richtig?

- [ ] Ohne Zusammenhang wäre eine so große Abweichung in rund 2 % der Fälle zu sehen
- [ ] H0 wird verworfen
- [ ] Die Wahrscheinlichkeit, dass der Zusammenhang falsch ist, beträgt 1,95 %
- [ ] In 1,95 % aller künftigen Chargen liefert M3 so viele Ausschussteile

**2.5** M1 hat 0 Ausschussteile in 37 Messungen, die Sollquote ist 10 %. Der
Anpassungstest ergibt `p = 0,043`. Welche Aussagen sind richtig?

- [ ] Die Maschine weicht statistisch von der Vorgabe ab
- [ ] Die Abweichung geht in die gute Richtung, das sagt der Test aber nicht
- [ ] Die Maschine ist besser als die Vorgabe, der Test bestätigt das
- [ ] H0 wird nicht verworfen, weil 0 Fehler die Vorgabe übertreffen

**2.6** Die 80-%-Regel ist verletzt. Was folgt?

- [ ] `fisher.test()` ist die passende Alternative
- [ ] Der p-Wert aus `chisq.test()` ist nur eine Näherung, die hier nicht trägt
- [ ] `correct = FALSE` behebt das Problem
- [ ] Man darf den Chi-Test unverändert als exakt interpretieren

**2.7** Welche Aussagen über die beiden Testtypen sind richtig?

- [ ] Der Unabhängigkeitstest fragt, ob zwei Merkmale zusammenhängen
- [ ] Der Anpassungstest fragt, ob eine Verteilung zu einer Sollverteilung passt
- [ ] Beide Tests beantworten dieselbe Frage
- [ ] Der Anpassungstest erkennt nur Abweichungen in die schlechte Richtung

**2.8** Welche Aussage ist richtig? (Es kann auch keine sein.)

- [ ] Der Chi-Test sagt, welche Maschine die beste ist
- [ ] `p = 0,0195` heißt rund 2 % Irrtumswahrscheinlichkeit
- [ ] `fisher.test()` ist nur für metrische Daten gedacht
- [ ] Bei 0 Ausschussteilen ist ein Test immer nicht signifikant

### Musterlösung

| Frage | Lösungsmenge | Kurzbegründung |
|---|---|---|
| 2.1 | 1 | Der Test vergleicht Anzahlen in Kategorien; Messwerte gehören in den t-Test. |
| 2.2 | 1 | Die Randsummen erzwingen die Erwartung: Zeile · Spalte / Gesamt. |
| 2.3 | 1 | df = (3 − 1) · (2 − 1) = 2 — nur frei wählbare Zellen zählen. |
| 2.4 | 1, 2 | rund 2 % ist die Wahrscheinlichkeit unter H0; daraus folgt Verwerfen. Optionen 3 und 4 vertauschen p-Wert mit Irrtumswahrscheinlichkeit bzw. Prognose. |
| 2.5 | 1, 2 | Erwartet waren 3,7 Fehler, beobachtet 0 — eine Abweichung, aber ohne Richtungsurteil. |
| 2.6 | 1, 2 | Bei zu kleinen Erwartungswerten ist Fisher exakt; `correct = FALSE` versteckt das Problem nur. |
| 2.7 | 1, 2 | Zwei verschiedene Fragen, zwei verschiedene Tests. |
| 2.8 | — | Keine der vier Aussagen stimmt (0 Richtige als Extremfall). |

---

## Beispiel 3: Transfer — Wareneingang und Schichtbetrieb

Ein Betrieb bekommt Bauteile von drei Lieferanten. Die Sollverteilung laut
Rahmenvertrag ist **50 % / 30 % / 20 %**. In der letzten Lieferung waren es:

| Lieferant | A | B | C |
|---|---|---|---|
| Stück | 96 | 68 | 36 |

**3a)** Prüfe mit einem Anpassungstest, ob die Lieferung zur Sollverteilung
passt. Rechne zuerst die erwarteten Häufigkeiten von Hand, dann:

```r
beobachtet <- c(A = 96, B = 68, C = 36)
chisq.test(beobachtet, p = c(0.5, 0.3, 0.2))
```

Formuliere das Ergebnis in einem Satz und prüfe die 80-%-Regel.

**3b)** Zusätzlich wurde erfasst, ob ein Teil nachbearbeitet werden musste:

| Lieferant | nachbearbeitet | ohne Nacharbeit |
|---|---|---|
| A | 14 | 82 |
| B | 18 | 50 |
| C | 9 | 27 |

Führe den Unabhängigkeitstest durch (`chisq.test()`), gib X², df und p-Wert
an und prüfe die Voraussetzung. Welches Verfahren wählst du, wenn die
Voraussetzung verletzt ist — und warum?

**3c)** Ein Kollege will aus dem signifikanten Ergebnis schließen, Lieferant
C sei der schlechteste. Nimm in drei Sätzen Stellung: Was sagt der Test,
was nicht — und welche Zusatzinformation bräuchtest du für ein
Lieferantenurteil?

---

## Zusatzprojekt: Femizide in Österreich

Ein echtes Projekt statt einer Übungstabelle: zwei Rohdatensätze, knapp
1 000 Zeilen Schmutz, drei Kreuztabellen und am Ende dieselben Tests wie in
Beispiel 1 — nur dass die Zahlen aus einer parlamentarischen Anfrage und
einer NGO-Zählung kommen und nicht aus einer Werkhalle.

Alles liegt in [`beispiele/femizide/`](beispiele/femizide/README.md), mit
eigenem Runbook:

```bash
cd beispiele/femizide
Rscript runbook.R
```

**Vertiefung (optional):** Die
[Methodik-Seite „Eine Frage, mehrere Antworten"](beispiele/femizide/methodik.html)
nimmt dieselbe Frage — wie viele Tatverdächtige welcher
Staatsangehörigkeit — und beantwortet sie siebenmal, jedes Mal mit einer
anderen Herangehensweise: nur zählen, mit Nenner rechnen, die Unsicherheit
dazuholen, eine Mindestgröße setzen, Gruppen bilden, das Alter bereinigen,
das Messinstrument wechseln. Lies einen Abschnitt deiner Wahl und
beantworte seine Quizfragen. Notiere danach in zwei Sätzen, welche Antwort
sich durch die Herangehensweise geändert hat — und welche nicht.

Wer die Rohdaten sehen darf und warum die Kreuztabelle aus der Anfrage
stammt, behandelt die Parallel-Lektion
[SA-08 — Wer darf die Daten sehen?](../SA-08-wer-darf-die-daten-sehen/lesson.html)
mit ihrer eigenen [Aufgabe](../SA-08-wer-darf-die-daten-sehen/aufgabe.md).

**4a) Starten und lesen.** Führe `runbook.R` aus. Notiere: Wie viele Zeilen
haben die Rohdaten, wie viele Fälle bleiben am Ende für jede der drei
Tafeln übrig — und welche Zeilen fallen unterwegs weg? Warum?

**4b) Die Einrückung.** Öffne `R/01_einlesen.R` und entferne testweise
`trim_ws = FALSE`. Was passiert mit der Summenprobe in `R/02_tidy.R`?
Erkläre in zwei Sätzen, warum `str_count(zeile, "^\\s+")` ohne diese Option
immer 0 liefert.

**4c) Von Hand nachrechnen.** Nimm Tafel 1 (Herkunft × Delikt). Berechne die
erwartete Häufigkeit für die Zelle „Drittstaat / vollendet" von Hand und
vergleiche mit `chisq.test(...)$expected`. Der Test liefert
`X² = 13,678`, `df = 2`, `p = 0,0011`.

**4d) Die 80-%-Regel auf drei Tafeln.** Prüfe für alle drei Tafeln den
Anteil der Zellen mit Erwartungswert < 5. Wo hält die Voraussetzung, wo
nicht? Was folgt daraus für das jeweilige Testverfahren — und warum ist
`fisher.test()` bei Tafel 3 die ehrlichere Wahl?

**4e) Der Anpassungstest.** Vergleiche die Herkunftsverteilung der
Tatverdächtigen mit den Bevölkerungsanteilen. Formuliere das Ergebnis in
einem Satz — und dann in einem zweiten Satz, was der Test **nicht** sagt.
Denke an Anzeigequote, Aufklärungsquote und daran, wer überhaupt in der
Polizeilichen Kriminalstatistik landet.

**4f) Cramér's V.** Berechne für alle drei Tafeln Cramér's V. Ordne die
Werte ein: Was heißt „signifikant, aber schwach"? Warum kann ein Test bei
n = 187 signifikant sein, ohne dass der Zusammenhang praktisch bedeutsam
ist?

**4g) Operationalisierung.** Für 2023 nennt die PKS 42 getötete Frauen, der
AÖF 26 Femizide, und das BMI schreibt, „Femizid" sei dem Strafgesetzbuch
fremd. Alle drei haben recht. Erkläre in fünf Sätzen, warum — und was das
für jede Tabelle bedeutet, die man aus diesen Zahlen baut.

> **Hinweis zur Sprache:** In den Daten stehen Fälle und Tatverdächtige,
> keine „Täter" und keine Nationalitäten als Eigenschaft von Menschen. Die
> Studie, aus der die Vergleichszahlen stammen, warnt ausdrücklich davor,
> aus der Nationalität eine Risikogruppe zu konstruieren.

**4h) Die Originaldokumente.** Lies in den echten Parlamentsdokumenten nach —
sie sind öffentlich, und dieses Projekt existiert nur, weil sie es sind:

- **Anfrage [18374/J](https://www.parlament.gv.at/gegenstand/XXVII/J/18374)**
  (Rosa Ecker, FPÖ, April 2024) und ihre
  **Beantwortung [17838/AB](https://www.parlament.gv.at/gegenstand/XXVII/AB/17838)**
  mit der [30-seitigen Beilage](https://www.parlament.gv.at/dokument/XXVII/AB/17838/imfname_1636158.pdf)
  — unsere PKS-Rohdaten. Finde im Antworttext den Satz, in dem das BMI
  erklärt, warum es „Femizid" nicht zählt, und zitiere ihn wörtlich.
- **Anfrage [5526/J](https://www.parlament.gv.at/gegenstand/XXVIII/J/5526)**
  (Christian Lausch, FPÖ, März 2026, Titel: „Syrer (19) soll 16-Jährige
  vergewaltigt haben") und ihre
  **Beantwortung [4981/AB](https://www.parlament.gv.at/gegenstand/XXVIII/AB/4981)**
  mit der [Beilage](https://www.parlament.gv.at/dokument/XXVIII/AB/4981/imfname_1761167.pdf):
  Tatverdächtige nach § 201 StGB (Vergewaltigung) je Nationalität,
  2020–2025. Vergleiche: Wie reagiert der Minister auf eine Einzelfall-
  Schlagzeile — mit dem Fall oder mit einer Jahresreihe?
- Die **[AÖF-Zählung](https://www.aoef.at/index.php/zahlen-und-daten/femizide-in-oesterreich)**
  mit den [Jahreslisten als PDF](https://www.aoef.at/images/04a_zahlen-und-daten/Frauenmorde-2022_Liste-AOEF.pdf)
  und der zweiten Zählung „Fälle schwerer Gewalt".

Aufgabe dazu (zwei Sätze je Dokument): Wer fragt — und was will die Frage
erreichen? Was antwortet das Dokument — Zahlen, oder eine Absage in Zahlen?
Schließlich: Welche der drei Quellen (PKS-Beilage, § 201-Beilage, AÖF-Liste)
würdest du für welche Fragestellung einsetzen — und welche Zahl kann
keine von ihnen liefern?
