# practica_puntos_histogramas.R — Práctica guiada 4b-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_puntos_histogramas.R
#
# Requiere: ggplot2, dplyr.
#
# Reglas del buen gráfico que debes aplicar:
#   - un punto por observación (día de una tienda), no promedios;
#   - jitter pequeño y reproducible para evitar superposición;
#   - título que diga qué se muestra y ejes con unidades;
#   - histogramas comparables: mismos límites y misma escala;
#   - bins elegidos con criterio y justificados con los conteos;
#   - gráficos guardados como archivo en figuras/.

library(ggplot2)
library(dplyr)

AZUL <- "#205080"
ORO <- "#8a6d1f"

guardar <- function(p, nombre, width = 7, height = 4.2) {
  ggsave(file.path(SALIDA, paste0(nombre, ".png")), p,
        width = width, height = height, dpi = 150, bg = "white")
}

# TODO 0: crea la carpeta figuras/ si no existe.
#         Pista: dir.create("figuras", showWarnings = FALSE)

# Define una carpeta independiente para los gráficos de R.
SALIDA <- file.path("figuras", "R")

dir.create(SALIDA, recursive = TRUE, showWarnings = FALSE)

# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_express.csv en `ventas` e inspecciona la estructura
#         Pista: read.csv("data/ventas_express.csv"); str(ventas); head(ventas)
# ---------------------------------------------------------------------------

# Declara la codificación UTF-8 para conservar los caracteres
# especiales del conjunto de datos en diferentes entornos.
ventas <- read.csv(
    "data/ventas_express.csv",
    encoding = "UTF-8",
    stringsAsFactors = FALSE
)

# Convierte la columna fecha al tipo Date.
ventas$fecha <- as.Date(ventas$fecha)

cat("\nDIMENSIONES DEL CONJUNTO DE DATOS\n")
print(dim(ventas))

cat("\nESTRUCTURA Y TIPOS DE DATOS\n")
str(ventas)

cat("\nPRIMERAS FILAS\n")
print(head(ventas))

# Comprueba los valores faltantes de cada columna.
cat("\nVALORES FALTANTES\n")
print(colSums(is.na(ventas)))

# ---------------------------------------------------------------------------
# TODO 2: tablas resumen por tienda y por tipo_dia
#         Columnas: n, media, mediana, desv, minimo, maximo.
#         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
#         Pista: group_by(...) |> summarise(n = n(), media = mean(ventas), ...)
# ---------------------------------------------------------------------------

# Verifica la cantidad de registros, tiendas y fechas.
stopifnot(nrow(ventas) == 120)
stopifnot(n_distinct(ventas$tienda) == 4)
stopifnot(n_distinct(ventas$fecha) == 30)

# Verifica que no existan valores faltantes ni registros
# duplicados para una misma tienda y fecha.
stopifnot(sum(is.na(ventas)) == 0)
stopifnot(anyDuplicated(ventas[c("tienda", "fecha")]) == 0)

# Calcula los estadísticos descriptivos por tienda.
resumen_tienda <- ventas |>
  group_by(tienda) |>
  summarise(
    n = n(),
    media = mean(ventas),
    mediana = median(ventas),
    desv = sd(ventas),
    minimo = min(ventas),
    maximo = max(ventas),
    .groups = "drop"
  ) |>
  arrange(desc(mediana))

# Calcula los estadísticos descriptivos por tipo de día.
resumen_tipo_dia <- ventas |>
  group_by(tipo_dia) |>
  summarise(
    n = n(),
    media = mean(ventas),
    mediana = median(ventas),
    desv = sd(ventas),
    minimo = min(ventas),
    maximo = max(ventas),
    .groups = "drop"
  ) |>
  arrange(match(tipo_dia, c("Laborable", "Fin de semana")))

# Verifica la cantidad de observaciones de cada grupo.
stopifnot(all(resumen_tienda$n == 30))

stopifnot(
  resumen_tipo_dia$n[
    resumen_tipo_dia$tipo_dia == "Laborable"
  ] == 80
)

stopifnot(
  resumen_tipo_dia$n[
    resumen_tipo_dia$tipo_dia == "Fin de semana"
  ] == 40
)

