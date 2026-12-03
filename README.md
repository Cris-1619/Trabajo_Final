# Análisis exploratorio de antibióticos en aguas residuales y sistemas fluviales

## Descripción del proyecto

La presencia de antibióticos como contaminantes emergentes en los sistemas acuáticos representa un desafío ambiental y sanitario. Estos compuestos pueden ingresar al medio acuático a través de diversas vías (Fig. 1), entre las cuales destacan los efluentes de las plantas de tratamiento de aguas residuales, debido a la limitada capacidad de los tratamientos convencionales para eliminarlos completamente. Su presencia en el ambiente puede afectar a los ecosistemas acuáticos y contribuir al desarrollo y propagación de la resistencia antimicrobiana (RAM). 

<img width="978" height="1043" alt="image" src="https://github.com/user-attachments/assets/6cb417e7-4242-442c-9f11-54256648cee5" />

**Figura 1.**  Rutas de transporte de antibióticos. 

Las concentraciones de estos compuestos en los sistemas acuáticos pueden variar en función de las condiciones operacionales de las plantas de tratamiento y de diversos factores ambientales e hidrológicos. En este contexto, el presente repositorio desarrolla un análisis exploratorio de las concentraciones de diez antibióticos durante un período de monitoreo de diez días, considerando variables ambientales (temperatura y precipitación), parámetros de calidad del agua (pH, conductividad, DBO y DQO) y variables hidrológicas (caudal).

El análisis tiene como propósito caracterizar la variabilidad espacial y temporal de los antibióticos, identificar posibles anomalías y evaluar la relación entre sus concentraciones y los distintos factores considerados.

## Datos

**Los datos son simulados y no representan mediciones ambientales reales.** Estos se generaron utilizando el siguiente prompt

### Prompt utilizado:

```text
Actúa como un experto en hidrología, calidad del agua y ecotoxicología en Chile. Necesito que generes un conjunto de datos sintético estructurado en formato CSV (o tabla Markdown) para un estudio de monitoreo ambiental durante un período continuo de 30 días (1 mes).

--- REQUERIMIENTOS DEL DATASET ---

1. Ámbito geográfico y puntos de muestreo (Chile):
   - Muestreo diario durante 30 días corridos.
   - 2 Matrice de Aguas Residuales (EDAR/Afluente o Efluente) en una región específica de Chile (ej. Región Metropolitana o Región de Valparaíso).
   - 2 Puntos en Ríos receptores en la misma región (ej. Río Maipo, Río Mapocho o Río Aconcagua) divididos en tramos (ej. Tramo Alto / Tramo Bajo o Aguas arriba / Aguas abajo).

2. Fármacos monitoreados (10 Antibióticos de mayor consumo/relevancia en Chile):
   - Amoxicilina (AMX)
   - Azitromicina (AZM)
   - Ciprofloxacino (CIP)
   - Sulfametoxazol (SMX)
   - Cefadroxilo (CFX)
   - Claritromicina (CLR)
   - Ampicilina (AMP)
   - Levofloxacino (LEV)
   - Metronidazol (MTZ)
   - Oxitetraciclina (OTC) / Ceftriaxona (CRO)

3. Variables requeridas por cada fila/registro (Día y Punto de muestreo):
   - Metadata: Fecha (YYYY-MM-DD), Región, Punto_Muestreo (Tipo: EDAR/Río), Nombre_Sitio.
   - Datos de Consumo Estimado: Consumo_Diario_Estimado_Region (kg/día o DDD por 1000 hab).
   - Variables Ambientales e Hidrológicas:
     * Temperatura_Agua (°C) [Rango realista: 10 - 22 °C]
     * Precipitacion_Diaria (mm) [Considerar días secos y eventos de lluvia para ver dilución]
     * Caudal (m³/s)
     * pH [Rango realista: 6.5 - 8.5]
   - Calidad de Agua Básica:
     * Oxígeno Disuelto (DO) (mg/L)
     * Conductividad Eléctrica (µS/cm)
     * Demanda Química de Oxígeno (DQO) o DBO5 (mg/L)
     * Sólidos Suspendidos Totales (SST) (mg/L)
   - Concentración de Antibióticos (ng/L):
     * Concentraciones en ng/L para cada uno de los 10 antibióticos listados.
     * Considerar concentraciones más altas en efluentes/aguas residuales (cientos a miles de ng/L) y concentraciones más diluidas en ríos (decenas a cientos de ng/L).

--- INSTRUCCIONES DE FORMATO ---
- Entrega los datos en un bloque de código CSV delimitado por comas.
- Si la capacidad de contexto limita generar los 120 registros completos (30 días x 4 puntos), genera los primeros 10-15 días completos de forma estructurada y con relaciones coherentes (ej. si aumenta la precipitación, sube el caudal y baja la concentración por dilución).


```



