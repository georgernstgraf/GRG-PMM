# 06_nenner.R — drei Nenner, sauber gemacht und geprüft
#
# Die Leitfrage lautet: Wie viele Tatverdächtige welcher Staatsangehörigkeit —
# und was sagt das aus? Zählen allein beantwortet sie nicht: eine Zahl braucht
# einen Nenner. Dieser Schritt stellt drei Bezugsgrößen bereit:
#
#   bev_land   Bevölkerung zu Jahresbeginn JE STAAT 2002–2026 (Datei 1)
#   bev_jd     Bevölkerung im Jahresdurchschnitt nach Alter, Geschlecht und
#              österreichisch/ausländisch 2004–2025 (Datei 2)
#   tv201      die Zählung: Tatverdächtige nach Nationalität 2020–2025 (§ 201)
#
# Die Skripte rechnen Verhältnisse, sie deuten sie nicht. Wer sie deutet,
# spricht von angezeigten Tatverdächtigen je Einwohner — abhängig von
# Anzeigeverhalten, Alters- und Geschlechtsstruktur, Staatsbürgerschaftsrecht.

# --- 1. Bevölkerung je Staat (Jahresanfang) ----------------------------------
# Die Rohdatei ist so roh wie das Blatt der Statistik Austria: der Wert steht
# als gedruckter Text in der Spalte, mit Leerzeichen als Tausendertrennzeichen
# („8 063 640“) und mit „.“ bzw. „-“ für fehlende Werte.
bev_land_roh <- readr::read_csv(
  here::here("daten", "bevoelkerung_ja_staatsang_2002-2026_roh.csv"),
  col_types = readr::cols(.default = readr::col_character()),
  show_col_types = FALSE
)

cat("\n== Bevölkerung je Staat (Rohdatei):", nrow(bev_land_roh), "Zeilen\n")
cat("   gedruckte Werte, die keine Zahl sind:\n")
print(table(bev_land_roh$bevoelkerung_roh[!str_detect(bev_land_roh$bevoelkerung_roh, "^\\d")],
            useNA = "ifany"))

# Falle (neu, ab diesem Schritt): readr::parse_number() stoppt beim ersten
# Leerzeichen — aus „8 063 640“ würde 8. Deshalb zuerst die Tausender-
# Leerzeichen entfernen, dann parsen. „.“ und „-“ sind ausdrücklich NA.
bev_land <- bev_land_roh |>
  mutate(
    jahr = as.integer(jahr),
    bevoelkerung = readr::parse_number(
      str_remove_all(bevoelkerung_roh, "[[:space:]]"),
      na = c(".", "-")
    )
  )

# Kontrolle: NA darf nur dort stehen, wo die Quelle „.“ oder „-“ druckt.
stopifnot(all(is.na(bev_land$bevoelkerung) ==
                bev_land$bevoelkerung_roh %in% c(".", "-")))
stopifnot(!any(is.na(bev_land$jahr)), all(bev_land$bevoelkerung >= 0, na.rm = TRUE))

cat("\n== Was liegt geblieben ist (fehlende Werte je Label, alle Jahre):\n")
print(bev_land |>
        filter(is.na(bevoelkerung)) |>
        count(staatsang, jahr_min = min(jahr), jahr_max = max(jahr)) |>
        arrange(jahr_max))
cat("   ->", sum(is.na(bev_land$bevoelkerung)), "von", nrow(bev_land),
    "Werten fehlen\n")

# --- Summenprobe (erneut, in R): Österreich + Nicht-Österreich = Insgesamt ---
# Dieselbe Probe steckt schon im Build-Skript; hier läuft sie gegen die
# gesäuberte Tabelle, damit das Säubern selbst geprüft ist.
summenprobe <- bev_land |>
  select(jahr, staatsang, bevoelkerung) |>
  filter(staatsang %in% c("Insgesamt", "Österreich", "Nicht-Österreich")) |>
  pivot_wider(names_from = staatsang, values_from = bevoelkerung) |>
  mutate(differenz = `Österreich` + `Nicht-Österreich` - Insgesamt)

