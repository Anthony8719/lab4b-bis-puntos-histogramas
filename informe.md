<div class="caratula">
<p class="institucion">ESCUELA POLITÉCNICA NACIONAL</p>
<p class="centro"><strong>Facultad de Ingeniería de Sistemas<br>Carrera de Ciencia de Datos e Inteligencia Artificial</strong></p>
<p class="titulo-informe">INFORME DE LABORATORIO · PRÁCTICA 4b-bis</p>
<p class="centro"><strong>PUNTOS E HISTOGRAMAS: DOS LECTURAS DE LA MISMA VARIABLE</strong></p>
<p class="centro">Estadística y Programación para Ciencia de Datos I · IDSD422</p>
<table class="datos-caratula">
<thead><tr><th>Campo</th><th>Información</th></tr></thead>
<tbody>
<tr><td>Estudiante(s)</td><td>Anthony Alexander Jaramillo Cuarán</td></tr>
<tr><td>Usuario de GitHub</td><td>Anthony8719</td></tr>
<tr><td>Docente</td><td>Christian Suárez</td></tr>
<tr><td>Período académico</td><td>2026-B</td></tr>
<tr><td>Fecha de entrega</td><td>22/12/2026</td></tr>
<tr><td>Repositorio (fork)</td><td><a href="https://github.com/Anthony8719/lab4b-bis-puntos-histogramas">github.com/Anthony8719/lab4b-bis-puntos-histogramas</a></td></tr>
</tbody></table>
<p><strong>Cumplimiento del criterio adicional: Python y R</strong></p>
<p>Desarrollé los ocho TODO de Python y los diez TODO de R. En ambos lenguajes verifiqué los 120 registros de ventas, calculé las medidas descriptivas por tienda y tipo de día, y construí los gráficos de puntos e histogramas solicitados.</p>
<p>Comprobé que los resultados estadísticos y los conteos de los 70 intervalos coincidieran entre ambas implementaciones. Se generaron doce archivos PNG: seis en <code>figuras/</code> y seis en <code>figuras/R/</code>.</p>
<p>Los scripts y las figuras del repositorio, junto con el historial de commits, respaldan el desarrollo progresivo y la reproducibilidad de los resultados. Esta implementación corresponde al criterio adicional de 5 puntos establecido en <code>EVALUACION.md</code>.</p>
<p>El análisis se presenta en tres páginas de contenido, precedidas por la carátula académica.</p>
</div>
<div class="salto-pagina"></div>

<h1>Práctica guiada 4b-bis: Puntos e histogramas</h1>
<p class="datos-autor"><strong>ESCUELA POLITÉCNICA NACIONAL · IDSD422</strong><br>Estadística y Programación para Ciencia de Datos I · 2026-B<br>Anthony Alexander Jaramillo Cuarán · RetailAndina Express</p>

<h2>1. Objetivo y verificación de los datos</h2>
<p>Analizar las ventas diarias de cuatro tiendas del piloto Express mediante gráficos de puntos e histogramas, identificando diferencias entre tiendas, tipos de día y observaciones atípicas para orientar decisiones de gerencia.</p>
<p><strong>Verificación:</strong> <code>data/ventas_express.csv</code> contiene 120 registros y 7 variables, correspondientes a 4 tiendas y 30 fechas (24/10–22/11/2026). Cada tienda registra 30 observaciones; 80 son laborables (66,67 %) y 40 de fin de semana (33,33 %). No existen valores faltantes ni duplicados tienda-fecha. La unidad de análisis es la tienda-día, no una fecha de calendario.</p>

<h2>2. Estadística descriptiva</h2>
<p><strong>Tabla 1. Resumen de ventas por tienda (USD).</strong></p>
<table>
<thead><tr><th>Tienda</th><th>n</th><th>Media</th><th>Mediana</th><th>Desv. est.</th><th>Mín.</th><th>Máx.</th></tr></thead>
<tbody>
<tr><td>Samborondón</td><td>30</td><td>2.115,33</td><td>1.858,00</td><td>547,47</td><td>1.566</td><td>3.781</td></tr>
<tr><td>Cumbayá</td><td>30</td><td>1.999,33</td><td>1.780,00</td><td>456,50</td><td>1.445</td><td>2.738</td></tr>
<tr><td>El Inca</td><td>30</td><td>1.788,97</td><td>1.589,50</td><td>440,37</td><td>1.274</td><td>2.558</td></tr>
<tr><td>El Batán</td><td>30</td><td>1.569,70</td><td>1.482,00</td><td>503,36</td><td>320</td><td>2.472</td></tr>
</tbody></table>
<p><strong>Tabla 2. Resumen de ventas por tipo de día (USD).</strong></p>
<table>
<thead><tr><th>Tipo de día</th><th>n</th><th>Media</th><th>Mediana</th><th>Desv. est.</th><th>Mín.</th><th>Máx.</th></tr></thead>
<tbody>
<tr><td>Laborable</td><td>80</td><td>1.583,09</td><td>1.573,50</td><td>242,69</td><td>1.025</td><td>2.534</td></tr>
<tr><td>Fin de semana</td><td>40</td><td>2.438,82</td><td>2.470,50</td><td>473,28</td><td>320</td><td>3.781</td></tr>
</tbody></table>
<p class="nota">Nota: desviación estándar muestral. El Inca tiene menor dispersión absoluta (USD 440,37); Samborondón, mayor (USD 547,47). La mediana de fin de semana supera la laborable en USD 897 (57,01 %), y su desviación es aproximadamente 95 % mayor.</p>

