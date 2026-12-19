#import "template.typ": *

#clase-header(
  14,
  "Regresión logística",
  fuente: "Clases/Class14-logistica.pdf",
  modalidad: "slides",
  notas: [
    Clase solo con diapositivas (PDF). Se enriquece con las razones por las que falla la regresión lineal para respuestas binarias, la derivación de las ecuaciones _score_ de máxima verosimilitud, la interpretación en términos de _odds_ y _odds ratio_, los contrastes de Wald y LRT, y un ejemplo numérico resuelto basado en los datos de temperatura del transbordador Challenger. Bibliografía base: Casella y Berger, cap. 12 (sección 12.3).
  ],
)

== 1. Motivación: modelar respuestas binarias

En muchas situaciones la variable respuesta $Y$ no es continua sino *binaria* ($Y in {0, 1}$): falló / no falló, enfermo / sano, compró / no compró. En las diapositivas 1 y 2 se ilustra con el famoso problema de las juntas tóricas (_O-rings_) del transbordador espacial *Challenger*: ¿podemos predecir la probabilidad de que falle una junta ($Y = 1$) a partir de la temperatura de lanzamiento $x$?

#profundizacion(titulo: "¿Por qué no usar regresión lineal simple Y = alpha + beta x + epsilon?")[
  Si aplicamos MCO directamente sobre $Y in {0, 1}$ (el llamado _modelo de probabilidad lineal_), surgen tres problemas graves:
  + *Predicciones fuera de $[0, 1]$:* una recta no acotada inevitablemente produce $est(Esp)(Y given x) < 0$ o $> 1$ para valores extremos de $x$, lo cual carece de sentido como probabilidad.
  + *Errores no normales:* dado $x_i$, $Y_i$ solo toma valores $0$ y $1$, por lo que $epsilon_i$ solo toma dos valores posibles ($1 - pi_i$ y $-pi_i$) y nunca es normal.
  + *Heterocedasticidad severa:* si $Y_i tilde.op Bern(pi_i)$, entonces $Var(Y_i given x_i) = pi_i (1 - pi_i)$, que depende directamente de $x_i$ (es máxima en $pi_i = 0.5$ y tiende a $0$ cerca de $0$ y $1$).

  La solución es modelar una transformación de $pi_i = Prob(Y_i = 1 given x_i)$ que mapee el intervalo $(0, 1)$ en toda la recta real $RR$.
]

== 2. El modelo de regresión logística

#definicion-bloque(
  "Odds y función logit",
  origen: "Class14-logistica.pdf, slides 3–4",
  [
    Para una probabilidad $pi in (0, 1)$:
    - Los *odds* (o razón de chances) de éxito se definen como:
      $ "odds"(pi) = pi / (1 - pi) in (0, +infinity). $
    - La función *logit* (o *log-odds*) es el logaritmo natural de los odds:
      $ logit(pi) = ln(pi / (1 - pi)) in (-infinity, +infinity). $
  ],
  intuicion: [
    Si la probabilidad de éxito es $pi = 0.75$, los odds son $0.75 / 0.25 = 3$ (se dice "3 a 1 a favor"). Si $pi = 0.5$, los odds son $1$ y el logit es $0$. La función logit es estrictamente creciente y biyectiva entre $(0, 1)$ y $RR$.
  ],
)

#definicion-bloque(
  "Modelo de regresión logística simple",
  origen: "Class14-logistica.pdf, slides 3–4; Casella y Berger ec. (12.3.1)",
  [
    Sean $Y_1, dots, Y_n$ variables aleatorias independientes tales que
    $ Y_i tilde.op Bern(pi_i), quad "con " Esp(Y_i) = pi_i = Prob(Y_i = 1), $
    asociadas a covariables conocidas $x_1, dots, x_n$. El *modelo de regresión logística* vincula $pi_i$ con $x_i$ mediante la función logit:
    $ logit(pi_i) = ln(pi_i / (1 - pi_i)) = alpha + beta x_i. $
    Despejando $pi(x)$, se obtiene la *función sigmoide* (o logística):
    $ pi(x) = exp(alpha + beta x) / (1 + exp(alpha + beta x)) = 1 / (1 + exp(-(alpha + beta x))). $
  ],
  intuicion: [
    La curva $pi(x)$ tiene forma de "S" acotada estrictamente entre $0$ y $1$. Si $beta > 0$, la probabilidad crece con $x$; si $beta < 0$ (como en el Challenger), la probabilidad decrece con $x$; si $beta = 0$, la curva es plana y $Y$ no depende de $x$.
  ],
)

=== Interpretación de los parámetros $alpha$ y $beta$

