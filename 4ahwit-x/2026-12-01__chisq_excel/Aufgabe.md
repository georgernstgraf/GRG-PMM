# Hausübung Chi-Quadrat — fällig am 2026-12-15

Am 2026-12-08 ist kein Unterricht (Feiertag) — Abgabe daher am **2026-12-15**.

Du brauchst zwei Dinge aus der heutigen Doppelstunde: das verschachtelte
`if_else` in `mutate()` (Vorbild: das Zahlen-Beispiel 1–20 mit Mindestgröße
„na“ und gerade/ungerade) und den Chi-Quadrat-Weg „von Hand“ (beobachtet →
Summen → H0-erwartet → chisq-Beitrag pro Zelle → Summen → X²).

## Teil 1 — Lauffähiges R-Projekt (bis `tab`)

Lege in **Deinem persönlichen Repo** einen Ordner mit ISO-8601-Namen an,
z. B. `2026-12-15__chisq_hue/`. So ein Ordner IST ein R-Projektordner.

Der Ordner muss **self-contained** sein: eine frische R-Session muss das
Skript komplett durchlaufen können, ohne auf andere Ordner zuzugreifen.
Lege also `data/betriebsdaten.csv` (aus dem Unterrichtsprojekt vom
2026-11-10) mit in Deinen HÜ-Ordner.

Dein Skript (z. B. `main.R`) macht genau das aus der Lektion, **nichts
weiter**:

1. `library(tidyverse)`
2. `daten <- read_csv("data/betriebsdaten.csv")`
3. `mutate()` mit verschachteltem `if_else`:
   - `masse_mm` ist `NA` → `iok` bleibt `NA`
   - Abweichung vom Sollmaß 10,00 mm größer als ± 0,15 mm → `"ausserhalb"`
   - sonst → `"in_Toleranz"`
   - (Tipp aus der Lektion: `round(..., 10)` gegen die Float-Falle)
4. Baue daraus die Variable `tab` — eine Tabelle mit den beiden Spalten
   **Maschine** (Zeilen M1, M2, M3) und **IOK**:

   ```r
   tab <- table(maschine = daten$maschine, iok = daten$iok)
   ```

**Ende des Skripts:** bei `tab`. Kein `chisq.test()`, keine Grafik, nichts
danach. Schreibe Dir die beiden Häufigkeitswerte pro Maschine aus `tab`
ab — Du brauchst sie in Teil 2.

Kontrolle: öffne das Projekt in RStudio, Session → Restart R, dann
Source. Es darf kein Fehler kommen und `tab` muss 3 Zeilen (M1, M2, M3)
zeigen. Git: Projekt committen und pushen.

## Teil 2 — Chi-Quadrat-Tabelle im Excel

Öffne das heutige Excel (`if_else.xlsx` aus dem Tagesordner) und erweitere
**das gleiche Tabellenblatt** um die Chi-Quadrat-Auswertung, so wie wir es
in der Stunde von Hand aufgebaut haben:

- **beobachtet:** die Häufigkeiten aus Deinem `tab` (Maschine × IOK)
- **Summe** je Zeile
- **H0-erwartet** je Zelle: Zeilensumme × Anteil unter H0
- **chisq-Beitrag** je Zelle: `(beobachtet − erwartet)² / erwartet`
- **Summen** der chisq-Beiträge (Zeilen und Spalten) und **X² gesamt**

Speichere die fertige Excel-Datei **ebenfalls in Deinen HÜ-Ordner**
(den selben wie in Teil 1) und pushe sie mit.

## Abgabe (fällig 2026-12-15)

Beides liegt zusammen in Deinem HÜ-Ordner im persönlichen Repo:

- das lauffähige R-Projekt (Skript endet bei `tab`) samt `data/`
- das Excel mit der Chi-Quadrat-Tabelle im gleichen Tabellenblatt