<h2>3. Gráficos de puntos</h2>
<table class="graficos">
<thead><tr><th>Figura 1. Puntos por tienda</th><th>Figura 2. Puntos por tipo de día</th></tr></thead>
<tbody><tr>
<td><img src="figuras/puntos_ventas_tienda.png" alt="Ventas por tienda"><p>Cada punto representa una tienda-día; jitter horizontal con semilla 7 y medianas marcadas. Samborondón lidera (USD 1.858) frente a El Batán (USD 1.482), con una diferencia de USD 376.</p></td>
<td><img src="figuras/puntos_ventas_tipo_dia.png" alt="Ventas por tipo de día"><p>El azul identifica laborables (principalmente USD 1.000–2.000) y el dorado, fines de semana. Destacan USD 2.534 de Cumbayá en un laborable y USD 320 de El Batán en fin de semana.</p></td>
</tr></tbody>
</table>
<p><strong>Diseño:</strong> tiendas ordenadas por mediana descendente, títulos y ejes con unidades, colores consistentes y jitter sin alterar las ventas. Los puntos muestran concentraciones y extremos que un promedio ocultaría.</p>

<div class="salto-pagina"></div>

<h2>4. Histogramas y elección de intervalos</h2>
<p>Se utilizaron frecuencias absolutas, límites de los bins comunes (USD 320–3.781), eje horizontal de USD 0–4.000 y eje vertical de 0–50 tienda-días para los tres histogramas generales.</p>
<table class="graficos">
<thead><tr><th>Figura 3. Histograma de 10 intervalos</th><th>Figura 4. Histograma de 20 intervalos</th></tr></thead>
<tbody><tr>
<td><img src="figuras/hist_bins10.png" alt="Histograma 10 intervalos"><p>El intervalo modal reúne 42 observaciones (35 %) y mide USD 346,10. Se aprecian dos concentraciones, pero los intervalos anchos reducen el detalle.</p></td>
<td><img src="figuras/hist_bins20.png" alt="Histograma 20 intervalos con media y mediana"><p>Dos picos: 26 registros entre USD 1.531,35–1.704,40 y 15 entre USD 2.396,60–2.569,65. El intervalo USD 2.050,50–2.223,55 contiene solo 4 registros.</p></td>
</tr></tbody>
</table>
<div class="grafico-ancho grafico-mediano">
<p class="pie-figura">Figura 5. Histograma de 40 intervalos</p>
<img src="figuras/hist_bins40.png" alt="Histograma 40 intervalos">
<p>Con amplitud de USD 86,525, el máximo baja a 15 registros; hay 17 intervalos vacíos y 9 con una o dos observaciones. Aparece fragmentación que dificulta reconocer la forma global.</p>
</div>
<p><strong>Tabla 3. Comparación cuantitativa de los intervalos.</strong></p>
<table>
<thead><tr><th>Indicador</th><th>10 bins</th><th>20 bins</th><th>40 bins</th></tr></thead>
<tbody>
<tr><td>Amplitud (USD)</td><td>346,100</td><td>173,050</td><td>86,525</td></tr>
<tr><td>Frecuencia máxima</td><td>42</td><td>26</td><td>15</td></tr>
<tr><td>Intervalos vacíos</td><td>2</td><td>7</td><td>17</td></tr>
<tr><td>Intervalos con 1 o 2 registros</td><td>3</td><td>3</td><td>9</td></tr>
<tr><td>Intervalos ocupados</td><td>8</td><td>13</td><td>23</td></tr>
<tr><td>Total de observaciones</td><td>120</td><td>120</td><td>120</td></tr>
</tbody></table>
<p><strong>Elección:</strong> 20 bins ofrecen un equilibrio entre detalle y claridad: permiten identificar los dos picos y el valle intermedio, frente al agrupamiento excesivo de 10 y la fragmentación de 40.</p>
<p><strong>Centro y forma:</strong> la media general (USD 1.868,33, línea sólida) supera la mediana (USD 1.731,50, línea discontinua) en USD 136,83. Las ventas elevadas de fines de semana y los extremos superiores desplazan la media; ninguna medida por sí sola describe los dos grupos.</p>

