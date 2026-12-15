// =============================================================================
// Módulo de Regresión Lineal Simple, Estadísticos y Gráficos Diagnósticos
// =============================================================================
// Uso en cualquier Guía:
//   #import "regresionLineal.typ": *
//
// Ejemplo (Ejercicio 2 de Guía 6 — rendimiento de viñedos):
//   #let datos = (
//     (116.37, 5.6), (82.77, 3.2), (110.68, 4.5), (97.50, 4.2),
//     (115.88, 5.2), (80.19, 2.7), (125.24, 4.8), (116.15, 4.9),
//     (117.36, 4.7), (93.31, 4.1), (107.46, 4.4), (122.30, 5.4),
//   )
//   #let mod = regresion-lineal(datos, alpha: 0.05)
//   #mostrar-regresion(mod)
//   #grafico-regresion(mod, mostrar-banda: true, titulo: [Rendimiento vs. racimos])
//   #grafico-residuos(mod)
//   #grafico-hist-residuos(mod)
//   #grafico-qq-residuos(mod)
// =============================================================================

#import "template.typ": *
#import "contrasteDeHipotesis.typ": media, varianza-muestral, desvio-muestral, normal-cdf, normal-cuantil, t-cdf, t-cuantil

// -----------------------------------------------------------------------------
// 1. HELPERS INTERNOS Y ESTADÍSTICOS DESCRIPTIVOS
// -----------------------------------------------------------------------------

#let _fmt(v, decimales: 4) = {
  if v == none { return "—" }
  let r = calc.round(float(v), digits: decimales)
  if calc.abs(r - calc.round(r)) < 1e-9 and calc.abs(r) < 1e9 {
    str(int(calc.round(r)))
  } else {
    str(r)
  }
}

#let _es-lista-tuplas(datos) = {
  type(datos) == array and datos.len() > 0 and type(datos.at(0)) == array
}

#let _extraer-xy(datos, ys: none) = {
  if _es-lista-tuplas(datos) {
    assert(datos.all(p => type(p) == array and p.len() >= 2), message: "regresionLineal: cada elemento de `datos` debe ser una tupla (x, y).")
    (datos.map(p => float(p.at(0))), datos.map(p => float(p.at(1))))
  } else if type(datos) == array and ys != none {
    assert(datos.len() == ys.len(), message: "regresionLineal: `xs` e `ys` deben tener la misma longitud.")
    (datos.map(v => float(v)), ys.map(v => float(v)))
  } else {
    panic("regresionLineal: pasá una lista de tuplas `((x1, y1), ...)` o dos arrays `xs` e `ys: (...)`.")
  }
}

// Mediana de un array numérico
#let mediana(valores) = {
  assert(type(valores) == array and valores.len() > 0, message: "mediana: la lista no puede estar vacía.")
  let ord = valores.map(v => float(v)).sorted()
  let n = ord.len()
  if calc.rem(n, 2) == 1 {
    ord.at(int((n - 1) / 2))
  } else {
    0.5 * (ord.at(int(n / 2) - 1) + ord.at(int(n / 2)))
  }
}

// Varianza muestral (divisor n - 1 por defecto; poblacional: true usa divisor n)
#let varianza(valores, poblacional: false) = {
  assert(type(valores) == array and valores.len() >= 1, message: "varianza: la lista no puede estar vacía.")
  let n = valores.len()
  if not poblacional {
    assert(n >= 2, message: "varianza: se requieren al menos 2 observaciones para la varianza muestral.")
  }
  let m = media(valores)
  let suma = valores.fold(0.0, (acc, v) => acc + calc.pow(float(v) - m, 2))
  suma / float(if poblacional { n } else { n - 1 })
}

// Desvío estándar muestral (o poblacional si poblacional: true)
#let desvio(valores, poblacional: false) = calc.sqrt(varianza(valores, poblacional: poblacional))

// Suma de productos centrados S_{ab} = sum (a_i - a_bar)(b_i - b_bar)
#let suma-productos(xs, ys) = {
  assert(xs.len() == ys.len() and xs.len() > 0, message: "suma-productos: ambos arrays deben tener igual longitud > 0.")
  let mx = media(xs)
  let my = media(ys)
  let total = 0.0
  for i in range(0, xs.len()) {
    total += (float(xs.at(i)) - mx) * (float(ys.at(i)) - my)
  }
  total
}

// S_xx: acepta lista de tuplas ((x, y), ...) o array de x
#let s-xx(datos) = {
  let xs = if _es-lista-tuplas(datos) { datos.map(p => float(p.at(0))) } else { datos.map(v => float(v)) }
  suma-productos(xs, xs)
}

// S_yy: acepta lista de tuplas ((x, y), ...) o array de y
#let s-yy(datos) = {
  let ys = if _es-lista-tuplas(datos) { datos.map(p => float(p.at(1))) } else { datos.map(v => float(v)) }
  suma-productos(ys, ys)
}

// S_xy: acepta lista de tuplas ((x, y), ...) o dos arrays (xs, ys: ys)
#let s-xy(datos, ys: none) = {
  let (xs, yv) = _extraer-xy(datos, ys: ys)
  suma-productos(xs, yv)
}

// S_yx: simétrico a S_xy
#let s-yx(datos, ys: none) = s-xy(datos, ys: ys)

// Coeficiente de correlación muestral de Pearson r
#let correlacion(datos, ys: none) = {
  let (xs, yv) = _extraer-xy(datos, ys: ys)
  let xx = suma-productos(xs, xs)
  let yy = suma-productos(yv, yv)
  assert(xx > 0.0 and yy > 0.0, message: "correlacion: S_xx y S_yy deben ser > 0.")
  suma-productos(xs, yv) / calc.sqrt(xx * yy)
}

