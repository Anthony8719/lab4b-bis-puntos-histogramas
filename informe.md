
# Práctica guiada 4b-bis: Puntos e histogramas

**Caso de estudio:** RetailAndina Express  
**Asignatura:** Estadística y Programación para Ciencia de Datos I — IDSD422  
**Período académico:** 2026-B  
**Autor:** Anthony Jaramillo  

## 1. Objetivo

Analizar la distribución de las ventas diarias de cuatro tiendas del piloto
RetailAndina Express mediante gráficos de puntos, histogramas y medidas
de estadística descriptiva, identificando diferencias entre tiendas,
comportamientos por tipo de día y observaciones atípicas que permitan
fundamentar recomendaciones para gerencia.

## 2. Verificación de los datos

Se analizaron los registros de `data/ventas_express.csv`, correspondientes
al período comprendido entre el 24 de octubre y el 22 de noviembre de 2026.

| Indicador | Resultado |
|---|---:|
| Registros totales | 120 |
| Variables | 7 |
| Tiendas | 4 |
| Fechas distintas | 30 |
| Registros por tienda | 30 |
| Registros laborables | 80 (66,67 %) |
| Registros de fin de semana | 40 (33,33 %) |
| Valores faltantes | 0 |
| Duplicados por tienda y fecha | 0 |

La unidad de observación corresponde a un día de venta de una tienda
(tienda-día). La cobertura temporal equivalente permite comparar las cuatro
tiendas sin diferencias en el número de observaciones.

## 3. Estadística descriptiva

### 3.1. Resumen por tienda

| Tienda | n | Media | Mediana | Desv. est. | Mín. | Máx. |
|---|---:|---:|---:|---:|---:|---:|
| Samborondón | 30 | 2.115,33 | 1.858,00 | 547,47 | 1.566 | 3.781 |
| Cumbayá | 30 | 1.999,33 | 1.780,00 | 456,50 | 1.445 | 2.738 |
| El Inca | 30 | 1.788,97 | 1.589,50 | 440,37 | 1.274 | 2.558 |
| El Batán | 30 | 1.569,70 | 1.482,00 | 503,36 | 320 | 2.472 |

*Valores monetarios expresados en USD. Desviación estándar muestral.*

Samborondón presenta la mayor mediana de ventas diarias, con USD 1.858,
superando a El Batán en USD 376. El Inca registra la menor desviación
estándar absoluta (USD 440,37), mientras que Samborondón presenta la mayor
(USD 547,47).

### 3.2. Resumen por tipo de día

| Tipo de día | n | Media | Mediana | Desv. est. | Mín. | Máx. |
|---|---:|---:|---:|---:|---:|---:|
| Laborable | 80 | 1.583,09 | 1.573,50 | 242,69 | 1.025 | 2.534 |
| Fin de semana | 40 | 2.438,82 | 2.470,50 | 473,28 | 320 | 3.781 |

La mediana de los fines de semana supera a la de los días laborables en
USD 897, equivalente a un incremento aproximado del 57,01 %. Asimismo,
los fines de semana presentan una desviación estándar aproximadamente
95 % superior, lo que indica una mayor dispersión absoluta.

## 4. Gráficos de puntos

### 4.1. Distribución de ventas por tienda

![Distribución de ventas diarias por tienda](figuras/puntos_ventas_tienda.png)

**Figura 1.** Gráfico de puntos por tienda con medianas marcadas.

Cada punto representa una observación individual. Se utilizó jitter
horizontal reproducible con semilla 7, sin modificar los valores de ventas.
Samborondón presenta la mayor mediana (USD 1.858) y El Batán la menor
(USD 1.482). Se observan concentraciones diferenciadas y valores extremos
que un gráfico de barras de promedios podría ocultar.

### 4.2. Distribución de ventas por tipo de día

![Distribución de ventas por tipo de día](figuras/puntos_ventas_tipo_dia.png)

**Figura 2.** Observaciones diferenciadas por tipo de día.

Las ventas laborables se concentran principalmente entre USD 1.000 y
2.000, mientras que las de fin de semana presentan generalmente valores
superiores. Destacan dos excepciones: los USD 2.534 de Cumbayá en un
día laborable y los USD 320 de El Batán durante un fin de semana.

