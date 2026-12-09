#import "template.typ": *

#show: guia.with(
  titulo: "Distribuciones de Probabilidad y Equivalencias",
)

// Helper local para fichas limpias de cada distribución
#let dist(
  nombre,
  notacion,
  parametros: none,
  soporte: none,
  funcion-etiqueta: "fdp",
  funcion: none,
  fda: none,
  esperanza: none,
  varianza: none,
  nota-uso: none,
) = {
  v(0.45em, weak: true)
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
    inset: (x: 11pt, y: 8.5pt),
  )[
    #grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      text(size: 11pt, weight: "bold", fill: color-primario)[#nombre],
      box(
        fill: white,
        stroke: 0.6pt + color-borde-ej,
        inset: (x: 7pt, y: 2.5pt),
        radius: 3pt,
        notacion,
      ),
    )
    #v(0.35em)
    #set text(size: 9.8pt)
    #grid(
      columns: (auto, 1fr),
      column-gutter: 10pt,
      row-gutter: 8.5pt,
      if parametros != none [*Parámetros:*], if parametros != none [#parametros],
      if soporte != none [*Soporte:*], if soporte != none [#soporte],
      if funcion != none [*#funcion-etiqueta:*], if funcion != none [#funcion],
      if fda != none [*fda:*], if fda != none [#fda],
      [*Propiedades:*], [$Esp(X) = #esperanza$, #h(1.2em) $Var(X) = #varianza$],
    )
    #if nota-uso != none [
      #v(0.25em)
      #text(size: 9pt, style: "italic", fill: color-texto-suave)[#nota-uso]
    ]
  ]
}

// =============================================================================
// 1. DISTRIBUCIONES DISCRETAS
// =============================================================================
= Distribuciones Discretas

Una variable aleatoria discreta $X$ toma valores en un conjunto finito o numerable $cal(X)$ y queda caracterizada por su *función de probabilidad puntual* (fpp / fmp) $p_X (x) = Prob(X = x)$, tal que $p_X (x) >= 0$ y $sum_(x in cal(X)) p_X (x) = 1$.

#dist(
  "Uniforme discreta",
  $X tilde Unif{a, dots, b}$,
  parametros: [$a, b in ZZ$ con $a <= b$, $n = b - a + 1$],
  soporte: [$x in {a, a + 1, dots, b}$],
  funcion-etiqueta: "fpp",
  funcion: [$p_X (x) = display(1 / n)$],
  fda: [$F_X (x) = display((floor(x) - a + 1) / n)$ para $a <= x <= b$],
  esperanza: $(a + b) / 2$,
  varianza: $(n^2 - 1) / 12$,
  nota-uso: [Todos los resultados posibles son equiprobables (ej.: dado equilibrado con $a = 1, b = 6$).],
)

#dist(
  "Bernoulli",
  $X tilde Bern(p)$,
  parametros: [$p in [0, 1]$ (probabilidad de éxito)],
  soporte: [$x in {0, 1}$],
  funcion-etiqueta: "fpp",
  funcion: [$p_X (x) = p^x (1 - p)^(1 - x)$],
  esperanza: $p$,
  varianza: $p (1 - p)$,
  nota-uso: [Modela un único ensayo con dos resultados posibles: éxito ($1$) o fracaso ($0$).],
)

#dist(
  "Binomial",
  $X tilde Bin(n, p)$,
  parametros: [$n in NN$ (cantidad de ensayos), $p in [0, 1]$],
  soporte: [$x in {0, 1, dots, n}$],
  funcion-etiqueta: "fpp",
  funcion: [$p_X (x) = comb(n, x) p^x (1 - p)^(n - x)$],
  esperanza: $n p$,
  varianza: $n p (1 - p)$,
  nota-uso: [Número de éxitos en $n$ ensayos de Bernoulli independientes con la misma probabilidad $p$.],
)

#dist(
  "Geométrica",
  $X tilde Geom(p)$,
  parametros: [$p in (0, 1]$],
  soporte: [$x in {1, 2, 3, dots}$ (número de ensayos hasta el primer éxito)],
  funcion-etiqueta: "fpp",
  funcion: [$p_X (x) = (1 - p)^(x - 1) p$],
  fda: [$F_X (x) = 1 - (1 - p)^(floor(x))$ para $x >= 1$],
  esperanza: $1 / p$,
  varianza: $(1 - p) / p^2$,
  nota-uso: [Única distribución discreta con *falta de memoria*. Si se define $Y = X - 1$ (fracasos antes del primer éxito, $y in {0, 1, dots}$), entonces $p_Y (y) = (1 - p)^y p$ y $Esp(Y) = (1 - p) / p$.],
)