<div class="salto-pagina"></div>

<h2>5. Histogramas por tipo de día</h2>
<div class="grafico-ancho">
<p class="pie-figura">Figura 6. Comparación por tipo de día: 20 intervalos comunes</p>
<img src="figuras/hist_por_tipo_dia.png" alt="Histogramas laborable y fin de semana">
<p>Las medianas son USD 1.573,50 y USD 2.470,50; los picos alcanzan 26 y 14 registros, respectivamente. La bimodalidad general se explica principalmente por la mezcla de los grupos, con bins y escalas comunes. Las alturas absolutas deben interpretarse considerando n = 80 y n = 40.</p>
</div>

<h2>6. Identificación de días atípicos</h2>
<p><strong>Tabla 4. Observaciones destacadas.</strong></p>
<table>
<thead><tr><th>Fecha</th><th>Tienda</th><th>Tipo de día</th><th>Ventas (USD)</th><th>Clientes</th></tr></thead>
<tbody>
<tr><td>15/11/2026</td><td>El Batán</td><td>Fin de semana</td><td>320</td><td>8</td></tr>
<tr><td>21/11/2026</td><td>Samborondón</td><td>Fin de semana</td><td>3.781</td><td>103</td></tr>
<tr><td>06/11/2026</td><td>Cumbayá</td><td>Laborable</td><td>2.534</td><td>62</td></tr>
</tbody></table>
<p><strong>Mínimo:</strong> los 8 clientes de El Batán sugieren baja afluencia o una posible incidencia operativa. <strong>Máximo:</strong> los 103 clientes de Samborondón evidencian alta demanda; podría asociarse con una promoción. <strong>Máximo laborable:</strong> Cumbayá supera la mediana laboral en USD 960,50; podría haber una actividad comercial especial. Estas hipótesis requieren verificación. En cambio, USD 2.699 de Samborondón (24/10) es alto globalmente, pero habitual en fines de semana.</p>

<h2>7. Reproducibilidad y validación en Python y R</h2>
<p>Se completaron los 8 TODO de Python y los 10 de R; ambos generan seis PNG y reproducen las mismas tablas, medianas y los 70 conteos de los histogramas. Desde la raíz, ejecutar <code>python scripts/practica_puntos_histogramas.py</code> o <code>Rscript scripts/practica_puntos_histogramas.R</code>. Dependencias: pandas, NumPy, Matplotlib; ggplot2 y dplyr. Salidas: <code>figuras/</code> y <code>figuras/R/</code>. El desarrollo en los dos lenguajes corresponde al bonus de la rúbrica.</p>
<p><strong>Repositorio:</strong> <a href="https://github.com/Anthony8719/lab4b-bis-puntos-histogramas">github.com/Anthony8719/lab4b-bis-puntos-histogramas</a>.</p>

<p><strong>Documentación complementaria:</strong>
MEMORIA_TECNICA.md y anexos/README.md del repositorio.</p>

<h2>8. Conclusión y recomendación para gerencia</h2>
<p>Las ventas presentan dos concentraciones asociadas al tipo de día. Samborondón lidera por mediana (USD 1.858) y el fin de semana aumenta la mediana en USD 897. Se recomienda ajustar inventario y personal a la mayor demanda de fin de semana, e investigar las jornadas extremas antes de decidir la expansión del piloto.</p>

<h2>9. Referencias y declaración de IA</h2>
<p class="referencias">[1] EPN (2026). Práctica guiada 4b-bis, IDSD422. [2] pandas, <a href="https://pandas.pydata.org/docs/user_guide/groupby.html">groupby/agg</a>. [3] NumPy, <a href="https://numpy.org/doc/stable/reference/generated/numpy.histogram.html">histogram</a>. [4] Matplotlib, <a href="https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.scatter.html">scatter</a> y <a href="https://matplotlib.org/stable/api/_as_gen/matplotlib.axes.Axes.hist.html">hist</a>. [5] dplyr, <a href="https://dplyr.tidyverse.org/reference/summarise.html">summarise</a>. [6] ggplot2, <a href="https://ggplot2.tidyverse.org/reference/geom_jitter.html">geom_jitter</a> y <a href="https://ggplot2.tidyverse.org/reference/geom_histogram.html">geom_histogram</a>. [7] R Core Team, <a href="https://stat.ethz.ch/R-manual/R-devel/library/graphics/html/hist.html">hist</a>. Documentación oficial.</p>
<p class="nota"><strong>Uso de IA:</strong> ChatGPT apoyó la implementación, comprensión, revisión del código y organización del informe. Los resultados se contrastaron mediante ejecuciones locales en Python y R.</p>
