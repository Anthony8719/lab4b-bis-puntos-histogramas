# Memoria técnica — Práctica guiada 4b-bis: Puntos e histogramas

**Asignatura:** Estadística y Programación para Ciencia de Datos I (IDSD422)  
**Estudiante:** Anthony Alexander Jaramillo Cuarán — Anthony8719  
**Período:** 2026-B  
**Caso:** RetailAndina Express  

## 1. Alcance y organización del trabajo

El objetivo es describir la distribución de las ventas diarias del piloto, identificar diferencias entre tiendas y tipos de día y detectar observaciones que se apartan del patrón habitual. El análisis se implementó en Python y R sobre el mismo conjunto de datos y se contrastó mediante las ejecuciones de los dos scripts.

El [informe principal](informe.md) reúne las tablas,
los seis gráficos solicitados y sus respectivas
interpretaciones en tres páginas de contenido analítico,
precedidas por una carátula institucional.

La organización documental sigue el formato académico
trabajado durante el semestre y las orientaciones
metodológicas impartidas por el docente, en las que se
distingue la presentación institucional del informe,
su contenido analítico y las evidencias complementarias
del procedimiento realizado.

Por esta razón, el informe académico en PDF se compone
de una carátula y tres páginas destinadas exclusivamente
al desarrollo de las actividades solicitadas en la guía.
La carátula cumple una función de identificación
académica y no incorpora contenido adicional del análisis
estadístico.

El repositorio mantiene una estructura de trabajo
orientada a la investigación y la reproducibilidad,
mediante la separación de los datos, scripts, gráficos,
resultados y evidencias. La memoria técnica amplía la
fundamentación metodológica y la trazabilidad de los
resultados, sin sustituir el informe principal ni los
criterios establecidos en la rúbrica.

Los resultados numéricos de esta memoria corresponden a las salidas de consola de Python y R obtenidas durante el desarrollo local. El índice de [anexos](anexos/README.md) describe el respaldo documental y el procedimiento de reproducción.

## 2. Correspondencia con los criterios específicos

| Criterio de [EVALUACION.md](EVALUACION.md) | Puntos | Evidencia en el informe | Respaldo técnico |
|---|---:|---|---|
| 1. Verificación y tabla resumen | 15 | Secciones 1–2, tablas 1–2 | Secciones 3–4 de esta memoria, datos y scripts |
| 2. Gráfico de puntos por tienda | 20 | Sección 3, figura 1 | Sección 5.1; PNG en Python y R |
| 3. Puntos por tipo de día | 10 | Sección 3, figura 2 | Sección 5.2; PNG en Python y R |
| 4. Histogramas y elección de bins | 25 | Sección 4, figuras 3–5, tabla 3 | Sección 6; [conteos completos](anexos/conteos_histogramas.csv) |
| 5. Histograma por tipo de día | 10 | Sección 5, figura 6 | Sección 7; paneles en Python y R |
| 6. Interpretación con cifras y extremos | 15 | Secciones 2–6 y 8, tabla 4 | Secciones 4, 6–8 y 10 |
| 7. Reproducibilidad | 5 | Sección 7 | Sección 9, scripts y anexos |
| Bonus: ambos lenguajes | +5 | Carátula y sección 7 | Sección 9; dos implementaciones y doce PNG |

La tabla es un índice de evidencias, no una asignación de calificación. La valoración depende de la revisión del trabajo y de la ejecución efectiva de los scripts.

## 3. Datos y verificaciones

Fuente: [data/ventas_express.csv](data/ventas_express.csv). La guía identifica los registros como datos sintéticos del piloto, reproducibles con semilla 2026. No se presentan como ventas reales observadas de una empresa.

| Variable | Naturaleza | Uso |
|---|---|---|
| fecha | Fecha | Cobertura temporal y localización de extremos |
| dia_semana | Categórica ordinal | Contexto de la jornada |
| tienda | Categórica nominal | Comparación y eje de gráficos de puntos |
| ciudad | Categórica nominal | Contexto geográfico |
| tipo_dia | Categórica nominal | Separación laborable / fin de semana |
| ventas | Cuantitativa, USD | Variable analizada |
| clientes | Cuantitativa discreta | Contexto auxiliar de extremos |

| Control | Resultado Python | Resultado R |
|---|---:|---:|
| Filas | 120 | 120 |
| Columnas | 7 | 7 |
| Tiendas | 4 | 4 |
| Fechas distintas | 30 | 30 |
| Registros por tienda | 30 | 30 |
| Laborable | 80 | 80 |
| Fin de semana | 40 | 40 |
| Valores faltantes | 0 | 0 |
| Duplicados tienda-fecha | 0 | 0 |

