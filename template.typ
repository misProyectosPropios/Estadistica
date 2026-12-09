// =============================================================================
// Template para resoluciones de Guías — Estadística Computacional
// =============================================================================

#let ejercicio-counter = counter("ejercicio")
#let extra-counter = counter("ejercicio-extra")
#let defn-counter = counter("definicion")
#let prop-counter = counter("proposicion")
#let teorema-counter = counter("teorema")

// Paleta de colores sobria y académica
#let color-primario = rgb("#1e3a5f")
#let color-acento = rgb("#2b6cb0")
#let color-fondo-ej = rgb("#f6f8fa")
#let color-borde-ej = rgb("#cbd5e1")
#let color-solucion = rgb("#1e6f5c")
#let color-respuesta-fondo = rgb("#edf7f4")
#let color-extra = rgb("#6b3fa0")
#let color-fondo-extra = rgb("#f8f5fc")
#let color-borde-extra = rgb("#d8cbe8")
#let color-texto-suave = luma(100)

// -----------------------------------------------------------------------------
// Configuración general del documento
// Uso al inicio de cada archivo:
//   #import "template.typ": *
//   #show: guia.with(numero: 1, titulo: "Probabilidad")
// -----------------------------------------------------------------------------
#let guia(
  numero: none,
  titulo: none,
  materia: "Estadística Computacional 2026-2C",
  autor: none,
  fecha: none,
  body,
) = {
  ejercicio-counter.update(0)
  extra-counter.update(0)
  defn-counter.update(0)
  prop-counter.update(0)
  teorema-counter.update(0)

  let etiqueta-guia = if numero != none { [Guía #numero] } else { [Guía] }

  set document(
    title: if titulo != none {
      if numero != none { "Guía " + str(numero) + " — " + titulo } else { titulo }
    } else {
      materia
    },
    author: if autor != none { autor } else { () },
  )

  set page(
    paper: "a4",
    margin: (x: 2cm, top: 2.3cm, bottom: 2.2cm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 9pt, fill: color-texto-suave)
        grid(
          columns: (1fr, auto),
          align: (left, right),
          materia,
          etiqueta-guia,
        )
        v(-0.5em)
        line(length: 100%, stroke: 0.4pt + luma(190))
      }
    },
    footer: context {
      set text(size: 9pt, fill: color-texto-suave)
      align(center, counter(page).display("1 / 1", both: true))
    },
  )

  set text(
    lang: "es",
    region: "AR",
    size: 10.5pt,
  )

  set par(
    justify: true,
    leading: 0.65em,
  )

  // Encabezados de sección dentro de cada guía
  show heading.where(level: 1): it => {
    v(1.2em, weak: true)
    block(
      width: 100%,
      breakable: false,
      {
        set text(size: 13.5pt, weight: "bold", fill: color-primario)
        it.body
        v(-0.35em)
        line(length: 100%, stroke: 0.8pt + color-primario.lighten(45%))
      },
    )
    v(0.4em, weak: true)
  }

  show heading.where(level: 2): it => {
    v(1em, weak: true)
    block(
      breakable: false,
      text(size: 11.5pt, weight: "bold", fill: color-acento, it.body),
    )
    v(0.3em, weak: true)
  }

  show heading.where(level: 3): it => {
    v(0.8em, weak: true)
    block(
      breakable: false,
      text(size: 10.5pt, weight: "bold", fill: luma(50), it.body),
    )
    v(0.2em, weak: true)
  }

  // Bloques de código (útiles para ejercicios computacionales)
  show raw.where(block: true): it => block(
    width: 100%,
    fill: luma(246),
    stroke: 0.5pt + luma(215),
    inset: 10pt,
    radius: 4pt,
    text(size: 9pt, it),
  )

  // Tablas limpias
  set table(
    stroke: 0.5pt + luma(180),
    inset: (x: 6pt, y: 5pt),
  )

  // Carátula / Encabezado principal de la guía
  align(center)[
    #text(size: 10pt, fill: color-texto-suave, tracking: 0.06em, upper(materia))
    #v(0.2em)
    #if numero != none [
      #text(size: 20pt, weight: "bold", fill: color-primario)[Guía #numero]
      #v(0.15em)
    ]
    #if titulo != none [
      #text(size: 14pt, weight: "semibold", fill: luma(45))[#titulo]
    ]
    #if autor != none or fecha != none [
      #v(0.4em)
      #text(size: 9.5pt, fill: color-texto-suave)[
        #if autor != none [#autor]
        #if autor != none and fecha != none [ · ]
        #if fecha != none [#fecha]
      ]
    ]
    #v(0.5em)
    #line(length: 100%, stroke: 1.2pt + color-primario)
  ]
  v(0.8em)

  body
}