#dist(
  "Binomial Negativa",
  $X tilde BinNeg(r, p)$,
  parametros: [$r in NN$ (éxitos buscados), $p in (0, 1]$],
  soporte: [$x in {r, r + 1, r + 2, dots}$ (ensayos hasta el $r$-ésimo éxito)],
  funcion-etiqueta: "fpp",
  funcion: [$p_X (x) = comb(x - 1, r - 1) p^r (1 - p)^(x - r)$],
  esperanza: $r / p$,
  varianza: $(r (1 - p)) / p^2$,
  nota-uso: [Si se cuenta el número de *fracasos* $Y = X - r in {0, 1, dots}$ antes del $r$-ésimo éxito, $p_Y (y) = comb(y + r - 1, y) p^r (1 - p)^y$ y $Esp(Y) = r (1 - p) / p$.],
)

#dist(
  "Hipergeométrica",
  $X tilde Hiper(N, K, n)$,
  parametros: [$N in NN$ (población), $K in {0, dots, N}$ (éxitos en población), $n in {0, dots, N}$ (muestra)],
  soporte: [$x in {max(0, n - (N - K)), dots, min(n, K)}$],
  funcion-etiqueta: "fpp",
  funcion: [$p_X (x) = display((comb(K, x) comb(N - K, n - x)) / comb(N, n))$],
  esperanza: $n K / N$,
  varianza: $n (K / N) (1 - K / N) ((N - n) / (N - 1))$,
  nota-uso: [Número de éxitos al extraer $n$ elementos *sin reposición* de una población finita de tamaño $N$.],
)

#dist(
  "Poisson",
  $X tilde Poi(lambda)$,
  parametros: [$lambda > 0$ (tasa media de ocurrencias)],
  soporte: [$x in {0, 1, 2, dots}$],
  funcion-etiqueta: "fpp",
  funcion: [$p_X (x) = display((e^(-lambda) lambda^x) / x!)$],
  esperanza: $lambda$,
  varianza: $lambda$,
  nota-uso: [Número de eventos independientes que ocurren en un intervalo fijo de tiempo o espacio a tasa constante $lambda$.],
)

// =============================================================================
// 2. DISTRIBUCIONES CONTINUAS
// =============================================================================
= Distribuciones Continuas

Una variable aleatoria continua $X$ posee una *función de densidad de probabilidad* (fdp) $f_X (x) >= 0$ tal que $integral_(-infinity)^infinity f_X (x) dd(x) = 1$ y $F_X (x) = Prob(X <= x) = integral_(-infinity)^x f_X (t) dd(t)$.

#dist(
  "Uniforme continua",
  $X tilde Unif(a, b)$,
  parametros: [$a, b in RR$ con $a < b$],
  soporte: [$x in [a, b]$],
  funcion: [$f_X (x) = display(1 / (b - a)) ind_([a, b])(x)$],
  fda: [$F_X (x) = display((x - a) / (b - a))$ para $a <= x <= b$],
  esperanza: $(a + b) / 2$,
  varianza: $(b - a)^2 / 12$,
  nota-uso: [Densidad constante en el intervalo $[a, b]$. El caso $Unif(0, 1)$ es la base para la simulación por transformación inversa.],
)

#dist(
  "Exponencial",
  $X tilde Exp(lambda)$,
  parametros: [$lambda > 0$ (tasa o _rate_)],
  soporte: [$x in [0, infinity)$],
  funcion: [$f_X (x) = lambda e^(-lambda x) ind_([0, infinity))(x)$],
  fda: [$F_X (x) = (1 - e^(-lambda x)) ind_([0, infinity))(x)$],
  esperanza: $1 / lambda$,
  varianza: $1 / lambda^2$,
  nota-uso: [Tiempo entre eventos de un proceso de Poisson de tasa $lambda$. Única distribución continua con *falta de memoria*: $Prob(X > t + s given X > t) = Prob(X > s)$. En parametrización de escala $beta = 1/lambda$, $Esp(X) = beta$.],
)

