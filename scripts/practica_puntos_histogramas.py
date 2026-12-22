# practica_puntos_histogramas.py — Práctica guiada 4b-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_puntos_histogramas.py
#
# Requiere: pandas, numpy, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - un punto por observación (día de una tienda), no promedios;
#   - jitter pequeño y reproducible para evitar superposición;
#   - título que diga qué se muestra y ejes con unidades;
#   - histogramas comparables: mismos límites y misma escala;
#   - bins elegidos con criterio y justificados con los conteos;
#   - gráficos guardados como archivo en figuras/.

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import numpy as np
import pandas as pd
from matplotlib.lines import Line2D

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # ------------------------------------------------------------------
    # TODO 1: carga data/ventas_express.csv en `ventas`
    #         Imprime shape, dtypes y las primeras filas.
    #         Pista: pd.read_csv("data/ventas_express.csv")
    # ------------------------------------------------------------------

    ventas = pd.read_csv(
        "data/ventas_express.csv",
        parse_dates=["fecha"]
    )

    print("\nDIMENSIONES DEL CONJUNTO DE DATOS")
    print(ventas.shape)

    print("\nTIPOS DE DATOS")
    print(ventas.dtypes)

    print("\nPRIMERAS FILAS")
    print(ventas.head())

    # Comprueba los valores faltantes de cada columna.
    print("\nVALORES FALTANTES")
    print(ventas.isna().sum())

    # ------------------------------------------------------------------
    # TODO 2: tablas resumen por tienda y por tipo_dia
    #         Columnas: count, mean, median, std, min, max.
    #         Verifica: 120 registros; 30 por tienda; 80 laborables + 40 de fin de semana.
    #         Pista: ventas.groupby("tienda")["ventas"].agg([...])
    # ------------------------------------------------------------------

    # Verifica la cantidad de registros, tiendas y fechas.
    assert len(ventas) == 120, "Se esperaban 120 registros."
    assert ventas["tienda"].nunique() == 4, "Se esperaban 4 tiendas."
    assert ventas["fecha"].nunique() == 30, "Se esperaban 30 fechas."

    # Verifica que no existan valores faltantes ni registros
    # duplicados para una misma tienda y fecha.
    assert ventas.isna().sum().sum() == 0, "Existen valores faltantes."
    assert not ventas.duplicated(
        subset=["tienda", "fecha"]
    ).any(), "Existen registros duplicados."

    # Calcula los estadísticos descriptivos por tienda.
    resumen_tienda = (
        ventas.groupby("tienda")["ventas"]
        .agg(["count", "mean", "median", "std", "min", "max"])
        .sort_values("median", ascending=False)
    )

    # Calcula los estadísticos descriptivos por tipo de día.
    resumen_tipo_dia = (
        ventas.groupby("tipo_dia")["ventas"]
        .agg(["count", "mean", "median", "std", "min", "max"])
        .reindex(["Laborable", "Fin de semana"])
    )

    # Verifica la cantidad de observaciones de cada grupo.
    assert (resumen_tienda["count"] == 30).all()
    assert resumen_tipo_dia.loc["Laborable", "count"] == 80
    assert resumen_tipo_dia.loc["Fin de semana", "count"] == 40

    print("\nVERIFICACIÓN DE LOS DATOS")
    print("Datos correctos: 120 registros, 4 tiendas y 30 fechas.")
    print("Cada tienda contiene 30 registros.")
    print("80 registros laborables y 40 de fin de semana.")
    print("No existen valores faltantes ni registros duplicados.")

    # Presenta las tablas sin modificar la precisión de los cálculos.
    print("\nTABLA RESUMEN POR TIENDA (USD)")
    print(resumen_tienda.round(2).to_string())

    print("\nTABLA RESUMEN POR TIPO DE DÍA (USD)")
    print(resumen_tipo_dia.round(2).to_string())

    # Identifica la tienda con la mediana más alta.
    tienda_mayor_mediana = resumen_tienda["median"].idxmax()
    mayor_mediana = resumen_tienda["median"].max()

        # Calcula la diferencia entre las medianas por tipo de día.
    medianas = resumen_tipo_dia.loc[
        ["Laborable", "Fin de semana"], "median"
    ].to_numpy(dtype=float)

    diferencia_medianas = medianas[1] - medianas[0]

    print("\nCOMPARACIÓN DE MEDIANAS")
    print(f"Tienda con mayor mediana: {tienda_mayor_mediana}")
    print(f"Mediana más alta: USD {mayor_mediana:,.2f}")
    print(f"Diferencia entre tipos de día: USD {diferencia_medianas:,.2f}")

    # ------------------------------------------------------------------
    # TODO 3: gráfico de puntos por tienda
    #         - Ordena las tiendas por mediana descendente.
    #         - Un punto por observación: ax.scatter(x + jitter, ventas)
    #         - Jitter reproducible: rng = np.random.default_rng(7)
    #           jitter = rng.uniform(-0.16, 0.16, size=len(ventas))
    #         - Marca la mediana de cada tienda con un segmento dorado (ax.hlines).
    #         - Título, xlabel "Tienda", ylabel "Ventas diarias (USD)", ylim (0, 4000).
    #         - Leyenda con la mediana; guardar "puntos_ventas_tienda".
    # ------------------------------------------------------------------

    # Obtiene el orden de las tiendas según su mediana descendente.
    orden_tiendas = resumen_tienda.index.tolist()

    # Asigna una posición numérica a cada tienda.
    posiciones = {
        tienda: i for i, tienda in enumerate(orden_tiendas)
    }

    x = ventas["tienda"].map(posiciones).to_numpy(dtype=float)
    y = ventas["ventas"].to_numpy(dtype=float)

    # Genera un desplazamiento horizontal pequeño y reproducible.
    rng = np.random.default_rng(7)
    jitter = rng.uniform(-0.16, 0.16, size=len(ventas))

    # Crea el gráfico con un punto por cada observación.
    fig, ax = plt.subplots(figsize=(8, 5))

    ax.scatter(
        x + jitter,
        y,
        color=AZUL,
        alpha=0.65,
        s=35
    )

    # Marca la mediana de cada tienda con un segmento dorado.
    for i, mediana in enumerate(
        resumen_tienda["median"].to_numpy(dtype=float)
    ):
        ax.hlines(
            y=mediana,
            xmin=i - 0.25,
            xmax=i + 0.25,
            color=ORO,
            linewidth=3,
            zorder=3
        )

    # Configura el título, los ejes y la escala del gráfico.
    ax.set_title("Distribución de ventas diarias por tienda")
    ax.set_xlabel("Tienda")
    ax.set_ylabel("Ventas diarias (USD)")
    ax.set_xticks(range(len(orden_tiendas)))
    ax.set_xticklabels(orden_tiendas)
    ax.set_ylim(0, 4000)

    # Añade una cuadrícula horizontal para facilitar la lectura.
    ax.set_axisbelow(True)
    ax.grid(axis="y", alpha=0.25)

    # Identifica las observaciones y las medianas.
    leyenda = [
        Line2D(
            [0], [0],
            marker="o",
            color="none",
            markerfacecolor=AZUL,
            markeredgecolor=AZUL,
            alpha=0.65,
            label="Venta diaria"
        ),
        Line2D(
            [0], [0],
            color=ORO,
            linewidth=3,
            label="Mediana"
        )
    ]

    ax.legend(handles=leyenda)

    # Guarda el gráfico en la carpeta figuras/.
    guardar(fig, "puntos_ventas_tienda")
    print("Figura guardada: figuras/puntos_ventas_tienda.png")

    # ------------------------------------------------------------------
    # TODO 4: los mismos puntos, coloreados por tipo_dia
    #         - Un color por tipo de día (AZUL laborable, ORO fin de semana).
    #         - Leyenda con el título "Tipo de día"; mismo orden de tiendas y mismo jitter.
    #         - Guardar "puntos_ventas_tipo_dia".
    # ------------------------------------------------------------------

    # Define los colores correspondientes a cada tipo de día.
    colores_tipo = {
        "Laborable": AZUL,
        "Fin de semana": ORO
    }

    fig, ax = plt.subplots(figsize=(8, 5))

    # Representa las observaciones reutilizando las posiciones
    # y el desplazamiento horizontal del gráfico anterior.
    for tipo, color in colores_tipo.items():

        mascara = ventas["tipo_dia"].eq(tipo).to_numpy(dtype=bool)

        ax.scatter(
            (x + jitter)[mascara],
            y[mascara],
            color=color,
            alpha=0.65,
            s=35,
            label=tipo
        )

    # Configura el título, los ejes y la escala del gráfico.
    ax.set_title("Distribución de ventas diarias por tipo de día")
    ax.set_xlabel("Tienda")
    ax.set_ylabel("Ventas diarias (USD)")
    ax.set_xticks(range(len(orden_tiendas)))
    ax.set_xticklabels(orden_tiendas)
    ax.set_ylim(0, 4000)

    # Mantiene la cuadrícula y la escala del gráfico anterior.
    ax.set_axisbelow(True)
    ax.grid(axis="y", alpha=0.25)

    # Identifica los colores de cada tipo de día.
    ax.legend(title="Tipo de día")

    # Guarda el gráfico en la carpeta figuras/.
    guardar(fig, "puntos_ventas_tipo_dia")
    print("Figura guardada: figuras/puntos_ventas_tipo_dia.png")

    # ------------------------------------------------------------------
    # TODO 5: histogramas de 10 y 40 intervalos
    #         - Mismos límites en los dos: range=(ventas.min(), ventas.max()).
    #         - Título, xlabel "Ventas diarias (USD)", ylabel "Días", xlim (0, 4000).
    #         - Guardar "hist_bins10" y "hist_bins40".
    # ------------------------------------------------------------------

    # Define los límites comunes a partir de las ventas observadas.
    limites = (float(y.min()), float(y.max()))

    # Calcula la frecuencia máxima de los tres histogramas
    # para utilizar la misma escala vertical.
    frecuencia_maxima = max(
        np.histogram(y, bins=b, range=limites)[0].max()
        for b in [10, 20, 40]
    )

    limite_y = int(np.ceil(frecuencia_maxima / 5)) * 5 + 5

    # Genera los histogramas de 10 y 40 intervalos.
    for b in [10, 40]:

        fig, ax = plt.subplots(figsize=(8, 5))

        ax.hist(
            y,
            bins=b,
            range=limites,
            color=AZUL,
            edgecolor="white",
            linewidth=0.8,
            alpha=0.85
        )

        # Configura los títulos, ejes y escalas comunes.
        ax.set_title(f"Distribución de ventas diarias ({b} intervalos)")
        ax.set_xlabel("Ventas diarias (USD)")
        ax.set_ylabel("Días (tienda-días)")
        ax.set_xlim(0, 4000)
        ax.set_ylim(0, limite_y)

        # Añade una cuadrícula horizontal para facilitar la lectura.
        ax.set_axisbelow(True)
        ax.grid(axis="y", alpha=0.25)

        # Guarda cada histograma en la carpeta figuras/.
        guardar(fig, f"hist_bins{b}")
        print(f"Figura guardada: figuras/hist_bins{b}.png")

    # ------------------------------------------------------------------
    # TODO 6: histograma elegido (20 intervalos) con media y mediana
    #         - ax.axvline para la media (línea sólida) y la mediana (discontinua).
    #         - Leyenda con los valores redondeados.
    #         - Guardar "hist_bins20".
    # ------------------------------------------------------------------

    # Calcula la media y la mediana general de las ventas.
    media = float(np.mean(y))
    mediana = float(np.median(y))

    fig, ax = plt.subplots(figsize=(8, 5))

    # Genera el histograma de 20 intervalos con los mismos límites.
    ax.hist(
        y,
        bins=20,
        range=limites,
        color=AZUL,
        edgecolor="white",
        linewidth=0.8,
        alpha=0.85
    )

    # Marca la media mediante una línea vertical sólida.
    ax.axvline(
        x=media,
        color=ORO,
        linestyle="-",
        linewidth=2.5,
        label=f"Media: USD {media:,.2f}",
        zorder=3
    )

    # Marca la mediana mediante una línea vertical discontinua.
    ax.axvline(
        x=mediana,
        color="#333333",
        linestyle="--",
        linewidth=2.5,
        label=f"Mediana: USD {mediana:,.2f}",
        zorder=3
    )

    # Mantiene los títulos, ejes y escalas de los histogramas anteriores.
    ax.set_title("Distribución de ventas diarias (20 intervalos)")
    ax.set_xlabel("Ventas diarias (USD)")
    ax.set_ylabel("Días (tienda-días)")
    ax.set_xlim(0, 4000)
    ax.set_ylim(0, limite_y)

    ax.set_axisbelow(True)
    ax.grid(axis="y", alpha=0.25)

    # Identifica las medidas de tendencia central.
    ax.legend(loc="upper right")

    # Guarda el histograma elegido.
    guardar(fig, "hist_bins20")
    print("Figura guardada: figuras/hist_bins20.png")

    # Presenta las medidas de tendencia central y su diferencia.
    print("\nMEDIDAS DE TENDENCIA CENTRAL")
    print(f"Media general: USD {media:,.2f}")
    print(f"Mediana general: USD {mediana:,.2f}")
    print(f"Diferencia: USD {media - mediana:,.2f}")

    # ------------------------------------------------------------------
    # TODO 7: histograma por tipo de día (dos paneles)
    #         - fig, axes = plt.subplots(1, 2, sharex=True, sharey=True)
    #         - Mismos bins (20) y el mismo range en los dos paneles.
    #         - Una línea vertical con la mediana de cada grupo.
    #         - Guardar "hist_por_tipo_dia".
    # ------------------------------------------------------------------

    # Define los mismos límites de los 20 intervalos para ambos grupos.
    intervalos = np.linspace(limites[0], limites[1], 21)

    # Obtiene las ventas correspondientes a cada tipo de día.
    grupos = {
        tipo: ventas.loc[ventas["tipo_dia"].eq(tipo), "ventas"]
        .to_numpy(dtype=float)
        for tipo in colores_tipo
    }

    # Calcula una escala vertical común para ambos paneles.
    frecuencia_maxima_grupos = max(
        np.histogram(datos, bins=intervalos)[0].max()
        for datos in grupos.values()
    )

    limite_y_grupos = (
        int(np.ceil(frecuencia_maxima_grupos / 5)) * 5 + 5
    )

    # Crea dos paneles que comparten los ejes horizontal y vertical.
    fig, axes = plt.subplots(
        1, 2,
        figsize=(11, 4.8),
        sharex=True,
        sharey=True
    )

    # Genera un histograma para cada tipo de día.
    for ax, (tipo, datos) in zip(axes, grupos.items()):

        ax.hist(
            datos,
            bins=intervalos,
            color=colores_tipo[tipo],
            edgecolor="white",
            linewidth=0.8,
            alpha=0.85
        )

        # Calcula y marca la mediana de cada grupo.
        mediana_grupo = float(np.median(datos))

        ax.axvline(
            x=mediana_grupo,
            color="#333333",
            linestyle="--",
            linewidth=2.5,
            label=f"Mediana: USD {mediana_grupo:,.2f}",
            zorder=3
        )

        # Identifica cada grupo y su cantidad de observaciones.
        ax.set_title(f"{tipo} (n = {len(datos)})")
        ax.set_xlabel("Ventas diarias (USD)")
        ax.set_xlim(0, 4000)
        ax.set_ylim(0, limite_y_grupos)

        ax.set_axisbelow(True)
        ax.grid(axis="y", alpha=0.25)
        ax.legend(loc="upper right", fontsize=9)

    # Configura el título general y el eje vertical compartido.
    axes[0].set_ylabel("Días (tienda-días)")
    fig.suptitle("Distribución de ventas diarias por tipo de día")

    # Guarda el gráfico comparativo.
    guardar(fig, "hist_por_tipo_dia")
    print("Figura guardada: figuras/hist_por_tipo_dia.png")

    # ------------------------------------------------------------------
    # TODO 8: verificación final
    #         - Imprime los conteos por bin para 10, 20 y 40
    #           (np.histogram con el mismo range).
    #         - Imprime los 3 valores más bajos y los 3 más altos con su fecha.
    #         - Confirma que hay 6 gráficos en figuras/.
    # ------------------------------------------------------------------

    # Calcula los conteos por intervalo con los mismos límites.
    print("\nCONTEOS POR INTERVALO")

    for b in [10, 20, 40]:

        conteos, bordes = np.histogram(
            y,
            bins=b,
            range=limites
        )

        # Construye una tabla con los límites y frecuencias.
        tabla_bins = pd.DataFrame({
            "Intervalo": np.arange(1, b + 1),
            "Límite inferior (USD)": bordes[:-1],
            "Límite superior (USD)": bordes[1:],
            "Frecuencia": conteos
        })

        print(f"\nHISTOGRAMA DE {b} INTERVALOS")
        print(tabla_bins.round(3).to_string(index=False))

        # Verifica que cada histograma represente los 120 registros.
        assert conteos.sum() == len(ventas)

        # Presenta indicadores para justificar la elección de bins.
        print(f"Total de observaciones: {conteos.sum()}")
        print(f"Amplitud del intervalo: USD {bordes[1] - bordes[0]:.3f}")
        print(f"Frecuencia máxima: {conteos.max()}")
        print(f"Intervalos vacíos: {np.count_nonzero(conteos == 0)}")
        print(
            "Intervalos con 1 o 2 observaciones: "
            f"{np.count_nonzero((conteos >= 1) & (conteos <= 2))}"
        )

    # Los intervalos incluyen el límite inferior y excluyen
    # el superior, excepto el último, que incluye ambos límites.
    print("\nVerificación: los tres histogramas suman 120 observaciones.")

    # Selecciona las columnas para identificar los valores extremos.
    columnas = [
        "fecha",
        "dia_semana",
        "tienda",
        "tipo_dia",
        "ventas",
        "clientes"
    ]

    # Identifica las tres ventas diarias más bajas.
    menores = ventas.nsmallest(3, "ventas")[columnas]

    print("\nTRES VENTAS DIARIAS MÁS BAJAS")
    print(menores.to_string(index=False))

    # Identifica las tres ventas diarias más altas.
    mayores = ventas.nlargest(3, "ventas")[columnas]

    print("\nTRES VENTAS DIARIAS MÁS ALTAS")
    print(mayores.to_string(index=False))

    # Identifica específicamente la venta más alta de los días laborables.
    mayor_laborable = (
        ventas.loc[ventas["tipo_dia"].eq("Laborable")]
        .nlargest(1, "ventas")[columnas]
    )

    print("\nVENTA DIARIA MÁS ALTA EN DÍA LABORABLE")
    print(mayor_laborable.to_string(index=False))

    # Verifica la existencia de los seis gráficos solicitados.
    figuras_esperadas = [
        "puntos_ventas_tienda.png",
        "puntos_ventas_tipo_dia.png",
        "hist_bins10.png",
        "hist_bins20.png",
        "hist_bins40.png",
        "hist_por_tipo_dia.png"
    ]

    print("\nVERIFICACIÓN FINAL DE GRÁFICOS")

    for nombre in figuras_esperadas:
        archivo = SALIDA / nombre
        assert archivo.is_file(), f"No se encontró {archivo}"
        print(f"Correcto: {archivo}")

    print("\nCompletado: seis gráficos PNG generados correctamente.")

    print(f"Listo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
