// =============================================================================
// Módulo de Contraste de Hipótesis y Simulación Monte Carlo de p-valores
// =============================================================================
// Uso en cualquier Guía:
//   #import "contrasteDeHipotesis.typ": *
//
// Ejemplo 1 — Test con datos crudos o resumen:
//   #let res = test-t-media(datos: (27, 41, 22, 27, 23, 35, 30, 24, 27, 28, 22), mu0: 25, alpha: 0.05, alternativa: ">")
//   #mostrar-test(res)
//
//   #let res-z = test-z-media(xbar: 0.558, n: 100, mu0: 0.5, sigma: calc.sqrt(1 / 12), alpha: 0.05, alternativa: "!=")
//   #mostrar-test(res-z)
//
// Ejemplo 2 — Simulación Monte Carlo de p-valores (variable separada) + gráfico:
//   #let mc-h0 = simular-pvalores(instancias: 500, n: 10, generador: "normal", params: (mu: 0, sigma: 1), test: "t-media", mu0: 0, alternativa: ">", alpha: 0.05, seed: 42)
//   #grafico-pvalores(mc-h0, titulo: [p-valores bajo $H_0$ ($mu = 0$)])
// =============================================================================

#import "template.typ": *

// -----------------------------------------------------------------------------
// 1. FUNCIONES ESPECIALES Y DISTRIBUCIONES (Typst puro, sin paquetes externos)
// -----------------------------------------------------------------------------

// Logaritmo de la función Gamma: ln Gamma(z) para z > 0 (aproximación de Lanczos, g = 7)
#let _ln-gamma(z) = {
  let z = float(z)
  let coefs = (
    0.99999999999980993,
    676.5203681218851,
    -1259.1392167224028,
    771.32342877765313,
    -176.61502916214059,
    12.507343278686905,
    -0.13857109526572012,
    9.9843695780195716e-6,
    1.5056327351493116e-7,
  )
  if z < 0.5 {
    calc.ln(calc.pi / calc.sin(calc.pi * z)) - _ln-gamma(1.0 - z)
  } else {
    let zm = z - 1.0
    let x = coefs.at(0)
    for i in range(1, coefs.len()) {
      x += coefs.at(i) / (zm + float(i))
    }
    let t = zm + 7.5
    0.5 * calc.ln(2.0 * calc.pi) + (zm + 0.5) * calc.ln(t) - t + calc.ln(x)
  }
}

// Función error erf(x) (Abramowitz & Stegun 7.1.26, error < 1.5e-7)
#let _erf(x) = {
  let x = float(x)
  let signo = if x < 0.0 { -1.0 } else { 1.0 }
  let ax = calc.abs(x)
  let t = 1.0 / (1.0 + 0.3275911 * ax)
  let y = 1.0 - (((((1.061405429 * t - 1.453152027) * t) + 1.421413741) * t - 0.284496736) * t + 0.254829592) * t * calc.exp(-ax * ax)
  signo * y
}

// FDA de la Normal estándar: Phi(z)
#let normal-cdf(z) = {
  0.5 * (1.0 + _erf(float(z) / calc.sqrt(2.0)))
}

// Cuantil de la Normal estándar: Phi^(-1)(p) (aproximación racional de Acklam, error < 1.15e-9)
#let normal-cuantil(p) = {
  let p = float(p)
  assert(p > 0.0 and p < 1.0, message: "normal-cuantil: p debe estar estrictamente entre 0 y 1.")
  let a = (-3.969683028665376e+01, 2.209460984245205e+02, -2.759285104469687e+02, 1.383577518672690e+02, -3.066479806614716e+01, 2.506628277459239e+00)
  let b = (-5.447609879822406e+01, 1.615858368580409e+02, -1.556989798598866e+02, 6.680131188771972e+01, -1.328068155288572e+01)
  let c = (-7.784894002430293e-03, -3.223964580411365e-01, -2.400758277161838e+00, -2.549732539343734e+00, 4.374664141464968e+00, 2.938163982698783e+00)
  let d = (7.784695709041462e-03, 3.224671290700398e-01, 2.445134137142996e+00, 3.754408661907416e+00)
  let p-low = 0.02425
  let p-high = 1.0 - p-low

  if p < p-low {
    let q = calc.sqrt(-2.0 * calc.ln(p))
    (((((c.at(0) * q + c.at(1)) * q + c.at(2)) * q + c.at(3)) * q + c.at(4)) * q + c.at(5)) / ((((d.at(0) * q + d.at(1)) * q + d.at(2)) * q + d.at(3)) * q + 1.0)
  } else if p <= p-high {
    let q = p - 0.5
    let r = q * q
    (((((a.at(0) * r + a.at(1)) * r + a.at(2)) * r + a.at(3)) * r + a.at(4)) * r + a.at(5)) * q / (((((b.at(0) * r + b.at(1)) * r + b.at(2)) * r + b.at(3)) * r + b.at(4)) * r + 1.0)
  } else {
    let q = calc.sqrt(-2.0 * calc.ln(1.0 - p))
    -(((((c.at(0) * q + c.at(1)) * q + c.at(2)) * q + c.at(3)) * q + c.at(4)) * q + c.at(5)) / ((((d.at(0) * q + d.at(1)) * q + d.at(2)) * q + d.at(3)) * q + 1.0)
  }
}