#dist(
  "Gamma",
  $X tilde GammaDist(alpha, beta)$,
  parametros: [$alpha > 0$ (forma), $beta > 0$ (tasa / _rate_)],
  soporte: [$x in (0, infinity)$],
  funcion: [$f_X (x) = display(beta^alpha / Gamma(alpha) x^(alpha - 1) e^(-beta x)) ind_((0, infinity))(x)$],
  esperanza: $alpha / beta$,
  varianza: $alpha / beta^2$,
  nota-uso: [Atención a las dos parametrizaciones: en *forma-escala* $(a, b)$ con $b = 1/beta$ (Casella & Berger, Guía 6), $f_X (x) = x^(a - 1) e^(-x/b) / (Gamma(a) b^a)$, $Esp(X) = a b$ y $Var(X) = a b^2$.],
)

#dist(
  "Beta",
  $X tilde BetaDist(alpha, beta)$,
  parametros: [$alpha > 0$, $beta > 0$ (parámetros de forma)],
  soporte: [$x in (0, 1)$],
  funcion: [$f_X (x) = display(Gamma(alpha + beta) / (Gamma(alpha) Gamma(beta)) x^(alpha - 1) (1 - x)^(beta - 1)) ind_((0, 1))(x)$],
  esperanza: $alpha / (alpha + beta)$,
  varianza: $(alpha beta) / ((alpha + beta)^2 (alpha + beta + 1))$,
  nota-uso: [Modela proporciones o probabilidades en $(0, 1)$; es la distribución conjugada a priori de la Binomial/Bernoulli.],
)

#dist(
  "Normal (Gaussiana)",
  $X tilde Normal(mu, sigma^2)$,
  parametros: [$mu in RR$ (media), $sigma^2 > 0$ (varianza)],
  soporte: [$x in RR$],
  funcion: [$f_X (x) = display(1 / sqrt(2 pi sigma^2) exp(-(x - mu)^2 / (2 sigma^2)))$],
  fda: [$F_X (x) = Phi((x - mu) / sigma)$, donde $Phi$ es la fda de $Normal(0, 1)$],
  esperanza: $mu$,
  varianza: $sigma^2$,
  nota-uso: [Distribución límite del Teorema Central del Límite. Estandarización: $Z = (X - mu) / sigma tilde Normal(0, 1)$.],
)

#dist(
  "Log-normal",
  $X tilde op("LogNormal")(mu, sigma^2)$,
  parametros: [$mu in RR$, $sigma^2 > 0$ (media y varianza de $ln X$)],
  soporte: [$x in (0, infinity)$],
  funcion: [$f_X (x) = display(1 / (x sqrt(2 pi sigma^2)) exp(-(ln x - mu)^2 / (2 sigma^2))) ind_((0, infinity))(x)$],
  esperanza: $e^(mu + sigma^2 / 2)$,
  varianza: $(e^(sigma^2) - 1) e^(2 mu + sigma^2)$,
  nota-uso: [Modela magnitudes positivas asimétricas producto de muchos factores positivos independientes ($ln X tilde Normal(mu, sigma^2)$).],
)

#dist(
  "Chi-cuadrado",
  $X tilde chi_k^2$,
  parametros: [$k in NN$ (grados de libertad)],
  soporte: [$x in (0, infinity)$],
  funcion: [$f_X (x) = display(1 / (2^(k / 2) Gamma(k / 2)) x^(k / 2 - 1) e^(-x / 2)) ind_((0, infinity))(x)$],
  esperanza: $k$,
  varianza: $2 k$,
  nota-uso: [Distribución de la suma de $k$ normales estándar independientes al cuadrado; clave en varianza muestral, bondad de ajuste y tests de cociente de verosimilitud.],
)

#dist(
  "t de Student",
  $X tilde t_nu$,
  parametros: [$nu > 0$ (grados de libertad)],
  soporte: [$x in RR$],
  funcion: [$f_X (x) = display(Gamma((nu + 1) / 2) / (sqrt(nu pi) Gamma(nu / 2)) (1 + x^2 / nu)^(-(nu + 1) / 2))$],
  esperanza: [$0$ (si $nu > 1$)],
  varianza: [$display(nu / (nu - 2))$ (si $nu > 2$)],
  nota-uso: [Simétrica alrededor de $0$ con colas más pesadas que $Normal(0, 1)$. Aparece en intervalos de confianza y tests para la media con varianza desconocida.],
)

