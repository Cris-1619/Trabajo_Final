library(tidyverse)
library(here)

# Importación de datos
datos <- readRDS(
  here("datos_procesados", "datos_anomalias.rds")
)

# Paleta de colores Okabe-Ito
paleta_sitios <- c(
  "La Farfana - Afluente" = "#E69F00",
  "El Trebal - Efluente" = "#0072B2",
  "Mapocho - Aguas arriba" = "#009E73",
  "Mapocho - Aguas abajo" = "#CC79A7"
)

# Tipos de líneas
lineas_sitios <- c(
  "La Farfana - Afluente" = "solid",
  "El Trebal - Efluente" = "dashed",
  "Mapocho - Aguas arriba" = "dotted",
  "Mapocho - Aguas abajo" = "dotdash"
)

# Formas de los puntos
formas_sitios <- c(
  "La Farfana - Afluente" = 16,
  "El Trebal - Efluente" = 17,
  "Mapocho - Aguas arriba" = 15,
  "Mapocho - Aguas abajo" = 18
)

# Generación del gráfico
Evolucion_Temporal <- ggplot(
  datos,
  aes(
    x = Fecha,
    y = Concentracion_ng_L,
    color = Nombre_Sitio,
    linetype = Nombre_Sitio,
    shape = Nombre_Sitio,
    group = Nombre_Sitio
  )
) +
  geom_line(linewidth = 0.8) +
  geom_point(size = 2) +
  facet_wrap(
    ~ Antibiotico,
    scales = "free_y",
    ncol = 5
  ) +
  scale_color_manual(values = paleta_sitios) +
  scale_linetype_manual(values = lineas_sitios) +
  scale_shape_manual(values = formas_sitios) +
  theme_bw() +
  labs(
    x = "Fecha de monitoreo",
    y = "Concentración (ng/L)",
    color = "Sitio de muestreo",
    linetype = "Sitio de muestreo",
    shape = "Sitio de muestreo"
  ) +
  theme(
    axis.text.x = element_text(
      angle = 45,
      hjust = 1
    ),
    panel.grid.minor = element_blank(),
    strip.text = element_text(face = "bold"),
    legend.position = "bottom"
  )

# Visualización
print(Evolucion_Temporal)

# Exportación
ggsave(
  filename = here(
    "outputs",
    "figures",
    "Evolucion_temporal_antibioticos.png"
  ),
  plot = Evolucion_Temporal,
  width = 12,
  height = 8,
  units = "in",
  dpi = 300,
  bg = "white"
)