// Fracción continua de Lentz para la función Beta incompleta regularizada I_x(a, b)
#let _beta-cf(a, b, x) = {
  let max-iter = 200
  let eps = 3.0e-12
  let fpmin = 1.0e-30
  let qab = a + b
  let qap = a + 1.0
  let qam = a - 1.0
  let c = 1.0
  let d = 1.0 - qab * x / qap
  if calc.abs(d) < fpmin { d = fpmin }
  d = 1.0 / d
  let h = d

  for m in range(1, max-iter + 1) {
    let mf = float(m)
    let m2 = 2.0 * mf
    // Paso par
    let aa = mf * (b - mf) * x / ((qam + m2) * (a + m2))
    d = 1.0 + aa * d
    if calc.abs(d) < fpmin { d = fpmin }
    c = 1.0 + aa / c
    if calc.abs(c) < fpmin { c = fpmin }
    d = 1.0 / d
    h *= d * c
    // Paso impar
    aa = -(a + mf) * (qab + mf) * x / ((a + m2) * (qap + m2))
    d = 1.0 + aa * d
    if calc.abs(d) < fpmin { d = fpmin }
    c = 1.0 + aa / c
    if calc.abs(c) < fpmin { c = fpmin }
    d = 1.0 / d
    let del = d * c
    h *= del
    if calc.abs(del - 1.0) < eps { break }
  }
  h
}

// Función Beta incompleta regularizada I_x(a, b)
#let _beta-inc-reg(a, b, x) = {
  let a = float(a)
  let b = float(b)
  let x = float(x)
  if x <= 0.0 { return 0.0 }
  if x >= 1.0 { return 1.0 }
  let bt = calc.exp(_ln-gamma(a + b) - _ln-gamma(a) - _ln-gamma(b) + a * calc.ln(x) + b * calc.ln(1.0 - x))
  if x < (a + 1.0) / (a + b + 2.0) {
    bt * _beta-cf(a, b, x) / a
  } else {
    1.0 - bt * _beta-cf(b, a, 1.0 - x) / b
  }
}

// FDA de la distribución t de Student con gl grados de libertad
#let t-cdf(t, gl) = {
  let t = float(t)
  let nu = float(gl)
  assert(nu > 0.0, message: "t-cdf: los grados de libertad deben ser > 0.")
  let x = nu / (nu + t * t)
  let ib = _beta-inc-reg(nu / 2.0, 0.5, x)
  if t >= 0.0 {
    1.0 - 0.5 * ib
  } else {
    0.5 * ib
  }
}

// Cuantil de la distribución t de Student (bisección robusta, precisión ~1e-8)
#let t-cuantil(p, gl) = {
  let p = float(p)
  let nu = float(gl)
  assert(p > 0.0 and p < 1.0, message: "t-cuantil: p debe estar entre 0 y 1.")
  if calc.abs(p - 0.5) < 1e-12 { return 0.0 }
  let signo = if p < 0.5 { -1.0 } else { 1.0 }
  let objetivo = if p < 0.5 { 1.0 - p } else { p }
  let lo = 0.0
  let hi = calc.max(1.0, normal-cuantil(objetivo) * 1.5)
  while t-cdf(hi, nu) < objetivo {
    hi *= 2.0
    if hi > 1e6 { break }
  }
  for _ in range(0, 60) {
    let mid = 0.5 * (lo + hi)
    if t-cdf(mid, nu) < objetivo {
      lo = mid
    } else {
      hi = mid
    }
    if hi - lo < 1e-9 { break }
  }
  signo * 0.5 * (lo + hi)
}

// Función Gamma incompleta regularizada inferior P(a, x)
#let _gamma-p(a, x) = {
  let a = float(a)
  let x = float(x)
  if x <= 0.0 { return 0.0 }
  let gln = _ln-gamma(a)
  if x < a + 1.0 {
    // Desarrollo en serie
    let ap = a
    let term = 1.0 / a
    let suma = term
    for _ in range(0, 200) {
      ap += 1.0
      term *= x / ap
      suma += term
      if calc.abs(term) < calc.abs(suma) * 3.0e-12 { break }
    }
    calc.min(1.0, suma * calc.exp(-x + a * calc.ln(x) - gln))
  } else {
    // Fracción continua de Lentz para Q(a, x) = 1 - P(a, x)
    let fpmin = 1.0e-30
    let b = x + 1.0 - a
    let c = 1.0 / fpmin
    let d = 1.0 / b
    let h = d
    for i in range(1, 201) {
      let an = -float(i) * (float(i) - a)
      b += 2.0
      d = an * d + b
      if calc.abs(d) < fpmin { d = fpmin }
      c = b + an / c
      if calc.abs(c) < fpmin { c = fpmin }
      d = 1.0 / d
      let del = d * c
      h *= del
      if calc.abs(del - 1.0) < 3.0e-12 { break }
    }
    let q = calc.exp(-x + a * calc.ln(x) - gln) * h
    calc.max(0.0, 1.0 - q)
  }
}

// FDA de la distribución Chi-cuadrado con gl grados de libertad
#let chi2-cdf(x, gl) = {
  let x = float(x)
  let nu = float(gl)
  assert(nu > 0.0, message: "chi2-cdf: los grados de libertad deben ser > 0.")
  if x <= 0.0 { 0.0 } else { _gamma-p(nu / 2.0, x / 2.0) }
}

// Cuantil de la distribución Chi-cuadrado (bisección con cota inicial Wilson-Hilferty)
#let chi2-cuantil(p, gl) = {
  let p = float(p)
  let nu = float(gl)
  assert(p > 0.0 and p < 1.0, message: "chi2-cuantil: p debe estar entre 0 y 1.")
  let lo = 0.0
  let z = normal-cuantil(p)
  let wh = nu * calc.pow(calc.max(0.1, 1.0 - 2.0 / (9.0 * nu) + z * calc.sqrt(2.0 / (9.0 * nu))), 3)
  let hi = calc.max(1.0, wh * 1.5, nu + 4.0 * calc.sqrt(2.0 * nu))
  while chi2-cdf(hi, nu) < p {
    hi *= 2.0
    if hi > 1e7 { break }
  }
  for _ in range(0, 65) {
    let mid = 0.5 * (lo + hi)
    if chi2-cdf(mid, nu) < p {
      lo = mid
    } else {
      hi = mid
    }
    if hi - lo < 1e-9 { break }
  }
  0.5 * (lo + hi)
}

