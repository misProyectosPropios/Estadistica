#import "template.typ": *

#clase-header(
  19,
  "Inferencia y estimación bayesiana",
  fuente: "Clases/Class19-estimacion bayesiana.pdf",
  modalidad: "slides",
  notas: "Clase solo en diapositivas (sin transcripción .txt); se agregan demostraciones de conjugación (Beta–Binomial y Normal–Normal), optimalidad de la media posterior, actualización secuencial y un ejemplo numérico adicional.",
)

== 1. Motivación: el problema de la moneda

Supongamos que arrojamos una moneda de 1 peso argentino y queremos estimar $p = P("cruz")$ para predecir la siguiente tirada (pp. 2–10).
- Tras 3 cruces consecutivas, el estimador de máxima verosimilitud (MLE) es $est(p)_"MLE" = 3 / 3 = 1$.
- Tras *6 cruces consecutivas* ($n = 6, y = 6$), el MLE sigue siendo $est(p)_"MLE" = 6 / 6 = 1$.

Los intervalos de confianza frecuentistas del $95\%$ para $n = 6, y = 6$ (pp. 7–8) son:

#align(center)[
  #table(
    columns: 3,
    align: (left, center, left),
    [*Método*], [*IC 95%*], [*Observación*],
    [Wald], [$[1.000; 1.000]$], [Colapsa en $1$ porque $est(SE) = sqrt(est(p)(1 - est(p)) / n) = 0$.],
    [Wilson score], [$[0.576; 1.000]$], [No incluye $0.5$.],
    [Clopper–Pearson], [$[0.540; 1.000]$], [Exacto; tampoco incluye $0.5$.],
  )
]

El análisis frecuentista estándar concluye descartar $H_0 : p = 0.5$ al $95\%$ de confianza y, si usamos el MLE como predicción puntual, asigna $p("cruz") = 1$ (imposible que salga cara). Esto contrasta dos posturas extremas (p. 10):
- *Solo creencia previa:* "con una moneda equilibrada pueden ocurrir rachas y no tiene memoria" $imp p("cruz") = 0.5$.
- *Solo muestra:* "es raro ver tantas cruces seguidas, está muy desequilibrada" $imp p("cruz") = 1$.

La *inferencia bayesiana* permite combinar formalmente *ambas fuentes de información*: los datos observados en la muestra *y* el conocimiento previo sobre el proceso subyacente (p. 11).

== 2. Enfoque frecuentista vs. enfoque bayesiano

#ecuacion-bloque(
  "Comparación de paradigmas",
  origen: "Diapositivas, p. 12",
  [
    #table(
      columns: (auto, 1fr, 1fr),
      align: (left + top, left + top, left + top),
      [*Aspecto*], [*Inferencia frecuentista*], [*Inferencia bayesiana*],
      [Naturaleza de la muestra $X_n$],
      [Aleatoria (se considera el muestreo repetido).],
      [Fija (se condiciona en los datos observados).],

      [Naturaleza del parámetro $theta$ (ej. $p$)],
      [Fijo (desconocido).],
      [Variable aleatoria (su distribución representa incertidumbre).],

      [Pregunta central],
      ["Suponiendo $H_0$ verdadera, ¿qué tan raro sería obtener el dato medido?" ($P(D given H)$).],
      ["Dado cierto conocimiento previo y este dato medido, ¿qué tan probable es este valor del parámetro?" ($P(H given D)$).],
    )
  ],
  comentario: [
    Esta distinción también cambia la interpretación de los intervalos: un *IC frecuentista* del $95\%$ significa que el $95\%$ de los intervalos construidos al repetir el experimento contendrían al parámetro fijo $theta$; un *intervalo de credibilidad bayesiano* del $95\%$ (como el *HDI*, *Highest Density Interval*) significa directamente que $P(theta in I given D) = 0.95$.
  ],
)

=== Regla de Bayes para inferencia