#dist(
  "F de Fisher–Snedecor",
  $X tilde F_(d_1, d_2)$,
  parametros: [$d_1, d_2 > 0$ (grados de libertad del numerador y denominador)],
  soporte: [$x in (0, infinity)$],
  funcion: [$f_X (x) = display((Gamma((d_1 + d_2) / 2) / (Gamma(d_1 / 2) Gamma(d_2 / 2))) (d_1 / d_2)^(d_1 / 2) x^(d_1 / 2 - 1) (1 + (d_1 / d_2) x)^(-(d_1 + d_2) / 2))$],
  esperanza: [$display(d_2 / (d_2 - 2))$ (si $d_2 > 2$)],
  varianza: [$display((2 d_2^2 (d_1 + d_2 - 2)) / (d_1 (d_2 - 2)^2 (d_2 - 4)))$ (si $d_2 > 4$)],
  nota-uso: [Cociente de dos $chi^2$ independientes divididas por sus grados de libertad; fundamental en ANOVA y comparación de varianzas.],
)

#dist(
  "Cauchy",
  $X tilde Cauchy(x_0, gamma)$,
  parametros: [$x_0 in RR$ (ubicación/mediana), $gamma > 0$ (escala)],
  soporte: [$x in RR$],
  funcion: [$f_X (x) = display(1 / (pi gamma [1 + ((x - x_0) / gamma)^2]))$],
  fda: [$F_X (x) = display(1 / 2 + 1 / pi arctan((x - x_0) / gamma))$],
  esperanza: text[no existe],
  varianza: text[no existe],
  nota-uso: [Ejemplo clásico de distribución de colas muy pesadas para la cual no se cumple la Ley de los Grandes Números ni el TCL.],
)

// =============================================================================
// 3. EQUIVALENCIAS, RELACIONES Y APROXIMACIONES ENTRE DISTRIBUCIONES
// =============================================================================
= Equivalencias y Relaciones entre Distribuciones

== Casos particulares e identidades exactas

#table(
  columns: (1fr, 1.3fr),
  align: (left, left),
  [*Equivalencia*], [*Observación*],
  [$Bin(1, p) equiv Bern(p)$], [Binomial de un solo ensayo.],
  [$BinNeg(1, p) equiv Geom(p)$], [Tiempo hasta el primer éxito ($r = 1$).],
  [$GammaDist(1, lambda) equiv Exp(lambda)$], [Forma $alpha = 1$ (parametrización forma-tasa).],
  [$GammaDist(k / 2, 1 / 2) equiv chi_k^2$], [Forma $alpha = k/2$, tasa $beta = 1/2$ (escala $b = 2$).],
  [$Exp(1 / 2) equiv chi_2^2$], [Caso $k = 2$ de la relación anterior.],
  [$BetaDist(1, 1) equiv Unif(0, 1)$], [Densidad constante igual a $1$ en $(0, 1)$.],
  [$t_1 equiv Cauchy(0, 1)$], [Student con $nu = 1$ grado de libertad.],
  [$Z tilde Normal(0, 1) imp Z^2 tilde chi_1^2$], [Cuadrado de una normal estándar.],
  [$T tilde t_nu imp T^2 tilde F_(1, nu)$],
  [Equivalencia entre test $t$ bilateral y test $F$ en regresión/ANOVA con $k = 2$.],

  [$X tilde F_(d_1, d_2) imp 1 / X tilde F_(d_2, d_1)$], [Recíproco de una distribución $F$.],
)

== Sumas de variables aleatorias independientes (reproductividad)

Si $X_1, dots, X_n$ son independientes:

