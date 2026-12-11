# R/01_fluesse.R — Fluss-Tabellen (Kantenlisten) aus den Eurostat-Rohdaten
# Quelle: Eurostat Dissemination-API, Geo = AT, Berichtsjahre 2022/2024.
# Node-Labels: Original-Wortlaut Eurostat (keine Übersetzung).
# Eine Zeile = eine gerichtete, gewichtete Kante: von → nach, Gewicht.

library(tidyverse)
library(jsonlite)
library(here)

# Eurostat-Codes wie "T" werden von read_csv sonst zu logisch TRUE gedeutet!
les_roh <- function(datei) {
  read_csv(here::here("daten", datei),
           col_types = cols(.default = col_character())) |>
    mutate(value = as.numeric(value))
}
# Labels live aus den Roh-JSONs: names = Codes, Werte = Original-Labels
lab_from <- function(datei, dim) {
  j <- fromJSON(here::here("daten", datei), simplifyVector = FALSE)
  unlist(j$dimension[[dim]]$category$label)
}

## --- A. Siedlungsabfälle 2024 (env_wasmun, THS_T = Tausend Tonnen) ---
wasmun   <- les_roh("env_wasmun_AT.csv")
lab_op_a <- lab_from("env_wasmun_AT.json", "wst_oper")
m24 <- wasmun |>
  filter(time == "2024", unit == "THS_T", geo == "AT")
gen <- m24$value[m24$wst_oper == "GEN"]
# Behandlungsoperatoren ohne Aggregate GEN/TRT; DSP_I und RCV_E getrennt
ops_a <- c("RCY_M", "RCY_C_D", "RCV_E", "DSP_I", "DSP_L_OTH", "PRP_REU")
fluesse_a <- tibble(
  von       = "Waste generated",
  nach      = unname(lab_op_a[ops_a]),
  tausend_t = m24$value[match(ops_a, m24$wst_oper)]
)
# Sedimentprüfung: Aufkommen vs Behandlungssumme (Quelle rundet auf ganze Tsd. t)
stopifnot(abs(sum(fluesse_a$tausend_t) - gen) <= 1)

## --- B. Gesamtabfall 2024 (env_wastrt, T = Tonnen): Kategorie → Behandlung ---
wastrt    <- les_roh("env_wastrt_AT.csv")
lab_waste <- lab_from("env_wastrt_AT.json", "waste")
lab_op_b  <- lab_from("env_wastrt_AT.json", "wst_oper")
t24 <- wastrt |>
  filter(time == "2024", hazard == "HAZ_NHAZ", unit == "T")
aggs  <- c("TOTAL", "TOT_X_MIN")
ops_b <- c("RCV_R", "RCV_B", "DSP_L", "DSP_I", "DSP_OTH")
kern <- t24 |>
  filter(!waste %in% aggs, wst_oper %in% ops_b, value > 0)
# Top-9-Kategorien nach Behandlungsmenge, Rest zu einer Sammelgruppe
cat_tot <- tapply(kern$value, kern$waste, sum) |> sort(decreasing = TRUE)
topcats <- names(cat_tot)[1:9]
sonst_label <- "All other waste categories"
resid_label <- "Treatment not broken down by operation"
fluesse_b <- kern |>
  mutate(von  = if_else(waste %in% topcats, lab_waste[waste], sonst_label),
         nach = unname(lab_op_b[wst_oper])) |>
  group_by(von, nach) |>
  summarise(tonnen = sum(value), .groups = "drop")
# Residuen: Kategorien, deren Gesamtmenge (TRT) ohne Operationsaufschlüsselung
# gemeldet ist — u. a. die thermische Behandlung (D10/R1) steckt darin
trt <- t24 |>
  filter(wst_oper == "TRT", !waste %in% aggs, value > 0) |>
  mutate(von = if_else(waste %in% topcats, lab_waste[waste], sonst_label)) |>
  group_by(von) |>
  summarise(trt = sum(value), .groups = "drop")
fluesse_sum <- fluesse_b |> group_by(von) |> summarise(s = sum(tonnen))
resid <- trt |>
  left_join(fluesse_sum, by = "von") |>
  mutate(resid = trt - replace_na(s, 0)) |>
  filter(resid > 0) |>
  transmute(von, nach = resid_label, tonnen = resid)
fluesse_b <- bind_rows(fluesse_b, resid)
# Sedimentprüfung: Kanten gegen das amtliche Behandlungsgesamt (TOTAL/TRT).
# Die Quelle rundet Detailwerte und Summen unterschiedlich → Delta von 2 t.
trt_gesamt <- t24$value[t24$waste == "TOTAL" & t24$wst_oper == "TRT"]
stopifnot(isTRUE(all.equal(sum(fluesse_b$tonnen), trt_gesamt, tolerance = 1e-6)))

## --- Schreiben (ergebnisse/) ---
dir.create(here::here("ergebnisse"), showWarnings = FALSE)
write_csv(fluesse_a, here::here("ergebnisse", "fluesse-siedlungsabfaelle-2024.csv"))
write_csv(fluesse_b, here::here("ergebnisse", "fluesse-gesamtabfall-2024.csv"))
cat("01_fluesse: A =", nrow(fluesse_a), "Kanten,", sum(fluesse_a$tausend_t),
    "Tsd. t · B =", nrow(fluesse_b), "Kanten,", sum(fluesse_b$tonnen) / 1e6,
    "Mio. t\n")
