#import "template.typ": *

#clase-header(
  13,
  "ANOVA de un factor: comparación de tres o más medias",
  fuente: "Clases/Class13-anova.pdf",
  modalidad: "slides",
  notas: [
    Clase solo con diapositivas (PDF). Se complementa con intuición geométrica, demostración completa de la descomposición de la suma de cuadrados, derivación de los EMV, distribución del estadístico $F$ y un ejemplo numérico resuelto paso a paso. Bibliografía base: Casella y Berger, cap. 11 (sección 11.2).
  ],
)

== 1. Planteo del problema y motivación

Cuando queremos comparar las medias de dos poblaciones normales independientes, disponemos del test $t$ de dos muestras. Sin embargo, en muchos problemas aplicados deseamos comparar $k >= 3$ grupos o tratamientos simultáneamente (por ejemplo, el daño hepático producido por tres toxinas diferentes, con posibles tamaños muestrales distintos $n_1, n_2, dots, n_k$).

#profundizacion(titulo: "¿Por qué no hacer múltiples tests t de a pares?")[
  Si tenemos $k$ grupos, existen $comb(k, 2) = k(k - 1) / 2$ comparaciones posibles de a pares. Si aplicamos un test $t$ independiente de nivel $alpha$ a cada par cuando en realidad todas las medias son iguales ($H_0$ cierta), la probabilidad de cometer al menos un error de tipo I (_family-wise error rate_, FWER) crece rápidamente:
  $ "FWER" = 1 - (1 - alpha)^(comb(k, 2)). $
  Para $alpha = 0.05$ y $k = 3$ ya es $1 - 0.95^3 approx 0.143$; para $k = 5$ ($10$ pares) trepa a $1 - 0.95^(10) approx 0.401$; y para $k = 10$ ($45$ pares) supera el $90%$.

  El *Análisis de la Varianza* (*ANOVA*) resuelve este problema mediante una única prueba global (_omnibus_) de nivel exacto $alpha$. Si el ANOVA rechaza $H_0$, recién entonces se realizan comparaciones múltiples _post-hoc_ (como Tukey o Bonferroni) controlando el error global.
]

== 2. Modelo y supuestos de ANOVA de un factor

#definicion-bloque(
  "Modelo de ANOVA de un factor (Oneway ANOVA)",
  origen: "Class13-anova.pdf, slides 1–2; Casella y Berger §11.2",
  [
    Sean $k >= 2$ grupos (o tratamientos). En el $i$-ésimo grupo se observan $n_i$ variables aleatorias $Y_(i 1), Y_(i 2), dots, Y_(i n_i)$, con tamaño muestral total $N = sum_(i=1)^k n_i$.

    - *Forma de efectos:*
      $ Y_(i j) = mu + alpha_i + epsilon_(i j), quad i = 1, dots, k, quad j = 1, dots, n_i, $
      donde $mu$ es la media global, $alpha_i$ es el efecto del $i$-ésimo tratamiento (suelen imponerse restricciones de identificabilidad como $sum_(i=1)^k n_i alpha_i = 0$) y $epsilon_(i j)$ es el error aleatorio.
    - *Forma de medias de celda (equivalentemente, centrada):* definiendo $theta_i = mu + alpha_i$ (o $theta_i = alpha_i$ tras restar la media global $mu$),
      $ Y_(i j) = theta_i + epsilon_(i j), quad i = 1, dots, k, quad j = 1, dots, n_i. $
  ],
  intuicion: [
    Cada observación se descompone en una parte sistemática dada por la media de su grupo ($theta_i$) más un ruido aleatorio ($epsilon_(i j)$). Si el diseño es *balanceado*, todos los $n_i$ son iguales; en general el modelo admite diseños *desbalanceados* ($n_i$ distintos).
  ],
)