## 5. Histogramas y elección de intervalos

Los histogramas utilizan frecuencias absolutas, límites comunes entre
USD 320 y 3.781, escala horizontal de 0 a 4.000 USD y escala vertical
de 0 a 50 observaciones.

### 5.1. Histograma de 10 intervalos

![Histograma de 10 intervalos](figuras/hist_bins10.png)

**Figura 3.** Distribución general con 10 intervalos.

Con una amplitud de USD 346,10, el intervalo de mayor frecuencia reúne
42 observaciones, equivalentes al 35 % del total. Aunque permite apreciar
dos concentraciones, la amplitud de sus intervalos limita el detalle.

### 5.2. Histograma de 20 intervalos

![Histograma de 20 intervalos](figuras/hist_bins20.png)

**Figura 4.** Distribución general con media y mediana.

El histograma identifica dos concentraciones principales: 26 observaciones
entre USD 1.531,35 y 1.704,40, y 15 entre USD 2.396,60 y 2.569,65.
La media general es USD 1.868,33 y la mediana USD 1.731,50, con una
diferencia de USD 136,83.

La media se desplaza hacia valores superiores debido a las ventas
elevadas de los fines de semana y los extremos superiores. No representa
adecuadamente ambos grupos por separado.

### 5.3. Histograma de 40 intervalos

![Histograma de 40 intervalos](figuras/hist_bins40.png)

**Figura 5.** Distribución general con 40 intervalos.

La amplitud disminuye a USD 86,525 y la frecuencia máxima es de
15 observaciones. Los 17 intervalos vacíos y los 9 intervalos con una
o dos observaciones evidencian una mayor fragmentación de la distribución.

### 5.4. Justificación de la elección de intervalos

| Indicador | 10 bins | 20 bins | 40 bins |
|---|---:|---:|---:|
| Amplitud (USD) | 346,100 | 173,050 | 86,525 |
| Frecuencia máxima | 42 | 26 | 15 |
| Intervalos vacíos | 2 | 7 | 17 |
| Intervalos con 1 o 2 registros | 3 | 3 | 9 |
| Intervalos ocupados | 8 | 13 | 23 |
| Total de observaciones | 120 | 120 | 120 |

Se eligieron **20 intervalos** porque proporcionan un equilibrio entre
detalle y claridad. Los 10 intervalos agrupan excesivamente las
observaciones, mientras que los 40 producen mayor fragmentación.

Con 20 intervalos es posible distinguir las dos concentraciones principales
y la reducción de frecuencia entre ambas, conservando una representación
interpretable de la distribución.

## 6. Histogramas por tipo de día

![Histogramas por tipo de día](figuras/hist_por_tipo_dia.png)

**Figura 6.** Comparación mediante 20 intervalos y escalas comunes.

Los días laborables presentan una concentración principal alrededor de
USD 1.573,50, mientras que los fines de semana se concentran alrededor
de USD 2.470,50. Las frecuencias máximas son de 26 y 14 observaciones,
respectivamente.

La bimodalidad del histograma general se explica principalmente por
la mezcla de estos dos grupos. La comparación de las alturas debe
considerar que los tamaños de los grupos son diferentes: 80 y 40 registros.

## 7. Identificación de días atípicos

| Fecha | Tienda | Tipo de día | Ventas (USD) | Clientes |
|---|---|---|---:|---:|
| 15/11/2026 | El Batán | Fin de semana | 320 | 8 |
| 21/11/2026 | Samborondón | Fin de semana | 3.781 | 103 |
| 06/11/2026 | Cumbayá | Laborable | 2.534 | 62 |

- **Mínimo general:** El Batán registró USD 320 y únicamente 8 clientes
  durante un domingo. La baja afluencia podría explicar parcialmente
  el resultado, aunque sería necesario revisar posibles incidencias
  operativas.

- **Máximo general:** Samborondón alcanzó USD 3.781 con 103 clientes
  durante un sábado, lo que evidencia una jornada de elevada demanda.

- **Máximo laborable:** Cumbayá registró USD 2.534 con 62 clientes
  durante un viernes, superando considerablemente la mediana laborable
  de USD 1.573,50.