Partiendo de $P(A given B) P(B) = P(B given A) P(A)$ (Clase 2) y reemplazando por una hipótesis o parámetro $H$ (o $theta$) y los datos $D$ (o $x$), obtenemos (p. 13):

$
  underbrace(P(H given D), "posterior") = (overbrace(P(D given H), "verosimilitud (likelihood)") dot overbrace(P(H), "prior")) / underbrace(P(D), "evidencia / marginal").
$

- *Prior* $pi(theta)$: distribución de probabilidad previa del parámetro (conocimiento anterior a ver los datos).
- *Likelihood* $f(x given theta)$: distribución de muestreo de los datos dado el parámetro.
- *Posterior* $pi(theta given x)$: distribución actualizada del parámetro luego de observar $x$.
- *Probabilidad marginal de los datos* $m(x) = integral f(x given theta) pi(theta) dd(theta)$: factor de normalización que no depende de $theta$. Por eso suele escribirse simplemente:
  $ pi(theta given x) #sym.prop f(x given theta) pi(theta). $

== 3. Modelo Beta–Binomial (familias conjugadas)

Siguiendo a Casella & Berger (2024, sec. 7.2.3 y ej. 7.2.14, citado en p. 14), modelamos el problema de la moneda asignando a $p$ una distribución previa $BetaDist(alpha, beta)$.

#definicion-bloque(
  "Familia previa conjugada",
  origen: "Casella & Berger (2024), sec. 7.2.3",
  [
    Dada una familia de verosimilitudes ${f(x given theta) : theta in Theta}$, una familia $cal(F)$ de distribuciones previas se dice *conjugada* si, siempre que la prior $pi(theta)$ pertenezca a $cal(F)$, la posterior $pi(theta given x)$ también pertenece a $cal(F)$ para cualquier observación $x$.
  ],
  intuicion: [
    La conjugación evita calcular integrales numéricas para la constante de normalización $m(x)$: actualizar la creencia se reduce a actualizar unos pocos parámetros (hiperparámetros de la prior).
  ],
)

#teorema-bloque(
  tipo: "Teorema",
  "Conjugación Beta–Binomial y media posterior",
  origen: "Diapositivas, pp. 14–19 — Casella & Berger (2024), ej. 7.2.14",
  hipotesis: [
    - Condicionado a $p in (0, 1)$, la cantidad de éxitos sigue $Y given p tilde.op Bin(n, p)$.
    - La distribución previa de $p$ es $p tilde.op BetaDist(alpha, beta)$ con hiperparámetros $alpha > 0, beta > 0$.
  ],
  enunciado: [
    La distribución posterior de $p$ dado $Y = y$ es
    $ p given (Y = y) tilde.op BetaDist(y + alpha, n - y + beta). $
    En particular, el estimador bayesiano por media posterior es
    $
      est(p)_B = Esp[p given Y = y] = (y + alpha) / (alpha + beta + n) = (n / (alpha + beta + n)) (y / n) + ((alpha + beta) / (alpha + beta + n)) (alpha / (alpha + beta)).
    $
  ],
  idea: [
    Multiplicar la verosimilitud binomial por la densidad Beta, conservar solo los factores que dependen de $p$, y reconocer el núcleo (*kernel*) de una nueva distribución Beta.
  ],
  demostracion: [
    La función de probabilidad binomial es $P(Y = y given p) = comb(n, y) p^y (1 - p)^(n - y)$ y la densidad previa es
    $ pi(p) = (Gamma(alpha + beta)) / (Gamma(alpha) Gamma(beta)) p^(alpha - 1) (1 - p)^(beta - 1), quad p in (0, 1). $
    Aplicando el teorema de Bayes y absorbiendo en la constante de proporcionalidad todos los factores independientes de $p$:
    $
      pi(p given y) & #sym.prop p^y (1 - p)^(n - y) dot p^(alpha - 1) (1 - p)^(beta - 1) \
                    & = p^((y + alpha) - 1) (1 - p)^((n - y + beta) - 1), quad p in (0, 1).
    $
    Este es exactamente el núcleo de una distribución $BetaDist(y + alpha, n - y + beta)$, con lo que la constante de normalización queda fijada por unicidad. Como la esperanza de $BetaDist(a, b)$ es $a / (a + b)$, se obtiene
    $ Esp[p given Y = y] = (y + alpha) / ((y + alpha) + (n - y + beta)) = (y + alpha) / (alpha + beta + n), $
    que se reescribe inmediatamente como combinación convexa de $y / n$ y $alpha / (alpha + beta)$.
  ],
  aplicacion: [
    El estimador $est(p)_B$ es un *promedio ponderado* (*shrinkage*) entre la *media muestral* $y / n$ (con peso $n / (alpha + beta + n)$) y la *media previa* $alpha / (alpha + beta)$ (con peso $(alpha + beta) / (alpha + beta + n)$). Los hiperparámetros $alpha$ y $beta$ se interpretan como *pseudo-observaciones* previas ($alpha$ cruces y $beta$ caras). Cuando $n -> oo$, el peso de la prior tiende a $0$ y $est(p)_B -> y / n = est(p)_"MLE"$.
  ],
)

