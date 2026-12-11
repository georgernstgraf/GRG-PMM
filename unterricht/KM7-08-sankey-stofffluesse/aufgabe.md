# Aufgabe KM7-08 — Sankey-Diagramm: Wohin fährt Österreichs Müll?

Daten und fertige Diagramme liegen im Ordner `daten/` dieser Lektion
([lesson.html](lesson.html)). Wer das Diagramm in R selbst bauen will,
braucht `tidyverse` und `networkD3`
(`install.packages("networkD3")`) — die Schritte stehen in der Lektion
(Aufbauschritt 3). Abgabe nach Vorgabe deiner Lehrperson.

---

## Beispiel 1: Anteile und Bilanz (Siedlungsabfälle 2024)

Grundlage: `daten/fluesse-siedlungsabfaelle-2024.csv` — die Kantenliste
(Spalten `von`, `nach`, `tausend_t`, 6 Kanten). Das amtliche Aufkommen
(GEN) laut Quelle: **7.116 Tsd. t**.

1. **a)** Lese die Datei ein und berechne den **Anteil jeder
   Behandlungsart** an der Kantensumme (in %, eine Dezimalstelle).
   Erwartete Lageprobe: Die zwei dicksten Kanten liegen zusammen bei
   über 70 % — welche sind es?
2. **b)** Bilanzcheck: Die Kanten summieren auf 7.117 Tsd. t, das
   amtliche Aufkommen ist 7.116 Tsd. t. Erkläre in zwei Sätzen, woher
   die Differenz kommt und warum sie dein Diagramm trotzdem unangetastet
   lässt.
3. **c)** Baue mit dem Code aus der Lektion (Aufbauschritt 3) den Sankey
   für diese Kantenliste und beschreibe, was das Bild über die Deponie
   (`Disposal - landfill and other (D1-D7, D12)`) sagt — nimm auch die
   Kleinheit der Zahl ernst (183 Tsd. t ≈ 2,6 %).

## Beispiel 2: Aussagen beurteilen (WÜ-Format)

**a)** Beurteile die vier Aussagen — Haken bei jeder setzen, die
stimmt (0–4 richtig; Verhalten wie in den Wissensüberprüfungen: Es kann
auch keine stimmen).

1. Im Gesamt-Sankey 2024 ist die dickste Kante die Deponierung.
2. Der Knoten „Treatment not broken down by operation" bedeutet: Die
   Quelle liefert für diese Mengen keine Aufschlüsselung nach
   Behandlungsart — darin steckt unter anderem die thermische Behandlung.
3. Aufkommen (67 Mio. t) und Behandlungsmenge (63 Mio. t) müssen in
   einem korrekt gebauten Sankey immer gleich sein.
4. Die amtliche Schlagzahl „54 % stofflich verwertet" setzt sich aus
   36 % Rezyklierung und 18 % Verfüllung zusammen — die Verfüllung
   erscheint in den Eurostat-Kanten als `Recovery - backfilling`.

**b)** Begründe dein Ergebnis: Zu jeder der vier Aussagen ein Satz mit
der Zahl bzw. Textstelle aus der Lektion, die sie trägt oder widerlegt.

**Musterlösung:** **a)** 3 richtig (1, 2, 4) — nur Aussage 3 ist falsch.
**b)** Aussage 1 stimmt — die Deponie-Kante
(`Disposal - landfill (D1, D5, D12)`) trägt 25,24 Mio. t von 62,96 Mio. t
(40,1 %). Aussage 2 stimmt — so ist der Rest-Knoten in der Lektion
aufgebaut und begründet. Aussage 3 stimmt nicht — Aufkommen und
Behandlung sind zwei Bilanzen: Abfallverbringung über Grenzen und
Sekundärabfälle, die erst durch die Behandlung entstehen (3,6 Mio. t),
machen die Differenz strukturell. Aussage 4 stimmt — genau diese Zuordnung
steht im Statusbericht 2026 (Referenzjahr 2024) des BML und deckt sich
mit den Kanten (17,5 % Backfilling).

## Beispiel 3: Transfer — dasselbe Netz für 2023

Grundlage: `daten/env_wasmun_AT.csv` — die **rohen** Eurostat-Daten,
dort stehen 2023 und 2024 nebeneinander (Spalten: `wst_oper`, `time`,
`value`; Unit `THS_T`, Geo `AT`).

1. **a)** Baue die Kantenliste für **2023** — gleiches Muster wie in der
   Lektion, nur mit `filter(time == "2023")`. Achtung: Lies die Rohdatei
   mit `col_types = cols(.default = col_character())` (die Lektion
   erklärt, warum — Stichwort Unit-Code).
2. **b)** Vergleiche die Anteile beider Jahre (Referenzgröße: das
   Aufkommen `GEN` je Jahr):

   | Anteil an GEN | 2023 | 2024 |
   |---|---|---|
   | Recycling gesamt (`RCY`) | 62,8 % | 60,7 % |
   | energetische Verwertung (`RCV_E`) | 35,5 % | 36,7 % |
   | Deponie u. a. (`DSP_L_OTH`) | 1,7 % | 2,6 % |

3. **c)** Der Recycling-Anteil sinkt um gut 2 Prozentpunkte. Nenne drei
   mögliche Erklärungen — von „echter Mengenrückgang" bis
   „methodische Änderung der Quelle" — und beschreibe für jede, mit
   welchem weiteren Datenblick du sie trennen würdest (Stichworte: die
   Kompostierung einzeln anschauen, das Jahr 2022 in dieselbe Rechnung
   nehmen, BML-Statusbericht zum Referenzjahr).

**Musterlösung (c) — Richtung:** Drei trennbare Spuren: (1) Die
Zusammensetzung des Recyclings anschauen — `RCY_M` (stofflich) und
`RCY_C_D` (Kompostierung) bewegen sich unterschiedlich; beide Werte
stecken in der Rohdatei. (2) Die Zeitreihe verlängern — die Rohdatei
enthält nur 2023/2024 (`lastTimePeriod=2`), im Eurostat-Databrowser
(<https://ec.europa.eu/eurostat/databrowser/view/env_wasmun>) geht die
Reihe weiter zurück; ob der Rückgang ein Ein-Jahres-Muster oder ein
Trend ist, zeigt erst die längere Reihe. (3) Methodik gegenprüfen — der
BML-Statusbericht dokumentiert Nachbearbeitungen der Abfallbilanz; ob
die Quelle zählt wie 2023, entscheidet sich dort. Ohne (3) bleibt die
Trennung „echter Rückgang vs. geänderte Zählweise" offen — genau diese
Ehrlichkeit gehört zur Bilanzdisziplin der Lektion.