#ecuacion-bloque(
  "Interpretación en escala de log-odds y de odds",
  origen: "Class14-logistica.pdf, slide 5",
  [
    - *Ordenada al origen $alpha$:* evaluando en $x = 0$,
      $ ln(pi(0) / (1 - pi(0))) = alpha. $
      Es el *log-odds de éxito cuando $x = 0$*. Equivalentemente, $exp(alpha)$ son los odds en $x = 0$ y $pi(0) = exp(alpha) / (1 + exp(alpha))$.
    - *Pendiente $beta$:* comparando $x + 1$ con $x$,
      $ ln(pi(x + 1) / (1 - pi(x + 1))) - ln(pi(x) / (1 - pi(x))) = alpha + beta(x + 1) - (alpha + beta x) = beta. $
      Es el *cambio aditivo en el log-odds* de éxito ante un incremento de $1$ unidad en $x$.
    - *En términos de odds (_odds ratio_, OR):* exponenciando la relación anterior,
      $ "OR" = ("odds"(pi(x + 1))) / ("odds"(pi(x))) = exp(beta). $
      Cada unidad adicional en $x$ *multiplica* los odds de éxito por $exp(beta)$.
  ],
  comentario: [
    A diferencia de la regresión lineal (donde $beta$ era el cambio aditivo constante en $Esp(Y)$), aquí el efecto sobre la probabilidad $pi(x)$ *no* es constante: $deriv(pi, x) = beta pi(x)(1 - pi(x))$, que es máximo cuando $pi(x) = 0.5$ (donde vale $beta / 4$, "regla de dividir por 4") y se acerca a $0$ en las colas.
  ],
)

== 3. Estimación por máxima verosimilitud

A diferencia de la regresión lineal, en regresión logística los estimadores de máxima verosimilitud $(est(alpha), est(beta))$ *no tienen fórmula cerrada* y se calculan numéricamente.

#teorema-bloque(
  tipo: "Proposición",
  "Log-verosimilitud y ecuaciones score en regresión logística",
  origen: "Complemento teórico (Casella y Berger §12.3)",
  hipotesis: [
    - $Y_1, dots, Y_n$ independientes con $Y_i tilde.op Bern(pi_i)$ y $pi_i = exp(alpha + beta x_i) / (1 + exp(alpha + beta x_i))$.
  ],
  enunciado: [
    La función de log-verosimilitud es:
    $ ell(alpha, beta) = sum_(i=1)^n lr([y_i (alpha + beta x_i) - ln(1 + exp(alpha + beta x_i))]). $
    Los EMV $(est(alpha), est(beta))$ satisfacen las *ecuaciones score*:
    $ sum_(i=1)^n (y_i - est(pi)_i) = 0, quad sum_(i=1)^n x_i (y_i - est(pi)_i) = 0, $
    donde $est(pi)_i = exp(est(alpha) + est(beta) x_i) / (1 + exp(est(alpha) + est(beta) x_i))$.
  ],
  idea: [
    Escribir la función de masa conjunta de Bernoulli, aplicar logaritmo y usar que $pderiv(pi_i, eta_i) = pi_i (1 - pi_i)$ o derivar directamente $ln(1 + exp(eta_i))$ respecto de $alpha$ y $beta$, donde $eta_i = alpha + beta x_i$.
  ],
  demostracion: [
    Como $Prob(Y_i = y_i) = pi_i^(y_i) (1 - pi_i)^(1 - y_i)$ para $y_i in {0, 1}$:
    $ L(alpha, beta given bold(y)) = product_(i=1)^n pi_i^(y_i) (1 - pi_i)^(1 - y_i) imp ell(alpha, beta) = sum_(i=1)^n lr([y_i ln(pi_i / (1 - pi_i)) + ln(1 - pi_i)]). $
    Sustituyendo $ln(pi_i / (1 - pi_i)) = eta_i = alpha + beta x_i$ y $1 - pi_i = 1 / (1 + exp(eta_i))$, queda:
    $ ell(alpha, beta) = sum_(i=1)^n lr([y_i (alpha + beta x_i) - ln(1 + exp(alpha + beta x_i))]). $
    Como $dif / (dif eta) ln(1 + exp(eta)) = exp(eta) / (1 + exp(eta)) = pi$, las derivadas parciales son:
    $ pderiv(ell, alpha) = sum_(i=1)^n (y_i - pi_i) = 0, quad pderiv(ell, beta) = sum_(i=1)^n x_i (y_i - pi_i) = 0. $
  ],
  aplicacion: [
    Las ecuaciones score tienen exactamente la misma forma de ortogonalidad que en MCO (los residuos $y_i - est(pi)_i$ suman cero y son ortogonales a $x_i$), pero son *no lineales* en $(alpha, beta)$. Además, la matriz Hessiana es definida negativa (salvo degeneración):
    $ H(alpha, beta) = - sum_(i=1)^n pi_i (1 - pi_i) mat(1, x_i; x_i, x_i^2), $
    lo que garantiza que $ell(alpha, beta)$ es estrictamente cóncava y el máximo (si existe) es único. Se resuelve iterativamente mediante *Newton–Raphson* / *IRLS* (_Iteratively Reweighted Least Squares_).
  ],
)

