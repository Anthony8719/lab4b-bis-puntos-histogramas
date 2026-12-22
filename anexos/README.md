# Anexos y evidencias — Práctica guiada 4b-bis

## 1. Propósito y organización documental

El informe de la práctica se elaboró considerando
el formato académico trabajado durante el semestre
y las orientaciones metodológicas impartidas por
el docente.

La versión académica del informe se organiza en una
carátula institucional y tres páginas de contenido
analítico, en las que se presentan las tablas, los
seis gráficos solicitados, las interpretaciones
estadísticas y las conclusiones correspondientes.

El repositorio mantiene una estructura orientada al
trabajo de investigación, separando los datos, el
código fuente, los gráficos, la documentación técnica
y las evidencias del procedimiento realizado.

Los anexos complementan el [informe principal](../informe.md)
y la [memoria técnica](../MEMORIA_TECNICA.md).
Su finalidad es facilitar la consulta de los resultados,
el contraste entre implementaciones y la reproducción
del análisis, sin extender innecesariamente el contenido
principal del informe académico.

## 2. Índice de las evidencias

| Apartado | Ubicación | Contenido |
|---|---|---|
| A — Desarrollo y ejecución en Python | [Script Python](../scripts/practica_puntos_histogramas.py), [figuras Python](../figuras/) | Verificaciones, estadísticos, gráficos y conteos |
| B — Desarrollo y ejecución en R | [Script R](../scripts/practica_puntos_histogramas.R), [figuras R](../figuras/R/) | Reproducción independiente de los cálculos y gráficos |
| C — Comparación cuantitativa | [conteos_histogramas.csv](conteos_histogramas.csv), [memoria técnica](../MEMORIA_TECNICA.md) | 70 intervalos, validación cruzada, interpretación y justificaciones |
| D — Trazabilidad | [Historial de commits](https://github.com/Anthony8719/lab4b-bis-puntos-histogramas/commits/main/) | Desarrollo progresivo de ambos scripts e informe |

Las capturas de VS Code y los registros de terminal, cuando se incorporen, se ubican en subcarpetas `Python/` y `R/`. Se conservan únicamente evidencias de ejecuciones efectivamente realizadas. El código y los archivos PNG existentes en `figuras/` constituyen la fuente directa; no es necesario duplicarlos dentro de anexos.

## 3. Correspondencia entre los seis gráficos

| Figura | Python | R |
|---|---|---|
| 1. Puntos por tienda | [PNG](../figuras/puntos_ventas_tienda.png) | [PNG](../figuras/R/puntos_ventas_tienda.png) |
| 2. Puntos por tipo de día | [PNG](../figuras/puntos_ventas_tipo_dia.png) | [PNG](../figuras/R/puntos_ventas_tipo_dia.png) |
| 3. Histograma de 10 bins | [PNG](../figuras/hist_bins10.png) | [PNG](../figuras/R/hist_bins10.png) |
| 4. Histograma de 20 bins | [PNG](../figuras/hist_bins20.png) | [PNG](../figuras/R/hist_bins20.png) |
| 5. Histograma de 40 bins | [PNG](../figuras/hist_bins40.png) | [PNG](../figuras/R/hist_bins40.png) |
| 6. Histograma por tipo de día | [PNG](../figuras/hist_por_tipo_dia.png) | [PNG](../figuras/R/hist_por_tipo_dia.png) |

Los doce gráficos se guardan en las rutas indicadas para evitar que la ejecución de un lenguaje sobrescriba a la otra. Los valores estadísticos se contrastan en la memoria técnica.

## 4. Reproducción de las evidencias

Desde la raíz del repositorio, con las dependencias instaladas:

```bash
python scripts/practica_puntos_histogramas.py
Rscript scripts/practica_puntos_histogramas.R
```

Las salidas permiten comprobar los 120 registros, los estadísticos agrupados, el total de frecuencias de los histogramas, los extremos con fecha y la verificación de seis figuras por lenguaje.

El CSV complementario conserva los conteos observados en las dos ejecuciones locales. Las columnas de frecuencia se expresan en tienda-días y los límites en USD con punto decimal. Cada conjunto de 10, 20 o 40 filas suma 120. La diferencia entre las frecuencias de ambos lenguajes es cero en los 70 intervalos.

## 5. Recursos principales

- [Informe en Markdown](../informe.md).
- [Memoria técnica y correspondencia con la rúbrica](../MEMORIA_TECNICA.md).
- [Conjunto de datos](../data/ventas_express.csv).
- [Criterios de evaluación](../EVALUACION.md).
- [Repositorio](https://github.com/Anthony8719/lab4b-bis-puntos-histogramas).

### Registros completos de ejecución
- [Ejecución de Python](Python/ejecucion_python.txt).
- [Ejecución de R](R/ejecucion_R.txt).

El análisis, las tablas, las figuras y la documentación se mantienen vinculados mediante rutas relativas al repositorio. Los anexos son material complementario de respaldo, no un segundo informe ni una asignación automática de calificación.
