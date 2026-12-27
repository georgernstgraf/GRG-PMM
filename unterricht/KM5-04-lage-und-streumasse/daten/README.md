# Daten zu KM5-04 — Wartezeiten (synthetische Lehrbeispieldaten)

Datei: `wartezeiten.csv` — **eigene, synthetisch erzeugte Lehrbeispieldaten**
(projekt-eigen, keine fremde Quelle, keine Lizenzbindung). Stand: 2026-12-27.

## Spalten

| Spalte | Typ | Bedeutung |
|---|---|---|
| `gruppe` | Text | Gruppe A, B oder C (drei Teams/Verfahren) |
| `dauer_min` | Zahl | Bearbeitungsdauer in Minuten (ganzzahlig gerundet) |

35 Zeilen (Kopfzeile nicht mitgezählt): Gruppe A 10 Werte, Gruppe B 10 Werte,
Gruppe C 15 Werte.

## Warum genau diese Werte? (Zweck)

Die drei Gruppen sind bewusst so gebaut, dass sie drei Muster zeigen, die in
der Lektion verglichen werden:

- **Gruppe A** — eng und symmetrisch um 50 Minuten: 10 Werte, Mittelwert 50,
  Median 50, Modus 50, sd ≈ 1,15, IQR 1,5.
- **Gruppe B** — symmetrisch um denselben Mittelwert 50, aber viel breiter:
  10 Werte, Mittelwert 50, Median 50, sd ≈ 17,82, IQR 17,5; alle Werte
  verschieden (kein ausgezeichneter Modus).
- **Gruppe C** — rechtssteil mit Ausreißer: 15 Werte, die meisten zwischen
  45 und 53 Minuten, der Wert 50 kommt viermal vor (Modus 50), dazu der
  Ausreißer 120. Mittelwert 54,2 > Median 50; sd ≈ 18,31, IQR 2,5,
  Spannweite 75.

Damit lassen sich Modus, Schiefe (Mittel vs. Median), Robustheit (Median/IQR
vs. Mittel/sd/var/Spannweite) und der Vergleich gleicher Mittelwerte bei
verschiedener Streuung an **einem** kleinen Datensatz durchspielen.

## Nutzung

Die Lektion `lesson.html` und `aufgabe.md` im Ordner darüber lesen die Datei
mit `read_csv("daten/wartezeiten.csv")` (Arbeitsverzeichnis: Lektionsordner).
Ein zweiter Datensatz ist **nicht** nötig; die Transferaufgabe erzeugt ihre
Gehaltsreihe direkt im R-Skript.