- *Bernoulli $arrow.r$ Binomial:* si $X_i iid Bern(p)$, entonces $sum_(i=1)^n X_i tilde Bin(n, p)$.
- *Suma de Binomiales:* si $X_i tilde Bin(n_i, p)$ independientes (mismo $p$), entonces $sum_(i=1)^k X_i tilde Bin(sum_(i=1)^k n_i, p)$.
- *Geométrica $arrow.r$ Binomial Negativa:* si $X_i iid Geom(p)$, entonces $sum_(i=1)^r X_i tilde BinNeg(r, p)$.
- *Suma de Poisson:* si $X_i tilde Poi(lambda_i)$ independientes, entonces $sum_(i=1)^k X_i tilde Poi(sum_(i=1)^k lambda_i)$.
- *Exponencial $arrow.r$ Gamma (Erlang):* si $X_i iid Exp(lambda)$, entonces $sum_(i=1)^n X_i tilde GammaDist(n, lambda)$.
- *Suma de Gammas:* si $X_i tilde GammaDist(alpha_i, beta)$ independientes (misma tasa $beta$), entonces $sum_(i=1)^k X_i tilde GammaDist(sum_(i=1)^k alpha_i, beta)$.
- *Suma de Chi-cuadrado:* si $X_i tilde chi_(k_i)^2$ independientes, entonces $sum_(i=1)^m X_i tilde chi_(sum k_i)^2$. En particular, si $Z_1, dots, Z_k iid Normal(0, 1)$, entonces $sum_(i=1)^k Z_i^2 tilde chi_k^2$.
- *Combinación lineal de Normales:* si $X_i tilde Normal(mu_i, sigma_i^2)$ independientes y $a_i in RR$, entonces
  $ sum_(i=1)^n a_i X_i + b tilde Normal(sum_(i=1)^n a_i mu_i + b, sum_(i=1)^n a_i^2 sigma_i^2). $

== Transformaciones y relaciones condicionales

- *Transformación integral de probabilidad (generación de v.a.):*
  - Si $X$ es continua con fda $F_X$, entonces $F_X (X) tilde Unif(0, 1)$.
  - Si $U tilde Unif(0, 1)$, entonces $F_X^(-1)(U)$ tiene fda $F_X$.
- *Uniforme $arrow.r$ Exponencial:* si $U tilde Unif(0, 1)$ y $lambda > 0$, entonces $-1 / lambda ln(1 - U) tilde Exp(lambda)$ (y también $-1 / lambda ln(U) tilde Exp(lambda)$).
- *Normal $arrow.l.r$ Log-normal:* $X tilde Normal(mu, sigma^2) iff e^X tilde op("LogNormal")(mu, sigma^2)$.
- *Construcción de $t$ de Student:* si $Z tilde Normal(0, 1)$ y $V tilde chi_nu^2$ son independientes, entonces
  $ T = Z / sqrt(V / nu) tilde t_nu. $
- *Construcción de $F$ de Fisher:* si $U_1 tilde chi_(d_1)^2$ y $U_2 tilde chi_(d_2)^2$ son independientes, entonces
  $ W = (U_1 / d_1) / (U_2 / d_2) tilde F_(d_1, d_2). $
- *Normal estándar $arrow.r$ Cauchy:* si $Z_1, Z_2 iid Normal(0, 1)$, entonces $Z_1 / Z_2 tilde Cauchy(0, 1)$.
- *Gamma $arrow.r$ Beta:* si $X tilde GammaDist(alpha, beta)$ e $Y tilde GammaDist(gamma, beta)$ son independientes (misma tasa $beta$), entonces
  $ X / (X + Y) tilde BetaDist(alpha, gamma) quad "independiente de " X + Y tilde GammaDist(alpha + gamma, beta). $
- *Mínimo de Exponenciales:* si $X_i tilde Exp(lambda_i)$ independientes ($i = 1, dots, n$), entonces $min(X_1, dots, X_n) tilde Exp(sum_(i=1)^n lambda_i)$.
- *Poisson condicional a la suma $arrow.r$ Binomial:* si $X tilde Poi(lambda_1)$ e $Y tilde Poi(lambda_2)$ son independientes, entonces
  $ X given (X + Y = n) tilde Bin(n, lambda_1 / (lambda_1 + lambda_2)). $

== Aproximaciones y límites asintóticos

