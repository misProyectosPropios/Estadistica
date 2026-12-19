#import "template.typ": *

#clase-header(
  "15a",
  "Modelos lineales generalizados (GLM)",
  fuente: "Clases/Class15a-glm.pdf",
  modalidad: "slides",
  notas: [
    Clase breve solo con diapositivas (PDF). Se profundiza el marco unificador de Nelder y Wedderburn (1972): forma canónica de la familia exponencial, demostración de las fórmulas de media y varianza, funciones de enlace canónicas, tabla ampliada de GLM, concepto de devianza y un ejemplo numérico de regresión de Poisson.
  ],
)

== 1. Unificación: de la regresión lineal y logística a los GLM

Hasta ahora vimos dos modelos de regresión aparentemente distintos:
- *Regresión lineal simple:* $Esp(Y_i) = alpha + beta x_i$, con $Y_i tilde.op Normal(mu_i, sigma^2)$.
- *Regresión logística:* $ln(Esp(Y_i) / (1 - Esp(Y_i))) = alpha + beta x_i$, con $Y_i tilde.op Bern(pi_i)$.

Ambos comparten la misma estructura: una transformación de la esperanza de $Y_i$ se iguala a una combinación lineal de los parámetros, y la distribución de $Y_i$ pertenece a la *familia exponencial*. Los *Modelos Lineales Generalizados* (*GLM*, por _Generalized Linear Models_) generalizan y unifican esta idea.

== 2. Las tres componentes de un GLM

#definicion-bloque(
  "Modelo Lineal Generalizado (GLM)",
  origen: "Class15a-glm.pdf, slides 1–2",
  [
    Un GLM para respuestas $Y_1, dots, Y_n$ con covariables $x_1, dots, x_n$ (o vectores $bold(x)_1, dots, bold(x)_n$) queda definido por *tres componentes*:
    + *Componente aleatoria:* las variables $Y_1, dots, Y_n$ son independientes (aunque *no* idénticamente distribuidas, ya que sus medias varían con $i$), todas pertenecientes a la misma *familia exponencial* (e.g., Normal, Bernoulli, Binomial, Poisson, Exponencial, Gamma, etc.). Sea $mu_i = Esp(Y_i)$.
    + *Componente sistemática (predictor lineal):* una función $eta_i$ de las variables independientes que sea *lineal en los parámetros* (aunque pueda ser no lineal en $x_i$):
      $ eta_i = alpha + beta x_i, quad "o más generalmente" quad eta_i = bold(x)_i^"T" bold(beta) = beta_0 + beta_1 x_(i 1) + dots + beta_p x_(i p). $
      Por ejemplo, $alpha + beta x_i$, $alpha + beta x_i^2$ y $alpha + beta / x_i$ son todas lineales en $(alpha, beta)$.
    + *Función de enlace (_link_) $g(mu)$:* una función monótona y diferenciable que vincula la media de la componente aleatoria con el predictor lineal:
      $ g(mu_i) = g(Esp(Y_i)) = eta_i. $
      Como $g$ es invertible, la media se recupera como $mu_i = g^(-1)(eta_i)$.
  ],
  intuicion: [
    El link $g$ "traduce" el dominio natural de la media $mu_i$ (por ejemplo $(0, 1)$ para proporciones o $(0, +infinity)$ para conteos) a toda la recta real $RR$, donde el predictor lineal $eta_i$ puede moverse sin restricciones. _Cuidado:_ en un GLM se transforma la *esperanza* $g(Esp(Y_i))$, *no* la variable aleatoria $Esp(g(Y_i))$.
  ],
)

#profundizacion(titulo: "Aclaración sobre la distribución de Laplace")[
  En la slide 2 se menciona informalmente a Laplace junto a Normal, Bernoulli, Binomial, Poisson, Exponencial y Gamma. Estrictamente hablando, la distribución de Laplace con parámetro de localización $mu$ *desconocido* ($f(y) = 1 / (2 b) exp(-abs(y - mu) / b)$) *no* pertenece a la familia exponencial (porque $abs(y - mu)$ no se factoriza como $theta y$); sí pertenece si $mu$ está fijo y el parámetro es la escala $b$. En la práctica estándar de GLM (familia exponencial con dispersión), las distribuciones clásicas son Normal, Bernoulli/Binomial, Poisson, Exponencial/Gamma, Binomial Negativa (con $r$ fijo) y Gaussiana Inversa.
]