cat("\n== Summenprobe Österreich + Nicht-Österreich = Insgesamt (je Jahr):\n")
print(summenprobe, n = 30)
stopifnot(nrow(summenprobe) == n_distinct(bev_land$jahr), all(summenprobe$differenz == 0))

# Zwei weitere Identitäten der Quelle — nur Ausgabe, kein Abbruch.
identitaeten <- bev_land |>
  select(jahr, staatsang, bevoelkerung) |>
  filter(staatsang %in% c("Nicht-Österreich", "EU-, EFTA-Staaten(inkl. Vereinigtes Königreich)",
                          "Drittstaatsangehörige", "Europa (inkl. Türkei)", "Afrika",
                          "Amerika", "Asien", "Ozeanien", "Staatenlos/Unbekannt/Ungeklärt")) |>
  pivot_wider(names_from = staatsang, values_from = bevoelkerung) |>
  transmute(
    jahr,
    `EU/EFTA + Drittstaat − Nicht-Österreich` =
      `EU-, EFTA-Staaten(inkl. Vereinigtes Königreich)` + Drittstaatsangehörige -
      `Nicht-Österreich`,
    `Kontinente − Drittstaatsangehörige` =
      (`Europa (inkl. Türkei)` + Afrika + Amerika + Asien + Ozeanien) -
      Drittstaatsangehörige,
    `Zeile Staatenlos/Unbekannt/Ungeklärt` = `Staatenlos/Unbekannt/Ungeklärt`
  )
stopifnot(nrow(identitaeten) == n_distinct(bev_land$jahr))

cat("\n== Weitere Identitäten der Quelle (Differenz 0 = Identität gilt):\n")
cat("   EU/EFTA + Drittstaatsangehörige = Nicht-Österreich: größte Abweichung",
    max(abs(identitaeten[[2]])), "\n")
cat("   Kontinente allein = Drittstaatsangehörige: größte Abweichung",
    max(abs(identitaeten[[3]])), "\n")
cat("   -> die Differenz ist in jedem Jahr die Zeile Staatenlos/Unbekannt/Ungeklärt;\n",
    "      Jahre, in denen das nicht gilt:",
    sum(identitaeten[[3]] != -identitaeten[[4]]), "\n", sep = "")
cat("   Staatenlose, Unbekannte und Ungeklärte rechnen also bei den\n",
    "   Drittstaatsangehörigen — und nur dort.\n", sep = "")

# --- 2. Bevölkerung im Jahresdurchschnitt nach Alter -------------------------
# Diese Datei ist bereits sauber (Build-Skript mit Summenprobe je Block);
# hier wird nur eingelesen und die Form geprüft.
bev_jd <- readr::read_csv(
  here::here("daten", "bevoelkerung_jd_staatsang_alter_2004-2025_roh.csv"),
  show_col_types = FALSE
)

cat("\n== Bevölkerung im Jahresdurchschnitt (Datei 2):\n")
cat("   Jahre:", paste(range(bev_jd$jahr), collapse = "–"),
    "| Staatsangehörigkeit:", paste(unique(bev_jd$staatsang), collapse = " / "),
    "| Geschlecht:", paste(unique(bev_jd$geschlecht), collapse = " / "), "\n")
stopifnot(
  nrow(bev_jd) == 22 * 3 * 3 * 101,               # 22 Jahre × 3 × 3 × 101 Alter
  n_distinct(bev_jd$jahr) == 22,
  all(sort(unique(bev_jd$alter)) == 0:100),
  !any(is.na(bev_jd$bevoelkerung))
)
cat("   ->", nrow(bev_jd), "Zeilen: 22 Jahre × 3 Staatsangehörigkeiten ×",
    "3 Geschlechter × 101 Alter — passt\n")

# --- 3. Die Zählung: Tatverdächtige nach Nationalität (§ 201) ----------------
pks201_roh <- readr::read_csv(
  here::here("daten", "pks201_vergewaltigung_nation_2020-2025_roh.csv"),
  show_col_types = FALSE
)

tv201 <- pks201_roh |>
  filter(abschnitt == "tatverdaechtige_nationalitaet") |>
  pivot_longer(starts_with("jahr_"), names_to = "jahr", values_to = "anzahl") |>
  mutate(
    pks_label = str_squish(zeile),
    jahr = as.integer(str_remove(jahr, "jahr_"))
  ) |>
  select(pks_label, jahr, anzahl)