// -----------------------------------------------------------------------------
// 2. ESTADÍSTICOS DESCRIPTIVOS Y HELPERS INTERNOS
// -----------------------------------------------------------------------------

#let media(datos) = {
  assert(datos.len() > 0, message: "media: la muestra no puede estar vacía.")
  datos.fold(0.0, (acc, x) => acc + float(x)) / float(datos.len())
}

#let varianza-muestral(datos) = {
  assert(datos.len() >= 2, message: "varianza-muestral: se requieren al menos 2 observaciones.")
  let m = media(datos)
  let suma = datos.fold(0.0, (acc, x) => acc + calc.pow(float(x) - m, 2))
  suma / float(datos.len() - 1)
}

#let desvio-muestral(datos) = calc.sqrt(varianza-muestral(datos))

#let _normalizar-alternativa(alt) = {
  if alt in ("!=", "≠", "bilateral", "two-sided", "dos-colas") {
    "!="
  } else if alt in (">", "derecha", "greater", "cola-derecha") {
    ">"
  } else if alt in ("<", "izquierda", "less", "cola-izquierda") {
    "<"
  } else {
    panic("Alternativa desconocida: `" + str(alt) + "`. Usá \"!=\", \">\" o \"<\".")
  }
}

#let _validar-alpha(alpha) = {
  let a = float(alpha)
  assert(a > 0.0 and a < 1.0, message: "alpha (tolerancia / nivel de significación) debe estar en (0, 1).")
  a
}

#let _resolver-muestra(datos, xbar, s, n, requiere-s: true) = {
  if datos != none {
    let nn = datos.len()
    assert(nn >= 1, message: "datos no puede ser un array vacío.")
    let m = media(datos)
    let sd = if requiere-s {
      assert(nn >= 2, message: "Se requieren al menos 2 datos para estimar el desvío muestral.")
      desvio-muestral(datos)
    } else { none }
    (xbar: m, s: sd, n: nn)
  } else {
    assert(xbar != none and n != none, message: "Pasá `datos` (array) o bien los estadísticos resumen (`xbar`, `n`" + if requiere-s { ", `s`" } else { "" } + ").")
    assert(int(n) >= 1, message: "`n` debe ser >= 1.")
    if requiere-s {
      assert(s != none and float(s) > 0.0, message: "Se requiere `s > 0` (desvío estándar muestral).")
    }
    (xbar: float(xbar), s: if s != none { float(s) } else { none }, n: int(n))
  }
}

#let _fmt-num(v, decimales: 4) = {
  if v == none { return "—" }
  let r = calc.round(float(v), digits: decimales)
  if calc.abs(r - calc.round(r)) < 1e-9 and calc.abs(r) < 1e9 {
    str(int(calc.round(r)))
  } else {
    str(r)
  }
}

// -----------------------------------------------------------------------------
// 3. TESTS DE HIPÓTESIS
// -----------------------------------------------------------------------------
// Todos los tests devuelven un diccionario con:
//   nombre, parametro, h0, alternativa, alpha, estadistico, distribucion, gl,
//   p-valor, critico, rechaza (bool), decision (string), estimador, error-estandar, n.

// 3.1 Test Z para una media (varianza poblacional sigma^2 conocida)
#let test-z-media(
  datos: none,
  xbar: none,
  n: none,
  mu0: 0.0,
  sigma: none,
  alpha: 0.05,
  alternativa: "!=",
) = {
  let alpha = _validar-alpha(alpha)
  let alt = _normalizar-alternativa(alternativa)
  assert(sigma != none and float(sigma) > 0.0, message: "test-z-media: se requiere `sigma > 0` conocido.")
  let m = _resolver-muestra(datos, xbar, none, n, requiere-s: false)
  let mu0 = float(mu0)
  let sig = float(sigma)
  let se = sig / calc.sqrt(float(m.n))
  let z = (m.xbar - mu0) / se

  let p-valor = if alt == "!=" {
    2.0 * (1.0 - normal-cdf(calc.abs(z)))
  } else if alt == ">" {
    1.0 - normal-cdf(z)
  } else {
    normal-cdf(z)
  }

  let critico = if alt == "!=" {
    let c = normal-cuantil(1.0 - alpha / 2.0)
    (-c, c)
  } else if alt == ">" {
    normal-cuantil(1.0 - alpha)
  } else {
    normal-cuantil(alpha)
  }

  let rechaza = p-valor <= alpha
  (
    nombre: "Test Z para una media",
    parametro: $mu$,
    h0: mu0,
    alternativa: alt,
    alpha: alpha,
    estadistico: z,
    distribucion: $Normal(0, 1)$,
    gl: none,
    p-valor: p-valor,
    critico: critico,
    rechaza: rechaza,
    decision: if rechaza { "Rechaza H0" } else { "No rechaza H0" },
    estimador: m.xbar,
    error-estandar: se,
    n: m.n,
  )
}

