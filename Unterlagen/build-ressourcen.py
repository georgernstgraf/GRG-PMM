#!/usr/bin/env python3
"""Erzeugt die Nachschlage-Seiten der Lernplattform aus den kanonischen
Markdown-Quellen.

Quelle (Single Source of Truth) -> generierte Seite (deployt unter unterricht/):
  lehrplan/ressourcen-youtube.md -> unterricht/ressourcen/videos.html
  GLOSSAR.md                     -> unterricht/ressourcen/glossar.html

Aufruf:
  python3 Unterlagen/build-ressourcen.py           # Seiten schreiben
  python3 Unterlagen/build-ressourcen.py --check   # nur prüfen (Exit 1 bei Drift)

Der Parser deckt bewusst nur den Markdown-Teil ab, der in den beiden Quellen
vorkommt (Überschriften, Absätze, Listen, Tabellen, Blockquotes, Regeln,
inline Code/fett/kursiv/Links/Autolinks). Keine externen Abhängigkeiten.
Relative Links auf .md-Dateien werden auf GitHub (blob/main) umgeschrieben,
weil die Quellen außerhalb des deployten Sets liegen.
"""

from __future__ import annotations

import argparse
import html
import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
REPO_URL = "https://github.com/georgernstgraf/GRG-PMM/blob/main/"

SEITEN = [
    {
        "quelle": "lehrplan/ressourcen-youtube.md",
        "ziel": "unterricht/ressourcen/videos.html",
        "kicker": "Ressource · Nachschlagen · Video-Kanäle",
    },
    {
        "quelle": "GLOSSAR.md",
        "ziel": "unterricht/ressourcen/glossar.html",
        "kicker": "Ressource · Nachschlagen · Glossar",
    },
]

BOOTSTRAP = (
    '<script>(function(){var s=location.pathname.split("/");s.pop();'
    '(function t(){if(!s.length)return;var r=s.join("/")+"/",'
    'e=document.createElement("script");e.src=r+"assets/loader.js";'
    'e.setAttribute("data-css","lesson.css");'
    'e.setAttribute("data-js","theme.js");'
    'e.onerror=function(){s.pop();t()};'
    'e.onload=function(){if(!window.__SITE_ROOT__){s.pop();t()}};'
    'document.head.appendChild(e)})()})();</script>'
)

VORLAGE = """<!DOCTYPE html>
<html lang="de">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{titel} — GRG-PMM</title>
<!-- GENERIERT von Unterlagen/build-ressourcen.py aus {quelle} —
     nicht direkt bearbeiten; Quelle ändern und Generator neu laufen lassen. -->
{bootstrap}
</head>
<body>

<header class="meta">
  <button type="button" class="theme-toggle" id="theme-toggle"
          aria-pressed="false">Dunkel</button>
  <span class="kicker">{kicker}</span>
  <h1>{titel}</h1>
</header>

<main>
{inhalt}
</main>

</body>
</html>
"""


def inline(text: str, quelle: str) -> str:
    """Inline-Markdown -> HTML (Links, Autolinks, Code, fett, kursiv)."""
    platzhalter: list[str] = []

    def merken(stueck: str) -> str:
        idx = len(platzhalter)
        platzhalter.append(stueck)
        return f"\x00{idx}\x00"

    # 1. Markdown-Links [Label](Ziel) — vor der Code-Zerlegung, weil Labels
    #    selbst Code-Spans enthalten dürfen (z. B. [`datei.md`](datei.md)).
    def link(m: re.Match) -> str:
        label, ziel = m.group(1), m.group(2)
        ziel_html = ziel
        if not re.match(r"^[a-z]+:", ziel) and ziel.endswith(".md"):
            ziel_html = REPO_URL + (quelle.parent / ziel).as_posix()
        return merken(
            f'<a href="{html.escape(ziel_html, quote=True)}">'
            f"{inline(label, quelle)}</a>"
        )

    text = re.sub(r"\[([^\]]+)\]\(([^)]+)\)", link, text)

    # 2. Autolinks <https://…>
    text = re.sub(
        r"<(https?://[^>\s]+)>",
        lambda m: merken(
            f'<a href="{html.escape(m.group(1), quote=True)}">'
            f"{html.escape(m.group(1), quote=False)}</a>"
        ),
        text,
    )

    # 3. Code-Spans herauslösen (Platzhalter, damit Auszeichnung wie
    #    *…* über einen Code-Span hinweg wirken kann), Rest escapen und
    #    fett/kursiv setzen
    text = re.sub(
        r"`([^`]+)`",
        lambda m: merken(
            "<code>" + html.escape(m.group(1), quote=False) + "</code>"
        ),
        text,
    )
    text = html.escape(text, quote=False)
    text = re.sub(r"\*\*(.+?)\*\*", r"<strong>\1</strong>", text)
    text = re.sub(r"(?<!\*)\*(?!\*)(.+?)(?<!\*)\*(?!\*)", r"<em>\1</em>", text)

    # 4. Platzhalter zurückeinsetzen
    for i, stueck in enumerate(platzhalter):
        text = text.replace(f"\x00{i}\x00", stueck)
    return text


def ist_tabelle_zeile(zeile: str) -> bool:
    return zeile.startswith("|") and zeile.rstrip().endswith("|")


def ist_trennzeile(zeile: str) -> bool:
    return bool(re.match(r"^\|[\s:|-]+\|$", zeile.strip()))


def zellen(zeile: str) -> list[str]:
    return [z.strip() for z in zeile.strip().strip("|").split("|")]


