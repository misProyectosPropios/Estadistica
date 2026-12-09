// =============================================================================
// Banco reutilizable de Teoremas, Definiciones y Proposiciones
// =============================================================================
// Uso en cualquier Guía:
//   #import "teoremas.typ": *
//   #teorema-fda()
//   #teorema-fda(fn: $F_Y$)
// =============================================================================

#import "template.typ": *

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