#definicion-bloque(
  "Supuestos clásicos de ANOVA de un factor",
  origen: "Class13-anova.pdf, slide 4; Casella y Berger §11.2",
  [
    Para el modelo $Y_(i j) = theta_i + epsilon_(i j)$ ($i = 1, dots, k$; $j = 1, dots, n_i$) se asumen:
    + *Media cero e incorrelación:* $Esp(epsilon_(i j)) = 0$, $Var(epsilon_(i j)) = sigma_i^2 < infinity$ para todo $i, j$, y $Cov(epsilon_(i j), epsilon_(i' j')) = 0$ salvo que $i = i'$ y $j = j'$.
    + *Normalidad e independencia:* los errores $epsilon_(i j)$ son independientes y normalmente distribuidos.
    + *Homocedasticidad (igualdad de varianzas):* $sigma_i^2 = sigma^2$ para todo $i = 1, dots, k$.

    En conjunto, $epsilon_(i j) iid Normal(0, sigma^2)$, lo que equivale a $Y_(i j) tilde.op Normal(theta_i, sigma^2)$ independientes.
  ],
  intuicion: [
    Geométricamente, en cada nivel $x_i$ del factor tenemos una campana gaussiana del mismo ancho $sigma$, posiblemente desplazada en altura según $theta_i$.
  ],
)

#profundizacion(titulo: "Notación estándar y conexión con regresión lineal")[
  Definimos las medias muestrales por grupo, las varianzas muestrales por grupo y la media global:
  $ prom(Y)_(i dot) = 1 / n_i sum_(j=1)^(n_i) Y_(i j), quad S_i^2 = 1 / (n_i - 1) sum_(j=1)^(n_i) (Y_(i j) - prom(Y)_(i dot))^2, quad prom(prom(Y)) = 1 / N sum_(i=1)^k sum_(j=1)^(n_i) Y_(i j) = 1 / N sum_(i=1)^k n_i prom(Y)_(i dot). $
  Notar que ANOVA de un factor es un *caso particular de regresión lineal múltiple* donde los predictores son variables indicadoras (_dummies_) $D_(i)$ que valen $1$ si la observación pertenece al grupo $i$ y $0$ en caso contrario:
  $ Y = theta_1 D_1 + theta_2 D_2 + dots + theta_k D_k + epsilon. $
  Incluso para $k = 2$, el estadístico $F$ de ANOVA satisface $F = T^2$, donde $T$ es el estadístico del test $t$ de dos muestras con varianza común (_pooled_).
]

== 3. Estimación puntual y varianza agrupada (_pooled_)

Como se señala en la slide 3, la estimación puntual de los parámetros $(theta_1, dots, theta_k, sigma^2)$ se obtiene por máxima verosimilitud (EMV).

#teorema-bloque(
  tipo: "Proposición",
  "Estimadores de máxima verosimilitud y varianza pooleada",
  origen: "Class13-anova.pdf, slides 3 y 6; Casella y Berger ec. (11.2.5)",
  hipotesis: [
    - $Y_(i j) = theta_i + epsilon_(i j)$ con $epsilon_(i j) iid Normal(0, sigma^2)$, $i = 1, dots, k$, $j = 1, dots, n_i$.
    - $N = sum_(i=1)^k n_i > k$.
  ],
  enunciado: [
    Los estimadores de máxima verosimilitud de $theta_1, dots, theta_k$ y $sigma^2$ son:
    $ est(theta)_i = prom(Y)_(i dot) = 1 / n_i sum_(j=1)^(n_i) Y_(i j), quad est(sigma)_"EMV"^2 = 1 / N sum_(i=1)^k sum_(j=1)^(n_i) (Y_(i j) - prom(Y)_(i dot))^2. $
    Corrigiendo el sesgo, el estimador insesgado de $sigma^2$ es la *varianza pooleada* (_pooled variance_):
    $ S_p^2 = 1 / (N - k) sum_(i=1)^k (n_i - 1) S_i^2 = 1 / (N - k) sum_(i=1)^k sum_(j=1)^(n_i) (Y_(i j) - prom(Y)_(i dot))^2. $
  ],
  idea: [
    Escribir la log-verosimilitud conjunta de las $N$ normales independientes y maximizar respecto de cada $theta_i$ y de $sigma^2$. Para el insesgamiento de $S_p^2$, usar que $Esp(S_i^2) = sigma^2$ en cada grupo.
  ],
  demostracion: [
    La función de verosimilitud es
    $ L(theta_1, dots, theta_k, sigma^2) = product_(i=1)^k product_(j=1)^(n_i) 1 / sqrt(2 pi sigma^2) exp(- (y_(i j) - theta_i)^2 / (2 sigma^2)). $
    Tomando logaritmo natural:
    $ ell(theta_1, dots, theta_k, sigma^2) = - N / 2 ln(2 pi) - N / 2 ln(sigma^2) - 1 / (2 sigma^2) sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - theta_i)^2. $
    Derivando respecto de $theta_i$ e igualando a cero (para $sigma^2 > 0$):
    $ pderiv(ell, theta_i) = 1 / sigma^2 sum_(j=1)^(n_i) (y_(i j) - theta_i) = 0 imp est(theta)_i = 1 / n_i sum_(j=1)^(n_i) y_(i j) = prom(y)_(i dot). $
    Derivando respecto de $sigma^2$ (evaluado en $theta_i = est(theta)_i$):
    $ pderiv(ell, (sigma^2)) = - N / (2 sigma^2) + 1 / (2 sigma^4) sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(y)_(i dot))^2 = 0 imp est(sigma)_"EMV"^2 = 1 / N sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(y)_(i dot))^2. $
    Finalmente, como $sum_(j=1)^(n_i) (Y_(i j) - prom(Y)_(i dot))^2 = (n_i - 1) S_i^2$ y cada $S_i^2$ es insesgado para $sigma^2$ (aunque $theta_1, dots, theta_k$ sean distintos):
    $ Esp(S_p^2) = 1 / (N - k) sum_(i=1)^k (n_i - 1) Esp(S_i^2) = (sigma^2 sum_(i=1)^k (n_i - 1)) / (N - k) = (sigma^2 (N - k)) / (N - k) = sigma^2. $
  ],
  aplicacion: [
    $S_p^2$ es un promedio ponderado de las varianzas muestrales de cada grupo (con pesos $n_i - 1$). Mide la variabilidad *intragrupo* (el ruido puro $sigma^2$) y es insesgado *incluso cuando $H_0$ es falsa*, porque cada observación se centra respecto de la media de su propio grupo.
  ],
)

