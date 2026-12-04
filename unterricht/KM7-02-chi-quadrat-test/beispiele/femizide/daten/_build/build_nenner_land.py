#!/usr/bin/env python3
"""Nenner je Staat: Bevölkerung zu Jahresbeginn nach Staatsangehörigkeit

Bezugsquelle (freie Publikation der Statistik Austria, CC BY 4.0):
  https://www.statistik.at/fileadmin/pages/407/Bev_Staatsangeh_Bundesland_Zeitreihe.ods
  „Bevölkerung zu Jahresbeginn nach detaillierter Staatsangehörigkeit
  seit 01.01.2002 (Österreich)“

Das ist die **zweite** Nenner-Datei des Projekts. build_nenner.py liefert den
Jahresdurchschnitt, aber nur zweigeteilt (österreichisch / ausländisch) und mit
Alter und Geschlecht. Diese Datei hier liefert den Stand **je Staat** — dafür
ohne Alter und Geschlecht, und nur zum 01.01. (Jahresanfang, nicht
Jahresdurchschnitt).

Aus dem Blatt „Ö“ (die Bundesland-Blätter bleiben ungenutzt) wird die
Baumstruktur des Blattes in eine lange Tabelle überführt:
    staatsang, region, jahr, bevoelkerung_roh

  staatsang        der gedruckte Zeilenlabel, Gruppen- und Länderzeilen — alle
  region           die Gruppe, unter der die Zeile im Blatt steht — die
                   nächste Gruppenzeile oberhalb aus der Liste REGIONEN:
                     „EU-, EFTA-Staaten(inkl. Vereinigtes Königreich)“,
                     „Europa (inkl. Türkei)“, „Afrika“, „Amerika“, „Asien“,
                     „Ozeanien“, „Staatenlos/Unbekannt/Ungeklärt“.
                   Eine dieser Gruppenzeilen trägt ihr eigenes Label. Die
                   Zeilen darüber und dazwischen (Insgesamt, Österreich,
                   Nicht-Österreich, Drittstaatsangehörige, „EU-Staaten (26)“,
                   „Nordamerika“ …) haben kein region.
  jahr             2002–2026, aus der Kopfzeile „01.01.YYYY“
  bevoelkerung_roh der Wert WIE GEDRUCKT („8 063 640“, „.“, „-“), als Text.
                   Die Rohdatei bleibt roh; das Säubern passiert in R/06.

Fehlende Werte stehen in der Quelle als „.“ oder „-“ (Textzellen); für die
Summenproben zählen sie als 0.

Eingebaute Summenproben — das Skript bricht bei Verstoß ab. Für jede
Gruppenzeile und jedes Jahr muss die Summe ihrer direkten Kinderzeilen exakt
der Gruppenzeile entsprechen. Damit sind geprüft:
  Österreich + Nicht-Österreich                 = Insgesamt
  EU-,EFTA-Gruppe + Drittstaatsangehörige       = Nicht-Österreich
  Staatenlos + Unbekannt + Ungeklärt            = Staatenlos/Unbekannt/Ungeklärt
  Europa + Afrika + Amerika + Asien + Ozeanien
    + Staatenlos/Unbekannt/Ungeklärt            = Drittstaatsangehörige
  sowie die Länder unter jeder Zwischengruppe.
Nicht-bestehende Identität (nur Ausgabe mit Differenz):
  Europa + Afrika + Amerika + Asien + Ozeanien  = Drittstaatsangehörige
  — die Differenz ist genau die Zeile Staatenlos/Unbekannt/Ungeklärt.

Aufruf:
    python3 daten/_build/build_nenner_land.py [<pfad-zur.ods>]
    (ohne Pfad wird die .ods nach /tmp/pmm-57/ geladen, falls sie dort nicht
     liegt). Gelesen wird wie in build_nenner.py mit odfpy, wenn es
     installiert ist (pip install odfpy); sonst mit einem eigenen Leser für
    content.xml, der nur die Python-Standardbibliothek braucht. Beide Leser
    liefern dieselben Zellen.
"""

import re
import sys
import urllib.request
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