// 3.2 Test t de Student para una media (sigma desconocida)
#let test-t-media(
  datos: none,
  xbar: none,
  s: none,
  n: none,
  mu0: 0.0,
  alpha: 0.05,
  alternativa: "!=",
) = {
  let alpha = _validar-alpha(alpha)
  let alt = _normalizar-alternativa(alternativa)
  let m = _resolver-muestra(datos, xbar, s, n, requiere-s: true)
  assert(m.n >= 2, message: "test-t-media: se requiere n >= 2.")
  let mu0 = float(mu0)
  let gl = m.n - 1
  let se = m.s / calc.sqrt(float(m.n))
  let t-obs = (m.xbar - mu0) / se

  let p-valor = if alt == "!=" {
    2.0 * (1.0 - t-cdf(calc.abs(t-obs), gl))
  } else if alt == ">" {
    1.0 - t-cdf(t-obs, gl)
  } else {
    t-cdf(t-obs, gl)
  }

  let critico = if alt == "!=" {
    let c = t-cuantil(1.0 - alpha / 2.0, gl)
    (-c, c)
  } else if alt == ">" {
    t-cuantil(1.0 - alpha, gl)
  } else {
    t-cuantil(alpha, gl)
  }

  let rechaza = p-valor <= alpha
  (
    nombre: "Test t de Student (1 muestra)",
    parametro: $mu$,
    h0: mu0,
    alternativa: alt,
    alpha: alpha,
    estadistico: t-obs,
    distribucion: $t_(#gl)$,
    gl: gl,
    p-valor: p-valor,
    critico: critico,
    rechaza: rechaza,
    decision: if rechaza { "Rechaza H0" } else { "No rechaza H0" },
    estimador: m.xbar,
    error-estandar: se,
    n: m.n,
  )
}

// 3.3 Test Z asintótico para una proporción (acepta muestra binaria 0/1, exitos+n, o p-hat+n)
#let test-proporcion(
  datos: none,
  exitos: none,
  p-hat: none,
  n: none,
  p0: 0.5,
  alpha: 0.05,
  alternativa: "!=",
) = {
  let alpha = _validar-alpha(alpha)
  let alt = _normalizar-alternativa(alternativa)
  let p0 = float(p0)
  assert(p0 > 0.0 and p0 < 1.0, message: "test-proporcion: p0 debe estar en (0, 1).")

  let (ph, nn) = if datos != none {
    assert(datos.len() >= 1, message: "test-proporcion: datos no puede estar vacío.")
    (media(datos), datos.len())
  } else if exitos != none and n != none {
    assert(int(n) >= 1, message: "test-proporcion: n debe ser >= 1.")
    (float(exitos) / float(n), int(n))
  } else if p-hat != none and n != none {
    assert(int(n) >= 1, message: "test-proporcion: n debe ser >= 1.")
    (float(p-hat), int(n))
  } else {
    panic("test-proporcion: pasá `datos` (0/1), o `exitos` + `n`, o `p-hat` + `n`.")
  }

  let se = calc.sqrt(p0 * (1.0 - p0) / float(nn))
  let z = (ph - p0) / se

  let p-valor = if alt == "!=" {
    2.0 * (1.0 - normal-cdf(calc.abs(z)))
  } else if alt == ">" {
    1.0 - normal-cdf(z)
  } else {
    normal-cdf(z)
  }

  let critico = if alt == "!=" {
    let c = normal-cuantil(1.0 - alpha / 2.0)
    (-c, c)
  } else if alt == ">" {
    normal-cuantil(1.0 - alpha)
  } else {
    normal-cuantil(alpha)
  }

  let rechaza = p-valor <= alpha
  (
    nombre: "Test Z para una proporción",
    parametro: $p$,
    h0: p0,
    alternativa: alt,
    alpha: alpha,
    estadistico: z,
    distribucion: $Normal(0, 1)$,
    gl: none,
    p-valor: p-valor,
    critico: critico,
    rechaza: rechaza,
    decision: if rechaza { "Rechaza H0" } else { "No rechaza H0" },
    estimador: ph,
    error-estandar: se,
    n: nn,
  )
}

// 3.4 Test Chi-cuadrado para una varianza (población normal)
// Podés pasar `sigma0` (desvío bajo H0) o `sigma0-cuad` (varianza bajo H0).
#let test-chi2-varianza(
  datos: none,
  s: none,
  s2: none,
  n: none,
  sigma0: none,
  sigma0-cuad: none,
  alpha: 0.05,
  alternativa: "!=",
) = {
  let alpha = _validar-alpha(alpha)
  let alt = _normalizar-alternativa(alternativa)
  let var0 = if sigma0-cuad != none {
    float(sigma0-cuad)
  } else if sigma0 != none {
    float(sigma0) * float(sigma0)
  } else {
    panic("test-chi2-varianza: pasá `sigma0` o `sigma0-cuad`.")
  }
  assert(var0 > 0.0, message: "test-chi2-varianza: la varianza bajo H0 debe ser > 0.")

  let (var-m, nn) = if datos != none {
    assert(datos.len() >= 2, message: "test-chi2-varianza: se requieren al menos 2 datos.")
    (varianza-muestral(datos), datos.len())
  } else if s2 != none and n != none {
    (float(s2), int(n))
  } else if s != none and n != none {
    (float(s) * float(s), int(n))
  } else {
    panic("test-chi2-varianza: pasá `datos`, o bien `s`/`s2` junto con `n`.")
  }
  assert(nn >= 2, message: "test-chi2-varianza: se requiere n >= 2.")

  let gl = nn - 1
  let chi2-obs = float(gl) * var-m / var0
  let cdf-obs = chi2-cdf(chi2-obs, gl)

  let p-valor = if alt == "!=" {
    calc.min(1.0, 2.0 * calc.min(cdf-obs, 1.0 - cdf-obs))
  } else if alt == ">" {
    1.0 - cdf-obs
  } else {
    cdf-obs
  }

  let critico = if alt == "!=" {
    (chi2-cuantil(alpha / 2.0, gl), chi2-cuantil(1.0 - alpha / 2.0, gl))
  } else if alt == ">" {
    chi2-cuantil(1.0 - alpha, gl)
  } else {
    chi2-cuantil(alpha, gl)
  }

  let rechaza = p-valor <= alpha
  (
    nombre: "Test Chi-cuadrado para una varianza",
    parametro: $sigma^2$,
    h0: var0,
    alternativa: alt,
    alpha: alpha,
    estadistico: chi2-obs,
    distribucion: $chi_(#gl)^2$,
    gl: gl,
    p-valor: p-valor,
    critico: critico,
    rechaza: rechaza,
    decision: if rechaza { "Rechaza H0" } else { "No rechaza H0" },
    estimador: var-m,
    error-estandar: none,
    n: nn,
  )
}

// 3.5 Test t apareado (diferencias D_i = A_i - B_i)
#let test-t-apareado(
  datos-a: none,
  datos-b: none,
  diferencias: none,
  d-bar: none,
  s-d: none,
  n: none,
  mu0: 0.0,
  alpha: 0.05,
  alternativa: "!=",
) = {
  let difs = if diferencias != none {
    diferencias
  } else if datos-a != none and datos-b != none {
    assert(datos-a.len() == datos-b.len(), message: "test-t-apareado: `datos-a` y `datos-b` deben tener el mismo tamaño.")
    range(0, datos-a.len()).map(i => float(datos-a.at(i)) - float(datos-b.at(i)))
  } else {
    none
  }

  let res = test-t-media(
    datos: difs,
    xbar: d-bar,
    s: s-d,
    n: n,
    mu0: mu0,
    alpha: alpha,
    alternativa: alternativa,
  )
  (
    ..res,
    nombre: "Test t para muestras apareadas",
    parametro: $mu_D$,
  )
}