#ejemplo-bloque(
  "Moneda de casino vs. moneda de la calle (n = 6, y = 6)",
  origen: "Diapositivas, pp. 15–17",
  [
    Observamos $n = 6$ tiradas con $y = 6$ cruces. Comparar la distribución posterior y la media posterior bajo dos priors distintas:
    1. *Moneda de casino (prior fuertemente informativa):* $p tilde.op BetaDist(100, 100)$ (media previa $0.5$, concentrada cerca de $0.5$).
    2. *Moneda de la calle (prior plana):* $p tilde.op BetaDist(1, 1) = Unif(0, 1)$ (media previa $0.5$, todos los $p$ igualmente probables).
  ],
  resolucion: [
    1. *Casino:* la posterior es $BetaDist(6 + 100, 0 + 100) = BetaDist(106, 100)$. La curva apenas se desplaza hacia la derecha:
      $ est(p)_B^"casino" = 106 / (100 + 100 + 6) = 106 / 206 approx 0.5146. $
      El peso de los datos es solo $6 / 206 approx 2.9\%$; se necesitarían muchas más cruces para convencernos de que está cargada.

    2. *Calle:* la posterior es $BetaDist(6 + 1, 0 + 1) = BetaDist(7, 1)$, cuya densidad $7 p^6$ se concentra fuertemente cerca de $1$:
      $ est(p)_B^"calle" = (6 + 1) / (1 + 1 + 6) = 7 / 8 = 0.875. $
      A diferencia del MLE ($est(p) = 1$), no descarta por completo que salga cara ($12.5\%$). Esta fórmula $(y + 1) / (n + 2)$ se conoce como *regla de sucesión de Laplace*.
  ],
)