== 4. Descomposición de la suma de cuadrados y contraste $F$

La idea central de ANOVA es descomponer la variabilidad total de los datos en dos fuentes ortogonales: la variabilidad *entre grupos* (_between_, $SSB$) y la variabilidad *dentro de los grupos* (_within_, $SSW$).

#teorema-bloque(
  tipo: "Teorema",
  "Identidad fundamental de descomposición de sumas de cuadrados",
  origen: "Class13-anova.pdf, slide 7; Casella y Berger §11.2.4",
  hipotesis: [
    - $y_(i j) in RR$ para $i = 1, dots, k$ y $j = 1, dots, n_i$, con $N = sum_(i=1)^k n_i$.
    - $prom(y)_(i dot) = 1 / n_i sum_(j=1)^(n_i) y_(i j)$ y $prom(prom(y)) = 1 / N sum_(i=1)^k sum_(j=1)^(n_i) y_(i j)$.
  ],
  enunciado: [
    Se cumple la identidad algebraica exacta:
    $ underbrace(sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(prom(y)))^2, SST) = underbrace(sum_(i=1)^k n_i (prom(y)_(i dot) - prom(prom(y)))^2, SSB) + underbrace(sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(y)_(i dot))^2, SSW). $
    Los grados de libertad también se suman: $(N - 1) = (k - 1) + (N - k)$.
  ],
  idea: [
    Sumar y restar la media del grupo $prom(y)_(i dot)$ dentro del cuadrado, desarrollar el binomio y verificar que el término cruzado se anula porque las desviaciones respecto de la media de cada grupo suman cero.
  ],
  demostracion: [
    Partimos de $SST$ y reescribimos $y_(i j) - prom(prom(y)) = (y_(i j) - prom(y)_(i dot)) + (prom(y)_(i dot) - prom(prom(y)))$:
    $ SST &= sum_(i=1)^k sum_(j=1)^(n_i) lr([(y_(i j) - prom(y)_(i dot)) + (prom(y)_(i dot) - prom(prom(y)))])^2 \
          &= sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(y)_(i dot))^2 + 2 sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(y)_(i dot))(prom(y)_(i dot) - prom(prom(y))) + sum_(i=1)^k sum_(j=1)^(n_i) (prom(y)_(i dot) - prom(prom(y)))^2. $
    El primer término es exactamente $SSW$. En el tercero, $(prom(y)_(i dot) - prom(prom(y)))^2$ no depende de $j$, por lo que sumarlo $n_i$ veces da $sum_(i=1)^k n_i (prom(y)_(i dot) - prom(prom(y)))^2 = SSB$.

    Para el término cruzado, sacamos $(prom(y)_(i dot) - prom(prom(y)))$ fuera de la suma en $j$:
    $ sum_(i=1)^k (prom(y)_(i dot) - prom(prom(y))) sum_(j=1)^(n_i) (y_(i j) - prom(y)_(i dot)) = sum_(i=1)^k (prom(y)_(i dot) - prom(prom(y))) dot underbrace((sum_(j=1)^(n_i) y_(i j) - n_i prom(y)_(i dot)), = 0) = 0. $
    Por lo tanto, $SST = SSB + SSW$.
  ],
  aplicacion: [
    Esta identidad es el equivalente pitagórico en $RR^N$ de descomponer el vector de observaciones centradas en su proyección sobre el subespacio generado por las indicadoras de grupo (dimensión $k - 1$ tras centrar) y su componente ortogonal residual (dimensión $N - k$).
  ],
)

