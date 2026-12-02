
library(tidyverse)
library(readxl)
library(lubridate)
library(skimr)
library(here)

datos <- read_excel(
  here("datos_raw", "Dataset_Trabajo_VDA.xlsx")
)

glimpse(datos)

dim(datos)

names(datos)

colSums(is.na(datos))

skim(datos)

datos %>%
  count(Nombre_Sitio)

summary(datos$Fecha)