Periodo: del 24/10/2026 al 22/11/2026, inclusive. Se cumple 4 × 30 = 120 y 80 + 40 = 120. Los laborables representan 66,67 % y los fines de semana 33,33 %. La unidad de observación es una **tienda-día**, no un día calendario agregado. Las 30 observaciones por tienda permiten comparar tamaños de grupo iguales; el diferente número de registros por tipo de día exige cautela al comparar frecuencias absolutas.

## 4. Estadística descriptiva

| Tienda | n | Media | Mediana | Desv. est. | Mín. | Máx. |
|---|---:|---:|---:|---:|---:|---:|
| Samborondón | 30 | 2.115,33 | 1.858,00 | 547,47 | 1.566 | 3.781 |
| Cumbayá | 30 | 1.999,33 | 1.780,00 | 456,50 | 1.445 | 2.738 |
| El Inca | 30 | 1.788,97 | 1.589,50 | 440,37 | 1.274 | 2.558 |
| El Batán | 30 | 1.569,70 | 1.482,00 | 503,36 | 320 | 2.472 |

| Tipo de día | n | Media | Mediana | Desv. est. | Mín. | Máx. |
|---|---:|---:|---:|---:|---:|---:|
| Laborable | 80 | 1.583,09 | 1.573,50 | 242,69 | 1.025 | 2.534 |
| Fin de semana | 40 | 2.438,82 | 2.470,50 | 473,28 | 320 | 3.781 |

Todos los estadísticos monetarios se expresan en USD. Se usa la desviación estándar muestral, con denominador n − 1, que corresponde al comportamiento habitual de las funciones de resumen empleadas en pandas y R.

- Media: suma de ventas del grupo / número de registros.
- Mediana: punto central de las ventas ordenadas; para n par, promedio de los dos valores centrales.
- Desviación estándar muestral: raíz cuadrada de la suma de desviaciones cuadráticas respecto de la media dividida para n − 1.
- Samborondón registra la mediana más alta: USD 1.858; El Batán, la menor: USD 1.482. Diferencia: 376 USD.
- El Inca presenta la menor dispersión absoluta por tienda (440,37 USD) y Samborondón la mayor (547,47 USD).
- Diferencia de medianas por tipo de día: 2.470,50 − 1.573,50 = 897,00 USD; variación respecto de laborable: 897 / 1.573,50 × 100 = 57,01 %.
- La desviación del fin de semana supera a la laborable en 230,59 USD, aproximadamente 95,01 %. Es una comparación de dispersión absoluta, no de variabilidad relativa.

## 5. Gráficos de puntos

### 5.1. Distribución por tienda

[Figura Python](figuras/puntos_ventas_tienda.png) · [Figura R](figuras/R/puntos_ventas_tienda.png).

Cada punto conserva el valor de ventas de una observación. El jitter es horizontal, pequeño y reproducible (semilla 7), de modo que reduce la superposición sin modificar las ventas del eje vertical. La transparencia permite apreciar coincidencias. Las tiendas se ordenan por mediana descendente: Samborondón, Cumbayá, El Inca y El Batán; las líneas doradas representan las medianas. El eje vertical muestra USD desde cero.

Los puntos revelan la separación entre concentraciones, la dispersión y los extremos dentro de cada tienda. Una barra de promedios ocultaría diferencias como las jornadas de USD 320 en El Batán o USD 3.781 en Samborondón.

### 5.2. Distribución por tipo de día

[Figura Python](figuras/puntos_ventas_tipo_dia.png) · [Figura R](figuras/R/puntos_ventas_tipo_dia.png).

Se representan las mismas observaciones, con azul para laborable y dorado para fin de semana, identificados mediante leyenda. Las ventas laborables se concentran principalmente entre USD 1.000 y 2.000; las de fin de semana suelen situarse por encima de ese rango. Se reconoce una excepción baja de USD 320 en El Batán y una observación laborable alta de USD 2.534 en Cumbayá.

La diferencia de USD 897 entre medianas respalda la separación de bandas. La semilla permite reproducir el jitter dentro de cada lenguaje; no es requisito que Python y R utilicen las mismas coordenadas horizontales exactas, pues sus generadores pueden diferir. La equivalencia estadística se refiere a los datos, el orden y los estadísticos, no a la identidad píxel a píxel.

## 6. Histogramas generales: decisión de 20 intervalos

Se estudió la misma muestra de 120 ventas en los tres casos. El rango de los cortes es [320, 3781] USD y la amplitud total es 3.461 USD. Para k intervalos equidistantes, h = (3781 − 320) / k. Los gráficos generales comparten ejes de 0 a 4.000 USD y de 0 a 50 tienda-días. El eje vertical representa conteos, no densidad, dinero ni porcentajes.