// -----------------------------------------------------------------------------
// Componente principal: Ejercicio + Solución
// -----------------------------------------------------------------------------
#let ejercicio(
  numero: auto,
  titulo: none,
  enunciado,
  solucion,
) = {
  if numero == auto {
    ejercicio-counter.step()
  }

  v(0.6em, weak: true)

  // Bloque del enunciado
  block(
    width: 100%,
    breakable: true,
    fill: color-fondo-ej,
    stroke: (
      left: 3pt + color-primario,
      top: 0.5pt + color-borde-ej,
      right: 0.5pt + color-borde-ej,
      bottom: 0.5pt + color-borde-ej,
    ),
    radius: (right: 4pt),
    inset: (x: 12pt, y: 10pt),
  )[
    #block(sticky: true, below: 0.45em)[
      #context {
        let num = if numero == auto { ejercicio-counter.display() } else { [#numero] }
        text(weight: "bold", fill: color-primario)[Ejercicio #num.]
        if titulo != none {
          h(0.4em)
          text(weight: "semibold", fill: luma(65))[#titulo]
        }
      }
    ]
    #enunciado
  ]

  // Bloque de la solución
  block(
    width: 100%,
    breakable: true,
    stroke: (left: 2pt + color-solucion.lighten(25%)),
    inset: (left: 12pt, right: 4pt, y: 6pt),
  )[
    #block(sticky: true, below: 0.35em)[
      #text(weight: "bold", size: 9.5pt, fill: color-solucion)[Solución]
    ]
    #if solucion == [] or solucion == none or solucion == [ ] [
      #v(1.2em)
    ] else [
      #solucion
    ]
  ]

  v(0.7em, weak: true)
}

// Alias corto (compatible con Resumen/macros.typ)
#let ex = ejercicio

// -----------------------------------------------------------------------------
// Sección y componente para ejercicios extra (fuentes externas, fuera de guía)
// -----------------------------------------------------------------------------
#let seccion-extra(
  titulo: "Ejercicios extra",
  descripcion: "Los siguientes ejercicios no pertenecen a la guía oficial de la materia; fueron tomados de fuentes externas, bibliografía complementaria o agregados por interés propio.",
) = {
  v(1.4em, weak: true)
  block(
    width: 100%,
    breakable: false,
    {
      grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        text(size: 13.5pt, weight: "bold", fill: color-extra)[#titulo],
        box(
          fill: color-fondo-extra,
          stroke: 0.7pt + color-extra.lighten(30%),
          inset: (x: 7pt, y: 2.5pt),
          radius: 3pt,
          text(size: 7.5pt, weight: "bold", fill: color-extra, tracking: 0.05em)[FUERA DE LA GUÍA],
        ),
      )
      v(-0.25em)
      line(length: 100%, stroke: (paint: color-extra.lighten(35%), thickness: 0.8pt, dash: "dashed"))
      if descripcion != none {
        v(0.25em)
        text(size: 9pt, style: "italic", fill: color-texto-suave)[#descripcion]
      }
    },
  )
  v(0.5em, weak: true)
}

#let ejercicio-extra(
  numero: auto,
  titulo: none,
  fuente: none,
  enunciado,
  solucion,
) = {
  if numero == auto {
    extra-counter.step()
  }

  v(0.6em, weak: true)

  // Bloque del enunciado (estilo diferenciado para fuentes externas)
  block(
    width: 100%,
    breakable: true,
    fill: color-fondo-extra,
    stroke: (
      left: 3pt + color-extra,
      top: 0.5pt + color-borde-extra,
      right: 0.5pt + color-borde-extra,
      bottom: 0.5pt + color-borde-extra,
    ),
    radius: (right: 4pt),
    inset: (x: 12pt, y: 10pt),
  )[
    #block(sticky: true, below: 0.45em)[
      #grid(
        columns: (1fr, auto),
        column-gutter: 8pt,
        align: (left + horizon, right + horizon),
        context {
          let num = if numero == auto { extra-counter.display() } else { [#numero] }
          text(weight: "bold", fill: color-extra)[Ejercicio Extra #num.]
          if titulo != none {
            h(0.4em)
            text(weight: "semibold", fill: luma(65))[#titulo]
          }
        },
        box(
          fill: white,
          stroke: 0.6pt + color-extra.lighten(35%),
          inset: (x: 6pt, y: 2pt),
          radius: 3pt,
          text(size: 8pt, weight: "semibold", fill: color-extra)[
            #if fuente != none [Fuente externa: #fuente] else [Fuente externa]
          ],
        ),
      )
    ]
    #enunciado
  ]

  // Bloque de la solución
  block(
    width: 100%,
    breakable: true,
    stroke: (left: 2pt + color-solucion.lighten(25%)),
    inset: (left: 12pt, right: 4pt, y: 6pt),
  )[
    #block(sticky: true, below: 0.35em)[
      #text(weight: "bold", size: 9.5pt, fill: color-solucion)[Solución]
    ]
    #if solucion == [] or solucion == none or solucion == [ ] [
      #v(1.2em)
    ] else [
      #solucion
    ]
  ]

  v(0.7em, weak: true)
}

// Alias corto
#let ex-extra = ejercicio-extra