ODS_URL = ("https://www.statistik.at/fileadmin/pages/407/"
           "Bev_Staatsangeh_Bundesland_Zeitreihe.ods")
ODS_DEFAULT = Path("/tmp/pmm-57/bev_staatsangeh.ods")
OUT = Path(__file__).resolve().parents[1] / \
    "bevoelkerung_ja_staatsang_2002-2026_roh.csv"
YEARS = list(range(2002, 2027))   # 25 Jahresspalten

# --- die Baumstruktur des Blattes „Ö“ ----------------------------------------
# Ebene -> Gruppenzeilen. Alles, was hier nicht steht, ist eine Länderzeile
# (Ebene 5). Die Ebenen stehen im .ods nur als Zellformat — wir verlassen uns
# auf die Labels, damit ein umformatiertes Blatt nicht die Struktur ändert.
GRUPPEN = {
    0: ["Insgesamt"],
    1: ["Österreich", "Nicht-Österreich"],
    2: ["EU-, EFTA-Staaten(inkl. Vereinigtes Königreich)",
        "Drittstaatsangehörige"],
    3: ["EU-Staaten (26)", "EFTA-Staaten, assoz. Kleinstaaten, Vereinigtes Königreich",
        "Europa (inkl. Türkei)", "Afrika", "Amerika", "Asien", "Ozeanien",
        "Staatenlos/Unbekannt/Ungeklärt"],
    4: ["EU-Staaten vor 2004 (13)", "EU-Beitrittsstaaten ab 2004 (13)",
        "Nordamerika", "Mittel- und Südamerika"],
}
LANDES_EBENE = 5
GRUPPEN_OHNE_KINDER = {"Österreich"}   # Endzeile auf der zweiten Ebene
# Die sieben Gruppen, deren Namen in der Spalte `region` stehen.
REGIONEN = ["EU-, EFTA-Staaten(inkl. Vereinigtes Königreich)",
            "Europa (inkl. Türkei)", "Afrika", "Amerika", "Asien", "Ozeanien",
            "Staatenlos/Unbekannt/Ungeklärt"]
QUELLE_ERWARTET = 215   # Zeilen mit Label im Blatt „Ö“ (ohne Titel, Kopf, Quelle)

# --- laden ------------------------------------------------------------------
ods_path = Path(sys.argv[1]) if len(sys.argv) > 1 else ODS_DEFAULT
if not ods_path.exists():
    print(f"lade {ODS_URL} …")
    ods_path.parent.mkdir(parents=True, exist_ok=True)
    urllib.request.urlretrieve(ODS_URL, ods_path)

BLATT = "Ö"


def lies_blatt_odfpy(pfad):
    """Zeilen des Blattes als Liste von Zellen (Text, Typ, Wert, Wiederholung)."""
    from odf.opendocument import load
    from odf.table import Table, TableRow
    from odf.text import P

    doc = load(str(pfad))
    sheet = [t for t in doc.spreadsheet.getElementsByType(Table)
             if t.getAttribute("name") == BLATT][0]
    zeilen = []
    for row in sheet.getElementsByType(TableRow):
        zellen = []
        for c in row.childNodes:
            if c.qname[1] not in ("table-cell", "covered-table-cell"):
                continue
            text = "".join(str(p) for p in c.getElementsByType(P)).strip()
            zellen.append((text, c.getAttribute("valuetype"), c.getAttribute("value"),
                           int(c.getAttribute("numbercolumnsrepeated") or 1)))
        zeilen.append(zellen)
    return zeilen