#profundizacion(titulo: "Esperanzas de MSB y MSW: por qué el cociente detecta diferencias")[
  Definimos los *cuadrados medios*:
  $ MSB = SSB / (k - 1), quad MSW = SSW / (N - k) = S_p^2. $
  Bajo los supuestos del modelo (sin asumir $H_0$):
  - $Esp(MSW) = sigma^2$ siempre.
  - Sea $prom(theta) = 1 / N sum_(i=1)^k n_i theta_i$. Se puede demostrar que:
    $ Esp(MSB) = sigma^2 + 1 / (k - 1) sum_(i=1)^k n_i (theta_i - prom(theta))^2. $
  *Interpretación:*
  - Si $H_0: theta_1 = dots = theta_k$ es *verdadera*, entonces $theta_i = prom(theta)$ para todo $i$, así que tanto $MSB$ como $MSW$ estiman $sigma^2$, y su cociente $F = MSB / MSW$ oscila cerca de $1$.
  - Si $H_0$ es *falsa*, el término extra $1 / (k - 1) sum n_i (theta_i - prom(theta))^2 > 0$ infla $MSB$, mientras que $MSW$ sigue estimando $sigma^2$. Por eso, el test es *unilateral a la derecha*: solo rechazamos $H_0$ para valores *grandes* de $F$.
]

