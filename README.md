# 📊 YouTube Top 100 Songs 2025 – Análisis en R

Este proyecto realiza un **análisis exploratorio de datos** de las 100 canciones más populares de YouTube en 2025, utilizando R y librerías del tidyverse.  
Se identifican los **canales más populares**, los menos seguidos, las **canciones con más y menos visualizaciones**, así como comparaciones entre las mejores, quinta y peores canciones.  
También se analizan duraciones y métricas promedio por canal.

---

## 🧰 Requisitos

- **R** (≥ 4.0)
- **RStudio** (recomendado)

### 📦 Librerías utilizadas
```r
install.packages("tidyverse")
install.packages("scales")
install.packages("showtext")

library(tidyverse)
library(ggplot2)
library(dplyr)
----------------
📂 Estructura del repositorio

analisis_youtube.Rmd → Archivo principal que contiene el análisis completo, código y visualizaciones.

top100_youtube_2025.csv → Dataset utilizado para el análisis (no incluido por motivos de licencia / tamaño).

README.md → Documento de descripción del proyecto.
----------------
▶️ Cómo ejecutar el proyecto

Clona este repositorio o descárgalo como archivo .zip.

Abre el archivo analisis_youtube.Rmd en RStudio.

Instala las librerías requeridas (ver sección anterior).

Ejecuta el documento línea por línea o utiliza el botón Knit para generar un reporte HTML o PDF.

-----
📊 Principales análisis incluidos

📈 Top 10 canales con mayor número de seguidores.

📉 Peores 5 canales con menor alcance.

👑 Canciones con más visualizaciones.

🫥 Canciones con menos visualizaciones.

⚖️ Comparación entre la mejor, quinta y peor canción según el promedio de vistas.

⏱️ Duración de las canciones más populares y análisis de patrones.

🖌️ Gráficos personalizados con ggplot2, usando escalas en millones, colores manuales y ajustes estéticos.
------------------------------

📝 Notas adicionales

Se emplea scales::label_number para formatear valores grandes en millones (“M”).

Se utilizan funciones de dplyr como arrange(), slice_max(), group_by() y summarise() para explorar y ordenar la información.

La personalización de gráficos incluye títulos centrados, leyendas editadas y paletas manuales (rainbow() y scale_fill_manual).

El análisis puede adaptarse fácilmente a otros datasets de YouTube o música modificando el archivo .csv.
---------------------------------
📜 Licencia

Este proyecto se distribuye con fines educativos y de portafolio.
Los datos utilizados pertenecen a sus respectivas fuentes originales (YouTube).
----------------------------------
📌 Autor

Roy
📅 2025
💻 Proyecto personal – Análisis de tendencias musicales en YouTube

---