def lies_blatt_stdlib(pfad):
    """Dasselbe ohne odfpy: content.xml der .ods direkt lesen."""
    ns = {"table": "urn:oasis:names:tc:opendocument:xmlns:table:1.0",
          "office": "urn:oasis:names:tc:opendocument:xmlns:office:1.0",
          "text": "urn:oasis:names:tc:opendocument:xmlns:text:1.0"}
    with zipfile.ZipFile(pfad) as ods:
        wurzel = ET.fromstring(ods.read("content.xml"))
    sheet = next(t for t in wurzel.iter(f"{{{ns['table']}}}table")
                 if t.get(f"{{{ns['table']}}}name") == BLATT)
    zeilen = []
    for row in sheet.iter(f"{{{ns['table']}}}table-row"):
        zellen = []
        for c in row:
            if c.tag not in (f"{{{ns['table']}}}table-cell",
                             f"{{{ns['table']}}}covered-table-cell"):
                continue
            text = "".join("".join(p.itertext()) for p in c.findall("text:p", ns)).strip()
            zellen.append((text, c.get(f"{{{ns['office']}}}value-type"),
                           c.get(f"{{{ns['office']}}}value"),
                           int(c.get(f"{{{ns['table']}}}number-columns-repeated", "1"))))
        zeilen.append(zellen)
    return zeilen


def lies_blatt(pfad):
    try:
        return lies_blatt_odfpy(pfad), "odfpy"
    except ImportError:
        return lies_blatt_stdlib(pfad), "Python-Standardbibliothek (odfpy nicht installiert)"


rows, leser = lies_blatt(ods_path)
print(f"Blatt „{BLATT}“ gelesen mit {leser}: {len(rows)} Zeilen")


def row_cells(row):
    """Zellen einer Zeile ohne die große trailing-repeated-Füllzelle."""
    return [c for c in row if c[3] <= 500]


# --- Kopfzeile: Jahre --------------------------------------------------------
header = [c[0] for c in row_cells(rows[1])]
jahre = []
for h in header[1:]:
    m = re.fullmatch(r"01\.01\.(\d{4})", h)
    if m:
        jahre.append(int(m.group(1)))
if header[0] != "Staatsangehörigkeit" or jahre != YEARS:
    raise ValueError(f"Kopfzeile unpassend: {header[0]!r}, Jahre {jahre}")
SPALTEN = slice(1, 1 + len(YEARS))

# --- Zeilen einlesen ---------------------------------------------------------
# Die Datenzeilen laufen von der Kopfzeile bis zur Quellenzeile (beginnt
# mit „Q: “); danach kommt nur noch eine Füllzeile.
ebene_von = {label: ebene for ebene, labels in GRUPPEN.items() for label in labels}
index = {}     # Label -> Position in `tabelle`
tabelle = []   # (label, ebene, [gedruckt], [zahl])
for row in rows[2:]:
    cells = row_cells(row)
    label = cells[0][0]
    if label.startswith("Q: "):
        quelle = label
        break
    if label == "":
        continue
    index[label] = len(tabelle)
    ebene = ebene_von.get(label, LANDES_EBENE)
    gedruckt, zahl = [], []
    for c in cells[SPALTEN]:
        text, typ, wert, _ = c
        gedruckt.append(text)
        if typ == "float":
            # Gedruckter Text und gespeicherter Wert müssen dieselbe Zahl sein.
            # Manche Null ist als Zahl gespeichert, wird aber als „-“ gedruckt.
            if text in (".", "-"):
                if float(wert) != 0:
                    raise ValueError(f"Zelle {text!r} mit Wert {wert!r} ({label})")
            elif int(float(wert)) != int(text.replace(" ", "")):
                raise ValueError(f"Text {text!r} passt nicht zu Wert {wert!r} "
                                 f"({label})")
            zahl.append(int(float(wert)))
        elif text in (".", "-"):
            zahl.append(0)        # fehlender Wert: zählt in der Summe als 0
        else:
            raise ValueError(f"unverständliche Zelle {text!r} ({label})")
    tabelle.append((label, ebene, gedruckt, zahl))

if len(tabelle) != QUELLE_ERWARTET:
    raise AssertionError(f"Blatt „Ö“ hat {len(tabelle)} Zeilen mit Label, "
                         f"erwartet {QUELLE_ERWARTET}")