#table(
  columns: (1.15fr, 1fr, 1.25fr),
  align: (left, left, left),
  [*Distribución exacta*], [*Aproximación / Límite*], [*Condición*],
  [$Hiper(N, K, n)$], [$approx Bin(n, K / N)$], [$N$ grande respecto de $n$ ($n / N$ chico).],
  [$Bin(n, p)$], [$approx Poi(n p)$], [$n$ grande, $p$ chico, $lambda = n p$ moderado (Ley de los eventos raros).],
  [$Bin(n, p)$],
  [$approx Normal(n p, n p (1 - p))$],
  [$n$ grande y $p$ no cercano a $0$ ni a $1$ (De Moivre–Laplace / TCL).],

  [$Poi(lambda)$], [$approx Normal(lambda, lambda)$], [$lambda$ grande (por TCL, suma de $Poi(1)$).],
  [$GammaDist(alpha, beta)$], [$approx Normal(alpha / beta, alpha / beta^2)$], [$alpha$ grande (TCL).],
  [$chi_k^2$], [$approx Normal(k, 2 k)$], [$k$ grande (TCL).],
  [$t_nu$], [$convd Normal(0, 1)$], [$nu -> infinity$.],
  [$d_1 F_(d_1, d_2)$], [$convd chi_(d_1)^2$], [$d_2 -> infinity$ con $d_1$ fijo.],
)

// =============================================================================
// 4. CÓMO SURGEN E IDENTIFICAR CADA DISTRIBUCIÓN (INTUICIÓN Y DERIVACIÓN)
// =============================================================================
= Cómo Surgen e Identificar Cada Distribución

Para reconocer qué distribución modela un problema, conviene pensar en el *experimento generador* (la historia física o probabilística detrás de los datos) y en las hipótesis que lo definen.

#let origen(nombre, notacion, experimento, derivacion) = {
  v(0.35em, weak: true)
  block(
    width: 100%,
    breakable: false,
    stroke: (left: 2.5pt + color-acento),
    inset: (left: 10pt, y: 4.5pt),
  )[
    #text(weight: "bold", fill: color-primario)[#nombre] #h(0.35em) #text(size: 9.5pt, fill: luma(80))[(#notacion)]
    #v(0.2em)
    #set text(size: 9.6pt)
    *Experimento:* #experimento \
    *Cómo se deduce:* #derivacion
  ]
}

== Distribuciones Discretas

#origen(
  "Uniforme discreta",
  $Unif{a, dots, b}$,
  [Elegir un elemento completamente al azar de un conjunto finito de $n$ opciones (tirar un dado equilibrado, sortear un número entre $1$ y $n$).],
  [Por simetría todos los resultados tienen la misma probabilidad $c$; como deben sumar $1$, resulta $n c = 1 imp p_X (x) = 1 / n$.],
)

#origen(
  "Bernoulli",
  $Bern(p)$,
  [Realizar *un solo ensayo* con dos resultados posibles: éxito ($1$) o fracaso ($0$), como tirar una moneda cargada con probabilidad $p$ de cara, revisar si una pieza es defectuosa o si un usuario hace clic.],
  [Solo hay dos estados: $Prob(X = 1) = p$ y $Prob(X = 0) = 1 - p$, que se compactan en $p^x (1 - p)^(1 - x)$.],
)

#origen(
  "Binomial",
  $Bin(n, p)$,
  [Repetir $n$ veces de forma *independiente* la misma moneda cargada ($Bern(p)$) y contar cuántos éxitos se obtienen en total.],
  [Cada secuencia específica con $x$ éxitos y $n - x$ fracasos tiene probabilidad $p^x (1 - p)^(n - x)$, y existen $comb(n, x)$ formas de ubicar esos $x$ éxitos en los $n$ lugares.],
)

#origen(
  "Geométrica",
  $Geom(p)$,
  [Tirar una moneda cargada independientemente hasta obtener el *primer éxito* (ej.: cuántos sitios web explorar hasta encontrar una palabra clave).],
  [Para que el primer éxito ocurra recién en el intento $x$, los primeros $x - 1$ deben ser fracasos y el último un éxito: $(1 - p)^(x - 1) p$.],
)

#origen(
  "Binomial Negativa",
  $BinNeg(r, p)$,
  [Seguir tirando una moneda cargada hasta acumular exactamente *$r$ éxitos*.],
  [El ensayo $x$ *tiene* que ser el $r$-ésimo éxito (probabilidad $p$), y en los $x - 1$ ensayos anteriores deben haber ocurrido exactamente $r - 1$ éxitos (una Binomial), dando $comb(x - 1, r - 1) p^r (1 - p)^(x - r)$.],
)

