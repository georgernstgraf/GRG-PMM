#!/usr/bin/env python3
"""§ 201-Beilage zu 4981/AB -> daten/pks201_vergewaltigung_nation_2020-2025_roh.csv

Einmaliges Herkunfts-Werkzeug, kein Unterrichtsmaterial. Die Beilage-PDF wird
NICHT ins Repo gelegt (nur `unterricht/` wird deployt und fremde PDFs haben
dort nichts verloren) — hier wird sie bei Bedarf frisch geladen.

Beilage zu: Anfragebeantwortung 4981/AB (XXVIII. GP) zur schriftlichen
Anfrage 5526/J („Syrer (19) soll 16-Jährige vergewaltigt haben“), beantwortet
durch BMI/Bundeskriminalamt — Büro 4.3, Datenstand 10.04.2026, 10 Seiten.

Aufbau der Beilage (fünf Tabellenblöcke, je Spalten Jahr 2020–2025):
  Frage 1        Straftaten gesamt / geklärt / Aufklärungsquote
  Frage 3        Tatverdächtige je Nationalität
  Frage 4        davon Aufenthaltsstatus „Asylwerber“
  Fragen 8–10    Beziehung des Tatverdächtigen zum Opfer (3 Kategorien)
  Frage 12       minderjährige Opfer nach Altersklasse

Der CSV folgt dem Stil der PKS-Beilage-Extraktion (build_pks.py): Spalten
`abschnitt`, `zeile`, `jahr_2020` … `jahr_2025`; alle Werte wie gedruckt
(Frage-1-Quote als Prozentzahl ohne Vorzeichen und %, dokumentiert).

Eingebaute Prüfwerte (aus der PDF-Vorabprüfung, 2026-11-29): Gesamtzeilen der
Blöcke Frage 1, 3, 4 und 12; Österreich-Reihe in Frage 3. Abweichung bricht
das Skript ab.

Aufruf:
    python3 daten/_build/build_pks201.py
"""

import csv
import re
import subprocess
import sys
import tempfile
import urllib.request
from pathlib import Path

PDF_URL = "https://www.parlament.gv.at/dokument/XXVIII/AB/4981/imfname_1761167.pdf"
OUT = Path(__file__).resolve().parents[1] / \
    "pks201_vergewaltigung_nation_2020-2025_roh.csv"

YEARS = [2020, 2021, 2022, 2023, 2024, 2025]

# Gedruckte Blockköpfe -> abschnitt-Name
BLOCK_HEADERS = {
    "Anzahl der Strafaten": "straftaten",
    "Anzahl der Tatverdächtigen , Nationalität, Aufenthaltsstatus":
        "tatverdaechtige_nationalitaet_asylwerber",
    "Anzahl der Tatverdächtigen , Nationalität":
        "tatverdaechtige_nationalitaet",
    "Anzahl der Beziehungen": "beziehungen",
    "Anzahl der minderjährigen Opfer": "minderjaehrige_opfer",
}

NOISE = ("parlament.gv.at", "von 10", "GP - ", "Quelle:", "Methodisch",
         "Unterzeichner", "Prüfinformation", "Nation:", "Datum/Zeit")

NUM_RE = re.compile(r"(?:\+\s*)?(\d+(?:\.\d{3})*|\d+)(?:,(\d+))?%?")


def parse_pdf(path):
    subprocess.run(["pdftotext", "-layout", str(path), "-"],
                   check=True, stdout=open("/tmp/opencode/pks201_layout.txt", "w"),
                   encoding="utf-8")
    return open("/tmp/opencode/pks201_layout.txt", encoding="utf-8").read()


def nums_in(s):
    """Alle Zahl-Tokens einer Zeile: Punkt = Tausendertrenner, Komma = Dezimal."""
    out = []
    for m in NUM_RE.finditer(s):
        whole = m.group(1).replace(".", "")
        dec = m.group(2)
        out.append(float(f"{whole}.{dec}" if dec else whole))
    return out


