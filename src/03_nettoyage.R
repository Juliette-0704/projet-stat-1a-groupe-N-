loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    )
  ) |>
  rename(id = annee_numero_de_tirage)

View(loto_raw)

loto_raw|>
  count(jour_de_tirage)

loto_raw|>
  mutate(jour_de_tirage=str_trim(jour_de_tirage))|>
  count(jour_de_tirage)