#teorema-bloque(
  tipo: "Teorema",
  [Contraste de hipótesis $F$ de ANOVA de nivel $alpha$],
  origen: "Class13-anova.pdf, slides 5–6; Casella y Berger ec. (11.2.14)",
  hipotesis: [
    - Se cumplen los supuestos de ANOVA de un factor: $Y_(i j) tilde.op Normal(theta_i, sigma^2)$ independientes ($i = 1, dots, k$; $j = 1, dots, n_i$; $N = sum_(i=1)^k n_i > k$).
    - Queremos contrastar $H_0: theta_1 = theta_2 = dots = theta_k$ frente a $H_1: theta_i != theta_j$ para algún par $i != j$.
  ],
  enunciado: [
    + $SSW / sigma^2 tilde.op chi^2_(N - k)$ (valga o no $H_0$).
    + Bajo $H_0$, $SSB / sigma^2 tilde.op chi^2_(k - 1)$.
    + $SSB$ y $SSW$ son variables aleatorias independientes.
    + En consecuencia, bajo $H_0$, el *estadístico $F$ de ANOVA* sigue una distribución $F$ de Snedecor con $k - 1$ y $N - k$ grados de libertad:
      $ F = MSB / MSW = (SSB / (k - 1)) / (SSW / (N - k)) = (sum_(i=1)^k n_i (prom(Y)_(i dot) - prom(prom(Y)))^2 / (k - 1)) / S_p^2 tilde.op F_(k - 1, N - k). $
    La región de rechazo de nivel $alpha$ es:
    $ "Rechazar " H_0 " si " F > F_(k - 1, N - k, alpha), $
    equivalentemente $SSB / S_p^2 > (k - 1) F_(k - 1, N - k, alpha)$, donde $F_(k - 1, N - k, alpha)$ es el cuantil superior tal que $Prob(F_(k - 1, N - k) > F_(k - 1, N - k, alpha)) = alpha$.
  ],
  idea: [
    En cada grupo, aplicar el teorema de Cochran/Fisher a la muestra normal (la media y la varianza muestral son independientes, y $(n_i - 1) S_i^2 / sigma^2 tilde.op chi^2_(n_i - 1)$). Sumar variables $chi^2$ independientes y formar el cociente de dos $chi^2$ independientes divididas por sus grados de libertad.
  ],
  demostracion: [
    *1. Distribución de $SSW$:* En cada grupo $i$, $(n_i - 1) S_i^2 / sigma^2 tilde.op chi^2_(n_i - 1)$. Como los $k$ grupos son independientes, por aditividad de la distribución $chi^2$:
    $ SSW / sigma^2 = sum_(i=1)^k ((n_i - 1) S_i^2) / sigma^2 tilde.op chi^2_(sum_(i=1)^k (n_i - 1)) = chi^2_(N - k). $
    *2. Independencia de $SSB$ y $SSW$:* En cada grupo $i$ normal, $prom(Y)_(i dot)$ es independiente de $S_i^2$. Como los grupos son independientes entre sí, el vector $(prom(Y)_(1 dot), dots, prom(Y)_(k dot))$ es independiente del vector $(S_1^2, dots, S_k^2)$. Dado que $SSB$ es función solo de las medias muestrales y $SSW$ es función solo de las varianzas muestrales, $SSB indep SSW$.

    *3. Distribución de $SSB$ bajo $H_0$:* Bajo $H_0$, todos los $Y_(i j) iid Normal(theta, sigma^2)$, por lo que $SST / sigma^2 tilde.op chi^2_(N - 1)$. Por el teorema de Cochran (o usando funciones generadoras de momentos en $SST / sigma^2 = SSB / sigma^2 + SSW / sigma^2$ junto con la independencia de $SSB$ y $SSW$):
    $ M_(SST / sigma^2)(t) = M_(SSB / sigma^2)(t) dot M_(SSW / sigma^2)(t) imp M_(SSB / sigma^2)(t) = (1 - 2 t)^(-(N - 1) / 2) / (1 - 2 t)^(-(N - k) / 2) = (1 - 2 t)^(-(k - 1) / 2), $
    que es la FGM de una $chi^2_(k - 1)$ (para $t < 1 / 2$).

    *4. Cociente $F$:* Dividiendo cada $chi^2$ por sus grados de libertad y formando el cociente, $sigma^2$ se cancela:
    $ F = ((SSB / sigma^2) / (k - 1)) / ((SSW / sigma^2) / (N - k)) = MSB / MSW tilde.op F_(k - 1, N - k). $
    Por lo tanto, bajo $H_0$, $Prob(F > F_(k - 1, N - k, alpha)) = alpha$.
  ],
  aplicacion: [
    Este contraste coincide además con el test de razón de verosimilitudes (LRT) para $H_0: theta_1 = dots = theta_k$ vs. $H_1$: alguna desigualdad. Se resume de manera estándar en la *tabla ANOVA*.
  ],
)

#ecuacion-bloque(
  "Tabla ANOVA general para clasificación de un factor",
  origen: "Class13-anova.pdf, slide 7; Casella y Berger §11.2.4",
  [
    #table(
      columns: (auto, auto, 1fr, auto, auto),
      align: (left, center, left, left, center),
      [*Fuente de variación*], [*Grados de libertad*], [*Suma de cuadrados*], [*Cuadrado medio*], [*Estadístico $F$*],
      [Entre tratamientos], [$k - 1$], [$SSB = sum_(i=1)^k n_i (prom(y)_(i dot) - prom(prom(y)))^2$], [$MSB = SSB / (k - 1)$], [$F = MSB / MSW$],
      [Intragrupo (error)], [$N - k$], [$SSW = sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(y)_(i dot))^2$], [$MSW = SSW / (N - k)$], [],
      [*Total*], [$N - 1$], [$SST = sum_(i=1)^k sum_(j=1)^(n_i) (y_(i j) - prom(prom(y)))^2$], [], [],
    )
  ],
  comentario: [
    En $SST$ se pierde $1$ grado de libertad por estimar la media global; en $SSB$ se pierde $1$ por la restricción de que las $k$ medias grupales ponderadas dan $prom(prom(y))$; y en $SSW$ se pierden $k$ grados de libertad por estimar las $k$ medias grupales.
  ],
)

== 5. Ejemplo resuelto: daño hepático por toxinas