# Kontrolle 1: die gedruckte Gesamtzeile je Jahr = Summe der Länderzeilen.
gesamt_probe <- tv201 |>
  summarise(
    gedruckt = anzahl[pks_label == "Gesamt"],
    summe = sum(anzahl[pks_label != "Gesamt"]),
    .by = jahr
  )
cat("\n== § 201: Gesamtzeile gegen Summe der Länderzeilen (je Jahr):\n")
print(gesamt_probe, n = 10)
stopifnot(nrow(gesamt_probe) == 6, all(gesamt_probe$gedruckt == gesamt_probe$summe))

# Kontrolle 2: jedes PKS-Label hat eine Mapping-Zeile — und umgekehrt.
# Das Mapping (daten/staatsang-mapping.csv) übersetzt die Nationalitäts-
# bezeichnung der Beilage in die Zeilenbezeichnung der Statistik Austria und
# ordnet jede Nationalität einer Gruppe zu. Jede Zuordnung, die eine
# Entscheidung ist, steht dort mit Hinweis.
staatsang_mapping <- readr::read_csv(
  here::here("daten", "staatsang-mapping.csv"),
  col_types = readr::cols(.default = readr::col_character()),
  show_col_types = FALSE
)

pks_labels <- unique(tv201$pks_label)
ohne_mapping <- setdiff(pks_labels, staatsang_mapping$pks_label)
ohne_pks <- setdiff(staatsang_mapping$pks_label, pks_labels)
cat("\n== Mapping PKS-Label -> Statistik-Austria-Label:\n")
cat("   PKS-Labels:", length(pks_labels) - 1, "(plus die Summenzeile Gesamt) |",
    "Mapping-Zeilen:", nrow(staatsang_mapping), "\n")
cat("   PKS-Labels ohne Mapping-Zeile:", length(ohne_mapping), "\n")
cat("   Mapping-Zeilen ohne PKS-Label:", length(ohne_pks), "\n")
stopifnot(length(ohne_mapping) == 0, length(ohne_pks) == 0)
stopifnot(!anyDuplicated(staatsang_mapping$pks_label))

tv201 <- tv201 |>
  left_join(staatsang_mapping, by = "pks_label")

cat("\n== Entscheidungen im Mapping (Zeilen mit Hinweis):\n")
print(staatsang_mapping |> filter(hinweis != "") |> select(pks_label, gruppe, hinweis))

cat("\n== Gruppen laut Mapping:\n")
print(staatsang_mapping |> count(gruppe))

cat("\n== Tatverdächtige je Gruppe, 2020–2025 (Summe der Jahre):\n")
print(tv201 |>
        filter(pks_label != "Gesamt") |>
        summarise(tatverdaechtige = sum(anzahl), .by = gruppe) |>
        arrange(desc(tatverdaechtige)))

# --- Regel für die Personenjahre ---------------------------------------------
# Tatverdächtige des Jahres y werden auf den Bevölkerungsstand 01.01.y bezogen
# (Datei 1 kennt nur Jahresanfangsstände). Die Personenjahre 2020–2025 sind
# die Summe der sechs Jahresanfangsstände. Das ist eine Näherung an die
# „unter Risiko stehende“ Bevölkerung — der Jahresanfang liegt dem
# Jahresdurchschnitt nahe, ist aber nicht dasselbe.
#
# Ein Tatverdächtiger kann in mehreren Jahren gezählt werden. Die Rate ist
# deshalb eine Fallrate je Einwohner, keine Personenrate (so steht es schon in
# 02_tidy.R): sie sagt, wie viele angezeigte Tatverdächtige je 100 000
# Einwohnerinnen und Einwohner gezählt wurden — nicht, wie viele Menschen
# betroffen sind.
JAHRE_TV <- 2020:2025
cat("\n== Personenjahre", min(JAHRE_TV), "bis", max(JAHRE_TV),
    "sind die Summe der Bevölkerungsstände",
    str_c("01.01.", min(JAHRE_TV), "bis 01.01.", max(JAHRE_TV)), "\n")