## Objetivo general

Explorar la variabilidad espacial y temporal de las concentraciones de antibióticos en PTAR y puntos de muestreo fluviales, evaluando posibles relaciones con variables ambientales y parámetros de calidad del agua mediante herramientas estadísticas y de visualización.

## Pregunta Central

¿Como varían las concentraciones de antibióticos en sistemas acuáticos y que relaciones presentan con las condiciones ambientales y fisicoquímicas? 

## Preguntas exploratorias

1. ¿Cómo varían las concentraciones de antibióticos entre los diferentes puntos de muestreo?
2. ¿Qué patrones temporales presentan las concentraciones durante los diez días analizados?
3. ¿Qué relaciones exploratorias existen entre las concentraciones, el caudal y la temperatura?

## Descripción del conjunto de datos
| nombre_variable | etiqueta | descripción | tipo_dato | unidad |
|---|---|---|---|---|
| Fecha | Fecha | Fecha de monitoreo | Fecha | YYYY-MM-DD |
| Region | Región | Región geográfica del sitio de monitoreo | Categórico | No aplica |
| Punto_Muestreo | Tipo de muestreo | Tipo de sistema acuático (EDAR o río) | Categórico | No aplica |
| Nombre_Sitio | Sitio | Identificador del sitio de monitoreo | Categórico | No aplica |
| Consumo_Diario_Estimado_Region_kg_dia | Consumo diario | Consumo diario estimado de antibióticos en la región | Numérico | kg/día |
| Temperatura_Agua_C | Temperatura | Temperatura del agua | Numérico | °C |
| Precipitacion_Diaria_mm | Precipitación | Precipitación acumulada durante el día | Numérico | mm |
| Caudal_m3_s | Caudal | Volumen de agua por unidad de tiempo | Numérico | m³/s |
| pH | pH | Indicador de acidez o alcalinidad del agua | Numérico | Adimensional |
| DO_mg_L | Oxígeno disuelto | Concentración de oxígeno disuelto | Numérico | mg/L |
| Conductividad_uS_cm | Conductividad eléctrica | Capacidad del agua para conducir corriente eléctrica | Numérico | µS/cm |
| DQO_mg_L | DQO | Demanda química de oxígeno | Numérico | mg O₂/L |
| SST_mg_L | SST | Concentración de sólidos suspendidos totales | Numérico | mg/L |
| AMP_ng_L | Ampicilina | Concentración de ampicilina | Numérico | ng/L |
| AMX_ng_L | Amoxicilina | Concentración de amoxicilina | Numérico | ng/L |
| AZM_ng_L | Azitromicina | Concentración de azitromicina | Numérico | ng/L |
| CFX_ng_L | Cefalexina | Concentración de cefalexina | Numérico | ng/L |
| CIP_ng_L | Ciprofloxacino | Concentración de ciprofloxacino | Numérico | ng/L |
| CLR_ng_L | Claritromicina | Concentración de claritromicina | Numérico | ng/L |
| LEV_ng_L | Levofloxacino | Concentración de levofloxacino | Numérico | ng/L |
| MTZ_ng_L | Metronidazol | Concentración de metronidazol | Numérico | ng/L |
| OTC_ng_L | Oxitetraciclina | Concentración de oxitetraciclina | Numérico | ng/L |
| SMX_ng_L | Sulfametoxazol | Concentración de sulfametoxazol | Numérico | ng/L |

## Organización del repositorio

- `datos_raw/`: datos originales sin modificaciones.
- `datos_procesados/`: datos sometidos a limpieza y transformación.
- `outputs/`: resultados y tablas derivados del procesamiento.
  - `figures/`: visualizaciones generadas durante el análisis.
  - `tables/`: tablas generadas durante el análisis.
- `scripts/`: scripts usados en el procesamiento de datos.
- `README.md`: documentación general del proyecto.

## Flujo de trabajo

```mermaid
flowchart TD
    A[Datos originales] --> B[Preparación de datos]
    B --> C[Análisis espacial]
    B --> D[Análisis temporal]
    D --> E[Detección de anomalías mediante IQR]
    B --> F[Análisis ambiental]
    B --> G[Análisis fisicoquímico]
    F --> H[Análisis integrado de correlaciones]
    G --> H
    H --> I[Identificación de factores principales]
    C --> J[Analisis de resultados]
    E --> J
    I --> J
```
## Principales resultados

### Anomalías

La detección de anomalías se realizó mediante el rango intercuartílico (IQR), con el propósito de identificar concentraciones de antibióticos que se alejan de su comportamiento habitual. La identificación de estos valores permite reconocer posibles eventos de aumento o disminución inusual de las concentraciones. Sin embargo, estos registros no deben considerarse necesariamente errores de medición, ya que podrían estar asociados a cambios en las condiciones ambientales, hidrológicas o fisicoquímicas del sistema. En este caso no se encontraron valores asociados.