cat("\nVERIFICACIÓN DE LOS DATOS\n")
cat("Datos correctos: 120 registros, 4 tiendas y 30 fechas.\n")
cat("Cada tienda contiene 30 registros.\n")
cat("80 registros laborables y 40 de fin de semana.\n")
cat("No existen valores faltantes ni registros duplicados.\n")

# Presenta las tablas sin modificar la precisión de los cálculos.
cat("\nTABLA RESUMEN POR TIENDA (USD)\n")

print(as.data.frame(
  resumen_tienda |>
    mutate(across(c(media, mediana, desv), ~ round(.x, 2)))
))

cat("\nTABLA RESUMEN POR TIPO DE DÍA (USD)\n")

print(as.data.frame(
  resumen_tipo_dia |>
    mutate(across(c(media, mediana, desv), ~ round(.x, 2)))
))

# Identifica la tienda con la mediana más alta.
tienda_mayor_mediana <- resumen_tienda$tienda[
  which.max(resumen_tienda$mediana)
]

mayor_mediana <- max(resumen_tienda$mediana)

# Calcula la diferencia entre las medianas por tipo de día.
mediana_laborable <- resumen_tipo_dia$mediana[
  resumen_tipo_dia$tipo_dia == "Laborable"
]

mediana_fin_semana <- resumen_tipo_dia$mediana[
  resumen_tipo_dia$tipo_dia == "Fin de semana"
]

diferencia_medianas <- mediana_fin_semana - mediana_laborable

cat("\nCOMPARACIÓN DE MEDIANAS\n")
cat("Tienda con mayor mediana:", tienda_mayor_mediana, "\n")
cat(sprintf("Mediana más alta: USD %.2f\n", mayor_mediana))
cat(sprintf(
  "Diferencia entre tipos de día: USD %.2f\n",
  diferencia_medianas
))

# ---------------------------------------------------------------------------
# TODO 3: ordena las tiendas por mediana descendente y conviértelas en factor.
#         Pista: levels = resumen_tienda$tienda (después de arrange(desc(mediana)))
#         Convierte tipo_dia en factor con niveles c("Laborable", "Fin de semana").
# ---------------------------------------------------------------------------

# Establece el orden de las tiendas según su mediana descendente.
orden_tiendas <- resumen_tienda$tienda

ventas$tienda <- factor(
  ventas$tienda,
  levels = orden_tiendas
)

# Establece el orden de los tipos de día.
ventas$tipo_dia <- factor(
  ventas$tipo_dia,
  levels = c("Laborable", "Fin de semana")
)

# Define un desplazamiento horizontal pequeño y reproducible.
jitter_pos <- position_jitter(
  width = 0.16,
  height = 0,
  seed = 7
)

cat("\nORDEN DE LAS TIENDAS POR MEDIANA DESCENDENTE\n")
print(levels(ventas$tienda))

# ---------------------------------------------------------------------------
# TODO 4: gráfico de puntos por tienda
#         - geom_jitter(width = 0.16, height = 0, alpha = 0.65, color = AZUL)
#         - mediana de cada tienda: stat_summary(fun = median, fun.min = median,
#           fun.max = median, geom = "errorbar", width = 0.5, color = ORO)
#         - labs(title, x = "Tienda", y = "Ventas diarias (USD)")
#         - coord_cartesian(ylim = c(0, 4000)) + theme_minimal()
#         - Guardar "puntos_ventas_tienda".
# ---------------------------------------------------------------------------

# Crea el gráfico con un punto por cada observación.
puntos_tienda <- ggplot(
  ventas,
  aes(x = tienda, y = ventas)
) +
  geom_jitter(
    position = jitter_pos,
    alpha = 0.65,
    color = AZUL,
    size = 2.5
  ) +

  # Marca la mediana de cada tienda con un segmento dorado.
  stat_summary(
    aes(color = "Mediana"),
    fun = median,
    fun.min = median,
    fun.max = median,
    geom = "errorbar",
    width = 0.5,
    linewidth = 1.2
  ) +

  # Identifica la mediana mediante una leyenda.
  scale_color_manual(
    name = NULL,
    values = c("Mediana" = ORO)
  ) +

  # Configura el título, los ejes y la escala del gráfico.
  labs(
    title = "Distribución de ventas diarias por tienda",
    x = "Tienda",
    y = "Ventas diarias (USD)"
  ) +
  scale_y_continuous(
    breaks = seq(0, 4000, 500),
    expand = expansion(mult = 0)
  ) +
  coord_cartesian(ylim = c(0, 4000)) +

  # Aplica un estilo limpio y una cuadrícula horizontal.
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    legend.position = "top"
  )