| Indicador | 10 bins | 20 bins | 40 bins |
|---|---:|---:|---:|
| Amplitud USD | 346,100 | 173,050 | 86,525 |
| Mayor frecuencia | 42 | 26 | 15 |
| Vacíos | 2 | 7 | 17 |
| Con 1 o 2 observaciones | 3 | 3 | 9 |
| Ocupados | 8 | 13 | 23 |
| Total de observaciones | 120 | 120 | 120 |

Los 70 conteos y sus límites aparecen en [anexos/conteos_histogramas.csv](anexos/conteos_histogramas.csv). Son los resultados registrados en las dos consolas; no constituyen una nueva ejecución. Los cortes internos deben respetar una convención consistente de inclusión de extremos; el último intervalo incluye el máximo. Las frecuencias coincidentes verifican la comparación para estos datos.

- **10 bins:** [Python](figuras/hist_bins10.png) / [R](figuras/R/hist_bins10.png). El intervalo de USD 1.358,30–1.704,40 reúne 42 registros (35 %). Pocos intervalos ocultan detalle.
- **20 bins:** [Python](figuras/hist_bins20.png) / [R](figuras/R/hist_bins20.png). El pico principal tiene 26 registros (21,67 %) entre USD 1.531,35–1.704,40; el segundo contiene 15 (12,50 %) entre USD 2.396,60–2.569,65. El intervalo de USD 2.050,50–2.223,55 contiene 4 (3,33 %), mostrando la separación. Esta resolución conserva ambas concentraciones sin fragmentarlas excesivamente.
- **40 bins:** [Python](figuras/hist_bins40.png) / [R](figuras/R/hist_bins40.png). El máximo es 15, con 17 intervalos vacíos (42,50 %) y 9 con 1–2 registros. Aumenta el detalle, pero también la fragmentación visual.

Se eligen **20 bins para este conjunto** porque permiten reconocer la estructura bimodal y el valle sin agruparla excesivamente ni generar tanto ruido visual. No se sostiene que 20 sea un número universalmente óptimo.

### Media y mediana

La media general es 1.868,33 USD y la mediana 1.731,50 USD; diferencia: 136,83 USD. Se marcan en el histograma de 20 intervalos mediante línea sólida y discontinua, respectivamente. La media se eleva por la concentración de ventas de fin de semana y los valores grandes, mientras la mediana es menos sensible a extremos. La diferencia entre ambas no demuestra por sí sola la forma de la distribución: la lectura conjunta del histograma general y los paneles muestra dos concentraciones. Una medida global no representa adecuadamente a ambos grupos.

## 7. Histograma por tipo de día

[Figura Python](figuras/hist_por_tipo_dia.png) · [Figura R](figuras/R/hist_por_tipo_dia.png).

Los paneles utilizan los mismos cortes de 20 bins (ancho de
173,05 USD) y escalas compartidas: ventas de 0 a 4.000 USD y
frecuencias de 0 a 35 tienda-días. La comparación evita que
una escala diferente produzca una impresión engañosa.

En ambas implementaciones se mantiene el mismo orden de
presentación: primero los días laborables y después los
fines de semana. Esta decisión facilita la comparación
visual entre Python y R, conservando los mismos límites
de clase, frecuencias, medianas y criterios gráficos.

| Resultado | Laborable | Fin de semana |
|---|---:|---:|
| n | 80 | 40 |
| Mediana USD | 1.573,50 | 2.470,50 |
| Frecuencia máxima | 26 | 14 |
| Frecuencia máxima / n | 32,50 % | 35,00 % |

Las distribuciones se concentran en zonas distintas, lo que explica la bimodalidad de la muestra combinada. Los picos absolutos no pueden interpretarse como mayor concentración relativa sin considerar el tamaño de los grupos. Las proporciones anteriores se calculan sobre n de cada grupo, no sobre 120.

## 8. Observaciones atípicas y límites de interpretación

| Caso solicitado | Fecha | Tienda | Tipo de día | USD | Clientes |
|---|---|---|---|---:|---:|
| Mínimo general | 15/11/2026 | El Batán | Fin de semana | 320 | 8 |
| Máximo general | 21/11/2026 | Samborondón | Fin de semana | 3.781 | 103 |
| Máximo laborable | 06/11/2026 | Cumbayá | Laborable | 2.534 | 62 |

- El mínimo está 2.150,50 USD por debajo de la mediana de fin de semana. Los 8 clientes sugieren una jornada de baja afluencia; una incidencia operativa es una hipótesis que requiere confirmación.
- El máximo está 1.310,50 USD por encima de la misma mediana. Los 103 clientes son compatibles con alta demanda; una promoción podría ser una explicación, no una causa probada.
- El laborable más alto está 960,50 USD sobre la mediana de laborables. Una actividad comercial especial es una posibilidad que no puede confirmarse con los campos disponibles.
- El 24/10/2026, Samborondón registra USD 2.699 en fin de semana. Es relativamente alto frente al conjunto completo, pero próximo a la banda superior habitual de su grupo.