### Distribución espacial de las concentraciones de antibioticos

![Diagramas de caja de las concentraciones de diez antibióticos por sitio de muestreo](outputs/figures/Antibioticos_por_sitio.png)

Los diagramas de caja muestran diferencias en las concentraciones de los diez antibióticos entre los distintos sitios de monitoreo. Las mayores concentraciones se observan en el afluente de La Farfana, destacando la amoxicilina (AMX), el sulfametoxazol (SMX) y la cefalexina (CFX), mientras que la oxitetraciclina (OTC) presenta las menores concentraciones.

Por otra parte, el efluente de El Trebal presenta concentraciones considerablemente inferiores a las observadas en el afluente de La Farfana, lo que es consistente con un escenario simulado de eliminación parcial de estos compuestos durante el tratamiento de aguas residuales. Sin embargo, debido a que corresponden a plantas de tratamiento diferentes, no es posible establecer directamente una eficiencia de eliminación.

Respecto al río Mapocho, se observan mayores concentraciones aguas abajo en comparación con aguas arriba para los diez antibióticos, lo que representa un escenario de posible incorporación de estos contaminantes al cuerpo receptor.

### Evolución temporal de las concentraciones de antibióticos

![Evolución temporal de las concentraciones de antibióticos durante diez días](outputs/figures/Evolucion_temporal_antibioticos.png)

El análisis temporal permite identificar las fluctuaciones en las concentraciones de los antibióticos durante los diez días de monitoreo simulado. En términos generales, los compuestos presentan un comportamiento temporal similar, con períodos de aumento y disminución de sus concentraciones.

Las mayores variaciones se observan en el afluente de La Farfana, donde se identifican disminuciones pronunciadas alrededor del cuarto y noveno día de monitoreo, seguidas de una recuperación de las concentraciones. Este comportamiento también se observa, aunque con menor magnitud absoluta, en los demás sitios de muestreo.

Estas fluctuaciones podrían estar asociadas a cambios en las condiciones ambientales, hidrológicas u operacionales, tales como eventos de precipitación, variaciones del caudal o cambios en el aporte de antibióticos al sistema. No obstante, para determinar cuáles de estos factores presentan una mayor asociación con las concentraciones, es necesario complementar la interpretación mediante un análisis estadístico.

### Asociación entre las concentraciones de antibióticos y las variables fisicoquímicas

![Mapa de calor de las correlaciones de Pearson entre antibióticos y variables explicativas por sitios](outputs/figures/Mapa_calor_correlaciones_integrado.png)

El análisis de correlación de Pearson permite explorar la dirección y magnitud de las asociaciones lineales entre las concentraciones de los antibióticos y las variables ambientales, hidrológicas y fisicoquímicas consideradas.

En los cuatro sitios de monitoreo se observan correlaciones positivas entre las concentraciones de antibióticos y la temperatura del agua, el pH y la conductividad eléctrica. Por el contrario, el caudal y la precipitación presentan correlaciones negativas, lo que resulta consistente con un escenario de dilución de los contaminantes ante un aumento del volumen de agua en el sistema.

Respecto a los parámetros de calidad del agua, se identifican diferencias según el tipo de matriz. La demanda química de oxígeno (DQO) y los sólidos suspendidos totales (SST) presentan correlaciones positivas en las aguas residuales, mientras que en los puntos de monitoreo del río Mapocho estas asociaciones son negativas. Asimismo, el oxígeno disuelto presenta una correlación negativa en el afluente de La Farfana y positiva en los demás sitios.

Estos resultados permiten identificar potenciales variables explicativas de la variabilidad de las concentraciones de antibióticos y constituyen una primera aproximación para el desarrollo de análisis estadísticos más específicos.

| Aspecto evaluado | Principal resultado | Posible interpretación |
|---|---|---|
| Distribución espacial | Mayores concentraciones en el afluente | Mayor aporte de antibióticos en aguas residuales sin tratar |
| Distribución en el río | Mayores concentraciones aguas abajo | Posible incorporación de contaminantes al cuerpo receptor |
| Variabilidad temporal | Disminución de las concentraciones durante los días 4 y 9 | Posibles eventos de dilución |
| Temperatura del agua | Correlación positiva | Asociación con las condiciones ambientales simuladas |
| Precipitación | Correlación negativa | Posible efecto de dilución |
| Caudal | Correlación negativa | Posible efecto de dilución asociado al aumento del volumen de agua |
| pH | Correlación positiva | Asociación con las condiciones fisicoquímicas del agua |
| Conductividad eléctrica | Correlación positiva | Posible asociación con aportes de aguas residuales |
| Oxígeno disuelto | Correlación dependiente del sitio | Diferencias en las condiciones de oxigenación |
| DQO y SST | Correlaciones positivas en aguas residuales y negativas en el río | Diferencias en el comportamiento de las matrices acuáticas |