// Helper único para listas de incisos (a), b), c) o I), II), III))
// Incluye verificador de espaciado y ajuste automático de bordes ("bounds")
// para evitar que sumatorias, integrales o fracciones altas se superpongan.
#let incisos(
  numbering: "a)",
  spacing: 0.85em,
  verificar: true,
  body,
) = {
  if verificar {
    assert(
      type(numbering) == str or type(numbering) == function,
      message: "incisos: `numbering` debe ser un string (ej. \"a)\", \"(a)\", \"1.\") o una función.",
    )
    if type(numbering) == str {
      assert(numbering.trim().len() > 0, message: "incisos: `numbering` no puede estar vacío.")
    }
    assert(
      type(spacing) == length,
      message: "incisos: `spacing` debe ser una longitud (ej. 0.85em o 8pt).",
    )
  }

  context if verificar {
    assert(
      spacing.to-absolute() >= (0.5em).to-absolute(),
      message: "incisos: `spacing` es demasiado pequeño y puede superponer fórmulas entre incisos (usar >= 0.5em).",
    )
  }

  set enum(numbering: numbering, spacing: spacing)

  // Respetar la caja real ("bounds") de ecuaciones inline altas (sumatorias, integrales, binomios)
  show math.equation.where(block: false): it => context {
    set text(top-edge: "bounds", bottom-edge: "bounds")
    let dims = measure(it)
    let umbral = (1.35em).to-absolute()
    let pad-y = if dims.height > umbral { 2.5pt } else { 0pt }
    if verificar {
      let caja = box(inset: (y: pad-y), it)
      let dims-caja = measure(caja)
      assert(
        dims-caja.height >= dims.height,
        message: "incisos: la altura reservada para la ecuación es menor que sus límites reales (riesgo de superposición).",
      )
      caja
    } else {
      box(inset: (y: pad-y), it)
    }
  }

  body
}

// -----------------------------------------------------------------------------
// Bloques auxiliares para demostraciones y notas dentro de las soluciones
// -----------------------------------------------------------------------------
#let respuesta(body) = block(
  width: 100%,
  breakable: true,
  fill: color-respuesta-fondo,
  stroke: (left: 2.5pt + color-solucion),
  inset: (x: 10pt, y: 7pt),
  radius: (right: 3pt),
  [*Respuesta:* #body],
)

#let nota(body) = block(
  width: 100%,
  breakable: true,
  stroke: (left: 2pt + color-acento),
  inset: (left: 1em, y: 0.45em),
  [*Nota:* #body],
)

#let sugerencia(body) = block(
  width: 100%,
  breakable: true,
  inset: (left: 0.2em, y: 0.2em),
  text(style: "italic", fill: luma(70))[*Sugerencia:* #body],
)

#let defn(term, body) = {
  defn-counter.step()
  block(
    width: 100%,
    breakable: true,
    stroke: (left: 2pt + gray),
    inset: (left: 1em, y: 0.45em),
    [
      #context [*Definición #defn-counter.display() (#term):*] \
      #body
    ],
  )
}

#let prop(term, body) = {
  prop-counter.step()
  block(
    width: 100%,
    breakable: true,
    stroke: (left: 2pt + orange),
    inset: (left: 1em, y: 0.45em),
    [
      #context [*Proposición #prop-counter.display() (#term):*] \
      #body
    ],
  )
}

#let teorema(term, body) = {
  teorema-counter.step()
  block(
    width: 100%,
    breakable: true,
    stroke: (left: 2pt + red),
    inset: (left: 1em, y: 0.45em),
    [
      #context [*Teorema #teorema-counter.display() (#term):*] \
      #body
    ],
  )
}

#let qed = align(right, $square$)
#let hline = line(length: 100%, stroke: 0.5pt + luma(190))

// -----------------------------------------------------------------------------
// Macros matemáticos y de Estadística / Probabilidad
// Nota: Se evitan nombres de una sola letra (N, Z, E, P, C, A, B) para no
//       colisionar con variables matemáticas en modo ecuación.
//       Para conjuntos numéricos usar los nativos de Typst: NN, ZZ, QQ, RR, CC.
// -----------------------------------------------------------------------------

// Conjuntos y lógica
#let Borel = $cal(B)$
#let part = $cal(P)$
#let ind = $bb(1)$
#let imp = $arrow.r.double$
#let iff = $arrow.l.r.double$
#let NoImplica = $arrow.r.double.not$
#let cong = $equiv$

// Probabilidad, esperanza y momentos
#let Prob = math.op("P")
#let Esp = math.op("E")
#let Var = math.op("Var")
#let Cov = math.op("Cov")
#let Corr = math.op("Corr")
#let Desv = math.op("DE")
#let Sesgo = math.op("Sesgo")
#let ECM = math.op("ECM")
#let MSE = math.op("MSE")
#let SE = math.op("SE")
#let IC = math.op("IC")
#let IQR = math.op("IQR")
#let Med = math.op("Med")

// Regresión y ANOVA
#let RSS = math.op("RSS")
#let SSR = math.op("SSR")
#let SST = math.op("SST")
#let SSW = math.op("SSW")
#let SSB = math.op("SSB")
#let MSW = math.op("MSW")
#let MSB = math.op("MSB")
#let logit = math.op("logit")

// Distribuciones de probabilidad
#let Normal = math.op("N")
#let Bern = math.op("Bernoulli")
#let Bin = math.op("Bin")
#let Poi = math.op("Poisson")
#let Geom = math.op("Geom")
#let BinNeg = math.op("BinNeg")
#let Hiper = math.op("Hipergeom")
#let Unif = math.op("U")
#let Exp = math.op("Exp")
#let GammaDist = math.op("Gamma")
#let BetaDist = math.op("Beta")
#let Cauchy = math.op("Cauchy")
#let Multinom = math.op("Multinom")