// -----------------------------------------------------------------------------
// 2. ESTIMADORES E INFERENCIA DE REGRESIÓN LINEAL SIMPLE
// -----------------------------------------------------------------------------
// Ajusta Y_i = alpha + beta * x_i + eps_i por mínimos cuadrados ordinarios.
// Devuelve un diccionario reutilizable con estimadores, ANOVA, R^2, tests e IC.
#let regresion-lineal(datos, alpha: 0.05) = {
  let (xs, ys) = _extraer-xy(datos)
  let n = xs.len()
  assert(n >= 2, message: "regresion-lineal: se requieren al menos 2 pares (x, y).")
  let alfa-sig = float(alpha)
  assert(alfa-sig > 0.0 and alfa-sig < 1.0, message: "regresion-lineal: `alpha` debe estar en (0, 1).")

  let xm = media(xs)
  let ym = media(ys)
  let x-med = mediana(xs)
  let y-med = mediana(ys)
  let x-var = varianza(xs)
  let y-var = varianza(ys)

  let xx = suma-productos(xs, xs)
  let yy = suma-productos(ys, ys)
  let xy = suma-productos(xs, ys)
  assert(xx > 0.0, message: "regresion-lineal: S_xx = 0 (todos los x_i son iguales, no se puede ajustar la pendiente).")

  let beta-hat = xy / xx
  let alpha-hat = ym - beta-hat * xm

  let predichos = xs.map(x => alpha-hat + beta-hat * x)
  let residuos = range(0, n).map(i => ys.at(i) - predichos.at(i))

  let sst = yy
  let ssr = predichos.fold(0.0, (acc, yh) => acc + calc.pow(yh - ym, 2))
  let rss = residuos.fold(0.0, (acc, e) => acc + e * e)

  let r = if yy > 0.0 { xy / calc.sqrt(xx * yy) } else { 0.0 }
  let r2 = if sst > 0.0 { ssr / sst } else { 1.0 }

  let gl = n - 2
  let s2 = if gl > 0 { rss / float(gl) } else { none }
  let s = if s2 != none { calc.sqrt(s2) } else { none }

  let se-beta = if s != none { s / calc.sqrt(xx) } else { none }
  let se-alpha = if s != none { s * calc.sqrt(1.0 / float(n) + xm * xm / xx) } else { none }

  let t-crit = if gl > 0 { t-cuantil(1.0 - alfa-sig / 2.0, gl) } else { none }
  let t-beta = if se-beta != none and se-beta > 0.0 { beta-hat / se-beta } else { none }
  let p-valor-beta = if t-beta != none { 2.0 * (1.0 - t-cdf(calc.abs(t-beta), gl)) } else { none }
  let rechaza-beta = if p-valor-beta != none { p-valor-beta <= alfa-sig } else { none }

  // Para regresión lineal simple: F = SSR / S^2 = t^2 ~ F_{1, n-2}
  let f-stat = if s2 != none and s2 > 0.0 { ssr / s2 } else { none }
  let p-valor-f = p-valor-beta

  let ic-beta = if t-crit != none and se-beta != none {
    (beta-hat - t-crit * se-beta, beta-hat + t-crit * se-beta)
  } else { none }

  let ic-alpha = if t-crit != none and se-alpha != none {
    (alpha-hat - t-crit * se-alpha, alpha-hat + t-crit * se-alpha)
  } else { none }

  (
    tipo: "regresion-lineal",
    n: n,
    datos: range(0, n).map(i => (xs.at(i), ys.at(i))),
    xs: xs,
    ys: ys,
    x-media: xm,
    y-media: ym,
    x-mediana: x-med,
    y-mediana: y-med,
    x-var: x-var,
    y-var: y-var,
    s-xx: xx,
    s-yy: yy,
    s-xy: xy,
    s-yx: xy,
    alpha-hat: alpha-hat,
    beta-hat: beta-hat,
    predichos: predichos,
    residuos: residuos,
    sst: sst,
    ssr: ssr,
    rss: rss,
    gl: gl,
    s2: s2,
    s: s,
    r: r,
    r2: r2,
    alpha: alfa-sig,
    se-alpha: se-alpha,
    se-beta: se-beta,
    t-critico: t-crit,
    t-beta: t-beta,
    p-valor-beta: p-valor-beta,
    rechaza-beta: rechaza-beta,
    f-stat: f-stat,
    p-valor-f: p-valor-f,
    ic-alpha: ic-alpha,
    ic-beta: ic-beta,
  )
}

#let _resolver-modelo(fuente, alpha: 0.05) = {
  if type(fuente) == dictionary and fuente.at("tipo", default: none) == "regresion-lineal" {
    fuente
  } else if _es-lista-tuplas(fuente) {
    regresion-lineal(fuente, alpha: alpha)
  } else {
    panic("regresionLineal: pasá el diccionario devuelto por `regresion-lineal(datos)` o una lista de tuplas `((x1, y1), ...)`.")
  }
}

// Predicción puntual y_hat(x0) = alpha_hat + beta_hat * x0
#let predecir(fuente, x0) = {
  let mod = _resolver-modelo(fuente)
  mod.alpha-hat + mod.beta-hat * float(x0)
}