== 3. Familia exponencial y función de enlace canónica

#definicion-bloque(
  "Familia exponencial en forma canónica (de dispersión)",
  origen: "Complemento teórico (Nelder y Wedderburn 1972; Casella y Berger §3.4 y §12.3)",
  [
    Una distribución pertenece a la *familia exponencial de dispersión* si su densidad o función de masa puede escribirse como:
    $ f(y given theta, phi) = exp lr(( (y theta - b(theta)) / a(phi) + c(y, phi) )), $
    donde:
    - $theta$ es el *parámetro natural* (o *canónico*),
    - $phi > 0$ es el *parámetro de dispersión* (conocido o constante entre observaciones),
    - $a(phi)$, $b(theta)$ y $c(y, phi)$ son funciones conocidas, con $b$ dos veces diferenciable.

    Se dice que el link $g$ es el *link canónico* si hace coincidir el predictor lineal con el parámetro natural: $g(mu) = theta$, es decir, $theta_i = eta_i = bold(x)_i^"T" bold(beta)$.
  ],
  intuicion: [
    La función $b(theta)$ (llamada _función cumulante_) codifica simultáneamente la media y la relación media–varianza de la distribución.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Media y varianza en la familia exponencial de dispersión",
  origen: "Complemento teórico (identidades de Bartlett / puntuación)",
  hipotesis: [
    - $Y$ tiene densidad/masa $f(y given theta, phi) = exp((y theta - b(theta)) / a(phi) + c(y, phi))$ con soporte independiente de $theta$.
    - Es válido intercambiar derivación respecto de $theta$ e integración (o suma).
  ],
  enunciado: [
    $ mu = Esp(Y) = b'(theta), quad Var(Y) = a(phi) b''(theta). $
  ],
  idea: [
    Usar las identidades generales del score $Esp(pderiv(ell, theta)) = 0$ y $Var(pderiv(ell, theta)) = -Esp((partial^2 ell) / (partial theta^2))$ derivando dos veces $ell(theta) = ln f(Y given theta, phi)$ respecto de $theta$.
  ],
  demostracion: [
    La log-verosimilitud de una observación es $ell(theta) = (y theta - b(theta)) / a(phi) + c(y, phi)$. Sus derivadas respecto de $theta$ son:
    $ pderiv(ell, theta) = (y - b'(theta)) / a(phi), quad (partial^2 ell) / (partial theta^2) = - (b''(theta)) / a(phi). $
    Derivando la identidad $integral f(y given theta, phi) dd(y) = 1$ respecto de $theta$:
    $ 0 = integral pderiv(ell, theta) f dd(y) = Esp((Y - b'(theta)) / a(phi)) imp Esp(Y) = b'(theta). $
    Derivando una segunda vez:
    $ 0 = integral lr([(partial^2 ell) / (partial theta^2) + (pderiv(ell, theta))^2]) f dd(y) = - (b''(theta)) / a(phi) + 1 / (a(phi))^2 Esp((Y - b'(theta))^2). $
    Como $b'(theta) = Esp(Y)$, el último término es $Var(Y) / (a(phi))^2$. Despejando, obtenemos $Var(Y) = a(phi) b''(theta)$.
  ],
  aplicacion: [
    La función $V(mu) = b''((b')^(-1)(mu))$ se llama *función de varianza* y determina cómo cambia $Var(Y)$ con la media $mu$: en la Normal es constante ($V(mu) = 1$), en Bernoulli es $mu(1 - mu)$ y en Poisson es $V(mu) = mu$.
  ],
)

== 4. Casos particulares y links canónicos

#profundizacion(titulo: "Derivación de los links canónicos para Normal, Bernoulli y Poisson")[
  - *Normal* $Normal(mu, sigma^2)$:
    $ f(y) = 1 / sqrt(2 pi sigma^2) exp(- (y - mu)^2 / (2 sigma^2)) = exp((y mu - mu^2 / 2) / sigma^2 - y^2 / (2 sigma^2) - 1 / 2 ln(2 pi sigma^2)). $
    Aquí $theta = mu$, $a(phi) = sigma^2$, $b(theta) = theta^2 / 2$. Verificamos: $b'(theta) = theta = mu$, $b''(theta) = 1 imp Var(Y) = sigma^2$. El link canónico es la *identidad*: $g(mu) = mu$.

  - *Bernoulli* $Bern(pi)$:
    $ f(y) = pi^y (1 - pi)^(1 - y) = exp lr((y ln(pi / (1 - pi)) + ln(1 - pi))). $
    Aquí $theta = ln(pi / (1 - pi))$, $a(phi) = 1$, $b(theta) = -ln(1 - pi) = ln(1 + exp(theta))$. Verificamos: $b'(theta) = pi = mu$, $b''(theta) = pi(1 - pi)$. El link canónico es el *logit*: $g(mu) = ln(mu / (1 - mu))$.

  - *Poisson* $Poi(lambda)$:
    $ f(y) = (lambda^y exp(-lambda)) / y! = exp(y ln lambda - lambda - ln(y!)). $
    Aquí $theta = ln lambda$, $a(phi) = 1$, $b(theta) = lambda = exp(theta)$. Verificamos: $b'(theta) = exp(theta) = lambda = mu$, $b''(theta) = exp(theta) = lambda$. El link canónico es el *logaritmo*: $g(mu) = ln(mu)$.

  - *Exponencial / Gamma* (con forma $k$ fija y media $mu$):
    $theta = -1 / mu$, $b(theta) = -ln(-theta)$. El link canónico es el *inverso* $g(mu) = 1 / mu$ (aunque en la práctica suele preferirse el link $ln(mu)$ para garantizar $mu > 0$).
]

#ecuacion-bloque(
  "Tabla resumen de los GLM clásicos",
  origen: "Class15a-glm.pdf, slide 3 (ampliada)",
  [
    #table(
      columns: (auto, auto, auto, auto, auto),
      align: (left, center, left, center, left),
      [*Distribución*], [*Soporte de $Y$*], [*Link canónico $g(mu) = eta$*], [*$V(mu)$*], [*Modelo resultante*],
      [Normal], [$RR$], [$mu = alpha + beta x$ (identidad)], [$1$], [Regresión lineal],
      [Bernoulli], [${0, 1}$], [$ln(mu / (1 - mu)) = alpha + beta x$ (logit)], [$mu(1 - mu)$], [Regresión logística],
      [Poisson], [${0, 1, 2, dots}$], [$ln(mu) = alpha + beta x$ (log)], [$mu$], [Regresión de Poisson],
      [Gamma], [$(0, +infinity)$], [$1 / mu = alpha + beta x$ (inverso)], [$mu^2$], [Regresión Gamma],
    )
  ],
  comentario: [
    No es obligatorio usar el link canónico: por ejemplo, en datos binarios también se usa el link *probit* $g(pi) = Phi^(-1)(pi)$, y en Gamma se usa mucho el link *log*. La ventaja del link canónico es que $sum_(i=1)^n y_i bold(x)_i$ es un *estadístico suficiente* para $bold(beta)$, las ecuaciones score se simplifican a $sum_(i=1)^n (y_i - mu_i) bold(x)_i = bold(0)$ y la log-verosimilitud es cóncava.
  ],
)

== 5. Estimación y devianza en GLM

Para cualquier GLM con link canónico ($theta_i = bold(x)_i^"T" bold(beta)$), la log-verosimilitud es:
$ ell(bold(beta)) = sum_(i=1)^n lr(( (y_i (bold(x)_i^"T" bold(beta)) - b(bold(x)_i^"T" bold(beta))) / a(phi) + c(y_i, phi) )). $
Igualando el gradiente a cero (con $a(phi)$ constante):
$ nabla_(bold(beta)) ell(bold(beta)) = 1 / a(phi) sum_(i=1)^n (y_i - mu_i) bold(x)_i = bold(0). $
Estas ecuaciones se resuelven por el algoritmo *IRLS* (_Iteratively Reweighted Least Squares_), que en el caso Normal converge en una sola iteración (dando MCO) y en el resto converge típicamente en pocas iteraciones.

#profundizacion(titulo: "Devianza: la generalización de RSS")[
  En regresión lineal medimos el desajuste mediante $RSS = sum (y_i - est(y)_i)^2$. En un GLM general se define la *devianza* escalada comparando el modelo ajustado con el *modelo saturado* (el que tiene un parámetro por observación y ajusta $tilde(mu)_i = y_i$):
  $ D(bold(y); est(bold(mu))) = 2 phi lr([ell(tilde(bold(theta))_"sat" given bold(y)) - ell(est(bold(theta)) given bold(y))]). $
  - En el modelo Normal ($phi = sigma^2$), $D = RSS$.
  - Para comparar dos GLM anidados (modelo reducido con $p_0$ parámetros vs. completo con $p_1 > p_0$), la diferencia de devianzas escaladas $Delta D = D_0 - D_1$ coincide con $-2 ln lambda$, que bajo $H_0$ sigue asintóticamente una $chi^2_(p_1 - p_0)$ (teorema de Wilks).
]

== 6. Ejemplo resuelto: regresión de Poisson

#ejemplo-bloque(
  "Conteo de eventos según intensidad de tráfico",
  origen: "Elaboración propia a partir de Class15a-glm.pdf, slide 3",
  [
    Un servidor web registra el número de errores por minuto $Y_i$ en función de la carga de CPU $x_i$ (en decenas de porcentaje, $x_i in [0, 10]$). Se ajusta una regresión de Poisson con link log:
    $ Y_i tilde.op Poi(mu_i), quad ln(mu_i) = alpha + beta x_i. $
    Supongamos que los EMV obtenidos son $est(alpha) = 0.5$ y $est(beta) = 0.2$.
    + Verificar que las ecuaciones score se simplifican a $sum (y_i - exp(alpha + beta x_i)) = 0$ y $sum x_i (y_i - exp(alpha + beta x_i)) = 0$.
    + Interpretar $est(alpha)$ y $est(beta)$ en la escala original de conteos.
    + Predecir la tasa media de errores para $x = 0, 2, 5, 10$.
  ],
  resolucion: [
    *1. Ecuaciones score:*
    Como $mu_i = exp(alpha + beta x_i)$ y $ln$ es el link canónico de Poisson, la log-verosimilitud es:
    $ ell(alpha, beta) = sum_(i=1)^n lr([y_i (alpha + beta x_i) - exp(alpha + beta x_i) - ln(y_i!)]). $
    Derivando respecto de $alpha$ y $beta$ e igualando a cero:
    $ pderiv(ell, alpha) = sum_(i=1)^n (y_i - exp(alpha + beta x_i)) = 0, quad pderiv(ell, beta) = sum_(i=1)^n x_i (y_i - exp(alpha + beta x_i)) = 0. $

    *2. Interpretación de los parámetros:*
    - Para $x = 0$ (carga nula), la tasa media esperada es $est(mu)(0) = exp(0.5) approx 1.649$ errores/minuto.
    - Al aumentar $x$ en $1$ unidad ($+10%$ de CPU), la media cambia *multiplicativamente*:
      $ est(mu)(x + 1) / est(mu)(x) = exp(0.5 + 0.2(x + 1)) / exp(0.5 + 0.2 x) = exp(0.2) approx 1.2214. $
      Es decir, cada $+10%$ de CPU incrementa la tasa media de errores en un $22.1%$.

    *3. Predicciones:*
    - $x = 0$: $est(mu)(0) = exp(0.5) approx 1.649$ errores/min.
    - $x = 2$: $est(mu)(2) = exp(0.9) approx 2.460$ errores/min.
    - $x = 5$: $est(mu)(5) = exp(1.5) approx 4.482$ errores/min.
    - $x = 10$: $est(mu)(10) = exp(2.5) approx 12.182$ errores/min.

    Notar que $est(mu)(x) > 0$ siempre (imposible predecir conteos negativos) y que el modelo implica $Var(Y_i) = mu_i$ (si en los datos reales la varianza supera mucho a la media, hay *sobredispersión* y conviene pasar a cuasi-Poisson o Binomial Negativa).
  ],
)
