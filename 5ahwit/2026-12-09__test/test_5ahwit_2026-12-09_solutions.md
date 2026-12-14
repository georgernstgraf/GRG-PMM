# Lösung und Punkteschlüssel — Praxistest 5AHWIT, 2026-12-09

**Lehrerfassung — nicht austeilen.** Schülerfassung ist der Inhalt des Ordners
`angabe/`: `README.md`, `baeckerei.xlsx`, `studierende.R`, `daten/` und
die Lesson KM7-02 als lokale Kopie in `lektion-km7-02/`. Die
Schüler:innen bearbeiten die Angabe über Net.FX im Arbeitslaufwerk `Z:`; die
Angabe
nennt deshalb keinen Ordnernamen.

**Gesamt: 40 Punkte** — Aufgabe 1: 8, Aufgabe 2: 12, Aufgabe 3: 8,
Aufgabe 4: 12.

| Datei | Zweck |
|---|---|
| `analyse_loesung.R` | Musterlösung Aufgabe 1 (im Projekt als `analyse.R`) |
| `baeckerei_loesung.xlsx` | Musterlösung Aufgabe 2, alle Formeln eingetragen |
| `angabe/studierende.R` | fertiges Skript Aufgabe 4, wie in der Schülerfassung |
| `_build_teiglinge.R`, `_build_excel.R`, `_build_studierende.py` | Dateien neu erzeugen und prüfen |
| `_build_lektion.sh` | Lesson-Kopie aus GRG-PMM auffrischen (Quellenstand steht im Skript) |
| `vorbereitung/setup-check.R` | prüft in der Vorbereitungsphase, ob das Net.FX-Konto für den Test bereit ist |

Stand 2026-12-05: `analyse_loesung.R` und `studierende.R` laufen in einer
Kopie von `angabe/` mit `Rscript` ohne Fehler. Die Formeln der Excel-Lösung
sind mit einem eigenen kleinen Programm nachgerechnet, weil es auf diesem
Rechner kein Tabellenkalkulationsprogramm gibt. In Excel oder LibreOffice
wurde die Datei noch nicht geöffnet.

**Lesson KM7-02:** `angabe/lektion-km7-02/` ist eine unveränderte Kopie von
`unterricht/KM7-02-chi-quadrat-test/lesson.html` aus GRG-PMM (Stand der
Quelle: siehe `_build_lektion.sh`) mit den benötigten Dateien aus `assets/`.
Geprüft am 2026-12-06 in einem Browser (Chromium) über `file://`: Formatierung
und Quizzes laden aus dem lokalen Ordner. Die Links auf andere Lessons
führen in der Kopie ins Leere; die Angabe weist darauf hin.

---

## Aufgabe 1 — Bäckerei in R (8 Punkte)

**Daten:** `daten/teiglinge.csv` hat 400 Zeilen (4 Linien × 25 Bleche ×
4 Teiglinge), Trennzeichen `;`, Dezimalkomma und acht leere Felder bei
`gewicht_g`. Die Daten sind erfunden. Kein Gewicht liegt auf der
Toleranzgrenze.

```
     ausserhalb in_Toleranz
L1           6          92
L2           8          89
L3           6          93
L4          19          79

X-squared = 13.331, df = 3, p-value = 0.003973
```

| Schritt | Punkte | Kriterium |
|---|---:|---|
| 1 Projekt | 2 | `.Rproj`-Datei und `analyse.R` im Ordner (je 1) |
| 2 Einlesen | 2 | `gewicht_g` ist eine Zahlenspalte mit den Werten der Datei (erste Zeile: 79,3) |
| 3 `is_ok` | 2 | Spalte heißt `is_ok` (1); Werte nach ± 1,5 g um 80 g, fehlende Gewichte sind `NA` (1) |
| 4 Tabelle und Test | 2 | Kreuztabelle wie oben (1); `chisq.test()` ergibt X² = 13,331, df = 3, p = 0,004 (1) |

**Hinweise zum Korrigieren**

- **`read_delim(delim = ";")` ohne Dezimalkomma:** R meldet keinen Fehler,
  liest aber „79,3" als 793. Alle 392 Teiglinge zählen dann als
  „ausserhalb". Richtig sind `read_csv2()` oder `read_delim()` mit
  `locale(decimal_mark = ",")`.
- **Der `is.na()`-Zweig ist für das Ergebnis nicht nötig.** `if_else()` gibt
  bei fehlender Bedingung selbst `NA` zurück. Punkte gibt es für das Ergebnis.

## Aufgabe 2 — Dieselbe Auswertung in Excel (12 Punkte)

Punkte: beobachtete Häufigkeiten und Summen 2, erwartete Häufigkeiten 3,
Abweichung 1, Zellbeitrag 2, X² 2, df 1, p-Wert 1.

