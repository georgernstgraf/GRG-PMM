#!/usr/bin/env python3
"""Nenner-Master: Bevölkerung im Jahresdurchschnitt nach Staatsangehörigkeit

Bezugsquelle (freie Publikation der Statistik Austria):
  https://www.statistik.at/fileadmin/pages/404/JDBev_Alter_Geschlecht_Staatsangeh_Bundesl_ab2004.ods
  „Bevölkerung im Jahresdurchschnitt seit 2004 nach Alter, Geschlecht sowie
  österreichischer/ausländischer Staatsangehörigkeit und Bundesland“

Der Jahresdurchschnitt (nicht der Stand zu Jahresbeginn) ist die Bezugsgröße,
auf die sich Raten beziehen sollten — die Statistik Austria berechnet ihn aus
den vier Quartalsständen: (J1 + 2·A + 2·J + 2·O + J1') / 8.

Aus dem Blatt „Ö“ (Österreich gesamt; die neun Bundesland-Blätter des .ods
bleiben ungenutzt, bei Bedarf hier erweitern) wird das .ods-Hierarchie-Layout

    Staatsangehörigkeit (zusammen / österreichisch / ausländisch)
      × Geschlecht (Männer und Frauen / Männer / Frauen)
        × Alter (0 … 99 Jahre, „100 Jahre und älter“)

in eine lange Tabelle überführt:
    jahr, staatsang, geschlecht, alter, bevoelkerung

Eingebaut ist die Summenprobe: Für jeden Block und jedes Jahr muss die Summe
der Alterszeilen exakt der gedruckten Blockgesamtzeile entsprechen
(3 Dezimalstellen, Toleranz 0,01). Bei Verstoß bricht das Skript ab.

Aufruf:
    python3 daten/_build/build_nenner.py
    (benötigt: pip install odfpy)
"""

import sys
import urllib.request
from pathlib import Path

from odf.opendocument import load
from odf.table import Table, TableRow, TableCell
from odf.text import P

ODS_URL = ("https://www.statistik.at/fileadmin/pages/404/"
           "JDBev_Alter_Geschlecht_Staatsangeh_Bundesl_ab2004.ods")
OUT = Path(__file__).resolve().parents[1] / \
    "bevoelkerung_jd_staatsang_alter_2004-2025_roh.csv"

# Blockanfangszeilen im Blatt „Ö“ (0-basiert): Staatsangehörigkeit-Header,
# danach je Block: Total MF (+1), Alter 0..100 (+2..+102), Total M (+103),
# Alter (+104..+204), Total F (+205), Alter (+206..+306).
BLOCKS = {
    2: "zusammen",
    309: "Österreich",
    616: "Ausland",
}
AGES_PER_BLOCK = 306   # 3 × (1 Total + 101 Alterszeilen)
YEARS = list(range(2004, 2026))   # 22 Jahresspalten

# --- laden ------------------------------------------------------------------
ods_path = Path(sys.argv[1]) if len(sys.argv) > 1 else "/tmp/opencode/jd.ods"
if not ods_path.exists():
    print(f"lade {ODS_URL} …")
    urllib.request.urlretrieve(ODS_URL, ods_path)

doc = load(str(ods_path))
sheet = [t for t in doc.spreadsheet.getElementsByType(Table)
         if t.getAttribute("name") == "Ö"][0]
rows = sheet.getElementsByType(TableRow)


def cell_text(cell):
    return "".join(str(p) for p in cell.getElementsByType(P)).strip()


def row_cells(row):
    """Zellen einer Zeile ohne die große trailing-repeated-Füllzelle."""
    out = []
    for c in row.getElementsByType(TableCell):
        if int(c.getAttribute("numbercolumnsrepeated") or 1) > 500:
            continue
        out.append(c)
    return out


def year_columns(header_row):
    """Zuordnung Jahreszahl -> Spaltenindex aus der Kopfzeile."""
    mapping = {}
    idx = 0
    for c in header_row.getElementsByType(TableCell):
        rep = int(c.getAttribute("numbercolumnsrepeated") or 1)
        label = cell_text(c)
        if label.isdigit():
            for k in range(rep):
                mapping[int(label)] = idx + k
        idx += rep
    return mapping


def cell_value(cell):
    v = cell.getAttribute("value")
    if v is None:
        raise ValueError(f"Zelle ohne office:value: {cell_text(cell)!r}")
    return float(v)


def age_label(text):
    if text == "100 Jahre und älter":
        return 100
    if text == "1 Jahr":
        return 1
    if text.endswith(" Jahre"):
        return int(text[:-len(" Jahre")])
    raise ValueError(f"unverständliche Alterszeile: {text!r}")


yearmap = year_columns(rows[1])
missing = [y for y in YEARS if y not in yearmap]
if missing:
    raise ValueError(f"Jahre fehlen im Header: {missing}")

# --- parsen -----------------------------------------------------------------
out_rows = []
for start, staatsang in BLOCKS.items():
    for g_off, geschlecht in ((1, "Männer und Frauen"),
                              (103, "Männer"),
                              (205, "Frauen")):
        total_row = rows[start + g_off]
        assert cell_text(row_cells(total_row)[0]).startswith(
            geschlecht.split()[0]), \
            f"Blockstruktur unpassend: {staatsang}/{geschlecht}"
        sums = {y: 0.0 for y in YEARS}
        for a_off in range(1, 102):   # 101 Alterszeilen nach der Totalzeile
            row = rows[start + g_off + a_off]
            cells = row_cells(row)
            label = cell_text(cells[0])
            alter = age_label(label)
            for y in YEARS:
                v = cell_value(cells[yearmap[y]])
                sums[y] += v
                out_rows.append((y, staatsang, geschlecht, alter, v))
        # Summenprobe gegen die gedruckte Blockgesamtzeile
        for y in YEARS:
            total = cell_value(row_cells(total_row)[yearmap[y]])
            diff = abs(sums[y] - total)
            if diff > 0.01:
                raise AssertionError(
                    f"Summenprobe fehlgeschlagen: {staatsang}/{geschlecht}"
                    f"/{y}: Zeilensumme {sums[y]} != Gesamt {total} "
                    f"(Δ {diff})")

# --- schreiben ---------------------------------------------------------------
with OUT.open("w", encoding="utf-8", newline="") as f:
    f.write("jahr,staatsang,geschlecht,alter,bevoelkerung\n")
    for jahr, st, gs, alt, v in out_rows:
        f.write(f"{jahr},{st},{gs},{alt},{v:.3f}\n")

n_staatsang = {s for _, s, _, _, _ in out_rows}
print(f"OK: {len(out_rows)} Zeilen -> {OUT}")
print(f"  Blöcke: {sorted(n_staatsang)}, Jahre {YEARS[0]}–{YEARS[-1]}, "
      f"Alter 0–100, Summenprobe in allen Blöcken/Jahren bestanden")