def label_of(line, n_nums):
    """Zeilentext links der n_nums letzten Zahl-Tokens."""
    # von hinten n_nums Zahl-Tokens abziehen
    tail = line
    for _ in range(n_nums):
        m = None
        for m in NUM_RE.finditer(tail):
            pass
        if m is None:
            raise ValueError(f"zu wenige Zahlen: {line!r}")
        tail = tail[:m.start()]
    label = tail.strip(" ,")
    # Fußnoten-Digit, das an ein Wort angehängt ist ("familiäre Beziehung2")
    label = re.sub(r"(?<=[A-Za-zäöüÄÖÜß])\d$", "", label)
    return label.strip(" ,")


def main():
    tmp = Path(tempfile.gettempdir()) / "beilage4981_frisch.pdf"
    if not tmp.exists() or "--refetch" in sys.argv:
        urllib.request.urlretrieve(PDF_URL, tmp)
    text = parse_pdf(tmp)

    rows = []            # (abschnitt, zeile, [6 Werte])
    current = None
    straftaten = {}      # jahr -> [Anzahl, geklärt, Quote]

    for raw in text.splitlines():
        line = raw.rstrip()
        if not line.strip() or any(n in line for n in NOISE):
            continue
        # Blockkopf?
        for key, abschnitt in BLOCK_HEADERS.items():
            if key in line:
                current = abschnitt
                break
        else:
            if current is None:
                continue
            nums = nums_in(line)
            if not nums:
                continue
            if current == "straftaten":
                if len(nums) in (3, 4):
                    jahr = int(label_of(line, 3).rstrip("."))
                    straftaten[jahr] = nums[-3:]
                continue
            if len(nums) >= 6:
                label = label_of(line, 6)
                if re.search(r"\bJahr\b", label):
                    continue          # Spaltenkopf "Nationalität … Jahr 2020 …"
                rows.append((current, label, nums[-6:]))

    # Frage 1 transponieren: Jahreszeilen -> Kennzahl-Zeilen
    if set(straftaten) != set(YEARS):
        raise ValueError(f"Frage-1-Jahre unvollständig: {sorted(straftaten)}")
    kennzahlen = ["Anzahl_Straftaten", "Anzahl_geklaert",
                  "Aufklarungsquote_prozent"]
    for i, kenn in enumerate(kennzahlen):
        rows.append(("straftaten", kenn, [straftaten[y][i] for y in YEARS]))

    # --- Prüfwerte ------------------------------------------------------------
    def find(abschnitt, zeile):
        hits = [r for r in rows if r[0] == abschnitt and r[1] == zeile]
        if len(hits) != 1:
            raise ValueError(f"Prüfwert nicht eindeutig: {abschnitt}/{zeile}")
        return hits[0][2]

    pruefwerte = {
        ("straftaten", "Anzahl_Straftaten"): [962, 1054, 1139, 1287, 1355, 1275],
        ("straftaten", "Anzahl_geklaert"): [824, 881, 942, 1051, 1118, 1061],
        ("tatverdaechtige_nationalitaet", "Österreich"):
            [499, 539, 583, 609, 634, 609],
        ("tatverdaechtige_nationalitaet", "Gesamt"):
            [867, 943, 1019, 1125, 1196, 1147],
        ("tatverdaechtige_nationalitaet_asylwerber", "Gesamt"):
            [71, 55, 40, 55, 69, 66],
        ("minderjaehrige_opfer", "Gesamt"):
            [275, 328, 334, 386, 470, 423],
    }
    for (abschnitt, zeile), soll in pruefwerte.items():
        ist = find(abschnitt, zeile)
        if ist != [float(v) for v in soll]:
            raise AssertionError(
                f"Prüfwert verletzt: {abschnitt}/{zeile}: {ist} != {soll}")

    # --- schreiben ------------------------------------------------------------
    with OUT.open("w", encoding="utf-8", newline="") as f:
        w = csv.writer(f)
        w.writerow(["abschnitt", "zeile"] + [f"jahr_{y}" for y in YEARS])
        for abschnitt, zeile, vals in rows:
            w.writerow([abschnitt, zeile] + [f"{v:g}" for v in vals])

    per_block = {}
    for abschnitt, _, _ in rows:
        per_block[abschnitt] = per_block.get(abschnitt, 0) + 1
    print(f"OK: {len(rows)} Zeilen -> {OUT}")
    for abschnitt, n in per_block.items():
        print(f"  {abschnitt}: {n} Zeilen")
    print("  alle eingebauten Prüfwerte erfüllt")


if __name__ == "__main__":
    main()