Estas observaciones deben investigarse antes de atribuirles causas
específicas. Por otra parte, una venta como la de USD 2.699 registrada
en Samborondón el 24/10/2026 es elevada respecto a la distribución general,
pero se encuentra dentro de la concentración habitual de los fines de semana.

## 8. Reproducibilidad y comparación entre lenguajes

La práctica se implementó completamente en Python y R, utilizando
el mismo conjunto de datos, medidas estadísticas equivalentes, límites
comunes y reglas consistentes de representación gráfica.

| Indicador | Python | R |
|---|---:|---:|
| Registros analizados | 120 | 120 |
| Media general (USD) | 1.868,33 | 1.868,33 |
| Mediana general (USD) | 1.731,50 | 1.731,50 |
| Diferencia de medianas (USD) | 897,00 | 897,00 |
| Frecuencia máxima con 20 bins | 26 | 26 |
| Gráficos generados | 6 | 6 |
| TODO implementados | 8 | 10 |

Se comprobó la coincidencia de las frecuencias de los 70 intervalos
correspondientes a los histogramas de 10, 20 y 40 bins.

Los scripts pueden ejecutarse desde la raíz del repositorio:

**Python:**

    python -m pip install pandas numpy matplotlib
    python scripts/practica_puntos_histogramas.py

**R:**

    Rscript -e "install.packages(c('ggplot2','dplyr'), repos='https://cloud.r-project.org')"
    Rscript scripts/practica_puntos_histogramas.R

- [Código fuente de Python](scripts/practica_puntos_histogramas.py).
- [Código fuente de R](scripts/practica_puntos_histogramas.R).
- [Gráficos generados en Python](figuras/).
- [Gráficos equivalentes generados en R](figuras/R/).
- [Conjunto de datos](data/ventas_express.csv).

## 9. Conclusiones y recomendaciones para gerencia

Las ventas del piloto presentan una distribución bimodal explicada
principalmente por las diferencias entre días laborables y fines de semana.
La mediana aumenta USD 897 durante los fines de semana, mientras que
los registros extremos de USD 320 y USD 3.781 reflejan condiciones
operativas que requieren revisión. Se recomienda planificar inventario
y personal según el tipo de día y analizar las incidencias particulares
antes de decidir la expansión del piloto.

## 10. Referencias

1. Escuela Politécnica Nacional. (2026).
   *Práctica guiada 4b-bis: Puntos e histogramas con datos del piloto Express*.
   Material académico de IDSD422.

2. pandas Development Team. (s. f.).
   [Group by: split-apply-combine](https://pandas.pydata.org/docs/user_guide/groupby.html).
   Funciones `groupby()` y `agg()`.

3. NumPy Developers. (s. f.).
   [numpy.histogram](https://numpy.org/doc/stable/reference/generated/numpy.histogram.html).
   Cálculo de frecuencias por intervalos.

4. Matplotlib Development Team. (s. f.).
   [Axes.scatter](https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.scatter.html)
   y [Axes.hist](https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.hist.html).
   Construcción de gráficos de puntos e histogramas.

5. Posit Software. (s. f.).
   [dplyr: summarise](https://dplyr.tidyverse.org/reference/summarise.html).
   Cálculo de estadísticos descriptivos agrupados.

6. ggplot2 Development Team. (s. f.).
   [geom_jitter](https://ggplot2.tidyverse.org/reference/geom_jitter.html)
   y [geom_histogram](https://ggplot2.tidyverse.org/reference/geom_histogram.html).
   Representación de observaciones e histogramas en R.

7. R Core Team. (s. f.).
   [R Documentation: Histograms](https://stat.ethz.ch/R-manual/R-devel/library/graphics/html/hist.html).
   Función `hist()` y definición de intervalos.

## 11. Declaración de uso de inteligencia artificial

Se utilizó ChatGPT como herramienta de apoyo para la implementación,
comprensión y revisión del código, la resolución de dificultades técnicas
y la organización de las interpretaciones estadísticas. Los resultados
fueron contrastados mediante ejecuciones locales en Python y R y
revisados antes de su incorporación al informe.