// 3.6 Test t para dos muestras independientes (pooled si varianzas-iguales: true, Welch si false)
#let test-t-dos-muestras(
  datos-a: none,
  datos-b: none,
  xbar-a: none,
  s-a: none,
  n-a: none,
  xbar-b: none,
  s-b: none,
  n-b: none,
  delta0: 0.0,
  varianzas-iguales: true,
  alpha: 0.05,
  alternativa: "!=",
) = {
  let alpha = _validar-alpha(alpha)
  let alt = _normalizar-alternativa(alternativa)
  let ma = _resolver-muestra(datos-a, xbar-a, s-a, n-a, requiere-s: true)
  let mb = _resolver-muestra(datos-b, xbar-b, s-b, n-b, requiere-s: true)
  assert(ma.n >= 2 and mb.n >= 2, message: "test-t-dos-muestras: se requiere n >= 2 en ambos grupos.")

  let va = ma.s * ma.s
  let vb = mb.s * mb.s
  let na = float(ma.n)
  let nb = float(mb.n)
  let dif = ma.xbar - mb.xbar

  let (se, gl, titulo-test) = if varianzas-iguales {
    let gl-p = ma.n + mb.n - 2
    let sp2 = ((na - 1.0) * va + (nb - 1.0) * vb) / float(gl-p)
    let se-p = calc.sqrt(sp2 * (1.0 / na + 1.0 / nb))
    (se-p, gl-p, "Test t para 2 muestras (varianzas iguales)")
  } else {
    let t1 = va / na
    let t2 = vb / nb
    let se-w = calc.sqrt(t1 + t2)
    let gl-w = calc.pow(t1 + t2, 2) / (calc.pow(t1, 2) / (na - 1.0) + calc.pow(t2, 2) / (nb - 1.0))
    (se-w, gl-w, "Test t de Welch (2 muestras)")
  }

  let t-obs = (dif - float(delta0)) / se
  let p-valor = if alt == "!=" {
    2.0 * (1.0 - t-cdf(calc.abs(t-obs), gl))
  } else if alt == ">" {
    1.0 - t-cdf(t-obs, gl)
  } else {
    t-cdf(t-obs, gl)
  }

  let critico = if alt == "!=" {
    let c = t-cuantil(1.0 - alpha / 2.0, gl)
    (-c, c)
  } else if alt == ">" {
    t-cuantil(1.0 - alpha, gl)
  } else {
    t-cuantil(alpha, gl)
  }

  let rechaza = p-valor <= alpha
  let gl-fmt = _fmt-num(gl, decimales: 2)
  (
    nombre: titulo-test,
    parametro: $mu_A - mu_B$,
    h0: float(delta0),
    alternativa: alt,
    alpha: alpha,
    estadistico: t-obs,
    distribucion: $t_(#gl-fmt)$,
    gl: gl,
    p-valor: p-valor,
    critico: critico,
    rechaza: rechaza,
    decision: if rechaza { "Rechaza H0" } else { "No rechaza H0" },
    estimador: dif,
    error-estandar: se,
    n: (ma.n, mb.n),
  )
}

// 3.7 Test Z para diferencia de dos proporciones (A/B test)
#let test-z-dos-proporciones(
  datos-a: none,
  datos-b: none,
  exitos-a: none,
  p-a: none,
  n-a: none,
  exitos-b: none,
  p-b: none,
  n-b: none,
  alpha: 0.05,
  alternativa: "!=",
  pooled: true,
) = {
  let alpha = _validar-alpha(alpha)
  let alt = _normalizar-alternativa(alternativa)

  let resolver-prop(datos, ex, ph, nn, nombre) = {
    if datos != none {
      let n-val = datos.len()
      let e-val = datos.fold(0.0, (acc, x) => acc + float(x))
      (p: e-val / float(n-val), ex: e-val, n: n-val)
    } else if ex != none and nn != none {
      (p: float(ex) / float(nn), ex: float(ex), n: int(nn))
    } else if ph != none and nn != none {
      (p: float(ph), ex: float(ph) * float(nn), n: int(nn))
    } else {
      panic("test-z-dos-proporciones: faltan datos para el grupo " + nombre + ".")
    }
  }

  let ga = resolver-prop(datos-a, exitos-a, p-a, n-a, "A")
  let gb = resolver-prop(datos-b, exitos-b, p-b, n-b, "B")
  let dif = ga.p - gb.p

  let se = if pooled {
    let p-pool = (ga.ex + gb.ex) / float(ga.n + gb.n)
    calc.sqrt(p-pool * (1.0 - p-pool) * (1.0 / float(ga.n) + 1.0 / float(gb.n)))
  } else {
    calc.sqrt(ga.p * (1.0 - ga.p) / float(ga.n) + gb.p * (1.0 - gb.p) / float(gb.n))
  }

  let z = dif / se
  let p-valor = if alt == "!=" {
    2.0 * (1.0 - normal-cdf(calc.abs(z)))
  } else if alt == ">" {
    1.0 - normal-cdf(z)
  } else {
    normal-cdf(z)
  }

  let critico = if alt == "!=" {
    let c = normal-cuantil(1.0 - alpha / 2.0)
    (-c, c)
  } else if alt == ">" {
    normal-cuantil(1.0 - alpha)
  } else {
    normal-cuantil(alpha)
  }

  let rechaza = p-valor <= alpha
  (
    nombre: "Test Z para dos proporciones",
    parametro: $p_A - p_B$,
    h0: 0.0,
    alternativa: alt,
    alpha: alpha,
    estadistico: z,
    distribucion: $Normal(0, 1)$,
    gl: none,
    p-valor: p-valor,
    critico: critico,
    rechaza: rechaza,
    decision: if rechaza { "Rechaza H0" } else { "No rechaza H0" },
    estimador: dif,
    error-estandar: se,
    n: (ga.n, gb.n),
  )
}