| Zellen | Formel der Musterlösung | Ergebnis |
|---|---|---|
| D5 bis D8 | `=B5+C5` | 98, 97, 99, 98 |
| B9, C9, D9 | `=B5+B6+B7+B8` | 39, 353, 392 |
| B13, C13 | `=D5*B9/D9`, `=D5*C9/D9` | 9,75 und 88,25 |
| B14, C14 | `=D6*B9/D9`, `=D6*C9/D9` | 9,65 und 87,35 |
| B15, C15 | `=D7*B9/D9`, `=D7*C9/D9` | 9,85 und 89,15 |
| B16, C16 | `=D8*B9/D9`, `=D8*C9/D9` | 9,75 und 88,25 |
| B20 bis B23 | `=B5-B13` | −3,75, −1,65, −3,85, 9,25 |
| C20 bis C23 | `=C5-C13` | 3,75, 1,65, 3,85, −9,25 |
| B27 bis B30 | `=B20^2/B13` | 1,44, 0,28, 1,50, 8,78 |
| C27 bis C30 | `=C20^2/C13` | 0,16, 0,03, 0,17, 0,97 |
| B32 | `=B27+B28+B29+B30+C27+C28+C29+C30` | 13,33 |
| B33 | `=(4-1)*(2-1)` | 3 |
| B34 | `=CHIVERT(B32;B33)` | 0,0040 |
| B36 | `=CHIVERT(B32;1)` | 0,00026 |
| B37 | `=CHIVERT(B32;6)` | 0,038 |

Die Werte sind gerundet. Andere Formeln mit demselben Ergebnis gelten
ebenfalls, zum Beispiel mit `SUMME()` oder mit `$` festgehaltenen Bezügen.
Für den p-Wert ist auch `CHISQ.VERT.RECHTS` richtig.

**Hinweise zum Korrigieren**

- Wer Zahlen fest eintippt statt Formeln einzutragen, bekommt die Punkte
  nur, wenn alle Werte stimmen.
- Kommt am Ende nicht 13,33 heraus, fehlt meist das `$` in den Bezügen auf
  die Spaltensummen, wenn die Formel nach unten ausgefüllt wurde.

## Aufgabe 3 — Zusammenhang von X², df und p-Wert (8 Punkte)

**Versuch 1:** Der p-Wert ist 0,00026 bei df = 1, 0,0040 bei df = 3 und 0,038
bei df = 6. **Versuch 2:** X² steigt auf 26,66.

**3a (2 P)** Die drei p-Werte sind 0,00026, 0,0040 und 0,038 (1). Sie
unterscheiden sich, weil der p-Wert aus zwei Zahlen entsteht, aus X² und aus
df. df ist der Maßstab: Bei mehr Freiheitsgraden muss X² größer sein, um
denselben p-Wert zu erreichen (1).

**3b (2 P)** X² verdoppelt sich auf 26,66 (1). Die Anteile bleiben gleich,
und die Linien unterscheiden sich nicht stärker als vorher. Nur die Zahl der
Fälle ist gewachsen (1).

**3c (2 P)** X² = 2,1 liegt unter dem Grenzwert 7,81 für df = 3. Der p-Wert
ist also größer als 0,05, genau genommen 0,55 (1). H₀ wird beibehalten: Es
gibt keinen Beleg dafür, dass die vier Linien unterschiedlich viele Teiglinge
außerhalb der Toleranz liefern. Bewiesen ist damit nicht, dass sie gleich gut
sind (1).

**3d (2 P)** Nein. Erstens gehen bei den Studierenden rund 362 000 Fälle in
den Test ein, in der Bäckerei nur 392. X² wächst mit der Zahl der Fälle (1).
Zweitens hat die Tabelle 60 Zellen statt 8, und über mehr Zellen wird
summiert (1). Wie stark der Zusammenhang ist, zeigt X² allein nicht.

## Aufgabe 4 — Studierende ausführen und interpretieren (12 Punkte)

**Ausgaben des Skripts:**

- Kreuztabelle mit 10 Fachrichtungen und 6 Spalten, zusammen 362 461
  Studierende.
- Chi-Quadrat-Test: X² = 54 506, df = 45, p < 2,2 · 10⁻¹⁶.
- Frauenanteil in Prozent:

| Fach | Bachelor | Master | Doktorat |
|---|---:|---:|---:|
| Pädagogik | 70,5 | 77,4 | 75,4 |
| Kunst und Geisteswissenschaften | 65,7 | 63,3 | 55,3 |
| Sozialwissenschaften | 64,1 | 69,2 | 58,7 |
| Wirtschaft und Recht | 53,2 | 53,6 | 48,0 |
| Naturwissenschaften | 52,5 | 50,7 | 40,5 |
| Informatik und Kommunikation | 20,4 | 22,7 | 21,4 |
| Technik und Ingenieurwesen | 31,4 | 33,1 | 29,8 |
| Land- und Forstwirtschaft | 47,0 | 70,8 | 60,1 |
| Gesundheit und Soziales | 76,9 | 60,3 | 53,7 |
| Dienstleistungen | 47,5 | 40,9 | 36,3 |