// Intervalo de confianza para la respuesta media E(Y | x = x0)
#let ic-media-en(fuente, x0, alpha: auto) = {
  let mod = _resolver-modelo(fuente)
  assert(mod.gl > 0, message: "ic-media-en: se requieren al menos 3 observaciones (n - 2 >= 1).")
  let alfa = if alpha == auto { mod.alpha } else { float(alpha) }
  let xv = float(x0)
  let yh = mod.alpha-hat + mod.beta-hat * xv
  let se = mod.s * calc.sqrt(1.0 / float(mod.n) + calc.pow(xv - mod.x-media, 2) / mod.s-xx)
  let tc = t-cuantil(1.0 - alfa / 2.0, mod.gl)
  let margen = tc * se
  let xmin = calc.min(..mod.xs)
  let xmax = calc.max(..mod.xs)
  (
    x0: xv,
    y-hat: yh,
    se: se,
    t-critico: tc,
    margen: margen,
    inf: yh - margen,
    sup: yh + margen,
    alpha: alfa,
    nivel: 1.0 - alfa,
    extrapolacion: xv < xmin or xv > xmax,
  )
}

// Intervalo de predicción para una nueva observación Y_nueva en x = x0
#let ic-prediccion-en(fuente, x0, alpha: auto) = {
  let mod = _resolver-modelo(fuente)
  assert(mod.gl > 0, message: "ic-prediccion-en: se requieren al menos 3 observaciones (n - 2 >= 1).")
  let alfa = if alpha == auto { mod.alpha } else { float(alpha) }
  let xv = float(x0)
  let yh = mod.alpha-hat + mod.beta-hat * xv
  let se = mod.s * calc.sqrt(1.0 + 1.0 / float(mod.n) + calc.pow(xv - mod.x-media, 2) / mod.s-xx)
  let tc = t-cuantil(1.0 - alfa / 2.0, mod.gl)
  let margen = tc * se
  let xmin = calc.min(..mod.xs)
  let xmax = calc.max(..mod.xs)
  (
    x0: xv,
    y-hat: yh,
    se: se,
    t-critico: tc,
    margen: margen,
    inf: yh - margen,
    sup: yh + margen,
    alpha: alfa,
    nivel: 1.0 - alfa,
    extrapolacion: xv < xmin or xv > xmax,
  )
}

// Test de normalidad de Shapiro-Wilk (algoritmo AS R94 de Royston, 1995; válido para 3 <= n <= 2000)
#let shapiro-wilk(valores, alpha: 0.05) = {
  let xs = valores.map(v => float(v)).sorted()
  let n = xs.len()
  assert(n >= 3 and n <= 2000, message: "shapiro-wilk: se requieren entre 3 y 2000 observaciones.")
  let alfa = float(alpha)
  let xm = media(xs)
  let ss = xs.fold(0.0, (acc, v) => acc + calc.pow(v - xm, 2))
  assert(ss > 0.0, message: "shapiro-wilk: todos los valores son idénticos (varianza nula).")

  if n == 3 {
    let a3 = 1.0 / calc.sqrt(2.0)
    let num = a3 * (xs.at(2) - xs.at(0))
    let w = (num * num) / ss
    let p = (6.0 / calc.pi) * (calc.asin(calc.sqrt(calc.min(1.0, w))).rad() - calc.asin(calc.sqrt(0.75)).rad())
    return (w: w, p-valor: calc.max(0.0, calc.min(1.0, p)), rechaza: p <= alfa, alpha: alfa, n: n)
  }

  let nf = float(n)
  let ms = range(1, n + 1).map(i => normal-cuantil((float(i) - 0.375) / (nf + 0.25)))
  let m-sum = ms.fold(0.0, (acc, v) => acc + v * v)
  let sqrt-m = calc.sqrt(m-sum)
  let u = 1.0 / calc.sqrt(nf)
  let u2 = u * u
  let u3 = u2 * u
  let u4 = u2 * u2
  let u5 = u4 * u

  let an = -2.706056 * u5 + 4.434685 * u4 - 2.071190 * u3 - 0.147981 * u2 + 0.221157 * u + ms.at(n - 1) / sqrt-m
  let coefs = (0.0,) * n
  coefs.at(n - 1) = an
  coefs.at(0) = -an

  if n >= 6 {
    let an1 = -3.582633 * u5 + 5.682633 * u4 - 1.752461 * u3 - 0.293762 * u2 + 0.042981 * u + ms.at(n - 2) / sqrt-m
    coefs.at(n - 2) = an1
    coefs.at(1) = -an1
    let phi = (m-sum - 2.0 * ms.at(n - 1) * ms.at(n - 1) - 2.0 * ms.at(n - 2) * ms.at(n - 2)) / (1.0 - 2.0 * an * an - 2.0 * an1 * an1)
    let sqrt-phi = calc.sqrt(phi)
    for i in range(2, n - 2) {
      coefs.at(i) = ms.at(i) / sqrt-phi
    }
  } else {
    let phi = (m-sum - 2.0 * ms.at(n - 1) * ms.at(n - 1)) / (1.0 - 2.0 * an * an)
    let sqrt-phi = calc.sqrt(phi)
    for i in range(1, n - 1) {
      coefs.at(i) = ms.at(i) / sqrt-phi
    }
  }

  let num = 0.0
  for i in range(0, n) {
    num += coefs.at(i) * xs.at(i)
  }
  let w = calc.min(1.0, (num * num) / ss)
  let omw = calc.max(1e-15, 1.0 - w)

  let z = if n <= 11 {
    let gamma = 0.459 * nf - 2.273
    let mu = -0.0006714 * nf * nf * nf + 0.025054 * nf * nf - 0.39978 * nf + 0.5440
    let sig = calc.exp(-0.0020322 * nf * nf * nf + 0.062767 * nf * nf - 0.77857 * nf + 1.3822)
    (-calc.ln(gamma - calc.ln(omw)) - mu) / sig
  } else {
    let lnn = calc.ln(nf)
    let mu = 0.0038915 * lnn * lnn * lnn - 0.083751 * lnn * lnn - 0.31082 * lnn - 1.5861
    let sig = calc.exp(0.0030302 * lnn * lnn - 0.082676 * lnn - 0.4803)
    (calc.ln(omw) - mu) / sig
  }

  let p-valor = 1.0 - normal-cdf(z)
  (
    w: w,
    p-valor: p-valor,
    rechaza: p-valor <= alfa,
    alpha: alfa,
    n: n,
  )
}