// -----------------------------------------------------------------------------
// 4. HELPER VISUAL PARA MOSTRAR EL RESULTADO DE UN TEST
// -----------------------------------------------------------------------------

#let mostrar-test(res, decimales: 4) = {
  let alt-simb = if res.alternativa == "!=" { $!=$ } else if res.alternativa == ">" { $>$ } else { $<$ }
  let color-badge = if res.rechaza { rgb("#c53030") } else { color-solucion }
  let fondo-badge = if res.rechaza { rgb("#fff5f5") } else { color-respuesta-fondo }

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
      text(size: 10pt, weight: "bold", fill: color-primario)[#res.nombre],
      box(
        fill: fondo-badge,
        stroke: 0.7pt + color-badge,
        inset: (x: 7pt, y: 2.5pt),
        radius: 3pt,
        text(size: 8.5pt, weight: "bold", fill: color-badge)[#res.decision],
      ),
    )
    #v(0.35em)
    #set text(size: 9.2pt)
    #grid(
      columns: (auto, 1fr, auto, 1fr),
      column-gutter: 8pt,
      row-gutter: 5pt,
      [*Hipótesis:*],
      [$H_0 : #res.parametro = #_fmt-num(res.h0, decimales: decimales)$ vs $H_1 : #res.parametro #alt-simb #_fmt-num(res.h0, decimales: decimales)$],
      [*Nivel:*],
      [$alpha = #_fmt-num(res.alpha, decimales: decimales)$],
      [*Estadístico:*],
      [$#_fmt-num(res.estadistico, decimales: decimales)$ (#res.distribucion)],
      [*p-valor:*],
      [$#_fmt-num(res.p-valor, decimales: decimales)$],
      [*Valor crítico:*],
      [#if type(res.critico) == array [
        $#_fmt-num(res.critico.at(0), decimales: decimales)$ y $#_fmt-num(res.critico.at(1), decimales: decimales)$
      ] else [
        $#_fmt-num(res.critico, decimales: decimales)$
      ]],
      [*Estimador:*],
      [$#_fmt-num(res.estimador, decimales: decimales)$],
    )
  ]
}

// -----------------------------------------------------------------------------
// 5. SIMULACIÓN MONTE CARLO DE P-VALORES (PRNG DETERMINISTA EN TYPST PURO)
// -----------------------------------------------------------------------------

// Generador congruencial lineal de 32 bits (no desborda int64 de Typst)
#let _lcg-siguiente(estado) = {
  let mod = 4294967296 // 2^32
  let nuevo = calc.rem(1664525 * estado + 1013904223, mod)
  if nuevo < 0 { nuevo += mod }
  let u = (float(nuevo) + 0.5) / float(mod)
  (estado: nuevo, u: u)
}

// Genera una muestra sintética de tamaño n y devuelve (estado, muestra)
#let _generar-muestra(estado, n, generador, params) = {
  let est = estado
  let muestra = ()
  if generador == "normal" {
    let mu = float(params.at("mu", default: 0.0))
    let sigma = float(params.at("sigma", default: 1.0))
    let i = 0
    while i < n {
      let r1 = _lcg-siguiente(est)
      let r2 = _lcg-siguiente(r1.estado)
      est = r2.estado
      let rad = calc.sqrt(-2.0 * calc.ln(r1.u))
      let ang = 2.0 * calc.pi * r2.u
      muestra.push(mu + sigma * rad * calc.cos(ang))
      i += 1
      if i < n {
        muestra.push(mu + sigma * rad * calc.sin(ang))
        i += 1
      }
    }
  } else if generador == "uniforme" {
    let a = float(params.at("a", default: 0.0))
    let b = float(params.at("b", default: 1.0))
    for _ in range(0, n) {
      let r = _lcg-siguiente(est)
      est = r.estado
      muestra.push(a + (b - a) * r.u)
    }
  } else if generador == "bernoulli" {
    let p = float(params.at("p", default: 0.5))
    for _ in range(0, n) {
      let r = _lcg-siguiente(est)
      est = r.estado
      muestra.push(if r.u < p { 1.0 } else { 0.0 })
    }
  } else if type(generador) == function {
    let us = ()
    for _ in range(0, n) {
      let r = _lcg-siguiente(est)
      est = r.estado
      us.push(r.u)
    }
    muestra = generador(us)
  } else {
    panic("simular-pvalores: generador desconocido `" + str(generador) + "`. Usá \"normal\", \"uniforme\", \"bernoulli\" o una función.")
  }
  (estado: est, muestra: muestra)
}