- Größte Abweichungen (residuen), dem Betrag nach: Informatik, Bachelor
  männlich 79,9; Pädagogik, Bachelor weiblich 69,4; Technik und
  Ingenieurwesen, Bachelor männlich 69,4; Gesundheit und Soziales, Bachelor
  männlich −56,5; Pädagogik, Master männlich −55,3; Wirtschaft und Recht,
  Master männlich 53,2; Technik und Ingenieurwesen, Master weiblich −52,3.

**Ausführen (2 P):** In der Konsole stehen alle vier Abschnitte.

**4a (2 P)** Höchster Frauenanteil im Bachelor: Gesundheit und Soziales mit
76,9 % (1). Niedrigster: Informatik und Kommunikation mit 20,4 % (1).

**4b (3 P)** Drei Zellen mit großem Betrag der Abweichung, je 1 P, mit
Fachrichtung, Spalte, Wert und Richtung (mehr oder weniger beobachtet als
erwartet). Richtige Antworten sind Zellen der Liste oben; der Wert darf um
0,1 abweichen.

**4c (3 P)** Pro zutreffender Beobachtung 1 Punkt, höchstens 3:

- Im Bachelor werden in Pädagogik, Kunst und Geisteswissenschaften und in
  Gesundheit und Soziales mehr Frauen beobachtet als erwartet; in Informatik
  und in Technik und Ingenieurwesen deutlich mehr Männer.
- Wirtschaft und Recht: Im Bachelor sind es weniger Studierende als erwartet
  (weiblich −42,4, männlich −30,1), im Master mehr (44,4 und 53,2). Der
  Frauenanteil bleibt dabei fast gleich (53,2 % Bachelor, 53,6 % Master) —
  es verschiebt sich die Größe der Fachrichtung zwischen den Abschlüssen,
  nicht das Verhältnis der Geschlechter.
- Vom Bachelor zum Doktorat sinkt der Frauenanteil in den meisten
  Fachrichtungen, zum Beispiel in Kunst und Geisteswissenschaften von 65,7 %
  auf 55,3 %. Ausnahmen: Land- und Forstwirtschaft (47,0 % auf 60,1 %) und
  Pädagogik, wo der Anteil zunächst steigt (70,5 % auf 77,4 %, Doktorat
  75,4 %).

**4d (2 P)** Zwei plausible Erklärungen, je 0,5 P, zum Beispiel: verschiedene
Interessen und Schulfächer, die gesellschaftlich Frauen und Männern
zugerechnet werden; fehlende Vorbilder in den Fächern; unterschiedliche
Berufswünsche. 1 P für den Satz, dass der Test nur einen Zusammenhang zeigt
und keine Ursache.

## Noch nicht festgelegt

Festgelegt durch die Lehrperson am 2026-12-06:

- **Hilfsmittel:** Lesson KM7-02 und eigene Unterlagen. Zusammenarbeit ist
  nicht erlaubt, Chatbots und andere KI-Werkzeuge auch nicht. Beides steht in
  der Angabe.
- **Noten:** Es gibt keinen Notenschlüssel. Die Lehrperson legt die Noten
  nach den individuellen Punkten selbst fest.

Diese Punkte sind noch offen:

- **Net.FX-Probetest:** Die Angabe wird über Net.FX (te.comp) im
  Arbeitslaufwerk `Z:` bearbeitet und über „Test-Lösung abgeben"
  eingesammelt. Vor dem Test einmal als Probetest durchspielen:
  - Öffnet `baeckerei.xlsx` bearbeitbar? Funktioniert die Formel `CHIVERT`
    unter den Sperren der zugewiesenen Richtlinie?
  - Lässt sich die Lesson im Browser öffnen (Explorer-Doppelklick auf
    `lektion-km7-02/lesson.html`)?
- **Vorbereitungsphase:** `tidyverse` wird laut Lehrperson in einer Phase mit
  Internet im Net.FX-Testkonto installiert; erst danach wird die Angabe über
  Net.FX ausgeteilt. `vorbereitung/setup-check.R` prüft, ob das Konto bereit
  ist. Das Konto der Vorbereitung muss dasselbe sein wie das der Prüfung. Laut
  Hersteller lassen sich Testkonten nach einigen Tagen automatisch löschen;
  dann wäre die Paketbibliothek weg.
- **Blindprobe:** Die Angabe hat noch niemand aus Schülerperspektive
  bearbeitet. Die Zeit von 80 Minuten ist eine Schätzung.