# Guarda el gráfico en la carpeta figuras/R/.
guardar(
  puntos_tienda,
  "puntos_ventas_tienda",
  width = 8,
  height = 5
)

cat("Figura guardada: figuras/R/puntos_ventas_tienda.png\n")

# ---------------------------------------------------------------------------
# TODO 5: los mismos puntos, coloreados por tipo_dia
#         - aes(color = tipo_dia) + scale_color_manual(values = c("Laborable" = AZUL,
#           "Fin de semana" = ORO))
#         - Leyenda con labs(color = "Tipo de día").
#         - Guardar "puntos_ventas_tipo_dia".
# ---------------------------------------------------------------------------

# Define los colores correspondientes a cada tipo de día.
colores_tipo <- c(
  "Laborable" = AZUL,
  "Fin de semana" = ORO
)

# Representa las mismas observaciones diferenciadas por tipo de día.
puntos_tipo_dia <- ggplot(
  ventas,
  aes(x = tienda, y = ventas, color = tipo_dia)
) +
  geom_jitter(
    position = jitter_pos,
    alpha = 0.65,
    size = 2.5
  ) +

  # Asigna los colores y conserva el orden de los grupos.
  scale_color_manual(
    values = colores_tipo,
    breaks = c("Laborable", "Fin de semana")
  ) +

  # Configura el título, los ejes y la leyenda.
  labs(
    title = "Distribución de ventas diarias por tipo de día",
    x = "Tienda",
    y = "Ventas diarias (USD)",
    color = "Tipo de día"
  ) +

  # Mantiene la misma escala del gráfico anterior.
  scale_y_continuous(
    breaks = seq(0, 4000, 500),
    expand = expansion(mult = 0)
  ) +
  coord_cartesian(ylim = c(0, 4000)) +

  # Conserva el estilo visual del gráfico de puntos por tienda.
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    legend.position = "top"
  )

# Guarda el gráfico en la carpeta figuras/R/.
guardar(
  puntos_tipo_dia,
  "puntos_ventas_tipo_dia",
  width = 8,
  height = 5
)

cat("Figura guardada: figuras/R/puntos_ventas_tipo_dia.png\n")

# ---------------------------------------------------------------------------
# TODO 6: histogramas de 10 y 40 intervalos
#         - geom_histogram(bins = b, boundary = limites[1], fill = AZUL, color = "white")
#         - limites <- range(ventas$ventas) para que todos los gráficos sean comparables.
#         - coord_cartesian(xlim = c(0, 4000)).
#         - Guardar "hist_bins10" y "hist_bins40".
# ---------------------------------------------------------------------------

# Define los límites comunes a partir de las ventas observadas.
limites <- range(ventas$ventas)

# Genera los límites exactos para cada cantidad de intervalos.
bordes_bins <- function(b) {
  seq(limites[1], limites[2], length.out = b + 1)
}

# Calcula las frecuencias con la misma convención de intervalos
# utilizada en los histogramas de Python.
conteos_bins <- function(b) {
  hist(
    ventas$ventas,
    breaks = bordes_bins(b),
    right = FALSE,
    include.lowest = TRUE,
    plot = FALSE
  )$counts
}

# Calcula una escala vertical común para los tres histogramas.
frecuencia_maxima <- max(
  vapply(
    c(10, 20, 40),
    function(b) max(conteos_bins(b)),
    numeric(1)
  )
)

limite_y <- ceiling(frecuencia_maxima / 5) * 5 + 5