// Corre `instancias` (M) simulaciones Monte Carlo, aplica el test en cada instancia
// y devuelve un diccionario (variable separada) listo para analizar o graficar.
//
// Parámetros:
//   instancias: cantidad de corridas Monte Carlo M (default 500)
//   n: tamaño de cada muestra (default 10)
//   generador: "normal", "uniforme", "bernoulli" o función `us => muestra`
//   params: diccionario de parámetros del generador (ej. (mu: 0, sigma: 1))
//   test: "t-media", "z-media", "proporcion", "chi2-varianza" (o pasar `test-fn: muestra => dict`)
//   mu0, sigma, p0, sigma0: parámetros de H0 según el test elegido
//   alternativa: "!=", ">", "<"
//   alpha: nivel de significación (tolerancia)
//   seed: semilla entera para reproducibilidad
#let simular-pvalores(
  instancias: 500,
  n: 10,
  generador: "normal",
  params: (mu: 0.0, sigma: 1.0),
  test: "t-media",
  test-fn: none,
  mu0: 0.0,
  sigma: 1.0,
  p0: 0.5,
  sigma0: 1.0,
  alternativa: "!=",
  alpha: 0.05,
  seed: 42,
) = {
  let alpha = _validar-alpha(alpha)
  assert(int(instancias) >= 1, message: "simular-pvalores: `instancias` debe ser >= 1.")
  assert(int(n) >= 2, message: "simular-pvalores: `n` debe ser >= 2.")

  let est = calc.rem(int(seed) * 2654435761 + 1013904223, 4294967296)
  if est < 0 { est += 4294967296 }

  let p-valores = ()
  let estadisticos = ()
  let rechazos = 0

  for _ in range(0, int(instancias)) {
    let gen = _generar-muestra(est, int(n), generador, params)
    est = gen.estado
    let muestra = gen.muestra

    let res = if test-fn != none {
      test-fn(muestra)
    } else if test == "t-media" {
      test-t-media(datos: muestra, mu0: mu0, alpha: alpha, alternativa: alternativa)
    } else if test == "z-media" {
      test-z-media(datos: muestra, mu0: mu0, sigma: sigma, alpha: alpha, alternativa: alternativa)
    } else if test == "proporcion" {
      test-proporcion(datos: muestra, p0: p0, alpha: alpha, alternativa: alternativa)
    } else if test == "chi2-varianza" {
      test-chi2-varianza(datos: muestra, sigma0: sigma0, alpha: alpha, alternativa: alternativa)
    } else {
      panic("simular-pvalores: test desconocido `" + str(test) + "`. Usá \"t-media\", \"z-media\", \"proporcion\", \"chi2-varianza\" o `test-fn`.")
    }

    p-valores.push(res.p-valor)
    estadisticos.push(res.estadistico)
    if res.p-valor <= alpha {
      rechazos += 1
    }
  }

  (
    p-valores: p-valores,
    estadisticos: estadisticos,
    tasa-rechazo: float(rechazos) / float(instancias),
    rechazos: rechazos,
    instancias: int(instancias),
    n: int(n),
    alpha: alpha,
    alternativa: _normalizar-alternativa(alternativa),
    seed: int(seed),
  )
}