Se mantuvieron los extremos en las tablas y gráficos. Se seleccionaron conforme a los casos exigidos por la guía, no mediante una prueba formal de atipicidad. No se afirma que todas las diferencias sean estadísticamente significativas ni que el tipo de día cause por sí solo el incremento.

## 9. Implementación, reproducción y validación cruzada

### 9.1. Recursos

- [Script Python](scripts/practica_puntos_histogramas.py): pandas, NumPy y Matplotlib; 8 TODO desarrollados.
- [Script R](scripts/practica_puntos_histogramas.R): ggplot2 y dplyr, además de funciones de R base; 10 TODO desarrollados.
- [Datos](data/ventas_express.csv).
- [Figuras Python](figuras/) y [figuras R](figuras/R/).
- [Historial de commits del fork](https://github.com/Anthony8719/lab4b-bis-puntos-histogramas/commits/main/).

Desde la raíz del repositorio, con las dependencias instaladas:

```bash
python -m pip install pandas numpy matplotlib
python scripts/practica_puntos_histogramas.py
Rscript -e "install.packages(c('ggplot2','dplyr'), repos='https://cloud.r-project.org')"
Rscript scripts/practica_puntos_histogramas.R
```

La instalación se realiza una vez por entorno; no es necesario repetirla en cada ejecución. Si R no tiene permiso para escribir su biblioteca del sistema, instalar los paquetes en una biblioteca de usuario.

### 9.2. Resultados contrastados

| Indicador | Python | R |
|---|---:|---:|
| Registros | 120 | 120 |
| Mediana más alta por tienda (USD) | 1.858,00 | 1.858,00 |
| Mediana laborable (USD) | 1.573,50 | 1.573,50 |
| Mediana fin de semana (USD) | 2.470,50 | 2.470,50 |
| Diferencia medianas (USD) | 897,00 | 897,00 |
| Media general (USD) | 1.868,33 | 1.868,33 |
| Mediana general (USD) | 1.731,50 | 1.731,50 |
| Conteos coincidentes (10 + 20 + 40) | 70 | 70 |
| PNG generados | 6 | 6 |
| TODO desarrollados | 8 | 10 |

La comparación de las salidas locales mostró coincidencia de las tablas resumen al redondear, de los extremos y de todos los conteos por intervalo. Al conservar cada conjunto de figuras en una ruta separada, R no sobrescribe las imágenes de Python. Los mensajes de R sobre paquetes compilados bajo una versión 4.6.2 frente a R 4.6.1 y las funciones enmascaradas por dplyr son advertencias informativas en las ejecuciones registradas, que terminaron presentando las seis figuras. No deben confundirse con una prueba de que cualquier entorno sea compatible: la comprobación se realiza ejecutando ambos scripts.

La equivalencia entre implementaciones respalda el criterio adicional de 5 puntos; no se duplica el puntaje base por utilizar dos lenguajes.

## 10. Respuesta final para gerencia

Las ventas del piloto muestran dos concentraciones relacionadas con el tipo de día, con medianas de USD 1.573,50 en laborables y USD 2.470,50 en fines de semana. Samborondón lidera en mediana por tienda (USD 1.858). Se apartan del patrón el mínimo de El Batán del 15/11 (USD 320), el máximo de Samborondón del 21/11 (USD 3.781) y el máximo laborable de Cumbayá del 06/11 (USD 2.534). Conviene ajustar inventario y personal a la demanda de fin de semana e investigar las circunstancias de esas jornadas antes de escalar el piloto. Las conclusiones se limitan a los 30 días y a los datos sintéticos disponibles.

## 11. Referencias

- Escuela Politécnica Nacional (2026). Práctica guiada 4b-bis: Puntos e histogramas, IDSD422; [rúbrica específica](EVALUACION.md).
- pandas Development Team. [Group by: split-apply-combine](https://pandas.pydata.org/docs/user_guide/groupby.html).
- NumPy Developers. [numpy.histogram](https://numpy.org/doc/stable/reference/generated/numpy.histogram.html).
- Matplotlib Development Team. [Axes.scatter](https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.scatter.html), [Axes.hist](https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.hist.html).
- dplyr. [summarise](https://dplyr.tidyverse.org/reference/summarise.html).
- ggplot2. [geom_jitter](https://ggplot2.tidyverse.org/reference/geom_jitter.html), [geom_histogram](https://ggplot2.tidyverse.org/reference/geom_histogram.html).
- R Core Team. [Histograms](https://stat.ethz.ch/R-manual/R-devel/library/graphics/html/hist.html).

**Declaración de uso de IA:** ChatGPT se utilizó como apoyo para la implementación, resolución de dificultades técnicas, comprensión del análisis, organización del informe y documentación de resultados. Los scripts se ejecutaron localmente en Python y R y sus salidas se contrastaron durante el desarrollo.