#profundizacion(titulo: "Separación completa y matriz de información de Fisher")[
  Si existe un umbral $c$ tal que todos los $x_i < c$ tienen $y_i = 0$ y todos los $x_i > c$ tienen $y_i = 1$ (*separación completa*), la log-verosimilitud puede llevarse hacia $0$ haciendo $est(beta) -> +infinity$: el EMV *no existe* como número finito.

  Cuando los datos no son separables, el inverso de la matriz de información observada $I(est(alpha), est(beta)) = -H(est(alpha), est(beta))$ aproxima la matriz de covarianzas asintótica de $(est(alpha), est(beta))$, de donde se extraen los errores estándar $SE(est(alpha))$ y $SE(est(beta))$ para inferencia.
]

== 4. Contraste de hipótesis para $beta$

El contraste más habitual es $H_0: beta = 0$ vs. $H_1: beta != 0$, que evalúa si existe o no relación entre el predictor $x$ y la probabilidad de éxito $pi(x)$. Para $n$ grande, disponemos de dos pruebas asintóticas equivalentes de nivel $alpha_"sig"$ (notamos $alpha_"sig"$ al nivel para no confundirlo con el parámetro $alpha$ del modelo):

#teorema-bloque(
  tipo: "Proposición",
  [Tests de Wald y de razón de verosimilitudes (LRT) para $H_0: beta = 0$],
  origen: "Class14-logistica.pdf, slides 6–7; Casella y Berger §12.3",
  hipotesis: [
    - Modelo de regresión logística con tamaño muestral $n$ grande y condiciones regulares de verosimilitud.
    - $(est(alpha), est(beta))$ son los EMV del modelo completo; $est(alpha)_0$ es el EMV de $alpha$ bajo $H_0: beta = 0$.
  ],
  enunciado: [
    + *Test de Wald:* bajo $H_0$,
      $ Z = est(beta) / SE(est(beta)) convd Normal(0, 1). $
      Se rechaza $H_0$ al nivel $alpha_"sig"$ si $abs(Z) >= z_(alpha_"sig" / 2)$.
    + *Test de razón de verosimilitudes (LRT):* definiendo $lambda(bold(y)) = L(est(alpha)_0, 0 given bold(y)) / L(est(alpha), est(beta) given bold(y))$, por el teorema de Wilks, bajo $H_0$:
      $ -2 ln lambda(bold(y)) = 2 lr([ell(est(alpha), est(beta) given bold(y)) - ell(est(alpha)_0, 0 given bold(y))]) convd chi^2_1. $
      Se rechaza $H_0$ al nivel $alpha_"sig"$ si $-2 ln lambda >= chi^2_(1, alpha_"sig")$.
  ],
  idea: [
    El test de Wald usa la normalidad asintótica del EMV. El test LRT aplica el teorema de Wilks comparando el modelo completo ($2$ parámetros) con el modelo nulo ($1$ parámetro), resultando $2 - 1 = 1$ grado de libertad.
  ],
  demostracion: [
    Bajo $H_0: beta = 0$, todas las observaciones satisfacen $Y_i iid Bern(pi_0)$ con $pi_0 = exp(alpha_0) / (1 + exp(alpha_0))$. La primera ecuación score bajo $beta = 0$ da:
    $ sum_(i=1)^n (y_i - est(pi)_0) = 0 imp est(pi)_0 = 1 / n sum_(i=1)^n y_i = prom(y), $
    y por invariancia del EMV, $est(alpha)_0 = logit(prom(y)) = ln(prom(y) / (1 - prom(y)))$.

    Por el teorema general de normalidad asintótica de los EMV, $(est(beta) - beta) / SE(est(beta)) convd Normal(0, 1)$, lo que entrega el test de Wald. Por el teorema de Wilks, como la restricción $beta = 0$ reduce la dimensión del espacio paramétrico de $2$ a $1$, $-2 ln lambda convd chi^2_(2 - 1) = chi^2_1$.
  ],
  aplicacion: [
    En la práctica, el LRT suele ser *más confiable* que el test de Wald en muestras pequeñas o moderadas, y además es invariante frente a reparametrizaciones (mientras que el test de Wald puede sufrir el _efecto Hauck–Donner_: cuando $est(beta)$ es muy grande, $SE(est(beta))$ se infla y $Z$ puede encogerse paradójicamente).
  ],
)