# --- Summenproben: Kinder == Gruppenzeile, je Jahr ---------------------------
# Kinder einer Gruppenzeile sind alle folgenden Zeilen der nächsten Ebene,
# bis zur nächsten Zeile gleicher oder höherer Ebene.
fehlgeschlagen = False
for i, (label, ebene, _, zahl) in enumerate(tabelle):
    if ebene == LANDES_EBENE:
        continue
    kinder_ebene = tabelle[i + 1][1]
    # Kinder = alle Zeilen auf der Ebene unmittelbar unter der Gruppenzeile
    # (bis zur nächsten Zeile gleicher oder höherer Ebene). Nicht jede Gruppe
    # hat eine Zwischenebene: unter „EFTA-Staaten, …“ stehen direkt Länder.
    kinder = []
    laender = 0
    for n, (label_k, ebene_k, _, _) in enumerate(tabelle[i + 1:]):
        if ebene_k <= ebene:
            break
        if ebene_k == kinder_ebene:
            kinder.append(label_k)
        if ebene_k == LANDES_EBENE:
            laender += 1
    if not kinder:
        # „Österreich“ steht auf der zweiten Ebene, hat aber keine Kinder.
        if label in GRUPPEN_OHNE_KINDER:
            continue
        raise AssertionError(f"Gruppenzeile ohne Kinder: {label}")
    # Die Zahl im Label — „EU-Staaten (26)“ — zählt die Länder unter der
    # Gruppe, auch wenn eine Zwischenebene dazwischen liegt.
    m = re.search(r"\((\d+)\)$", label)
    if m and int(m.group(1)) != laender:
        raise AssertionError(f"{label}: {laender} Länder statt {m.group(1)}")
    for j, jahr in enumerate(YEARS):
        summe = sum(tabelle[index[k]][3][j] for k in kinder)
        diff = summe - zahl[j]
        if diff != 0:
            fehlgeschlagen = True
            print(f"Summenprobe fehlgeschlagen: {label} {jahr}: "
                  f"Kinder {summe} != Gruppe {zahl[j]} (Δ {diff})")
if fehlgeschlagen:
    raise SystemExit("Summenprobe fehlgeschlagen — keine CSV geschrieben")

# --- Ausgabe: Identität, die NICHT gilt ---------------------------------------
# Die fünf Kontinentgruppen allein ergeben die Drittstaatsangehörigen nicht;
# die Differenz ist die Zeile, in der Statistik Austria Staatenlose, Unbekannte
# und Ungeklärte rechnet.
kontinente = ["Europa (inkl. Türkei)", "Afrika", "Amerika", "Asien", "Ozeanien"]
print("Nicht-bestehende Identität (Differenz je Jahr, "
      "Kontinente − Drittstaatsangehörige):")
for j, jahr in enumerate(YEARS):
    d = sum(tabelle[index[k]][3][j] for k in kontinente) - \
        tabelle[index["Drittstaatsangehörige"]][3][j]
    st = tabelle[index["Staatenlos/Unbekannt/Ungeklärt"]][3][j]
    print(f"  {jahr}: {d:+d}  (Zeile Staatenlos/Unbekannt/Ungeklärt: {st})")

# --- schreiben ---------------------------------------------------------------
# region: die nächste Zeile oberhalb (oder die eigene), deren Label eine der
# sieben Regionen ist.
with OUT.open("w", encoding="utf-8", newline="") as f:
    f.write("staatsang,region,jahr,bevoelkerung_roh\n")
    n_zeilen = 0
    for n, (label, ebene, gedruckt, _) in enumerate(tabelle):
        region = next((t[0] for t in reversed(tabelle[:n + 1])
                       if t[0] in REGIONEN), "")
        for j, jahr in enumerate(YEARS):
            f.write(f'"{label}","{region}",{jahr},"{gedruckt[j]}"\n')
            n_zeilen += 1

print(f"OK: {n_zeilen} Zeilen ({len(tabelle)} Labels × {len(YEARS)} Jahre) "
      f"-> {OUT}")
print(f"  Quelle: {quelle}")
print("  Summenproben in allen Gruppen und Jahren bestanden "
      f"(Österreich + Nicht-Österreich = Insgesamt; "
      f"EU-,EFTA + Drittstaatsangehörige = Nicht-Österreich; "
      f"Staatenlos/Unbekannt/Ungeklärt rechnet in den Drittstaatsangehörigen)")