// Relaciones estadísticas y convergencia
#let iid = $attach(tilde, t: script("iid"))$
#let indep = $perp #h(-0.45em) perp$
#let convp = $attach(arrow.r, t: script(op("P")))$
#let convd = $attach(arrow.r, t: script(op("d")))$
#let convas = $attach(arrow.r, t: script("c.s."))$
#let convL2 = $attach(arrow.r, t: script(L^2))$
#let given = $mid(|)$

// Cálculo y operadores útiles
#let dd(x) = $dif #x$
#let deriv(f, x) = $(dif #f) / (dif #x)$
#let pderiv(f, x) = $(partial #f) / (partial #x)$
#let argmax = math.op("arg max", limits: true)
#let argmin = math.op("arg min", limits: true)
#let sign = math.op("sign")
#let tr = math.op("tr")
#let diag = math.op("diag")
#let est(x) = $hat(#x)$
#let prom(x) = $overline(#x)$
#let comb(n, k) = $binom(#n, #k)$
#let norm(x) = $lr(bar.v.double #x bar.v.double)$
#let abs(x) = $lr(|#x|)$

// -----------------------------------------------------------------------------
// Gráfico de función de distribución acumulada (fda) discreta
// -----------------------------------------------------------------------------
// Parámetros principales:
//   datos: lista de pares (x, valor).
//     - Si acumulado: false (por defecto), valor = P(X = x) (función de masa).
//     - Si acumulado: true, valor = F_X(x) (valores ya acumulados).
//   escala-x / escala-y: "lineal" (default), "log" (base 10), "ln", "sqrt",
//     o una función personalizada `v => ...`.
//   continua-derecha: true (por defecto). En una fda válida debe ser true.
//   verificar: true (por defecto). Valida axiomas de fda y continuidad por derecha.
#let grafico-fda(
  datos,
  acumulado: false,
  escala-x: "lineal",
  escala-y: "lineal",
  continua-derecha: true,
  verificar: true,
  ancho: 10cm,
  alto: 5.5cm,
  x-min: auto,
  x-max: auto,
  y-min: auto,
  y-max: 1.15,
  ticks-x: auto,
  ticks-y: auto,
  etiqueta-x: $x$,
  etiqueta-y: $F_X (x)$,
  mostrar-guias: true,
  mostrar-saltos: true,
  color: color-primario,
) = {
  let tol = 1e-6

  // 1. Validación básica de entrada y ordenamiento por x
  assert(datos.len() > 0, message: "grafico-fda: `datos` no puede estar vacío.")
  let ordenados = datos.sorted(key: p => p.at(0))

  // Verificar que no haya valores de x duplicados (rompería la unicidad / continuidad por derecha)
  for i in range(1, ordenados.len()) {
    assert(
      ordenados.at(i).at(0) > ordenados.at(i - 1).at(0),
      message: "grafico-fda: hay valores de x repetidos (" + str(ordenados.at(i).at(0)) + "). Cada punto de salto debe aparecer una sola vez.",
    )
  }

  // 2. Verificador de continuidad por derecha y axiomas de fda
  if verificar {
    assert(
      continua-derecha,
      message: "grafico-fda: una fda válida debe ser continua por derecha (lim_{t -> x^+} F(t) = F(x)). Para graficar una función escalonada continua por izquierda, pasá `verificar: false`.",
    )
  }

  // Construir puntos (x, F_izq, F_der) donde F_izq = lim_{t -> x^-} F(t) y F_der = F(x) = lim_{t -> x^+} F(t)
  let saltos = ()
  let acum = 0.0
  for par in ordenados {
    let x = float(par.at(0))
    let val = float(par.at(1))
    if not acumulado {
      if verificar {
        assert(
          val >= -tol,
          message: "grafico-fda: las probabilidades deben ser no negativas (se recibió " + str(val) + " en x = " + str(x) + ").",
        )
      }
      let f-izq = acum
      acum = acum + val
      let f-der = acum
      saltos.push((x, f-izq, f-der))
    } else {
      if verificar {
        assert(
          val >= -tol and val <= 1.0 + tol,
          message: "grafico-fda: los valores de F_X(x) deben estar en [0, 1] (se recibió " + str(val) + " en x = " + str(x) + ").",
        )
        assert(
          val >= acum - tol,
          message: "grafico-fda: F_X(x) debe ser monótona no decreciente (bajó de " + str(acum) + " a " + str(val) + " en x = " + str(x) + ").",
        )
      }
      let f-izq = acum
      acum = val
      saltos.push((x, f-izq, val))
    }
  }

  if verificar {
    assert(
      calc.abs(acum - 1.0) <= tol,
      message: "grafico-fda: la probabilidad acumulada final debe ser 1 (se obtuvo " + str(calc.round(acum, digits: 6)) + ").",
    )
    // Verificación explícita de continuidad por derecha en cada punto de salto
    for s in saltos {
      let (x, f-izq, f-der) = s
      assert(
        f-der >= f-izq - tol,
        message: "grafico-fda: salto negativo detectado en x = " + str(x) + ".",
      )
    }
  }

  // 3. Funciones de transformación de escala (lineal, log, ln, sqrt o función custom)
  let resolver-escala(escala, eje) = {
    if type(escala) == function {
      (fn: escala, nombre: none, requiere-pos: false, requiere-no-neg: false)
    } else if escala == "lineal" {
      (fn: v => float(v), nombre: none, requiere-pos: false, requiere-no-neg: false)
    } else if escala == "log" {
      (fn: v => calc.log(float(v), base: 10), nombre: "log₁₀", requiere-pos: true, requiere-no-neg: false)
    } else if escala == "ln" {
      (fn: v => calc.ln(float(v)), nombre: "ln", requiere-pos: true, requiere-no-neg: false)
    } else if escala == "sqrt" {
      (fn: v => calc.sqrt(float(v)), nombre: "√", requiere-pos: false, requiere-no-neg: true)
    } else {
      panic("grafico-fda: escala desconocida `" + str(escala) + "` en eje " + eje + ". Usá \"lineal\", \"log\", \"ln\", \"sqrt\" o una función.")
    }
  }

  let esc-x = resolver-escala(escala-x, "X")
  let esc-y = resolver-escala(escala-y, "Y")

  // 4. Límites automáticos de ejes
  let xs = saltos.map(s => s.at(0))
  let x-primero = xs.first()
  let x-ultimo = xs.last()
  let span-x = if x-ultimo > x-primero { x-ultimo - x-primero } else { 2.0 }

  let xmin = if x-min != auto {
    float(x-min)
  } else if esc-x.requiere-pos {
    calc.max(x-primero * 0.5, 1e-6)
  } else if x-primero >= 0 and x-primero <= span-x * 0.8 {
    0.0
  } else {
    x-primero - span-x * 0.35
  }

  let xmax = if x-max != auto {
    float(x-max)
  } else if esc-x.requiere-pos {
    x-ultimo * 1.6
  } else {
    x-ultimo + calc.max(span-x * 0.45, 1.5)
  }

  let ys-pos = saltos.map(s => s.at(2)).filter(y => y > tol)
  let y-min-pos = if ys-pos.len() > 0 { calc.min(..ys-pos) } else { 0.01 }

  let ymin = if y-min != auto {
    float(y-min)
  } else if esc-y.requiere-pos {
    y-min-pos * 0.5
  } else {
    0.0
  }
  let ymax = float(y-max)

  // Validar dominio de las escalas elegidas
  if esc-x.requiere-pos {
    assert(xmin > 0 and x-primero > 0, message: "grafico-fda: la escala `" + str(escala-x) + "` en X requiere valores estrictamente positivos (x > 0).")
  }
  if esc-x.requiere-no-neg {
    assert(xmin >= 0 and x-primero >= 0, message: "grafico-fda: la escala `" + str(escala-x) + "` en X requiere valores no negativos (x >= 0).")
  }
  if esc-y.requiere-pos {
    assert(ymin > 0, message: "grafico-fda: la escala `" + str(escala-y) + "` en Y requiere y-min > 0.")
  }

  let tx = esc-x.fn
  let ty = esc-y.fn

  let tx-min = tx(xmin)
  let tx-max = tx(xmax)
  let ty-min = ty(ymin)
  let ty-max = ty(ymax)

  let pad-l = 1.2cm
  let pad-r = 0.9cm
  let pad-t = 0.55cm
  let pad-b = 0.85cm

  let px(x) = pad-l + (tx(x) - tx-min) / (tx-max - tx-min) * ancho
  let py(y) = {
    let y-clamped = if esc-y.requiere-pos and y <= ymin { ymin } else { y }
    pad-t + (1 - (ty(y-clamped) - ty-min) / (ty-max - ty-min)) * alto
  }

  let r = 2.6pt
  let segmento(x1, x2, y) = {
    if esc-y.requiere-pos and y <= tol { return none }
    place(
      top + left,
      line(start: (px(x1), py(y)), end: (px(x2), py(y)), stroke: 1.6pt + color),
    )
  }
  let salto-linea(x, y1, y2) = place(
    top + left,
    line(
      start: (px(x), py(y1)),
      end: (px(x), py(y2)),
      stroke: (paint: luma(160), thickness: 0.7pt, dash: "dashed"),
    ),
  )
  let punto-lleno(x, y) = place(
    top + left,
    dx: px(x) - r,
    dy: py(y) - r,
    circle(radius: r, fill: color, stroke: 1.2pt + color),
  )
  let punto-hueco(x, y) = {
    if esc-y.requiere-pos and y <= tol { return none }
    place(
      top + left,
      dx: px(x) - r,
      dy: py(y) - r,
      circle(radius: r, fill: white, stroke: 1.2pt + color),
    )
  }

  let fmt(v) = {
    let r = calc.round(float(v), digits: 4)
    if calc.abs(r - calc.round(r)) < 1e-6 {
      str(int(calc.round(r)))
    } else {
      str(r)
    }
  }

  // Ticks automáticos en X e Y
  let lista-ticks-x = if ticks-x != auto {
    ticks-x
  } else {
    xs
  }

  let lista-ticks-y = if ticks-y != auto {
    ticks-y
  } else {
    let crudos = if esc-y.requiere-pos { () } else { (0.0,) }
    for s in saltos {
      let yv = calc.round(s.at(2), digits: 4)
      if not crudos.any(c => calc.abs(c - yv) < 1e-4) {
        crudos.push(yv)
      }
    }
    crudos.sorted()
  }

  let x-fin-tramo = if esc-x.requiere-pos {
    xmax * 0.96
  } else {
    xmax - (xmax - xmin) * 0.03
  }

  align(center)[
    #box(width: pad-l + ancho + pad-r, height: pad-t + alto + pad-b)[
      // Ejes coordenados
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmax), py(ymin)), stroke: 0.8pt + luma(60)))
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmin), py(ymax)), stroke: 0.8pt + luma(60)))

      // Etiquetas de ejes (indicando escala si no es lineal)
      #place(
        top + left,
        dx: px(xmax) + 4pt,
        dy: py(ymin) - 5pt,
        text(size: 9pt)[#etiqueta-x#if esc-x.nombre != none [ #text(size: 7pt, fill: luma(110))[(#esc-x.nombre)]]],
      )
      #place(
        top + left,
        dx: px(xmin) - 14pt,
        dy: py(ymax) - 13pt,
        text(size: 9pt)[#etiqueta-y#if esc-y.nombre != none [ #text(size: 7pt, fill: luma(110))[(#esc-y.nombre)]]],
      )

      // Ticks en eje X
      #for xv in lista-ticks-x {
        if xv >= xmin and xv <= xmax {
          place(top + left, line(
            start: (px(xv), py(ymin) - 2.5pt),
            end: (px(xv), py(ymin) + 2.5pt),
            stroke: 0.7pt + luma(80),
          ))
          place(
            top + left,
            dx: px(xv) - 12pt,
            dy: py(ymin) + 5pt,
            box(width: 24pt, align(center, text(size: 8.5pt)[#fmt(xv)])),
          )
        }
      }

      // Ticks en eje Y (evitando superposición si hay valores muy juntos)
      #let ultimo-py = none
      #for yv in lista-ticks-y {
        if yv >= ymin - tol and yv <= ymax + tol {
          let y-pos = py(yv)
          let muy-cerca = ultimo-py != none and calc.abs(y-pos.pt() - ultimo-py.pt()) < 9.5
          place(top + left, line(
            start: (px(xmin) - 2.5pt, y-pos),
            end: (px(xmin) + 2.5pt, y-pos),
            stroke: 0.7pt + luma(80),
          ))
          if not muy-cerca {
            place(
              top + left,
              dx: px(xmin) - 32pt,
              dy: y-pos - 4.5pt,
              box(width: 26pt, align(right, text(size: 8pt)[#fmt(yv)])),
            )
            ultimo-py = y-pos
          }
        }
      }

      // Guías horizontales punteadas
      #if mostrar-guias {
        for s in saltos {
          let (xv, _, yv) = s
          if not (esc-y.requiere-pos and yv <= tol) {
            place(
              top + left,
              line(
                start: (px(xmin), py(yv)),
                end: (px(xv), py(yv)),
                stroke: (paint: luma(200), thickness: 0.5pt, dash: "dotted"),
              ),
            )
          }
        }
      }

      // Líneas verticales de salto
      #if mostrar-saltos {
        for s in saltos {
          let (xv, f-izq, f-der) = s
          if calc.abs(f-der - f-izq) > tol {
            salto-linea(xv, f-izq, f-der)
          }
        }
      }

      // Tramos horizontales: [xmin, x_1), [x_1, x_2), ..., [x_k, xmax]
      #segmento(xmin, saltos.at(0).at(0), 0.0)
      #for i in range(0, saltos.len()) {
        let x-ini = saltos.at(i).at(0)
        let y-val = saltos.at(i).at(2)
        let x-fin = if i + 1 < saltos.len() { saltos.at(i + 1).at(0) } else { x-fin-tramo }
        segmento(x-ini, x-fin, y-val)
      }

      // Puntos en cada salto (dibujados al final para que el hueco tape la línea)
      #for s in saltos {
        let (xv, f-izq, f-der) = s
        if calc.abs(f-der - f-izq) > tol {
          if continua-derecha {
            punto-hueco(xv, f-izq)
            punto-lleno(xv, f-der)
          } else {
            punto-lleno(xv, f-izq)
            punto-hueco(xv, f-der)
          }
        }
      }
    ]
  ]
}

