// =============================================================================
// Banco reutilizable de Teoremas, Definiciones y Proposiciones
// =============================================================================
// Uso en cualquier Guía:
//   #import "teoremas.typ": *
//   #teorema-conteo()
//   #teorema-fda()
//   #teorema-fda(fn: $F_Y$)
// =============================================================================

#import "template.typ": *

// -----------------------------------------------------------------------------
// Combinatoria y conteo
// -----------------------------------------------------------------------------

#let teorema-conteo(total: $n$, muestra: $k$) = teorema(
  [Esquemas de muestreo y conteo — Casella & Berger, Tabla 1.2.1],
)[
  La cantidad de formas distintas de elegir $#muestra$ elementos a partir de un conjunto de $#total$ elementos disponibles es:
  #v(0.3em)
  #align(center)[
    #table(
      columns: 3,
      align: (left + horizon, center + horizon, center + horizon),
      inset: (x: 10pt, y: 8pt),
      [], [*Con reposición*], [*Sin reposición* ($#muestra <= #total$)],
      [*Con orden*],
      [
        $display(#total^#muestra)$ \
        #text(size: 8.5pt, fill: color-texto-suave)[(variaciones con repetición)]
      ],
      [
        $display(frac(#total !, (#total - #muestra)!))$ \
        #text(size: 8.5pt, fill: color-texto-suave)[(variaciones; si $#muestra = #total$: $#total !$)]
      ],
      [*Sin orden*],
      [
        $display(comb(#total + #muestra - 1, #muestra) = comb(#total + #muestra - 1, #total - 1))$ \
        #text(size: 8.5pt, fill: color-texto-suave)[(combinaciones con repetición)]
      ],
      [
        $display(comb(#total, #muestra) = frac(#total !, #muestra ! thin (#total - #muestra)!))$ \
        #text(size: 8.5pt, fill: color-texto-suave)[(combinaciones)]
      ],
    )
  ]
]

// -----------------------------------------------------------------------------
// Variables aleatorias y funciones de distribución
// -----------------------------------------------------------------------------

#let teorema-fda(fn: $F_X$) = teorema(
  [Caracterización de una fda — Casella & Berger, Teorema 1.5.3],
)[
  Una función $#fn : RR arrow.r RR$ es una función de distribución acumulada (fda) si y solo si cumple las siguientes tres condiciones:
  #incisos(numbering: "1.")[
    + *Límites en el infinito:* $display(lim_(x arrow.r -infinity) #fn (x) = 0)$ y $display(lim_(x arrow.r +infinity) #fn (x) = 1)$.
    + *Monotonía no decreciente:* $forall x_1, x_2 in RR, quad x_1 < x_2 imp #fn (x_1) <= #fn (x_2)$.
    + *Continuidad por derecha:* $forall x_0 in RR, quad display(lim_(x arrow.r x_0^+) #fn (x) = #fn (x_0))$.
  ]
]