#origen(
  "Hipergeométrica",
  $Hiper(N, K, n)$,
  [Extraer $n$ elementos *sin reposición* de una población finita de tamaño $N$ que contiene $K$ éxitos (ej.: inspeccionar 10 fábricas de un total de 50, o repartir cartas de un mazo).],
  [Al no reponer, los ensayos no son independientes. Por conteo clásico (casos favorables sobre totales): hay $comb(K, x) comb(N - K, n - x)$ muestras con $x$ éxitos entre $comb(N, n)$ muestras equiprobables.],
)

#origen(
  "Poisson",
  $Poi(lambda)$,
  [Contar cuántos eventos raros e independientes ocurren en un intervalo fijo de tiempo, longitud o área a tasa promedio $lambda$ (llamadas por hora, errores por página, bloqueos por semana).],
  [Se divide el intervalo en $n$ subintervalos diminutos donde en cada uno ocurre a lo sumo un evento con probabilidad $p = lambda / n$. Tomando $n -> infinity$ con $n p = lambda$ fijo, $Bin(n, lambda / n) -> e^(-lambda) lambda^x / x!$.],
)

== Distribuciones Continuas

#origen(
  "Uniforme continua",
  $Unif(a, b)$,
  [Elegir un número real al azar dentro de $[a, b]$ sin privilegiar ninguna zona (ej.: instante exacto de llegada dentro de una ventana de tiempo, o un generador pseudoaleatorio en $[0, 1]$).],
  [La densidad es una constante $c$ en $[a, b]$. Imponiendo $integral_a^b c dd(x) = 1$ se obtiene $c = 1 / (b - a)$.],
)

#origen(
  "Exponencial",
  $Exp(lambda)$,
  [Medir el *tiempo de espera* hasta que ocurra el primer evento de un proceso de Poisson de tasa $lambda$ (vida útil sin envejecimiento, tiempo entre llegadas de clientes o fallas).],
  [Esperar más que $t$ equivale a observar $0$ eventos de $Poi(lambda t)$ en $[0, t]$: $Prob(T > t) = e^(-lambda t)$. Luego $F_T (t) = 1 - e^(-lambda t)$ y derivando respecto de $t$ se obtiene $f_T (t) = lambda e^(-lambda t)$.],
)

#origen(
  "Gamma",
  $GammaDist(alpha, beta)$,
  [Medir el tiempo de espera total hasta que ocurran *$alpha$ eventos* en un proceso de Poisson de tasa $beta$ (o modelar variables positivas y asimétricas como montos de seguros o tiempos acumulados).],
  [Para $alpha in NN$, es la suma de $alpha$ tiempos $Exp(beta)$ independientes: $Prob(T > t) = Prob(N_t < alpha)$ con $N_t tilde Poi(beta t)$, cuya derivada da la densidad Gamma. Reemplazando $(alpha - 1)!$ por $Gamma(alpha)$ se extiende a todo $alpha > 0$.],
)

#origen(
  "Beta",
  $BetaDist(alpha, beta)$,
  [Modelar una *proporción o probabilidad desconocida* en $(0, 1)$, o la posición del $k$-ésimo valor ordenado entre $n$ uniformes en $(0, 1)$.],
  [En inferencia bayesiana: si a priori $p tilde Unif(0, 1)$ y se observan $k$ éxitos y $n - k$ fracasos en ensayos Bernoulli, por regla de Bayes la densidad posterior es proporcional a $p^k (1 - p)^(n - k)$, que al normalizar es $BetaDist(k + 1, n - k + 1)$.],
)

#origen(
  "Normal (Gaussiana)",
  $Normal(mu, sigma^2)$,
  [Observar una magnitud que resulta de *sumar* muchos efectos aleatorios pequeños e independientes (errores de medición, ruido físico, promedios muestrales).],
  [Por el Teorema Central del Límite, la suma estandarizada de muchas variables independientes con varianza finita converge en distribución a la densidad gaussiana.],
)