#ejemplo-bloque(
  "Daño al hígado por tres toxinas diferentes",
  origen: "Class13-anova.pdf, slides 1 y 7 (adaptado de Casella y Berger)",
  [
    Se mide un índice de daño hepático $Y$ en individuos expuestos a tres toxinas distintas:
    - *Toxina 1* ($n_1 = 4$): $28, 23, 14, 27$.
    - *Toxina 2* ($n_2 = 6$): $33, 36, 34, 29, 31, 34$.
    - *Toxina 3* ($n_3 = 5$): $18, 21, 20, 22, 24$.

    Asumiendo normalidad e igualdad de varianzas, construir la tabla ANOVA y contrastar $H_0: theta_1 = theta_2 = theta_3$ al nivel $alpha = 0.05$.
  ],
  resolucion: [
    *Paso 1: Tamaños muestrales y medias.*
    Tenemos $k = 3$ grupos y $N = 4 + 6 + 5 = 15$ observaciones.
    - Grupo 1: suma $= 92$, $prom(y)_(1 dot) = 92 / 4 = 23$.
    - Grupo 2: suma $= 197$, $prom(y)_(2 dot) = 197 / 6 approx 32.8333$.
    - Grupo 3: suma $= 105$, $prom(y)_(3 dot) = 105 / 5 = 21$.
    - Media global: suma total $= 92 + 197 + 105 = 394$, luego $prom(prom(y)) = 394 / 15 approx 26.2667$.

    *Paso 2: Suma de cuadrados intragrupo ($SSW$).*
    - Toxina 1: $(28 - 23)^2 + (23 - 23)^2 + (14 - 23)^2 + (27 - 23)^2 = 25 + 0 + 81 + 16 = 122$.
    - Toxina 2: $(33 - 32.8333)^2 + (36 - 32.8333)^2 + (34 - 32.8333)^2 + (29 - 32.8333)^2 + (31 - 32.8333)^2 + (34 - 32.8333)^2 = 185 / 6 approx 30.8333$.
    - Toxina 3: $(18 - 21)^2 + (21 - 21)^2 + (20 - 21)^2 + (22 - 21)^2 + (24 - 21)^2 = 9 + 0 + 1 + 1 + 9 = 20$.
    - Total intragrupo: $SSW = 122 + 30.8333 + 20 = 172.8333$.

    *Paso 3: Suma de cuadrados entre grupos ($SSB$) y total ($SST$).*
    $ SSB &= 4 (23 - 26.2667)^2 + 6 (32.8333 - 26.2667)^2 + 5 (21 - 26.2667)^2 \
          &= 4 (10.6711) + 6 (43.1211) + 5 (27.7378) = 42.6844 + 258.7267 + 138.6889 = 440.10. $
    Verificamos: $SST = SSB + SSW = 440.10 + 172.8333 = 612.9333$.

    *Paso 4: Cuadrados medios y estadístico $F$.*
    $ MSB = 440.10 / (3 - 1) = 220.05, quad MSW = S_p^2 = 172.8333 / (15 - 3) approx 14.4028, $
    $ F = 220.05 / 14.4028 approx 15.2783. $

    #table(
      columns: (auto, auto, auto, auto, auto),
      align: (left, center, right, right, right),
      [*Fuente*], [*gl*], [*SS*], [*MS*], [*$F$*],
      [Entre toxinas], [$2$], [$440.10$], [$220.05$], [$15.28$],
      [Intragrupo], [$12$], [$172.83$], [$14.40$], [],
      [*Total*], [$14$], [$612.93$], [], [],
    )

    *Paso 5: Decisión.*
    Para $alpha = 0.05$, el valor crítico es $F_(2, 12, 0.05) approx 3.885$. Como $F = 15.28 > 3.885$ (de hecho $p < 0.0005$), *rechazamos $H_0$*. Hay evidencia estadísticamente muy fuerte de que al menos dos toxinas difieren en el daño hepático medio que provocan (a simple vista, la Toxina 2 presenta una media notablemente mayor).

    _Aclaración sobre la tabla impresa en la slide 7:_ En la diapositiva 7 se reprodujo la tabla completa de Casella y Berger correspondiente a la versión del dataset con *4 toxinas* ($k = 4$, $N = 19$), donde figuran $"gl"_B = 3$, $"gl"_W = 15$, $"gl"_T = 18$, $SSB = 995.90$, $SSW = 190.83$, $SST = 1186.73$, $MSB = 331.97$, $MSW = 12.72$, $F = 26.09$ y $p = 0.000003$. En ambos casos se rechaza contundentemente $H_0$, pero aquí calculamos exactamente con las 3 columnas visibles ($k = 3, N = 15$).
  ],
)