// -----------------------------------------------------------------------------
// 3. TARJETA RESUMEN VISUAL DEL AJUSTE
// -----------------------------------------------------------------------------

#let mostrar-regresion(fuente, decimales: 4) = {
  let mod = _resolver-modelo(fuente)
  let signo-b = if mod.beta-hat >= 0.0 { $+$ } else { $-$ }
  let abs-b = calc.abs(mod.beta-hat)
  let nivel-pct = _fmt((1.0 - mod.alpha) * 100.0, decimales: 1)

  v(0.35em, weak: true)
  block(
    width: 100%,
    breakable: false,
    fill: color-fondo-ej,
    stroke: (
      left: 3pt + color-primario,
      top: 0.5pt + color-borde-ej,
      right: 0.5pt + color-borde-ej,
      bottom: 0.5pt + color-borde-ej,
    ),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 8pt),
  )[
    #grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 10pt, weight: "bold", fill: color-primario)[
        Regresión lineal simple ($n = #mod.n$)
      ],
      box(
        fill: white,
        stroke: 0.6pt + color-borde-ej,
        inset: (x: 7pt, y: 2.5pt),
        radius: 3pt,
        text(size: 8.8pt)[$hat(y) = #_fmt(mod.alpha-hat, decimales: decimales) #signo-b #_fmt(abs-b, decimales: decimales) x$],
      ),
    )
    #v(0.35em)
    #set text(size: 8.9pt)
    #grid(
      columns: (auto, 1fr, auto, 1fr),
      column-gutter: 8pt,
      row-gutter: 4.5pt,
      [*$overline(x)$, Med($x$):*], [$#_fmt(mod.x-media, decimales: decimales)$, $#_fmt(mod.x-mediana, decimales: decimales)$],
      [*$overline(y)$, Med($y$):*], [$#_fmt(mod.y-media, decimales: decimales)$, $#_fmt(mod.y-mediana, decimales: decimales)$],
      [*$S_(x x)$, $S_(y y)$:*], [$#_fmt(mod.s-xx, decimales: decimales)$, $#_fmt(mod.s-yy, decimales: decimales)$],
      [*$S_(x y)$, $r$:*], [$#_fmt(mod.s-xy, decimales: decimales)$, $#_fmt(mod.r, decimales: decimales)$],
      [*$SST$, $SSR$, $RSS$:*], [$#_fmt(mod.sst, decimales: decimales)$, $#_fmt(mod.ssr, decimales: decimales)$, $#_fmt(mod.rss, decimales: decimales)$],
      [*$R^2$, $S^2$:*], [$#_fmt(mod.r2, decimales: decimales)$, $#_fmt(mod.s2, decimales: decimales)$],
      [*$hat(beta) plus.minus SE$:*], [$#_fmt(mod.beta-hat, decimales: decimales) plus.minus #_fmt(mod.se-beta, decimales: decimales)$],
      [*IC #nivel-pct% ($beta$):*], [
        #if mod.ic-beta != none [
          $[ #_fmt(mod.ic-beta.at(0), decimales: decimales), #_fmt(mod.ic-beta.at(1), decimales: decimales) ]$
        ] else [—]
      ],
      [*Test $H_0 : beta = 0$:*], [
        #if mod.t-beta != none [
          $t = #_fmt(mod.t-beta, decimales: decimales)$, $F = #_fmt(mod.f-stat, decimales: decimales)$
        ] else [—]
      ],
      [*p-valor ($alpha = #_fmt(mod.alpha, decimales: 3)$):*], [
        #if mod.p-valor-beta != none [
          $#_fmt(mod.p-valor-beta, decimales: decimales)$ (#if mod.rechaza-beta [Rechaza $H_0$] else [No rechaza $H_0$])
        ] else [—]
      ],
    )
  ]
}

// -----------------------------------------------------------------------------
// 4. GRÁFICOS DE REGRESIÓN Y DIAGNÓSTICO (Typst puro)
// -----------------------------------------------------------------------------

// Helper de ticks uniformes
#let _ticks-lineales(vmin, vmax, cantidad: 5) = {
  range(0, cantidad).map(i => vmin + (vmax - vmin) * float(i) / float(cantidad - 1))
}

// 4.1 Gráfico de dispersión + recta ajustada + banda de confianza opcional para E(Y|x)
#let grafico-regresion(
  fuente,
  mostrar-banda: true,
  alpha: auto,
  mostrar-ecuacion: true,
  titulo: none,
  etiqueta-x: $x$,
  etiqueta-y: $y$,
  x-min: auto,
  x-max: auto,
  y-min: auto,
  y-max: auto,
  ancho: 10.5cm,
  alto: 5.5cm,
  color: color-acento,
  color-recta: color-primario,
  decimales-etiqueta: 3,
) = {
  let mod = _resolver-modelo(fuente)
  let alfa-banda = if alpha == auto { mod.alpha } else { float(alpha) }
  let usar-banda = mostrar-banda and mod.gl > 0

  let xmin-raw = calc.min(..mod.xs)
  let xmax-raw = calc.max(..mod.xs)
  let span-x = if xmax-raw > xmin-raw { xmax-raw - xmin-raw } else { 1.0 }
  let xmin = if x-min != auto { float(x-min) } else { xmin-raw - 0.08 * span-x }
  let xmax = if x-max != auto { float(x-max) } else { xmax-raw + 0.08 * span-x }

  // Puntos de grilla para la recta y la banda de confianza
  let pasos = 36
  let x-grid = range(0, pasos + 1).map(i => xmin + (xmax - xmin) * float(i) / float(pasos))
  let y-recta = x-grid.map(xv => mod.alpha-hat + mod.beta-hat * xv)
  let tc = if usar-banda { t-cuantil(1.0 - alfa-banda / 2.0, mod.gl) } else { 0.0 }
  let y-sup = if usar-banda {
    range(0, x-grid.len()).map(i => {
      let xv = x-grid.at(i)
      let se = mod.s * calc.sqrt(1.0 / float(mod.n) + calc.pow(xv - mod.x-media, 2) / mod.s-xx)
      y-recta.at(i) + tc * se
    })
  } else { y-recta }
  let y-inf = if usar-banda {
    range(0, x-grid.len()).map(i => {
      let xv = x-grid.at(i)
      let se = mod.s * calc.sqrt(1.0 / float(mod.n) + calc.pow(xv - mod.x-media, 2) / mod.s-xx)
      y-recta.at(i) - tc * se
    })
  } else { y-recta }

  let todos-y = mod.ys + y-sup + y-inf
  let ymin-raw = calc.min(..todos-y)
  let ymax-raw = calc.max(..todos-y)
  let span-y = if ymax-raw > ymin-raw { ymax-raw - ymin-raw } else { 1.0 }
  let ymin = if y-min != auto { float(y-min) } else { ymin-raw - 0.1 * span-y }
  let ymax = if y-max != auto { float(y-max) } else { ymax-raw + 0.12 * span-y }

  let pad-l = 1.25cm
  let pad-r = 0.65cm
  let pad-t = if titulo != none { 0.85cm } else { 0.45cm }
  let pad-b = 0.95cm

  let px(x) = pad-l + (float(x) - xmin) / (xmax - xmin) * ancho
  let py(y) = pad-t + (1.0 - (float(y) - ymin) / (ymax - ymin)) * alto

  let ticks-x = _ticks-lineales(xmin, xmax, cantidad: 5)
  let ticks-y = _ticks-lineales(ymin, ymax, cantidad: 5)

  let signo-b = if mod.beta-hat >= 0.0 { $+$ } else { $-$ }
  let abs-b = calc.abs(mod.beta-hat)

  // Polígono de la banda de confianza
  let pts-banda = if usar-banda {
    let sup-pts = range(0, x-grid.len()).map(i => (px(x-grid.at(i)), py(calc.min(ymax, calc.max(ymin, y-sup.at(i))))))
    let inf-pts = range(0, x-grid.len()).rev().map(i => (px(x-grid.at(i)), py(calc.min(ymax, calc.max(ymin, y-inf.at(i))))))
    sup-pts + inf-pts
  } else { () }

  align(center)[
    #box(width: pad-l + ancho + pad-r, height: pad-t + alto + pad-b)[
      // Título
      #if titulo != none {
        place(
          top + left,
          dx: pad-l,
          dy: 0pt,
          box(width: ancho, align(center, text(size: 9.5pt, weight: "bold", fill: color-primario)[#titulo])),
        )
      }

      // Grilla suave
      #for yv in ticks-y {
        place(top + left, line(
          start: (px(xmin), py(yv)),
          end: (px(xmax), py(yv)),
          stroke: (paint: luma(225), thickness: 0.45pt, dash: "dotted"),
        ))
      }

      // Banda de confianza para E(Y|x)
      #if usar-banda {
        place(top + left, polygon(
          fill: color-recta.lighten(82%).transparentize(25%),
          stroke: none,
          ..pts-banda,
        ))
        for i in range(0, x-grid.len() - 1) {
          let y1s = calc.min(ymax, calc.max(ymin, y-sup.at(i)))
          let y2s = calc.min(ymax, calc.max(ymin, y-sup.at(i + 1)))
          let y1i = calc.min(ymax, calc.max(ymin, y-inf.at(i)))
          let y2i = calc.min(ymax, calc.max(ymin, y-inf.at(i + 1)))
          place(top + left, line(
            start: (px(x-grid.at(i)), py(y1s)),
            end: (px(x-grid.at(i + 1)), py(y2s)),
            stroke: (paint: color-recta.lighten(35%), thickness: 0.6pt, dash: "dashed"),
          ))
          place(top + left, line(
            start: (px(x-grid.at(i)), py(y1i)),
            end: (px(x-grid.at(i + 1)), py(y2i)),
            stroke: (paint: color-recta.lighten(35%), thickness: 0.6pt, dash: "dashed"),
          ))
        }
      }

      // Recta ajustada
      #for i in range(0, x-grid.len() - 1) {
        let y1 = y-recta.at(i)
        let y2 = y-recta.at(i + 1)
        if (y1 >= ymin and y1 <= ymax) or (y2 >= ymin and y2 <= ymax) {
          place(top + left, line(
            start: (px(x-grid.at(i)), py(calc.min(ymax, calc.max(ymin, y1)))),
            end: (px(x-grid.at(i + 1)), py(calc.min(ymax, calc.max(ymin, y2)))),
            stroke: 1.5pt + color-recta,
          ))
        }
      }

      // Puntos observados (x_i, y_i)
      #let r-pt = 2.4pt
      #for (xv, yv) in mod.datos {
        if xv >= xmin and xv <= xmax and yv >= ymin and yv <= ymax {
          place(
            top + left,
            dx: px(xv) - r-pt,
            dy: py(yv) - r-pt,
            circle(radius: r-pt, fill: color, stroke: 0.8pt + white),
          )
        }
      }

      // Recuadro con ecuación y R^2
      #if mostrar-ecuacion {
        place(
          top + left,
          dx: pad-l + 5pt,
          dy: pad-t + 4pt,
          box(
            fill: white.transparentize(12%),
            stroke: 0.5pt + color-borde-ej,
            radius: 2.5pt,
            inset: (x: 5pt, y: 2.5pt),
            text(size: 7.4pt, fill: color-primario)[
              $hat(y) = #_fmt(mod.alpha-hat, decimales: decimales-etiqueta) #signo-b #_fmt(abs-b, decimales: decimales-etiqueta) x$ #h(0.5em) $R^2 = #_fmt(mod.r2, decimales: 3)$
            ],
          ),
        )
      }

      // Ejes coordenados
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmax), py(ymin)), stroke: 0.8pt + luma(60)))
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmin), py(ymax)), stroke: 0.8pt + luma(60)))

      // Ticks eje X
      #for xv in ticks-x {
        place(top + left, line(start: (px(xv), py(ymin) - 2.2pt), end: (px(xv), py(ymin) + 2.2pt), stroke: 0.7pt + luma(80)))
        place(
          top + left,
          dx: px(xv) - 16pt,
          dy: py(ymin) + 4pt,
          box(width: 32pt, align(center, text(size: 7.8pt)[#_fmt(xv, decimales: 2)])),
        )
      }
      #place(top + left, dx: pad-l, dy: py(ymin) + 15pt, box(width: ancho, align(center, text(size: 8.5pt)[#etiqueta-x])))

      // Ticks eje Y
      #for yv in ticks-y {
        place(top + left, line(start: (px(xmin) - 2.2pt, py(yv)), end: (px(xmin) + 2.2pt, py(yv)), stroke: 0.7pt + luma(80)))
        place(
          top + left,
          dx: px(xmin) - 34pt,
          dy: py(yv) - 4.2pt,
          box(width: 29pt, align(right, text(size: 7.8pt)[#_fmt(yv, decimales: 2)])),
        )
      }
      #place(top + left, dx: 4pt, dy: py(ymax) - 12pt, text(size: 8.5pt)[#etiqueta-y])
    ]
  ]
}

// 4.2 Gráfico de residuos vs valores predichos (e_i vs y_hat_i)
#let grafico-residuos(
  fuente,
  titulo: none,
  etiqueta-x: $hat(y)$,
  etiqueta-y: $e_i$,
  ancho: 10.5cm,
  alto: 4.8cm,
  color: color-acento,
) = {
  let mod = _resolver-modelo(fuente)
  let xmin-raw = calc.min(..mod.predichos)
  let xmax-raw = calc.max(..mod.predichos)
  let span-x = if xmax-raw > xmin-raw { xmax-raw - xmin-raw } else { 1.0 }
  let xmin = xmin-raw - 0.08 * span-x
  let xmax = xmax-raw + 0.08 * span-x

  let emax = calc.max(..mod.residuos.map(e => calc.abs(e)))
  let y-lim = if emax > 0.0 { emax * 1.18 } else { 1.0 }
  let ymin = -y-lim
  let ymax = y-lim

  let pad-l = 1.25cm
  let pad-r = 0.65cm
  let pad-t = if titulo != none { 0.85cm } else { 0.45cm }
  let pad-b = 0.95cm

  let px(x) = pad-l + (float(x) - xmin) / (xmax - xmin) * ancho
  let py(y) = pad-t + (1.0 - (float(y) - ymin) / (ymax - ymin)) * alto

  let ticks-x = _ticks-lineales(xmin, xmax, cantidad: 5)
  let ticks-y = _ticks-lineales(ymin, ymax, cantidad: 5)

  align(center)[
    #box(width: pad-l + ancho + pad-r, height: pad-t + alto + pad-b)[
      #if titulo != none {
        place(
          top + left,
          dx: pad-l,
          dy: 0pt,
          box(width: ancho, align(center, text(size: 9.5pt, weight: "bold", fill: color-primario)[#titulo])),
        )
      }

      // Línea horizontal de referencia e = 0
      #place(top + left, line(
        start: (px(xmin), py(0.0)),
        end: (px(xmax), py(0.0)),
        stroke: (paint: rgb("#c53030"), thickness: 0.9pt, dash: "dashed"),
      ))

      // Puntos (y_hat_i, e_i)
      #let r-pt = 2.4pt
      #for i in range(0, mod.n) {
        let xv = mod.predichos.at(i)
        let yv = mod.residuos.at(i)
        place(
          top + left,
          dx: px(xv) - r-pt,
          dy: py(yv) - r-pt,
          circle(radius: r-pt, fill: color, stroke: 0.8pt + white),
        )
      }

      // Ejes
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmax), py(ymin)), stroke: 0.8pt + luma(60)))
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmin), py(ymax)), stroke: 0.8pt + luma(60)))

      #for xv in ticks-x {
        place(top + left, line(start: (px(xv), py(ymin) - 2.2pt), end: (px(xv), py(ymin) + 2.2pt), stroke: 0.7pt + luma(80)))
        place(top + left, dx: px(xv) - 16pt, dy: py(ymin) + 4pt, box(width: 32pt, align(center, text(size: 7.8pt)[#_fmt(xv, decimales: 2)])))
      }
      #place(top + left, dx: pad-l, dy: py(ymin) + 15pt, box(width: ancho, align(center, text(size: 8.5pt)[#etiqueta-x])))

      #for yv in ticks-y {
        place(top + left, line(start: (px(xmin) - 2.2pt, py(yv)), end: (px(xmin) + 2.2pt, py(yv)), stroke: 0.7pt + luma(80)))
        place(top + left, dx: px(xmin) - 34pt, dy: py(yv) - 4.2pt, box(width: 29pt, align(right, text(size: 7.8pt)[#_fmt(yv, decimales: 2)])))
      }
      #place(top + left, dx: 4pt, dy: py(ymax) - 12pt, text(size: 8.5pt)[#etiqueta-y])
    ]
  ]
}

// 4.3 Histograma de residuos (con densidad Normal(0, S^2) superpuesta opcional)
#let grafico-hist-residuos(
  fuente,
  bins: auto,
  densidad: true,
  mostrar-normal: true,
  titulo: none,
  etiqueta-x: [Residuo $e_i$],
  etiqueta-y: auto,
  ancho: 10.5cm,
  alto: 4.8cm,
  color: color-acento,
) = {
  let mod = _resolver-modelo(fuente)
  let res = mod.residuos
  let n = res.len()
  let k-bins = if bins != auto {
    int(bins)
  } else {
    calc.max(5, calc.min(20, int(calc.round(calc.sqrt(float(n))))))
  }

  let rmin-raw = calc.min(..res)
  let rmax-raw = calc.max(..res)
  let span = if rmax-raw > rmin-raw { rmax-raw - rmin-raw } else { 1.0 }
  let xmin = rmin-raw - 0.05 * span
  let xmax = rmax-raw + 0.05 * span
  let ancho-bin = (xmax - xmin) / float(k-bins)

  let conteos = (0,) * k-bins
  for e in res {
    let idx = int(calc.floor((e - xmin) / ancho-bin))
    if idx < 0 { idx = 0 }
    if idx >= k-bins { idx = k-bins - 1 }
    conteos.at(idx) = conteos.at(idx) + 1
  }

  let alturas = conteos.map(c => {
    if densidad { float(c) / (float(n) * ancho-bin) } else { float(c) / float(n) }
  })

  let usar-normal = mostrar-normal and densidad and mod.s != none and mod.s > 0.0
  let norm-pdf(x) = calc.exp(-0.5 * calc.pow(x / mod.s, 2)) / (mod.s * calc.sqrt(2.0 * calc.pi))
  let pasos = 48
  let x-curva = range(0, pasos + 1).map(i => xmin + (xmax - xmin) * float(i) / float(pasos))
  let y-curva = if usar-normal { x-curva.map(x => norm-pdf(x)) } else { (0.0,) }

  let ymax = calc.max(calc.max(..alturas), calc.max(..y-curva)) * 1.15
  if ymax <= 0.0 { ymax = 1.0 }

  let etiq-y = if etiqueta-y != auto { etiqueta-y } else if densidad { [Densidad] } else { [Frec. rel.] }

  let pad-l = 1.2cm
  let pad-r = 0.65cm
  let pad-t = if titulo != none { 0.85cm } else { 0.45cm }
  let pad-b = 0.95cm

  let px(x) = pad-l + (float(x) - xmin) / (xmax - xmin) * ancho
  let py(y) = pad-t + (1.0 - float(y) / ymax) * alto

  let ticks-x = _ticks-lineales(xmin, xmax, cantidad: 5)
  let ticks-y = _ticks-lineales(0.0, ymax, cantidad: 5)

  align(center)[
    #box(width: pad-l + ancho + pad-r, height: pad-t + alto + pad-b)[
      #if titulo != none {
        place(
          top + left,
          dx: pad-l,
          dy: 0pt,
          box(width: ancho, align(center, text(size: 9.5pt, weight: "bold", fill: color-primario)[#titulo])),
        )
      }

      // Barras
      #for i in range(0, k-bins) {
        let h = alturas.at(i)
        if h > 0.0 {
          let x0 = xmin + float(i) * ancho-bin
          let x1 = x0 + ancho-bin
          let y-top = py(h)
          let y-bot = py(0.0)
          place(
            top + left,
            dx: px(x0) + 0.4pt,
            dy: y-top,
            rect(
              width: calc.max(0.5pt, px(x1) - px(x0) - 0.8pt),
              height: calc.max(0.5pt, y-bot - y-top),
              fill: color.lighten(55%),
              stroke: 0.6pt + color,
            ),
          )
        }
      }

      // Curva Normal(0, S^2) teórica
      #if usar-normal {
        for i in range(0, x-curva.len() - 1) {
          place(top + left, line(
            start: (px(x-curva.at(i)), py(y-curva.at(i))),
            end: (px(x-curva.at(i + 1)), py(y-curva.at(i + 1))),
            stroke: (paint: color-primario, thickness: 1.2pt, dash: "dashed"),
          ))
        }
      }

      // Ejes
      #place(top + left, line(start: (px(xmin), py(0.0)), end: (px(xmax), py(0.0)), stroke: 0.8pt + luma(60)))
      #place(top + left, line(start: (px(xmin), py(0.0)), end: (px(xmin), py(ymax)), stroke: 0.8pt + luma(60)))

      #for xv in ticks-x {
        place(top + left, line(start: (px(xv), py(0.0) - 2.2pt), end: (px(xv), py(0.0) + 2.2pt), stroke: 0.7pt + luma(80)))
        place(top + left, dx: px(xv) - 16pt, dy: py(0.0) + 4pt, box(width: 32pt, align(center, text(size: 7.8pt)[#_fmt(xv, decimales: 2)])))
      }
      #place(top + left, dx: pad-l, dy: py(0.0) + 15pt, box(width: ancho, align(center, text(size: 8.5pt)[#etiqueta-x])))

      #for yv in ticks-y {
        place(top + left, line(start: (px(xmin) - 2.2pt, py(yv)), end: (px(xmin) + 2.2pt, py(yv)), stroke: 0.7pt + luma(80)))
        place(top + left, dx: px(xmin) - 34pt, dy: py(yv) - 4.2pt, box(width: 29pt, align(right, text(size: 7.8pt)[#_fmt(yv, decimales: 2)])))
      }
      #place(top + left, dx: 2pt, dy: py(ymax) - 12pt, text(size: 8pt)[#etiq-y])
    ]
  ]
}

// 4.4 Gráfico QQ-normal de los residuos
#let grafico-qq-residuos(
  fuente,
  estandarizar: true,
  titulo: none,
  etiqueta-x: [Cuantiles teóricos $Normal(0, 1)$],
  etiqueta-y: auto,
  ancho: 9.0cm,
  alto: 5.2cm,
  color: color-acento,
) = {
  let mod = _resolver-modelo(fuente)
  let n = mod.n
  let sd = if estandarizar and mod.s != none and mod.s > 0.0 { mod.s } else { 1.0 }
  let res-ord = mod.residuos.sorted().map(e => e / sd)
  let q-teo = range(0, n).map(i => normal-cuantil((float(i) + 0.5) / float(n)))

  let xmin-raw = calc.min(..q-teo)
  let xmax-raw = calc.max(..q-teo)
  let span-x = if xmax-raw > xmin-raw { xmax-raw - xmin-raw } else { 1.0 }
  let xmin = xmin-raw - 0.1 * span-x
  let xmax = xmax-raw + 0.1 * span-x

  let slope-ref = if estandarizar { 1.0 } else if mod.s != none { mod.s } else { 1.0 }
  let y-ref-min = slope-ref * xmin
  let y-ref-max = slope-ref * xmax

  let todos-y = res-ord + (y-ref-min, y-ref-max)
  let ymin-raw = calc.min(..todos-y)
  let ymax-raw = calc.max(..todos-y)
  let span-y = if ymax-raw > ymin-raw { ymax-raw - ymin-raw } else { 1.0 }
  let ymin = ymin-raw - 0.08 * span-y
  let ymax = ymax-raw + 0.08 * span-y

  let etiq-y = if etiqueta-y != auto {
    etiqueta-y
  } else if estandarizar {
    [Residuos estandarizados]
  } else {
    [Residuos $e_((i))$]
  }

  let pad-l = 1.25cm
  let pad-r = 0.65cm
  let pad-t = if titulo != none { 0.85cm } else { 0.45cm }
  let pad-b = 0.95cm

  let px(x) = pad-l + (float(x) - xmin) / (xmax - xmin) * ancho
  let py(y) = pad-t + (1.0 - (float(y) - ymin) / (ymax - ymin)) * alto

  let ticks-x = _ticks-lineales(xmin, xmax, cantidad: 5)
  let ticks-y = _ticks-lineales(ymin, ymax, cantidad: 5)

  align(center)[
    #box(width: pad-l + ancho + pad-r, height: pad-t + alto + pad-b)[
      #if titulo != none {
        place(
          top + left,
          dx: pad-l,
          dy: 0pt,
          box(width: ancho, align(center, text(size: 9.5pt, weight: "bold", fill: color-primario)[#titulo])),
        )
      }

      // Diagonal teórica Normal
      #place(top + left, line(
        start: (px(xmin), py(y-ref-min)),
        end: (px(xmax), py(y-ref-max)),
        stroke: (paint: rgb("#c53030"), thickness: 0.9pt, dash: "dashed"),
      ))

      // Puntos QQ (q_i, e_(i))
      #let r-pt = 2.4pt
      #for i in range(0, n) {
        let xv = q-teo.at(i)
        let yv = res-ord.at(i)
        place(
          top + left,
          dx: px(xv) - r-pt,
          dy: py(yv) - r-pt,
          circle(radius: r-pt, fill: color, stroke: 0.8pt + white),
        )
      }

      // Ejes
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmax), py(ymin)), stroke: 0.8pt + luma(60)))
      #place(top + left, line(start: (px(xmin), py(ymin)), end: (px(xmin), py(ymax)), stroke: 0.8pt + luma(60)))

      #for xv in ticks-x {
        place(top + left, line(start: (px(xv), py(ymin) - 2.2pt), end: (px(xv), py(ymin) + 2.2pt), stroke: 0.7pt + luma(80)))
        place(top + left, dx: px(xv) - 16pt, dy: py(ymin) + 4pt, box(width: 32pt, align(center, text(size: 7.8pt)[#_fmt(xv, decimales: 2)])))
      }
      #place(top + left, dx: pad-l, dy: py(ymin) + 15pt, box(width: ancho, align(center, text(size: 8.5pt)[#etiqueta-x])))

      #for yv in ticks-y {
        place(top + left, line(start: (px(xmin) - 2.2pt, py(yv)), end: (px(xmin) + 2.2pt, py(yv)), stroke: 0.7pt + luma(80)))
        place(top + left, dx: px(xmin) - 34pt, dy: py(yv) - 4.2pt, box(width: 29pt, align(right, text(size: 7.8pt)[#_fmt(yv, decimales: 2)])))
      }
      #place(top + left, dx: 2pt, dy: py(ymax) - 12pt, text(size: 8pt)[#etiq-y])
    ]
  ]
}