// -----------------------------------------------------------------------------
// 6. GRÁFICO DE DISTRIBUCIÓN DE P-VALORES (HISTOGRAMA MONTE CARLO)
// -----------------------------------------------------------------------------
// Acepta en `fuente` tanto el diccionario devuelto por `simular-pvalores(...)`
// como un array directo de p-valores en [0, 1].
#let grafico-pvalores(
  fuente,
  bins: 20,
  alpha: auto,
  densidad: true,
  mostrar-uniforme: true,
  mostrar-alpha: true,
  mostrar-tasa-rechazo: true,
  titulo: none,
  ancho: 10.5cm,
  alto: 5.0cm,
  etiqueta-x: [p-valor],
  etiqueta-y: auto,
  color: color-acento,
  color-rechazo: rgb("#c53030"),
) = {
  let (pvals, alfa-val) = if type(fuente) == dictionary {
    (
      fuente.p-valores,
      if alpha == auto { float(fuente.at("alpha", default: 0.05)) } else { float(alpha) },
    )
  } else if type(fuente) == array {
    (
      fuente.map(v => float(v)),
      if alpha == auto { 0.05 } else { float(alpha) },
    )
  } else {
    panic("grafico-pvalores: `fuente` debe ser el diccionario de `simular-pvalores` o un array de p-valores.")
  }

  let m-total = pvals.len()
  assert(m-total > 0, message: "grafico-pvalores: la lista de p-valores está vacía.")
  let k-bins = int(bins)
  assert(k-bins >= 2, message: "grafico-pvalores: `bins` debe ser >= 2.")

  // Contar frecuencias por bin en [0, 1]
  let ancho-bin = 1.0 / float(k-bins)
  let conteos = (0,) * k-bins
  let rechazos = 0
  for pv in pvals {
    let p-clamped = calc.max(0.0, calc.min(1.0, float(pv)))
    if p-clamped <= alfa-val { rechazos += 1 }
    let idx = int(calc.floor(p-clamped * float(k-bins)))
    if idx >= k-bins { idx = k-bins - 1 }
    conteos.at(idx) = conteos.at(idx) + 1
  }

  let tasa-rech = float(rechazos) / float(m-total)

  // Alturas (densidad o frecuencia relativa)
  let alturas = conteos.map(c => {
    if densidad {
      float(c) / (float(m-total) * ancho-bin)
    } else {
      float(c) / float(m-total)
    }
  })

  let max-h = calc.max(..alturas)
  let ref-unif = if densidad { 1.0 } else { ancho-bin }
  let y-max = calc.max(max-h, if mostrar-uniforme { ref-unif } else { 0.0 }) * 1.15
  if y-max <= 0.0 { y-max = 1.0 }

  let etiq-y = if etiqueta-y != auto {
    etiqueta-y
  } else if densidad {
    [Densidad]
  } else {
    [Frec. rel.]
  }

  let pad-l = 1.15cm
  let pad-r = 0.75cm
  let pad-t = if titulo != none { 0.85cm } else { 0.55cm }
  let pad-b = 0.9cm

  let px(x) = pad-l + float(x) * ancho
  let py(y) = pad-t + (1.0 - float(y) / y-max) * alto

  let ticks-x = (0.0, 0.2, 0.4, 0.6, 0.8, 1.0)
  let n-ticks-y = 4
  let ticks-y = range(0, n-ticks-y + 1).map(i => y-max * float(i) / float(n-ticks-y))

  align(center)[
    #box(width: pad-l + ancho + pad-r, height: pad-t + alto + pad-b)[
      // Título opcional
      #if titulo != none {
        place(
          top + left,
          dx: pad-l,
          dy: 0pt,
          box(width: ancho, align(center, text(size: 9.5pt, weight: "bold", fill: color-primario)[#titulo])),
        )
      }

      // Barras del histograma
      #for i in range(0, k-bins) {
        let x0 = float(i) * ancho-bin
        let x1 = float(i + 1) * ancho-bin
        let h = alturas.at(i)
        if h > 0.0 {
          let es-rechazo = mostrar-alpha and (x1 <= alfa-val + 1e-9)
          let c-barra = if es-rechazo { color-rechazo } else { color }
          let y-top = py(h)
          let y-bot = py(0.0)
          place(
            top + left,
            dx: px(x0) + 0.4pt,
            dy: y-top,
            rect(
              width: calc.max(0.5pt, px(x1) - px(x0) - 0.8pt),
              height: calc.max(0.5pt, y-bot - y-top),
              fill: c-barra.lighten(55%),
              stroke: 0.6pt + c-barra,
            ),
          )
        }
      }

      // Referencia teórica Unif(0, 1) bajo H0
      #if mostrar-uniforme and ref-unif <= y-max {
        place(
          top + left,
          line(
            start: (px(0.0), py(ref-unif)),
            end: (px(1.0), py(ref-unif)),
            stroke: (paint: color-primario, thickness: 0.9pt, dash: "dashed"),
          ),
        )
        place(
          top + left,
          dx: px(1.0) - 44pt,
          dy: py(ref-unif) - 10pt,
          text(size: 7.2pt, fill: color-primario)[$Unif(0, 1)$],
        )
      }

      // Línea vertical de significación alpha
      #if mostrar-alpha and alfa-val > 0.0 and alfa-val < 1.0 {
        place(
          top + left,
          line(
            start: (px(alfa-val), py(0.0)),
            end: (px(alfa-val), py(y-max)),
            stroke: (paint: color-rechazo, thickness: 0.95pt, dash: "dashed"),
          ),
        )
        place(
          top + left,
          dx: px(alfa-val) + 3pt,
          dy: py(y-max) + 2pt,
          text(size: 7.5pt, weight: "bold", fill: color-rechazo)[$alpha = #_fmt-num(alfa-val, decimales: 3)$],
        )
      }

      // Recuadro con tasa empírica de rechazo
      #if mostrar-tasa-rechazo {
        place(
          top + left,
          dx: px(1.0) - 108pt,
          dy: py(y-max) + 2pt,
          box(
            width: 106pt,
            fill: white.transparentize(15%),
            stroke: 0.5pt + color-borde-ej,
            radius: 2.5pt,
            inset: (x: 4pt, y: 2.5pt),
            align(right, text(size: 7.2pt, fill: luma(50))[
              $M = #m-total$ #h(0.4em) $hat(P)(p <= alpha) = #_fmt-num(tasa-rech, decimales: 3)$
            ]),
          ),
        )
      }

      // Ejes coordenados
      #place(top + left, line(start: (px(0.0), py(0.0)), end: (px(1.0), py(0.0)), stroke: 0.8pt + luma(60)))
      #place(top + left, line(start: (px(0.0), py(0.0)), end: (px(0.0), py(y-max)), stroke: 0.8pt + luma(60)))

      // Ticks y etiquetas eje X
      #for xv in ticks-x {
        place(top + left, line(
          start: (px(xv), py(0.0) - 2.2pt),
          end: (px(xv), py(0.0) + 2.2pt),
          stroke: 0.7pt + luma(80),
        ))
        place(
          top + left,
          dx: px(xv) - 12pt,
          dy: py(0.0) + 4pt,
          box(width: 24pt, align(center, text(size: 8pt)[#_fmt-num(xv, decimales: 2)])),
        )
      }
      #place(
        top + left,
        dx: pad-l,
        dy: py(0.0) + 15pt,
        box(width: ancho, align(center, text(size: 8.5pt)[#etiqueta-x])),
      )

      // Ticks y etiquetas eje Y
      #for yv in ticks-y {
        let ypos = py(yv)
        place(top + left, line(
          start: (px(0.0) - 2.2pt, ypos),
          end: (px(0.0) + 2.2pt, ypos),
          stroke: 0.7pt + luma(80),
        ))
        place(
          top + left,
          dx: px(0.0) - 31pt,
          dy: ypos - 4.2pt,
          box(width: 26pt, align(right, text(size: 7.8pt)[#_fmt-num(yv, decimales: 2)])),
        )
      }
      #place(
        top + left,
        dx: 2pt,
        dy: py(y-max) - 12pt,
        text(size: 8pt)[#etiq-y],
      )
    ]
  ]
}