// -----------------------------------------------------------------------------
// Gráfico de función de probabilidad puntual (fpp / fmp / pmf) discreta
// -----------------------------------------------------------------------------
// Parámetros principales:
//   datos: lista finita de pares (x, valor).
//     - Si acumulado: false (por defecto), valor = P(X = x).
//     - Si acumulado: true, valor = F_X(x) y calcula automáticamente P(X = x_i) = F(x_i) - F(x_{i-1}).
//   escala-x / escala-y: "lineal" (default), "log" (base 10), "ln", "sqrt",
//     o una función personalizada `v => ...`.
//   verificar: true (por defecto). Valida p_i >= 0 y sum(p_i) = 1.
#let grafico-fpp(
  datos,
  acumulado: false,
  escala-x: "lineal",
  escala-y: "lineal",
  verificar: true,
  ancho: 10cm,
  alto: 5.0cm,
  x-min: auto,
  x-max: auto,
  y-min: auto,
  y-max: auto,
  ticks-x: auto,
  ticks-y: auto,
  etiqueta-x: $x$,
  etiqueta-y: $p_X (x)$,
  mostrar-valores: true,
  mostrar-guias: true,
  color: color-acento,
) = {
  let tol = 1e-6

  // 1. Validación básica y ordenamiento por x
  assert(datos.len() > 0, message: "grafico-fpp: `datos` no puede estar vacío.")
  let ordenados = datos.sorted(key: p => p.at(0))

  for i in range(1, ordenados.len()) {
    assert(
      ordenados.at(i).at(0) > ordenados.at(i - 1).at(0),
      message: "grafico-fpp: hay valores de x repetidos (" + str(ordenados.at(i).at(0)) + ").",
    )
  }

  // 2. Obtener masas puntuales (x_i, p_i) y verificar axiomas de fpp
  let puntos = ()
  let acum = 0.0
  for par in ordenados {
    let x = float(par.at(0))
    let val = float(par.at(1))
    let p = if not acumulado {
      val
    } else {
      if verificar {
        assert(
          val >= -tol and val <= 1.0 + tol,
          message: "grafico-fpp: los valores de F_X(x) deben estar en [0, 1] (se recibió " + str(val) + " en x = " + str(x) + ").",
        )
        assert(
          val >= acum - tol,
          message: "grafico-fpp: F_X(x) debe ser monótona no decreciente (bajó de " + str(acum) + " a " + str(val) + " en x = " + str(x) + ").",
        )
      }
      val - acum
    }
    if verificar {
      assert(
        p >= -tol,
        message: "grafico-fpp: las probabilidades puntuales deben ser no negativas (se obtuvo " + str(p) + " en x = " + str(x) + ").",
      )
    }
    acum = if not acumulado { acum + p } else { val }
    puntos.push((x, p))
  }

  if verificar {
    assert(
      calc.abs(acum - 1.0) <= tol,
      message: "grafico-fpp: la suma de las probabilidades debe ser 1 (se obtuvo " + str(calc.round(acum, digits: 6)) + ").",
    )
  }

  // 3. Resolución de escalas
  let resolver-escala(escala, eje) = {
    if type(escala) == function {
      (fn: escala, nombre: none, requiere-pos: false, requiere-no-neg: false)
    } else if escala == "lineal" {
      (fn: v => float(v), nombre: none, requiere-pos: false, requiere-no-neg: false)
    } else if escala == "log" {
      (fn: v => calc.log(float(v), base: 10), nombre: "log₁₀", requiere-pos: true, requiere-no-neg: false)
    } else if escala == "ln" {
      (fn: v => calc.ln(float(v)), nombre: "ln", requiere-pos: true, requiere-no-neg: false)
    } else if escala == "sqrt" {
      (fn: v => calc.sqrt(float(v)), nombre: "√", requiere-pos: false, requiere-no-neg: true)
    } else {
      panic("grafico-fpp: escala desconocida `" + str(escala) + "` en eje " + eje + ". Usá \"lineal\", \"log\", \"ln\", \"sqrt\" o una función.")
    }
  }

  let esc-x = resolver-escala(escala-x, "X")
  let esc-y = resolver-escala(escala-y, "Y")

  // 4. Límites automáticos
  let xs = puntos.map(p => p.at(0))
  let ps = puntos.map(p => p.at(1))
  let x-primero = xs.first()
  let x-ultimo = xs.last()
  let span-x = if x-ultimo > x-primero { x-ultimo - x-primero } else { 2.0 }

  let xmin = if x-min != auto {
    float(x-min)
  } else if esc-x.requiere-pos {
    calc.max(x-primero * 0.5, 1e-6)
  } else if x-primero >= 0 and x-primero <= span-x * 0.8 {
    0.0
  } else {
    x-primero - span-x * 0.25
  }

  let xmax = if x-max != auto {
    float(x-max)
  } else if esc-x.requiere-pos {
    x-ultimo * 1.6
  } else {
    x-ultimo + calc.max(span-x * 0.2, 1.0)
  }

  let ps-pos = ps.filter(p => p > tol)
  let p-min-pos = if ps-pos.len() > 0 { calc.min(..ps-pos) } else { 0.01 }
  let p-max = if ps.len() > 0 { calc.max(..ps) } else { 1.0 }

  let ymin = if y-min != auto {
    float(y-min)
  } else if esc-y.requiere-pos {
    p-min-pos * 0.5
  } else {
    0.0
  }

  let ymax = if y-max != auto {
    float(y-max)
  } else {
    calc.min(1.08, p-max * 1.28)
  }

  if esc-x.requiere-pos {
    assert(xmin > 0 and x-primero > 0, message: "grafico-fpp: la escala `" + str(escala-x) + "` en X requiere valores estrictamente positivos (x > 0).")
  }
  if esc-x.requiere-no-neg {
    assert(xmin >= 0 and x-primero >= 0, message: "grafico-fpp: la escala `" + str(escala-x) + "` en X requiere valores no negativos (x >= 0).")
  }
  if esc-y.requiere-pos {
    assert(ymin > 0, message: "grafico-fpp: la escala `" + str(escala-y) + "` en Y requiere y-min > 0.")
  }

  let tx = esc-x.fn
  let ty = esc-y.fn

  let tx-min = tx(xmin)
  let tx-max = tx(xmax)
  let ty-min = ty(ymin)
  let ty-max = ty(ymax)

  let pad-l = 1.2cm
  let pad-r = 0.9cm
  let pad-t = 0.6cm
  let pad-b = 0.85cm

  let px(x) = pad-l + (tx(x) - tx-min) / (tx-max - tx-min) * ancho
  let py(y) = {
    let y-clamped = if esc-y.requiere-pos and y <= ymin { ymin } else { y }
    pad-t + (1 - (ty(y-clamped) - ty-min) / (ty-max - ty-min)) * alto
  }

  let fmt(v) = {
    let r = calc.round(float(v), digits: 4)
    if calc.abs(r - calc.round(r)) < 1e-6 {
      str(int(calc.round(r)))
    } else {
      str(r)
    }
  }

  let lista-ticks-x = if ticks-x != auto { ticks-x } else { xs }
  let lista-ticks-y = if ticks-y != auto {
    ticks-y
  } else {
    let crudos = if esc-y.requiere-pos { () } else { (0.0,) }
    for pv in ps {
      let yv = calc.round(pv, digits: 4)
      if not crudos.any(c => calc.abs(c - yv) < 1e-4) {
        crudos.push(yv)
      }
    }
    crudos.sorted()
  }

  let r = 2.8pt

  align(center)[
    #box(width: pad-l + ancho + pad-r, height: pad-t + alto + pad-b)[
      // Ejes coordenados
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmax), py(ymin)), stroke: 0.8pt + luma(60)))
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmin), py(ymax)), stroke: 0.8pt + luma(60)))

      // Etiquetas de ejes
      #place(
        top + left,
        dx: px(xmax) + 4pt,
        dy: py(ymin) - 5pt,
        text(size: 9pt)[#etiqueta-x#if esc-x.nombre != none [ #text(size: 7pt, fill: luma(110))[(#esc-x.nombre)]]],
      )
      #place(
        top + left,
        dx: px(xmin) - 14pt,
        dy: py(ymax) - 13pt,
        text(size: 9pt)[#etiqueta-y#if esc-y.nombre != none [ #text(size: 7pt, fill: luma(110))[(#esc-y.nombre)]]],
      )

      // Ticks en eje X
      #for xv in lista-ticks-x {
        if xv >= xmin and xv <= xmax {
          place(top + left, line(
            start: (px(xv), py(ymin) - 2.5pt),
            end: (px(xv), py(ymin) + 2.5pt),
            stroke: 0.7pt + luma(80),
          ))
          place(
            top + left,
            dx: px(xv) - 12pt,
            dy: py(ymin) + 5pt,
            box(width: 24pt, align(center, text(size: 8.5pt)[#fmt(xv)])),
          )
        }
      }

      // Ticks en eje Y
      #let ultimo-py = none
      #for yv in lista-ticks-y {
        if yv >= ymin - tol and yv <= ymax + tol {
          let y-pos = py(yv)
          let muy-cerca = ultimo-py != none and calc.abs(y-pos.pt() - ultimo-py.pt()) < 9.5
          place(top + left, line(
            start: (px(xmin) - 2.5pt, y-pos),
            end: (px(xmin) + 2.5pt, y-pos),
            stroke: 0.7pt + luma(80),
          ))
          if not muy-cerca {
            place(
              top + left,
              dx: px(xmin) - 32pt,
              dy: y-pos - 4.5pt,
              box(width: 26pt, align(right, text(size: 8pt)[#fmt(yv)])),
            )
            ultimo-py = y-pos
          }
        }
      }

      // Guías horizontales suaves
      #if mostrar-guias {
        for (xv, pv) in puntos {
          if pv > tol {
            place(
              top + left,
              line(
                start: (px(xmin), py(pv)),
                end: (px(xv), py(pv)),
                stroke: (paint: luma(210), thickness: 0.5pt, dash: "dotted"),
              ),
            )
          }
        }
      }

      // Bastones (stems) + puntos + etiqueta de probabilidad encima
      #for (xv, pv) in puntos {
        if pv > tol {
          place(
            top + left,
            line(
              start: (px(xv), py(ymin)),
              end: (px(xv), py(pv)),
              stroke: 1.8pt + color,
            ),
          )
          place(
            top + left,
            dx: px(xv) - r,
            dy: py(pv) - r,
            circle(radius: r, fill: color, stroke: 1.2pt + color),
          )
          if mostrar-valores {
            place(
              top + left,
              dx: px(xv) - 14pt,
              dy: py(pv) - 13pt,
              box(width: 28pt, align(center, text(size: 7.5pt, fill: color.darken(15%))[#fmt(pv)])),
            )
          }
        }
      }
    ]
  ]
}

// Alias útiles para fpp (función de masa de probabilidad / pmf)
#let grafico-fmp = grafico-fpp
#let grafico-pmf = grafico-fpp
