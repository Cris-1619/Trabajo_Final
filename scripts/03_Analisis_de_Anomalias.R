library(tidyverse)
library(here)

datos_largos <- readRDS(
  here("datos_procesados", "datos_largos.rds")
)
datos_anomalias <- datos_largos |>
  group_by(Nombre_Sitio, Antibiotico) |>
  mutate(
    Q1 = quantile(Concentracion_ng_L, 0.25, na.rm = TRUE),
    Q3 = quantile(Concentracion_ng_L, 0.75, na.rm = TRUE),
    IQR = Q3 - Q1,

    Limite_Inferior = Q1 - 1.5 * IQR,
    Limite_Superior = Q3 + 1.5 * IQR,

    Estado = case_when(
      is.na(Concentracion_ng_L) ~ NA_character_,
      Concentracion_ng_L > Limite_Superior ~ "Anomalía superior",
      Concentracion_ng_L < Limite_Inferior ~ "Anomalía inferior",
      TRUE ~ "Normal"
    )
  ) |>
  ungroup()

datos_anomalias |>
  filter(Estado != "Normal") |>
  select(
    Fecha,
    Nombre_Sitio,
    Antibiotico,
    Concentracion_ng_L,
    Estado
  ) |>
  arrange(Fecha) |>
  print(n = Inf)

dir.create(
  here::here("datos_procesados"),
  showWarnings = FALSE,
  recursive = TRUE
)

saveRDS(
  datos_largos,
  here::here("datos_procesados", "datos_anomalias.rds")
)

write_csv(
  datos_largos,
  here::here("datos_procesados", "datos_anomalias.csv")
)