# Genera los histogramas de 10 y 40 intervalos.
for (b in c(10, 40)) {

  histograma <- ggplot(ventas, aes(x = ventas)) +
    geom_histogram(
      breaks = bordes_bins(b),
      closed = "left",
      fill = AZUL,
      color = "white",
      linewidth = 0.3,
      alpha = 0.85
    ) +

    # Configura el título, los ejes y las escalas comunes.
    labs(
      title = paste0(
        "Distribución de ventas diarias (",
        b,
        " intervalos)"
      ),
      x = "Ventas diarias (USD)",
      y = "Días (tienda-días)"
    ) +
    scale_x_continuous(
      breaks = seq(0, 4000, 500),
      expand = expansion(mult = 0)
    ) +
    scale_y_continuous(
      breaks = seq(0, limite_y, 10),
      expand = expansion(mult = 0)
    ) +
    coord_cartesian(
      xlim = c(0, 4000),
      ylim = c(0, limite_y)
    ) +

    # Mantiene un estilo limpio y una cuadrícula horizontal.
    theme_minimal() +
    theme(
      plot.title = element_text(hjust = 0.5),
      panel.grid.major.x = element_blank(),
      panel.grid.minor = element_blank(),
      plot.margin = margin(8, 20, 8, 8)
    )

  # Verifica que el histograma represente las 120 observaciones.
  stopifnot(sum(ggplot_build(histograma)$data[[1]]$count) == 120)

  # Guarda cada histograma en la carpeta figuras/R/.
  guardar(
    histograma,
    paste0("hist_bins", b),
    width = 8,
    height = 5
  )

  cat(
    "Figura guardada: figuras/R/",
    paste0("hist_bins", b, ".png"),
    "\n",
    sep = ""
  )
}

# ---------------------------------------------------------------------------
# TODO 7: histograma elegido (20 intervalos) con media y mediana
#         - geom_vline(xintercept = media, color = ORO) y otra discontinua para la mediana.
#         - subtitle que explique qué línea es cuál.
#         - Guardar "hist_bins20".
# ---------------------------------------------------------------------------

# Calcula la media y la mediana general de las ventas.
media <- mean(ventas$ventas)
mediana <- median(ventas$ventas)

# Genera el histograma de 20 intervalos con los mismos límites.
histograma20 <- ggplot(ventas, aes(x = ventas)) +
  geom_histogram(
    breaks = bordes_bins(20),
    closed = "left",
    fill = AZUL,
    color = "white",
    linewidth = 0.3,
    alpha = 0.85
  ) +

  # Marca la media mediante una línea vertical sólida.
  geom_vline(
    xintercept = media,
    color = ORO,
    linetype = "solid",
    linewidth = 1.2
  ) +

  # Marca la mediana mediante una línea vertical discontinua.
  geom_vline(
    xintercept = mediana,
    color = "#333333",
    linetype = "dashed",
    linewidth = 1.2
  ) +

  # Configura el título, subtítulo, ejes y unidades.
  labs(
    title = "Distribución de ventas diarias (20 intervalos)",
    subtitle = sprintf(
      "Media (sólida): USD %.2f | Mediana (discontinua): USD %.2f",
      media,
      mediana
    ),
    x = "Ventas diarias (USD)",
    y = "Días (tienda-días)"
  ) +

  # Mantiene los límites y escalas de los histogramas anteriores.
  scale_x_continuous(
    breaks = seq(0, 4000, 500),
    expand = expansion(mult = 0)
  ) +
  scale_y_continuous(
    breaks = seq(0, limite_y, 10),
    expand = expansion(mult = 0)
  ) +
  coord_cartesian(
    xlim = c(0, 4000),
    ylim = c(0, limite_y)
  ) +

  # Conserva el estilo visual de los histogramas anteriores.
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    plot.margin = margin(8, 20, 8, 8)
  )

# Verifica que el histograma represente las 120 observaciones.
stopifnot(
  sum(ggplot_build(histograma20)$data[[1]]$count) == 120
)

# Guarda el histograma elegido.
guardar(
  histograma20,
  "hist_bins20",
  width = 8,
  height = 5
)

cat("Figura guardada: figuras/R/hist_bins20.png\n")

# Presenta las medidas de tendencia central y su diferencia.
cat("\nMEDIDAS DE TENDENCIA CENTRAL\n")
cat(sprintf("Media general: USD %.2f\n", media))
cat(sprintf("Mediana general: USD %.2f\n", mediana))
cat(sprintf("Diferencia: USD %.2f\n", media - mediana))