def markdown_zu_html(md: str, quelle: pathlib.Path) -> tuple[str, str]:
    """Gibt (Titel, HTML-Inhalt) zurück."""
    zeilen = md.splitlines()
    titel = ""
    start = 0
    for i, z in enumerate(zeilen):
        if z.startswith("# "):
            titel = z[2:].strip()
            start = i + 1
            break

    aus: list[str] = []
    puffer: list[str] = []
    liste_art: str | None = None
    liste_items: list[str] = []

    def absatz_leeren() -> None:
        nonlocal puffer
        if puffer:
            aus.append("<p>" + inline(" ".join(puffer), quelle) + "</p>")
            puffer = []

    def liste_leeren() -> None:
        nonlocal liste_art, liste_items
        if liste_art and liste_items:
            tag = "ol" if liste_art == "ol" else "ul"
            aus.append(f"<{tag}>")
            for item in liste_items:
                aus.append("  <li>" + inline(item, quelle) + "</li>")
            aus.append(f"</{tag}>")
        liste_art = None
        liste_items = []

    def alles_leeren() -> None:
        absatz_leeren()
        liste_leeren()

    i = start
    while i < len(zeilen):
        zeile = zeilen[i]
        gestrippt = zeile.strip()

        if not gestrippt:
            alles_leeren()
            i += 1
            continue

        # Code-Block
        if gestrippt.startswith("```"):
            alles_leeren()
            i += 1
            code: list[str] = []
            while i < len(zeilen) and not zeilen[i].strip().startswith("```"):
                code.append(zeilen[i])
                i += 1
            i += 1
            aus.append("<pre>" + html.escape("\n".join(code)) + "</pre>")
            continue

        # Überschrift (# ist der Seitentitel, wird oben abgezogen)
        m = re.match(r"^(#{2,6})\s+(.*)$", gestrippt)
        if m:
            alles_leeren()
            ebene = len(m.group(1))
            aus.append(
                f"<h{ebene}>" + inline(m.group(2), quelle) + f"</h{ebene}>"
            )
            i += 1
            continue

        # Horizontale Regel
        if re.match(r"^(-{3,}|\*{3,})$", gestrippt):
            alles_leeren()
            aus.append("<hr>")
            i += 1
            continue

        # Blockquote
        if gestrippt.startswith(">"):
            alles_leeren()
            zitat: list[str] = []
            while i < len(zeilen) and zeilen[i].strip().startswith(">"):
                zitat.append(zeilen[i].strip()[1:].strip())
                i += 1
            aus.append("<blockquote><p>" + inline(" ".join(zitat), quelle) + "</p></blockquote>")
            continue

        # Tabelle
        if (
            ist_tabelle_zeile(gestrippt)
            and i + 1 < len(zeilen)
            and ist_trennzeile(zeilen[i + 1])
        ):
            alles_leeren()
            kopf = zellen(gestrippt)
            i += 2
            koerper: list[list[str]] = []
            while i < len(zeilen) and ist_tabelle_zeile(zeilen[i].strip()):
                koerper.append(zellen(zeilen[i].strip()))
                i += 1
            aus.append("<table>")
            aus.append("<thead><tr>")
            for zelle in kopf:
                aus.append(f'<th scope="col">{inline(zelle, quelle)}</th>')
            aus.append("</tr></thead>")
            aus.append("<tbody>")
            for reihe in koerper:
                aus.append("<tr>")
                for zelle in reihe:
                    aus.append(f"<td>{inline(zelle, quelle)}</td>")
                aus.append("</tr>")
            aus.append("</tbody>")
            aus.append("</table>")
            continue

        # Listen
        m = re.match(r"^(\d+)\.\s+(.*)$", gestrippt)
        if m:
            absatz_leeren()
            if liste_art != "ol":
                liste_leeren()
                liste_art = "ol"
            liste_items.append(m.group(2))
            i += 1
            continue
        m = re.match(r"^[-*]\s+(.*)$", gestrippt)
        if m:
            absatz_leeren()
            if liste_art != "ul":
                liste_leeren()
                liste_art = "ul"
            liste_items.append(m.group(1))
            i += 1
            continue

        # Fortsetzungszeile einer Liste (eingerückt, kein neuer Punkt)
        if liste_art and zeile.startswith("  ") and liste_items:
            liste_items[-1] += " " + gestrippt
            i += 1
            continue

        # Absatz
        if liste_art:
            liste_leeren()
        puffer.append(gestrippt)
        i += 1

    alles_leeren()
    return titel, "\n".join(aus)


def seite_bauen(konfig: dict) -> str:
    quelle = ROOT / konfig["quelle"]
    md = quelle.read_text(encoding="utf-8")
    rel_quelle = pathlib.Path(konfig["quelle"])
    titel, inhalt = markdown_zu_html(md, rel_quelle)
    titel_html = inline(titel, rel_quelle)
    return VORLAGE.format(
        titel=titel_html,
        quelle=konfig["quelle"],
        bootstrap=BOOTSTRAP,
        kicker=html.escape(konfig["kicker"]),
        inhalt=inhalt,
    )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--check",
        action="store_true",
        help="nur prüfen, ob die generierten Seiten aktuell sind",
    )
    args = parser.parse_args()

    drift = False
    for konfig in SEITEN:
        html_text = seite_bauen(konfig)
        ziel = ROOT / konfig["ziel"]
        if args.check:
            vorhanden = ziel.read_text(encoding="utf-8") if ziel.exists() else ""
            if vorhanden != html_text:
                print(f"DRIFT: {konfig['ziel']} passt nicht zu {konfig['quelle']}", file=sys.stderr)
                drift = True
            else:
                print(f"OK: {konfig['ziel']} aktuell")
        else:
            ziel.parent.mkdir(parents=True, exist_ok=True)
            ziel.write_text(html_text, encoding="utf-8")
            print(f"geschrieben: {konfig['ziel']}")

    return 1 if drift else 0


if __name__ == "__main__":
    sys.exit(main())
