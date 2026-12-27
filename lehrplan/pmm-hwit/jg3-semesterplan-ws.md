# Semesterplan JG3 (KM5) — Wintersemester

Prozessmanagement (PMM) — Maturafach WIT
Kompetenzmodul 5 (5. Semester) — RIS BGBl. II Nr. 262/2015, Anlage 1.28, Abschnitt 5

> **Kein Unterrichtsplan.** Georg unterrichtet den III. Jahrgang **nicht**.
> Dieser Plan dokumentiert die **Vorwissen-/Selbststudiums-Planung** (KM5),
> auf der die 4HWIT mit dem Einstiegstest aufsetzt. Lern-Lektionen liegen
> unter `unterricht/`; Georgs privater Lernpfad (Verlaufsmap, Learning
> Records) liegt außerhalb des Repos in `~/svn/georg/Selbststudium-PMM/`.

**Bezug:** `../kompetenzmodule/km5.md` · **Extrakt:** `LEHRPLAN.md` (Abschnitt III)
**Ressourcen-Anker:** `../ressourcen-matrix.md` (Keys `KM5-verteilungen`, `KM5-schaetzer`)
**Lehrstoff KM5:** Statistische Grundlagen der Qualitätssicherung, Parameter
statistischer Verteilungen und ihre Schätzwerte.

Track-Zuordnung: **Track 1** (Verteilungen) liegt komplett im WS; **Track 2**
(Schätzen & Inferenz) beginnt hier (07–08) und setzt sich im SS fort.

## Track 1 — Wahrscheinlichkeitsverteilungen (KM5)

| L | Thema | Lektüre-Anker | R |
|---|-------|---------------|---|
| 03 | Zufallsvariablen & Wahrscheinlichkeit — diskret/stetig, f(x) vs. F(x) | Navarro Kap. 9 | `dbinom`, `pnorm` |
| 04 | Diskrete Verteilungen — Binomial, Hypergeometrisch, Poisson | Navarro Kap. 9 | `dbinom`, `phyper`, `dpois` |
| 05 | Normalverteilung & Standardisierung — μ/σ, 68-95-99,7, z-Transformation | Navarro Kap. 9–10 | `pnorm`, `qnorm` |
| 06 | Exponentialverteilung — Rate λ, Gedächtnislosigkeit | Navarro Kap. 9 | `pexp` |

## Track 2 — Schätzen & Inferenz (KM5 → KM6)

| L | Thema | Lektüre-Anker | R |
|---|-------|---------------|---|
| 07 | Lage- & Streumaße — Mittelwert/Median/Modus, Varianz/Std/Spannweite | ModernDive Kap. 7 · NIST Kap. 1 | `mean`, `sd` |
| 08 | Parameter vs. Schätzwerte — Erwartungstreue, Bessel n−1, Gesetz großer Zahlen | ModernDive Kap. 7 | `mean`, `sd` |

> Track 2 wird im SS fortgesetzt: `jg3-semesterplan-ss.md` (L 09–11,
> Streu-/Vertrauensbereiche = KM6).

## Lern-Lektionen

| L | Lektion |
|---|---------|
| 03 | — (Selbststudium-Fassung privat in `~/svn/georg/Selbststudium-PMM/prepared-lessons/`) |
| 04 | — (Selbststudium-Fassung privat in `~/svn/georg/Selbststudium-PMM/prepared-lessons/`) |
| 05 | [Lektion](../../unterricht/KM5-06-normalverteilung-und-standardisierung/lesson.html) |
| 06 | [Lektion](../../unterricht/KM5-07-exponentialverteilung/lesson.html) |
| 07 | [Lektion](../../unterricht/KM5-04-lage-und-streumasse/lesson.html) |
| 08 | [Lektion](../../unterricht/KM5-05-parameter-vs-schaetzwert/lesson.html) |

Eine Lektion pro Session; nachgewiesenes Verständnis wird in einem Learning
Record festgehalten. **Fortschritts-Status** liegt ausschließlich in Georgs
privater Ablage `~/svn/georg/Selbststudium-PMM/` — dieser Semesterplan trägt
bewusst keinen.