#origen(
  "Log-normal",
  $op("LogNormal")(mu, sigma^2)$,
  [Observar una magnitud positiva que resulta de *multiplicar* muchos factores aleatorios positivos independientes (retornos financieros compuestos, tamaños biológicos, ingresos).],
  [Si $X = product_i Y_i$, entonces $ln X = sum_i ln Y_i$. Por el TCL, $ln X$ es aproximadamente $Normal(mu, sigma^2)$, de modo que $X = e^(ln X)$ sigue una Log-normal.],
)

#origen(
  "Chi-cuadrado",
  $chi_k^2$,
  [Sumar los *cuadrados* de $k$ desviaciones normales estándar independientes (ej.: variabilidad total alrededor de la media, residuos al cuadrado en regresión).],
  [Si $Z tilde Normal(0, 1)$, el cambio de variable $Y = Z^2$ da $GammaDist(1/2, 1/2) = chi_1^2$; sumando $k$ copias independientes se obtiene $GammaDist(k/2, 1/2) = chi_k^2$.],
)

#origen(
  "t de Student",
  $t_nu$,
  [Estandarizar una media muestral $overline(X)$ de datos normales cuando la varianza poblacional $sigma^2$ es *desconocida* y se estima con $S^2$.],
  [Como $(overline(X) - mu)/(sigma/sqrt(n)) tilde Normal(0, 1)$ y $(n - 1) S^2 / sigma^2 tilde chi_(n - 1)^2$ son independientes, el cociente $(overline(X) - mu)/(S/sqrt(n))$ tiene la forma $Z / sqrt(V / nu)$, cuya densidad es $t_nu$ (con colas más pesadas que la Normal por la incertidumbre extra al estimar $sigma$).],
)

#origen(
  "F de Fisher–Snedecor",
  $F_(d_1, d_2)$,
  [Comparar *dos varianzas* estimadas de forma independiente (ej.: varianza explicada entre grupos frente a varianza residual dentro de grupos en ANOVA o regresión).],
  [Cada varianza muestral escalada sigue una $chi^2$ dividida por sus grados de libertad; su cociente $(U_1 / d_1) / (U_2 / d_2)$ con $U_1 indep U_2$ define directamente la distribución $F_(d_1, d_2)$.],
)

#origen(
  "Cauchy",
  $Cauchy(x_0, gamma)$,
  [Tomar el cociente de dos variables normales estándar independientes, o proyectar un rayo con ángulo $Theta tilde Unif(-pi/2, pi/2)$ sobre una recta vertical ($X = tan Theta$).],
  [Cuando el denominador $Z_2$ (o $cos Theta$) pasa muy cerca de $0$, el cociente explota hacia $plus.minus infinity$, produciendo colas tan pesadas que la integral de $abs(x) f(x)$ diverge y no existe la esperanza.],
)

== Guía rápida: ¿qué distribución modela mi problema?

#table(
  columns: (1.45fr, 1fr),
  align: (left, left),
  [*Pregunta o situación del problema*], [*Distribución candidata*],
  [Un único sí/no con probabilidad $p$], [$Bern(p)$],
  [Cantidad de éxitos en $n$ ensayos independientes (con reposición)], [$Bin(n, p)$],
  [Cantidad de éxitos en $n$ extracciones *sin reposición* de una urna], [$Hiper(N, K, n)$],
  [Cuántos intentos hasta el 1.er éxito (o hasta el $r$-ésimo éxito)], [$Geom(p)$ / $BinNeg(r, p)$],
  [Cantidad de eventos por unidad de tiempo/espacio a tasa $lambda$], [$Poi(lambda)$],
  [Tiempo hasta el 1.er evento (o hasta el $alpha$-ésimo evento) de Poisson],
  [$Exp(lambda)$ / $GammaDist(alpha, beta)$],

  [Valor real sin sesgo en $[a, b]$], [$Unif(a, b)$],
  [Proporción o probabilidad desconocida en $(0, 1)$], [$BetaDist(alpha, beta)$],
  [Suma o promedio de muchos efectos independientes], [$Normal(mu, sigma^2)$],
  [Producto de muchos factores positivos independientes], [$op("LogNormal")(mu, sigma^2)$],
  [Suma de cuadrados normales / varianza muestral escalada], [$chi_k^2$],
  [Media muestral normal con $sigma$ desconocida], [$t_nu$],
  [Cociente de dos varianzas / estadístico de ANOVA], [$F_(d_1, d_2)$],
)