# ---------------------------------------------------------------------------
# TODO 8: histograma por tipo de día (dos paneles)
#         - aes(x = ventas, fill = tipo_dia) + geom_histogram(bins = 20, ...)
#         - facet_wrap(~ tipo_dia, ncol = 2)
#         - geom_vline con la mediana de cada grupo (data = medianas por tipo).
#         - coord_cartesian(xlim = c(0, 4000), ylim = c(0, 30)).
#         - Guardar "hist_por_tipo_dia" (width = 9.2, height = 4).
# ---------------------------------------------------------------------------

# Separa las ventas correspondientes a cada tipo de día.
grupos <- split(ventas$ventas, ventas$tipo_dia)

# Define los mismos límites de los 20 intervalos para ambos grupos.
intervalos <- bordes_bins(20)

# Calcula una escala vertical común para ambos paneles.
frecuencia_maxima_grupos <- max(
  vapply(
    grupos,
    function(datos) {
      max(
        hist(
          datos,
          breaks = intervalos,
          right = FALSE,
          include.lowest = TRUE,
          plot = FALSE
        )$counts
      )
    },
    numeric(1)
  )
)

limite_y_grupos <- ceiling(frecuencia_maxima_grupos / 5) * 5 + 5

# Define las etiquetas de los paneles con su número de observaciones.
etiquetas_tipo <- setNames(
  paste0(
    resumen_tipo_dia$tipo_dia,
    " (n = ",
    resumen_tipo_dia$n,
    ")"
  ),
  resumen_tipo_dia$tipo_dia
)

# Conserva el mismo orden de categorías en los datos y las medianas.
resumen_tipo_dia$tipo_dia <- factor(
  resumen_tipo_dia$tipo_dia,
  levels = c("Laborable", "Fin de semana")
)

# Genera los histogramas comparativos por tipo de día.
hist_tipo_dia <- ggplot(
  ventas,
  aes(x = ventas, fill = tipo_dia)
) +
  geom_histogram(
    breaks = intervalos,
    closed = "left",
    color = "white",
    linewidth = 0.3,
    alpha = 0.85
  ) +

  # Separa los grupos utilizando dos paneles con escalas comunes.
  facet_wrap(
    ~ tipo_dia,
    ncol = 2,
    scales = "fixed",
    labeller = as_labeller(etiquetas_tipo)
  ) +

  # Marca la mediana correspondiente a cada tipo de día.
  geom_vline(
    data = resumen_tipo_dia,
    aes(xintercept = mediana),
    color = "#333333",
    linetype = "dashed",
    linewidth = 1.2
  ) +

  # Conserva los colores utilizados en el gráfico de puntos.
  scale_fill_manual(values = colores_tipo) +

  # Identifica las medianas, los títulos y las unidades.
  labs(
    title = "Distribución de ventas diarias por tipo de día",
    subtitle = sprintf(
      "Medianas: Laborable USD %.2f | Fin de semana USD %.2f",
      mediana_laborable,
      mediana_fin_semana
    ),
    x = "Ventas diarias (USD)",
    y = "Días (tienda-días)"
  ) +

  # Mantiene los mismos límites y escalas para ambos paneles.
  scale_x_continuous(
    breaks = seq(0, 4000, 500),
    expand = expansion(mult = 0)
  ) +
  scale_y_continuous(
    breaks = seq(0, limite_y_grupos, 5),
    expand = expansion(mult = 0)
  ) +
  coord_cartesian(
    xlim = c(0, 4000),
    ylim = c(0, limite_y_grupos)
  ) +

  # Aplica un estilo consistente y separa visualmente los paneles.
  theme_minimal() +
  theme(
    plot.title = element_text(hjust = 0.5),
    plot.subtitle = element_text(hjust = 0.5),
    strip.text = element_text(size = 11, face = "bold"),
    panel.grid.major.x = element_blank(),
    panel.grid.minor = element_blank(),
    panel.spacing = grid::unit(1.2, "lines"),
    legend.position = "none",
    plot.margin = margin(8, 20, 8, 8)
  )

# Verifica que ambos paneles representen las 120 observaciones.
stopifnot(
  sum(ggplot_build(hist_tipo_dia)$data[[1]]$count) == 120
)