#profundizacion(titulo: "Otro par conjugado fundamental: Normal–Normal")[
  Además de Beta–Binomial, el caso *Normal–Normal* (media desconocida con varianza conocida) es clave en estadística.

  #teorema-bloque(
    tipo: "Teorema",
    "Conjugación Normal–Normal",
    origen: "Complemento teórico (Casella & Berger / Gelman et al.)",
    hipotesis: [
      - $X_1, dots, X_n given mu iid Normal(mu, sigma^2)$, con $sigma^2 > 0$ conocida.
      - Prior $mu tilde.op Normal(mu_0, tau_0^2)$, con $mu_0 in RR$ y $tau_0^2 > 0$ conocidos.
    ],
    enunciado: [
      La distribución posterior de $mu$ dado $x = (x_1, dots, x_n)$ es $Normal(mu_n, tau_n^2)$, donde
      $
        1 / tau_n^2 = 1 / tau_0^2 + n / sigma^2, quad mu_n = (n / sigma^2) / (1 / tau_0^2 + n / sigma^2) prom(x) + (1 / tau_0^2) / (1 / tau_0^2 + n / sigma^2) mu_0.
      $
    ],
    idea: [
      Sumar los exponentes cuadráticos de la verosimilitud y la prior, y completar cuadrados en $mu$.
    ],
    demostracion: [
      La verosimilitud satisface $f(x given mu) #sym.prop exp(-(n / (2 sigma^2)) (mu - prom(x))^2)$ (ya que $sum (x_i - mu)^2 = sum (x_i - prom(x))^2 + n (prom(x) - mu)^2$). Multiplicando por la prior:
      $
        pi(mu given x) & #sym.prop exp(-1 / 2 [ n / sigma^2 (mu^2 - 2 mu prom(x)) + 1 / tau_0^2 (mu^2 - 2 mu mu_0) ]) \
                       & = exp(-1 / 2 [ (1 / tau_0^2 + n / sigma^2) mu^2 - 2 mu (mu_0 / tau_0^2 + (n prom(x)) / sigma^2) ]).
      $
      Al completar cuadrados se reconoce el núcleo de una normal $exp(-((mu - mu_n)^2) / (2 tau_n^2))$ con precisión $tau_n^(-2) = tau_0^(-2) + n sigma^(-2)$ y media $mu_n = tau_n^2 (mu_0 / tau_0^2 + n prom(x) / sigma^2)$.
    ],
    aplicacion: [
      Las *precisiones* (inversas de las varianzas) se suman: la incertidumbre posterior siempre es menor que la previa y que la muestral ($tau_n^2 < min(tau_0^2, sigma^2 / n)$). Además, en regresión lineal, maximizar la posterior (MAP) con una prior gaussiana centrada en $0$ para los coeficientes equivale exactamente a la *regresión Ridge* (penalización $L_2$).
    ],
  )

  #ejemplo-bloque(
    "Medición de temperatura con un sensor (Normal–Normal)",
    origen: "Ejemplo numérico complementario",
    [
      Se mide la temperatura $mu$ de un laboratorio con un sensor de error $sigma = 2$. A priori se cree que $mu tilde.op Normal(20, 4^2)$ ($mu_0 = 20, tau_0^2 = 16$). Se toman $n = 4$ lecturas con promedio $prom(x) = 24$. Hallar la posterior y el intervalo de credibilidad del $95\%$.
    ],
    resolucion: [
      - Precisión previa: $1 / tau_0^2 = 1 / 16 = 0.0625$. Precisión muestral: $n / sigma^2 = 4 / 4 = 1$.
      - Precisión posterior: $1 / tau_n^2 = 1 + 1 / 16 = 17 / 16 imp tau_n^2 = 16 / 17 approx 0.9412$, $tau_n approx 0.970$.
      - Media posterior (encogimiento desde $24$ hacia $20$):
        $ mu_n = (16 / 17) (24) + (1 / 17) (20) = 404 / 17 approx 23.765. $
      - Intervalo de credibilidad del $95\%$: $23.765 plus.minus 1.96 (0.970) approx [21.86; 25.67]$ (frente al IC frecuentista $24 plus.minus 1.96 (2 / 2) = [22.04; 25.96]$).
    ],
  )
]