#profundizacion(titulo: "Errata famosa en Casella y Berger (slide 6)")[
  En el recorte de Casella y Berger mostrado en las slides 6 y 7 se lee $est(alpha)_0 = sum_(i=1)^n y_i / n$. En realidad, $sum_(i=1)^n y_i / n = prom(y)$ es el EMV de la *probabilidad* $est(pi)_0$, mientras que el EMV del intercepto en la escala logit es $est(alpha)_0 = ln(prom(y) / (1 - prom(y)))$. Conviene tenerlo presente al evaluar $ell(est(alpha)_0, 0 given bold(y)) = (sum y_i) ln(prom(y)) + (n - sum y_i) ln(1 - prom(y))$.
]

== 5. Ejemplo resuelto: falla de juntas tóricas (Challenger)

#ejemplo-bloque(
  "Predicción e inferencia logística con temperatura de lanzamiento",
  origen: "Class14-logistica.pdf, slides 1–5; Dalal, Fowlkes y Hoadley (1989)",
  [
    En los $n = 23$ vuelos previos al accidente del Challenger se registró la temperatura de lanzamiento $x$ (en °F) y si ocurrió algún daño térmico en las juntas tóricas ($Y = 1$, observado en $7$ vuelos) o no ($Y = 0$, en $16$ vuelos). El ajuste por máxima verosimilitud del modelo $logit(pi(x)) = alpha + beta x$ arroja:
    $ est(alpha) = 15.0429, quad est(beta) = -0.2322, quad SE(est(beta)) = 0.1082, quad ell(est(alpha), est(beta)) = -10.1576. $
    + Interpretar $est(beta)$ y hallar la temperatura a la cual $est(pi)(x) = 0.5$.
    + Calcular la probabilidad estimada de falla a $75 degree "F"$, $70 degree "F"$, $65 degree "F"$, $53 degree "F"$ y a $31 degree "F"$ (temperatura la mañana del accidente, 28 de enero de 1986).
    + Contrastar $H_0: beta = 0$ al nivel $0.05$ usando tanto el test de Wald como el LRT.
  ],
  resolucion: [
    *1. Interpretación de $est(beta)$ y punto medio $pi = 0.5$:*
    Por cada aumento de $1 degree "F"$ en la temperatura, el log-odds de falla cambia en $-0.2322$. En términos de odds:
    $ "OR" = exp(-0.2322) approx 0.7928. $
    Es decir, cada grado Fahrenheit adicional *reduce* los odds de falla en aproximadamente un $20.7%$ ($1 - 0.7928 = 0.2072$).

    El punto donde $est(pi)(x_(50)) = 0.5$ corresponde a $logit(0.5) = 0$:
    $ 15.0429 - 0.2322 x_(50) = 0 imp x_(50) = 15.0429 / 0.2322 approx 64.78 degree "F". $
    (A la vista, coincide con la inflexión de la curva en la slide 4).

    *2. Probabilidades estimadas:*
    Usando $est(pi)(x) = exp(15.0429 - 0.2322 x) / (1 + exp(15.0429 - 0.2322 x))$:
    - $x = 75 degree "F"$: $est(eta) = -2.372 imp est(pi)(75) approx 0.0853$ ($8.5%$).
    - $x = 70 degree "F"$: $est(eta) = -1.211 imp est(pi)(70) approx 0.2295$ ($23.0%$).
    - $x = 65 degree "F"$: $est(eta) = -0.050 imp est(pi)(65) approx 0.4875$ ($48.8%$).
    - $x = 53 degree "F"$: $est(eta) = 2.736 imp est(pi)(53) approx 0.9391$ ($93.9%$).
    - $x = 31 degree "F"$: $est(eta) = 7.845 imp est(pi)(31) approx 0.9996$ ($99.96%$, nótese que es una fuerte *extrapolación* fuera del rango observado $[53, 81] degree "F"$).

    *3. Contrastes de hipótesis ($H_0: beta = 0$ vs. $H_1: beta != 0$, nivel $0.05$):*
    - *Test de Wald:*
      $ Z = (-0.2322) / 0.1082 approx -2.146. $
      Como $abs(Z) = 2.146 >= z_(0.025) = 1.96$ ($p approx 0.032$), *rechazamos $H_0$*.
    - *Test LRT:*
      Bajo $H_0$, $est(pi)_0 = 7 / 23 approx 0.3043$ (y $est(alpha)_0 = ln(7 / 16) approx -0.8267$). La log-verosimilitud nula es:
      $ ell(est(alpha)_0, 0) = 7 ln(7 / 23) + 16 ln(16 / 23) approx -14.1336. $
      Luego:
      $ -2 ln lambda = 2 lr([-10.1576 - (-14.1336)]) = 2 (3.9760) = 7.952. $
      Como $7.952 >= chi^2_(1, 0.05) = 3.841$ ($p approx 0.0048$), *rechazamos $H_0$* (aquí se aprecia cómo el LRT brinda evidencia aún más contundente que Wald en $n = 23$).
  ],
)
