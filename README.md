# Plantilla LaTeX para Controles INF2223

Esta plantilla genera un PDF con encabezado de primera página, tabla de "Información evaluación", enunciado con código en `listings` y una sección de consideraciones.

Requiere XeLaTeX (TeX Live/MacTeX/MiKTeX). Incluye un `Makefile` para compilar fácil (`make all`).

## Estructura

- `main.tex`: entrada principal. Incluye `tex/packages`, `tex/colors`, `tex/setup` y el contenido en `tex/content`.
- `tex/packages.tex`: paquetes básicos (babel, fontspec, geometry, fancyhdr, listings, etc.).
- `tex/colors.tex`: colores y estilo para bloques de código (`listings`, estilo `cstyle`).
- `tex/setup.tex`: márgenes, encabezado de la primera página y formato de secciones.
- `tex/content.tex`: enunciado y bloques de código del control.
- `tex/info-evaluacion.tex`: tabla superior con datos de la evaluación.
- `tex/consideraciones.tex`: lista de consideraciones obligatorias (no se reemplaza por lorem ipsum).

## Compilar

Con Make (recomendado):

```bash
make           # compila dos veces con xelatex y genera main.pdf
make open      # abre el PDF (macOS)
make clean     # borra archivos auxiliares
make clean-all # borra auxiliares y el PDF
```

Sin Make:

```bash
xelatex main.tex
xelatex main.tex
```

## Archivos clave (cómo usarlos)

### 1) `tex/content.tex` (Enunciado y código)

- Contiene la sección "Enunciado" y los ejemplos de código con `listings`.
- Para agregar/editar texto del enunciado, modifique los párrafos bajo `\section*{Enunciado}`.
- Para insertar código C con el estilo predefinido:

```latex
\begin{lstlisting}[style=cstyle]
// su código aquí
\end{lstlisting}
```

- Puede renombrar structs/funciones de ejemplo (actualmente "lorem ipsum") por los de su enunciado.

### 2) `tex/info-evaluacion.tex` (Tabla de información)

- Tabla de tres columnas construida con `tabularx`.
- Edite los campos (Nombre y apellido, Asignatura, Fecha, Nota) directamente en las celdas.
- El color del borde está configurado a `#c9c9c9` usando:

```latex
{\arrayrulecolor[HTML]{C9C9C9}
\begin{tabularx}{...}
  ...
\end{tabularx}}
```

- Puede cambiar el color reemplazando `C9C9C9` por otro valor hexadecimal.

### 3) `tex/consideraciones.tex` (Consideraciones obligatorias)

- Es una lista con `itemize`. Agregue, quite o edite `\item` según corresponda.
- Mantiene el formato compacto mediante `enumitem` (márgenes y espaciados ajustados).

## Personalización útil

- Encabezado de la primera página: en `tex/setup.tex`, dentro de `\fancypagestyle{firstpage}`.
  - Título en 16 pt: `{\fontsize{16pt}{16pt}\selectfont \textbf{...}}`.
  - Segunda línea sin negrita: escriba el texto sin `\textbf{...}`.
- Márgenes: definidos en `\geometry{...}` de `tex/setup.tex`.
- Estilo de código: en `tex/colors.tex`, clave `\lstdefinestyle{cstyle}{ ... }`.