#profundizacion(titulo: "¿Por qué usar la media posterior como estimador puntual?")[
  #teorema-bloque(
    tipo: "Proposición",
    "Optimalidad de la media posterior bajo pérdida cuadrática",
    origen: "Complemento teórico (teoría de la decisión bayesiana)",
    hipotesis: [
      - Sea $pi(theta given x)$ la distribución posterior con $Esp[theta^2 given x] < oo$.
      - Se busca un estimador puntual $est(theta) = delta(x)$ que minimice la pérdida cuadrática esperada posterior $Esp[(theta - a)^2 given x]$.
    ],
    enunciado: [
      El único minimizador de $Esp[(theta - a)^2 given x]$ es la *media posterior* $a^* = Esp[theta given x]$.
    ],
    idea: [
      Sumar y restar $Esp[theta given x]$ dentro del cuadrado (o derivar respecto de $a$ e igualar a cero).
    ],
    demostracion: [
      Sea $m = Esp[theta given x]$. Entonces
      $
        Esp[(theta - a)^2 given x] &= Esp[(theta - m + m - a)^2 given x] \
        &= Esp[(theta - m)^2 given x] + 2 (m - a) underbrace(Esp[theta - m given x], = 0) + (m - a)^2 \
        &= Var(theta given x) + (m - a)^2 >= Var(theta given x),
      $
      con igualdad si y solo si $a = m = Esp[theta given x]$.
    ],
    aplicacion: [
      Análogamente, si se minimiza la pérdida absoluta $abs(theta - a)$ el estimador óptimo es la *mediana posterior*, y si se maximiza directamente $pi(theta given x)$ se obtiene el estimador *MAP* (*Maximum A Posteriori*). Además, en Beta–Binomial, la *probabilidad predictiva posterior* de una nueva cruz es $P(Y_(n+1) = 1 given y) = Esp[p given y] = est(p)_B$.
    ],
  )
]

== 4. El rol de las priors en regresión lineal bayesiana

¿Cómo elegir una prior *no informativa* cuando no tenemos conocimiento previo fuerte? (pp. 20–25, basado en Jake VanderPlas, 2014).

=== Una prior uniforme no siempre es "no informativa"

Si queremos ajustar una recta $y = m x + b$ y colocamos una prior *uniforme en la pendiente* $m$ (pendientes equiespaciadas, pp. 22–23), al graficar esas rectas en el plano $(x, y)$ se observa que se amontonan cerca de la vertical: casi toda la masa angular cae en pendientes grandes ($abs(m) > 1$ ocupa el rango $(45 degree, 90 degree)$, mientras que todo $m in [1, oo)$ se comprime en $45 degree$). Por lo tanto, una prior uniforme en $m$ *favorece artificialmente pendientes grandes* y penaliza pendientes pequeñas sin motivo real.

=== Jeffreys prior

La *prior de Jeffreys* es una regla sistemática para construir priors *invariantes bajo reparametrizaciones* suaves $phi = g(theta)$, definida a partir de la información de Fisher $I(theta)$ como
$ pi_J (theta) #sym.prop sqrt(det I(theta)). $
En el caso de una recta, exigir que todos los *ángulos* de inclinación $theta = arctan(m)$ sean igualmente probables ($m = tan(theta)$, $dd(m) = (1 + m^2) dd(theta)$) junto con la invariancia bajo rotaciones del plano conduce (en el análisis de Jaynes/VanderPlas) a
$ pi(m) #sym.prop (1 + m^2)^(-3 slash 2), $
que concentra más densidad en pendientes moderadas y decae hacia cero para $abs(m) -> oo$.

=== Comparación empírica en las diapositivas (pp. 24–25)

Con solo *4 puntos seleccionados* de una nube generada con pendiente verdadera $m_"true" = 2.00$, el ajuste por máxima verosimilitud (MLE) arroja $est(m)_"MLE" = 3.61$ (con un IC 95% muy ancho debido al pequeño tamaño muestral):
- *Con Jeffreys prior:* la media posterior es $est(m)_B = 1.89$ (muy cerca del valor verdadero $2.00$) y el intervalo HDI 95% es mucho más acotado que el del MLE.
- *Con prior uniforme en $[-10, 10]$:* la media posterior es $est(m)_B = 3.24$ (sesgada hacia el MLE y casi sin regularización) y el HDI 95% resulta sumamente ancho.