# Guarda el gráfico comparativo.
guardar(
  hist_tipo_dia,
  "hist_por_tipo_dia",
  width = 11,
  height = 4.8
)

cat("Figura guardada: figuras/R/hist_por_tipo_dia.png\n")

# ---------------------------------------------------------------------------
# TODO 9: verificación final
#         - Imprime los conteos por bin para 10, 20 y 40 con hist(..., plot = FALSE).
#         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
#         - Confirma que hay 6 gráficos en figuras/.
# ---------------------------------------------------------------------------

# Calcula los conteos por intervalo utilizando los mismos límites.
cat("\nCONTEOS POR INTERVALO\n")

for (b in c(10, 20, 40)) {

  resultado_hist <- hist(
    ventas$ventas,
    breaks = bordes_bins(b),
    right = FALSE,
    include.lowest = TRUE,
    plot = FALSE
  )

  conteos <- resultado_hist$counts
  bordes <- resultado_hist$breaks

  # Construye una tabla con los límites y frecuencias.
  tabla_bins <- data.frame(
    Intervalo = seq_len(b),
    Limite_inferior_USD = round(head(bordes, -1), 3),
    Limite_superior_USD = round(tail(bordes, -1), 3),
    Frecuencia = conteos
  )

  cat("\nHISTOGRAMA DE", b, "INTERVALOS\n")
  print(tabla_bins, row.names = FALSE)

  # Verifica que cada histograma represente los 120 registros.
  stopifnot(sum(conteos) == nrow(ventas))

  # Presenta indicadores para justificar la elección de bins.
  cat("Total de observaciones:", sum(conteos), "\n")

  cat(sprintf(
    "Amplitud del intervalo: USD %.3f\n",
    bordes[2] - bordes[1]
  ))

  cat("Frecuencia máxima:", max(conteos), "\n")
  cat("Intervalos vacíos:", sum(conteos == 0), "\n")

  cat(
    "Intervalos con 1 o 2 observaciones:",
    sum(conteos >= 1 & conteos <= 2),
    "\n"
  )
}

# Los intervalos incluyen el límite inferior y excluyen
# el superior, excepto el último, que incluye ambos límites.
cat("\nVerificación: los tres histogramas suman 120 observaciones.\n")

# Selecciona las columnas para identificar los valores extremos.
columnas <- c(
  "fecha",
  "dia_semana",
  "tienda",
  "tipo_dia",
  "ventas",
  "clientes"
)

# Identifica las tres ventas diarias más bajas.
menores <- ventas |>
  arrange(ventas) |>
  slice_head(n = 3) |>
  select(all_of(columnas))

cat("\nTRES VENTAS DIARIAS MÁS BAJAS\n")
print(as.data.frame(menores), row.names = FALSE)

# Identifica las tres ventas diarias más altas.
mayores <- ventas |>
  arrange(desc(ventas)) |>
  slice_head(n = 3) |>
  select(all_of(columnas))

cat("\nTRES VENTAS DIARIAS MÁS ALTAS\n")
print(as.data.frame(mayores), row.names = FALSE)

# Identifica específicamente la venta más alta de los días laborables.
mayor_laborable <- ventas |>
  filter(tipo_dia == "Laborable") |>
  arrange(desc(ventas)) |>
  slice_head(n = 1) |>
  select(all_of(columnas))

cat("\nVENTA DIARIA MÁS ALTA EN DÍA LABORABLE\n")
print(as.data.frame(mayor_laborable), row.names = FALSE)

# Verifica la existencia de los seis gráficos solicitados.
figuras_esperadas <- c(
  "puntos_ventas_tienda.png",
  "puntos_ventas_tipo_dia.png",
  "hist_bins10.png",
  "hist_bins20.png",
  "hist_bins40.png",
  "hist_por_tipo_dia.png"
)

cat("\nVERIFICACIÓN FINAL DE GRÁFICOS\n")

for (nombre in figuras_esperadas) {

  archivo <- file.path(SALIDA, nombre)

  stopifnot(file.exists(archivo))
  stopifnot(file.info(archivo)$size > 0)

  cat("Correcto:", archivo, "\n")
}

cat("\nCompletado: seis gráficos PNG generados correctamente en R.\n")

cat("Listo: revisa los gráficos en figuras/R/\n")
