library(tidyverse)
library(here)

# Importación de datos
datos <- readRDS(
  here("datos_procesados", "datos_anomalias.rds")
)

# Paleta de colores accesible (Okabe-Ito)
paleta_sitios <- c(
  "La Farfana - Afluente" = "#E69F00",
  "El Trebal - Efluente" = "#0072B2",
  "Mapocho - Aguas arriba" = "#009E73",
  "Mapocho - Aguas abajo" = "#CC79A7"
)

# Generación del gráfico
Antibioticos_Por_Sitio <- ggplot(
  datos,
  aes(
    x = Nombre_Sitio,
    y = Concentracion_ng_L,
    fill = Nombre_Sitio
  )
) +
  geom_boxplot(
    color = "black",
    alpha = 0.9
  ) +
  facet_wrap(
    ~ Antibiotico,
    scales = "free_y",
    ncol = 5
  ) +
  scale_fill_manual(values = paleta_sitios) +
  theme_bw() +
  labs(
    x = "Sitio de muestreo",
    y = "Concentración (ng/L)",
    fill = "Sitio de muestreo"
  ) +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    ),
    axis.title.x = element_blank(),
    panel.grid.minor = element_blank(),
    strip.text = element_text(face = "bold"),
    legend.position = "bottom"
  )

# Visualización del gráfico
print(Antibioticos_Por_Sitio)

# Exportación del gráfico
ggsave(
  filename = here(
    "outputs",
    "figures",
    "Antibioticos_por_sitio.png"
  ),
  plot = Antibioticos_Por_Sitio,
  width = 12,
  height = 8,
  units = "in",
  dpi = 300,
  bg = "white"
)
