pachete <- c("eurostat", "dplyr", "tidyr", "ggplot2")
noi <- pachete[!pachete %in% rownames(installed.packages())]
if (length(noi) > 0) install.packages(noi)
library(eurostat)
library(dplyr)
library(tidyr)
library(ggplot2)

radacina <- path.expand("~/Desktop/uni/proiect sondaje")
f_brute  <- file.path(radacina, "date_brute")
f_prel   <- file.path(radacina, "date_prelucrate")
f_rez    <- file.path(radacina, "rezultate")
f_graf   <- file.path(radacina, "grafice")
for (f in c(f_brute, f_prel, f_rez, f_graf)) dir.create(f, recursive = TRUE, showWarnings = FALSE)
setwd(radacina)

fix_time <- function(d) {
  if ("TIME_PERIOD" %in% names(d)) d <- rename(d, time = TIME_PERIOD)
  d
}
salveaza <- function(d, nume, folder) {
  write.csv(d, file.path(folder, nume), row.names = FALSE, fileEncoding = "UTF-8")
}

gpg <- get_eurostat("sdg_05_20", filters = list(geo = c("RO", "EU27_2020"))) |> fix_time()
salveaza(gpg, "eurostat_sdg_05_20_gpg.csv", f_brute)

gpg_varsta <- get_eurostat("earn_gr_gpgr2ag", filters = list(geo = c("RO", "EU27_2020"))) |> fix_time()
salveaza(gpg_varsta, "eurostat_earn_gr_gpgr2ag_gpg_varsta.csv", f_brute)

gpp <- get_eurostat("ilc_pnp13", filters = list(geo = c("RO", "EU27_2020"))) |> fix_time()
salveaza(gpp, "eurostat_ilc_pnp13_gpp.csv", f_brute)

pop <- get_eurostat("demo_pjan", filters = list(geo = "RO")) |> fix_time()
ani <- paste0("Y", 18:30)
pop <- pop |> filter(age %in% ani, sex %in% c("F", "M"))
salveaza(pop, "eurostat_demo_pjan_RO_18_30.csv", f_brute)

man <- get_eurostat("lfsa_egais", filters = list(geo = c("RO", "EU27_2020"))) |> fix_time()
salveaza(man, "eurostat_lfsa_egais_manageri.csv", f_brute)

an_gpg <- gpg |> filter(geo == "RO", !is.na(values)) |> filter(time == max(time))
an_gpp <- gpp |> filter(geo == "RO", age == "Y_GE65", statinfo == "AVG", !is.na(values)) |>
  filter(time == max(time))
stopifnot(nrow(an_gpg) == 1, nrow(an_gpp) == 1)

referinta <- data.frame(
  indicator = c("Decalaj salarial real (%)", "Salariul femeii la 100 al barbatului (valoare reala)",
                "Decalaj pensii real, medie 65+ (%)", "Pensia femeii la 100 a barbatului (valoare reala)"),
  an = format(c(an_gpg$time, an_gpg$time, an_gpp$time, an_gpp$time), "%Y"),
  valoare = c(an_gpg$values, 100 - an_gpg$values, an_gpp$values, 100 - an_gpp$values)
)
print(referinta)
salveaza(referinta, "valori_referinta_Q2_Q3.csv", f_prel)

an_pop <- max(pop$time, na.rm = TRUE)
pop_sex <- pop |> filter(time == an_pop) |>
  group_by(sex) |> summarise(persoane = sum(values, na.rm = TRUE), .groups = "drop") |>
  mutate(pondere = round(100 * persoane / sum(persoane), 1), an = an_pop)
print(pop_sex)
salveaza(pop_sex, "structura_18_30_pe_sexe.csv", f_prel)

gpg_v <- gpg_varsta |> filter(!is.na(values)) |> filter(time == max(time)) |>
  select(geo, age, values) |> arrange(geo, age)
print(gpg_v, n = 50)
salveaza(gpg_v, "decalaj_salarial_pe_varste.csv", f_prel)

manageri <- man |> filter(isco08 == "OC1", wstatus == "EMP", age == "Y15-64", sex %in% c("F", "T"), !is.na(values)) |>
  select(geo, time, sex, values) |> pivot_wider(names_from = sex, values_from = values) |>
  mutate(pondere_femei = round(100 * F / T, 1)) |> arrange(geo, time)
print(manageri, n = 40)
salveaza(manageri, "femei_manageri_RO_UE.csv", f_prel)

g <- gpg |> filter(!is.na(values)) |>
  ggplot(aes(time, values, colour = geo)) +
  geom_line() + geom_point() +
  labs(x = "An", y = "Decalaj salarial nenivelat (%)", colour = "",
       title = "Decalajul salarial dintre femei si barbati",
       caption = "Sursa: Eurostat, sdg_05_20") +
  theme_minimal()
ggsave(file.path(f_graf, "decalaj_salarial_RO_vs_UE.png"), g, width = 7, height = 4, dpi = 200)

cat("\nGata. Fisierele sunt in:", radacina, "\n")