## Conclusiones
- Variabilidad espacial: Las mayores concentraciones de antibióticos se observaron en el afluente de La Farfana, mientras que las menores concentraciones se registraron en los puntos de monitoreo del río Mapocho. Asimismo, las concentraciones aguas abajo fueron superiores a las observadas aguas arriba, representando un escenario de posible incorporación de contaminantes al cuerpo receptor.

- Variabilidad temporal: Los diez antibióticos presentaron patrones temporales similares durante el período de monitoreo, con disminuciones pronunciadas en determinados días, potencialmente asociadas a cambios en las condiciones ambientales e hidrológicas simuladas.

- Influencia de factores ambientales e hidrológicos: La temperatura del agua presentó correlaciones positivas con las concentraciones de antibióticos, mientras que la precipitación y el caudal mostraron correlaciones negativas, siendo estas últimas consistentes con un posible efecto de dilución.

- Relación con parámetros fisicoquímicos: El pH y la conductividad eléctrica presentaron correlaciones positivas con las concentraciones de antibióticos. Por otra parte, el oxígeno disuelto, la DQO y los SST mostraron asociaciones dependientes del sitio de monitoreo y del tipo de matriz acuática.

## Paquetes y dependencias

El proyecto fue desarrollado utilizando el lenguaje de programación **R** y el entorno de desarrollo **RStudio**, incorporando herramientas para la manipulación, visualización y análisis exploratorio de datos ambientales.

### Paquetes utilizados

| Paquete | Aplicación en el proyecto |
|---|---|
| `tidyverse` | Conjunto de herramientas para la manipulación, transformación y visualización de datos. |
| `dplyr` | Filtrado, agrupación, transformación y generación de estadísticas descriptivas. |
| `tidyr` | Reestructuración de datos mediante formatos largos y anchos. |
| `ggplot2` | Generación de gráficos de distribución espacial, series temporales, regresiones lineales y mapas de calor. |
| `purrr` | Automatización de análisis por sitio de muestreo, antibiótico y variable explicativa. |
| `readr` | Importación y exportación de archivos CSV. |
| `tibble` | Organización y representación de estructuras tabulares. |
| `readxl` | Importación de la base de datos original en formato Excel. |
| `broom` | Extracción y organización de coeficientes de regresión e indicadores estadísticos. |
| `here` | Gestión de rutas relativas para garantizar la portabilidad del proyecto. |
| `stats` | Cálculo de regresiones lineales, correlaciones de Pearson y estadísticas descriptivas. |
| `renv` | Gestión de dependencias y versiones de los paquetes para garantizar la reproducibilidad computacional. |

### Principales funciones utilizadas

| Etapa del análisis | Funciones |
|---|---|
| Preparación de datos | `read_excel()`, `select()`, `mutate()`, `filter()`, `distinct()` |
| Transformación de datos | `pivot_longer()`, `pivot_wider()`, `nest()`, `unnest()` |
| Estadística descriptiva | `group_by()`, `summarise()`, `mean()`, `median()`, `sd()`, `quantile()` |
| Detección de anomalías | `quantile()`, `IQR()`, `case_when()` |
| Regresión lineal | `lm()`, `map()`, `tidy()`, `glance()` |
| Análisis de correlación | `cor()`, `slice_max()`, `arrange()` |
| Visualización | `ggplot()`, `geom_boxplot()`, `geom_line()`, `geom_point()`, `geom_smooth()`, `geom_tile()`, `geom_col()` |
| Exportación de resultados | `ggsave()`, `write_csv()`, `saveRDS()` |

### Reproducibilidad computacional

El proyecto utiliza `renv` para gestionar las dependencias y registrar las versiones de los paquetes empleados durante el desarrollo de los análisis. Las dependencias se encuentran documentadas en el archivo `renv.lock`, incluido en este repositorio.

Para reproducir el entorno de trabajo, se debe ejecutar `renv::restore()` desde la consola de RStudio, una vez abierto el proyecto.

La utilización de rutas relativas mediante el paquete `here` permite ejecutar los scripts en diferentes equipos sin necesidad de modificar manualmente las rutas de acceso a los archivos.

Los resultados del análisis se generan automáticamente mediante los scripts disponibles en la carpeta `scripts/` y se almacenan en la carpeta `outputs/`.

## Uso de IA

Para el presente repositorio se utilizó la inteligencia artificial para simular los datos (ChatGPT, versión GPT-5) y para corregir el código y como redactar de mejor forma el README (Claude, versión Opus 5.5).  