== 5. Actualización secuencial (acumulación de evidencia)

Una de las propiedades más elegantes de la inferencia bayesiana es que permite incorporar nuevos datos de forma incremental (pp. 26–29): *la posterior es la nueva prior*.

#teorema-bloque(
  tipo: "Proposición",
  "Coherencia de la actualización secuencial",
  origen: "Diapositivas, pp. 26–27",
  hipotesis: [
    - Se observan dos conjuntos de datos $D_1$ y $D_2$ con $P(D_1, D_2) > 0$.
    - La prior inicial es $p(H)$ y la primera posterior es $p(H given D_1) = (p(D_1 given H) p(H)) / p(D_1)$.
  ],
  enunciado: [
    Al observar $D_2$ después de $D_1$, la posterior conjunta coincide con actualizar usando $p(H given D_1)$ como nueva prior:
    $ p(H given D_2, D_1) = (p(D_2 given H, D_1) p(H given D_1)) / p(D_2 given D_1). $
    En particular, si $D_1$ y $D_2$ son condicionalmente independientes dado $H$ ($p(D_2 given H, D_1) = p(D_2 given H)$), actualizar primero con $D_1$ y luego con $D_2$ da exactamente el mismo resultado que actualizar con $(D_1, D_2)$ en un solo paso, sin importar el orden.
  ],
  idea: [
    Sustituir $p(H given D_1)$ y aplicar la regla del producto de la probabilidad condicional en numerador y denominador.
  ],
  demostracion: [
    Reemplazando $p(H given D_1) = p(D_1 given H) p(H) / p(D_1)$ en el lado derecho:
    $
      (p(D_2 given H, D_1) p(H given D_1)) / p(D_2 given D_1) &= (p(D_2 given H, D_1) p(D_1 given H) p(H)) / (p(D_2 given D_1) p(D_1)) \
      &= (p(D_1, D_2 given H) p(H)) / p(D_1, D_2) = p(H given D_1, D_2).
    $
    Si $D_1 indep D_2 given H$, el numerador es $p(D_2 given H) p(D_1 given H) p(H)$, que es simétrico en $D_1$ y $D_2$.
  ],
  aplicacion: [
    En las pp. 26–29, al aumentar el dataset de regresión en *1 solo punto* (de 4 a 5 puntos), el MLE baja de $3.61$ a $2.99$. Al tomar la posterior previa como nueva prior y actualizar secuencialmente, ambas distribuciones posteriores se estrechan: con *Jeffreys prior* la densidad se concentra nítidamente alrededor de la pendiente verdadera $2.00$, mientras que con prior uniforme se acerca al MLE ($2.99$). *(Nota: en la leyenda de las pp. 28–29 figuran los valores de referencia `Bayes slope = 1.89` y `3.24` de la etapa inicial.)*
  ],
)

#profundizacion(titulo: "Resumen: ¿cuándo coincide el bayesiano con el frecuentista?")[
  A medida que aumenta el tamaño muestral $n$:
  1. La verosimilitud $f(x given theta)$ se vuelve cada vez más picuda alrededor de $est(theta)_"MLE"$ y domina sobre la prior $pi(theta)$ (siempre que la prior asigne densidad positiva cerca del valor verdadero $theta_0$, propiedad conocida como *regla de Cromwell*: nunca asignar prior exactamente $0$ a un valor posible).
  2. Tanto la media posterior como el MAP convergen a $est(theta)_"MLE"$ y, por el *teorema de Bernstein–von Mises*, la posterior se aproxima a una normal centrada en $est(theta)_"MLE"$ con varianza igual a la varianza asintótica frecuentista $(n I(theta_0))^(-1)$.
  3. Las diferencias entre ambos enfoques importan sobre todo cuando $n$ es pequeño, cuando existe conocimiento previo sólido o cuando se busca una interpretación probabilística directa y actualización secuencial de la incertidumbre.
]
