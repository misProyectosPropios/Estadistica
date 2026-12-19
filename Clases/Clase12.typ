#import "template.typ": *

#clase-header(
  12,
  "Regresión lineal simple",
  fuente: "Clases/Class12.txt + Clases/Class12-regresion.pdf",
  modalidad: "mixto",
  notas: [
    *Bibliografía:* *Casella & Berger (2024)*, Secciones 11.3, 11.3.1, 11.3.3.1, 11.3.4 y 11.3.6. \
    *Nota de notación:* siguiendo fielmente a Casella & Berger y las diapositivas, la letra $alpha$ se usa tanto para la *ordenada al origen* de la recta ($alpha + beta x_i$) como para el *nivel de significancia* en contrastes e intervalos de confianza ($1 - alpha$, $t_(n-2, alpha/2)$, $M_alpha$). El contexto distingue siempre ambos significados (cuando conviven en una misma fórmula de confianza, $alpha$ dentro de $alpha + beta x$ es el parámetro y $alpha$ en el subíndice de $t$ o $M_alpha$ es el nivel).
  ],
)

== Introducción a la regresión lineal simple (Sección 11.3)

Hasta ahora modelamos una variable aleatoria mediante una distribución con parámetros constantes. En *regresión* (p. 1) modelamos la relación entre dos variables, permitiendo que la distribución (en particular, la media) de una variable aleatoria dependa del valor de otra.

#definicion-bloque(
  "Modelo de regresión lineal simple y función de regresión poblacional",
  origen: "Class12.txt (Secc. 11.3, C&B) — Class12-regresion.pdf, pp. 2–4",
  [
    Dadas $n$ observaciones $(x_1, Y_1), dots, (x_n, Y_n)$, el modelo de regresión lineal simple postula:
    $
      Y_i = alpha + beta x_i + epsilon.alt_i, quad i = 1, dots, n,
    $
    donde:
    - $Y_i$ es la *variable de respuesta* (aleatoria).
    - $x_i$ es la *covariable* o *variable predictiva* (*feature*), tratada como fija/conocida.
    - $alpha, beta in RR$ son los *parámetros de la relación* (ordenada al origen y pendiente).
    - $epsilon.alt_i$ es el *término de error* (variable aleatoria).

    Suponiendo $Esp(epsilon.alt_i) = 0$, se obtiene la *función de regresión poblacional*:
    $
      Esp(Y_i) = alpha + beta x_i, quad "o enfatizando el condicionamiento: " Esp(Y_i given x_i) = alpha + beta x_i.
    $
  ],
  intuicion: [
    En las diapositivas se recomienda evitar los términos «variable independiente» y «dependiente» (para no confundirlos con independencia probabilística). Además, *lineal* significa *lineal en los parámetros* $alpha$ y $beta$ (p. 4): por ejemplo, $Esp(Y_i given x_i) = alpha + beta x_i^2$ y $Esp(log Y_i given x_i) = alpha + beta (1/x_i)$ *sí* son regresiones lineales, mientras que $Esp(Y_i given x_i) = alpha + beta^2 x_i$ *no* lo es.
  ],
)

#definicion-bloque(
  "Cantidades muestrales de resumen (C&B 11.3.5–11.3.7)",
  origen: "Class12-regresion.pdf, p. 5",
  [
    A partir de los datos $(x_1, y_1), dots, (x_n, y_n)$ se definen las *medias muestrales*:
    $
      prom(x) = 1 / n sum_(i=1)^n x_i, quad prom(y) = 1 / n sum_(i=1)^n y_i,
    $
    las *sumas de cuadrados*:
    $
      S_(x x) = sum_(i=1)^n (x_i - prom(x))^2, quad S_(y y) = sum_(i=1)^n (y_i - prom(y))^2,
    $
    y la *suma de productos cruzados*:
    $
      S_(x y) = sum_(i=1)^n (x_i - prom(x))(y_i - prom(y)).
    $
  ],
)

== Método de cuadrados mínimos (Sección 11.3.1)

#definicion-bloque(
  "Suma de los residuos cuadrados (RSS)",
  origen: "Class12-regresion.pdf, p. 6",
  [
    Dada una recta candidata $y = c + d x$, el $i$-ésimo *residuo* es la distancia vertical con signo $y_i - (c + d x_i)$ entre el punto observado y la recta. La *suma de los residuos cuadrados* (*Residual Sum of Squares*) es:
    $
      RSS(c, d) = sum_(i=1)^n (y_i - (c + d x_i))^2.
    $
    Los *estimadores de cuadrados mínimos* $(a, b)$ son los valores que minimizan $RSS(c, d)$ sobre $(c, d) in RR^2$.
  ],
)

#teorema-bloque(
  "Estimadores de mínimos cuadrados ordinarios",
  origen: "Class12.txt (Secc. 11.3.1, C&B) — Class12-regresion.pdf, pp. 5–7",
  hipotesis: [
    - Datos $(x_1, y_1), dots, (x_n, y_n)$ con al menos dos valores distintos de $x_i$ (de modo que $S_(x x) > 0$).
  ],
  enunciado: [
    El único par $(a, b) in RR^2$ que minimiza $RSS(c, d) = sum_(i=1)^n (y_i - (c + d x_i))^2$ está dado por:
    $
      b = S_(x y) / S_(x x), quad a = prom(y) - b prom(x).
    $
  ],
  idea: [
    Minimizar primero respecto de $c$ manteniendo $d$ fijo (usando que la media minimiza la suma de cuadrados de desvíos, Teorema 5.2.4 de C&B), sustituir en $RSS$ y luego minimizar la cuadrática resultante en $d$.
  ],
  demostracion: [
    Para cualquier $d in RR$ fijo, reescribimos:
    $
      sum_(i=1)^n (y_i - (c + d x_i))^2 = sum_(i=1)^n ((y_i - d x_i) - c)^2.
    $
    Por el Teorema 5.2.4 de Casella & Berger (el valor que minimiza $sum_(i=1)^n (z_i - c)^2$ es $c = prom(z)$), el único minimizador en $c$ es:
    $
      c(d) = 1 / n sum_(i=1)^n (y_i - d x_i) = prom(y) - d prom(x).
    $
    Sustituyendo $c(d)$ en $RSS$ obtenemos una función solo de $d$:
    $
      g(d) &= sum_(i=1)^n ((y_i - d x_i) - (prom(y) - d prom(x)))^2 = sum_(i=1)^n ((y_i - prom(y)) - d (x_i - prom(x)))^2 \
      &= sum_(i=1)^n (y_i - prom(y))^2 - 2 d sum_(i=1)^n (x_i - prom(x))(y_i - prom(y)) + d^2 sum_(i=1)^n (x_i - prom(x))^2 \
      &= S_(y y) - 2 d S_(x y) + d^2 S_(x x).
    $
    Derivando respecto de $d$ e igualando a cero:
    $
      g'(d) = -2 S_(x y) + 2 d S_(x x) = 0 iff d = S_(x y) / S_(x x) =: b.
    $
    Como $g''(d) = 2 S_(x x) > 0$, $d = b$ es el único mínimo global, y en consecuencia $a = c(b) = prom(y) - b prom(x)$.
  ],
  aplicacion: [
    Nótese que la recta ajustada $est(y) = a + b x$ siempre pasa por el centro de masa $(prom(x), prom(y))$ y que la suma de los residuos es nula: $sum_(i=1)^n (y_i - est(y)_i) = 0$.
  ],
)

*Asimetría de la regresión (p. 8):* estimar $Y = a + b x$ *no* equivale a estimar $X = a' + b' y$ y despejar $Y$. Al minimizar el $RSS$ «invertido» (distancias *horizontales* $sum (x_i - (c' + d' y_i))^2$), se obtiene:
$
  b' = S_(x y) / S_(y y), quad a' = prom(x) - b' prom(y)
  quad imp quad est(y) = -(a' / b') + (1 / b') x.
$
Como $b = S_(x y) / S_(x x)$ y $1/b' = S_(y y) / S_(x y)$, ambas pendientes coinciden únicamente cuando $S_(x y)^2 = S_(x x) S_(y y)$ (es decir, $r^2 = 1$, todos los puntos perfectamente alineados). Asimismo, la p. 24 ilustra que los *cuadrados mínimos ordinarios* minimizan distancias *verticales*, a diferencia de los *cuadrados mínimos ortogonales*, que minimizan distancias *perpendiculares* a la recta.

== Modelo normal condicional (Sección 11.3.3.1)

Hasta aquí, $(a, b)$ surgieron puramente de una optimización geométrica, sin supuestos distribucionales. Para construir intervalos de confianza y tests, se introduce un modelo estadístico (p. 9).

#definicion-bloque(
  "Modelo normal condicional de regresión (C&B 11.3.22)",
  origen: "Class12.txt (Secc. 11.3.3.1, C&B) — Class12-regresion.pdf, p. 9",
  [
    Condicionalmente a los valores fijos $x_1, dots, x_n$, se supone que:
    $
      Y_i tilde Normal(alpha + beta x_i, sigma^2), quad i = 1, dots, n,
    $
    son *independientes* (pero *no* idénticamente distribuidas: tienen *igual varianza* $sigma^2$ —homocedasticidad— y *distinta media* $alpha + beta x_i$). Equivalentemente:
    $
      Y_i = alpha + beta x_i + epsilon.alt_i, quad "con " epsilon.alt_1, dots, epsilon.alt_n iid Normal(0, sigma^2).
    $
  ],
)

#ecuacion-bloque(
  "Función de densidad conjunta de Y (C&B 11.3.24)",
  origen: "Class12-regresion.pdf, p. 10",
  [
    Por independencia de $Y_1, dots, Y_n$:
    $
      f(bold(y) given alpha, beta, sigma^2) &= product_(i=1)^n f(y_i given alpha, beta, sigma^2)
      = product_(i=1)^n 1 / (sqrt(2 pi) sigma) exp(- (y_i - (alpha + beta x_i))^2 / (2 sigma^2)) \
      &= 1 / ((2 pi)^(n/2) sigma^n) exp(- (sum_(i=1)^n (y_i - alpha - beta x_i)^2) / (2 sigma^2)).
    $
  ],
)

== Estimación por máxima verosimilitud, contrastes e IC (Sección 11.3.4)

#teorema-bloque(
  "Estimadores de máxima verosimilitud (EMV) en regresión lineal simple",
  origen: "Class12.txt (Secc. 11.3.4, C&B) — Class12-regresion.pdf, pp. 11–12",
  hipotesis: [
    - Modelo normal condicional $Y_i tilde Normal(alpha + beta x_i, sigma^2)$ independientes, con $S_(x x) > 0$.
  ],
  enunciado: [
    Los EMV de $alpha$, $beta$ y $sigma^2$ son:
    $
      est(beta) = b = S_(x y) / S_(x x), quad
      est(alpha) = a = prom(y) - est(beta) prom(x), quad
      est(sigma)^2 = 1 / n sum_(i=1)^n (y_i - est(alpha) - est(beta) x_i)^2 = RSS / n.
    $
  ],
  idea: [
    Maximizar la log-verosimilitud primero en $(alpha, beta)$ para $sigma^2$ fijo (lo que equivale a minimizar $RSS$) y luego derivar respecto de $sigma^2$.
  ],
  demostracion: [
    Tomando logaritmo natural en la densidad conjunta:
    $
      log L(alpha, beta, sigma^2 given bold(x), bold(y)) = - n / 2 log(2 pi) - n / 2 log sigma^2 - (sum_(i=1)^n (y_i - alpha - beta x_i)^2) / (2 sigma^2).
    $
    Para cualquier $sigma^2 > 0$ fijo, los dos primeros términos son constantes y el tercero lleva signo negativo, por lo que maximizar $log L$ respecto de $(alpha, beta)$ equivale exactamente a *minimizar* $RSS(alpha, beta) = sum_(i=1)^n (y_i - alpha - beta x_i)^2$. Por el teorema de mínimos cuadrados, los maximizadores son $est(beta) = S_(x y)/S_(x x)$ y $est(alpha) = prom(y) - est(beta) prom(x)$ (independientes de $sigma^2$).

    Sustituyendo $(est(alpha), est(beta))$ en $log L$ y derivando respecto de $v = sigma^2$:
    $
      partial / (partial v) (- n / 2 log(2 pi) - n / 2 log v - RSS / (2 v)) = - n / (2 v) + RSS / (2 v^2) = 0
      iff v = RSS / n.
    $
    Como la derivada es positiva para $v < RSS/n$ y negativa para $v > RSS/n$, $est(sigma)^2 = RSS/n$ es el máximo global.
  ],
  aplicacion: [
    Bajo normalidad, los estimadores de mínimos cuadrados *coinciden* con los EMV, dotándolos de un marco inferencial exacto.
  ],
)

*Sesgo de $est(sigma)^2$ y estimador corregido $S^2$ (p. 13):* los estimadores $est(alpha)$ y $est(beta)$ son insesgados, pero el EMV $est(sigma)^2$ tiene sesgo hacia abajo:
$
  Esp(est(sigma)^2) = (n - 2) / n sigma^2.
$
(La diapositiva p. 13 contiene `\hat{a}`, `\hat{b}` y `\hat{s}^2` sin renderizar, refiriéndose a $est(alpha)$, $est(beta)$ y $est(sigma)^2$.) Por ello se utiliza el *estimador insesgado* de $sigma^2$:
$
  S^2 = n / (n - 2) est(sigma)^2 = 1 / (n - 2) sum_(i=1)^n (y_i - est(alpha) - est(beta) x_i)^2 = 1 / (n - 2) sum_(i=1)^n est(epsilon.alt)_i^2 = RSS / (n - 2),
$
donde se pierden *dos* grados de libertad al haber estimado dos parámetros ($alpha$ y $beta$).

#teorema-bloque(
  "Distribución muestral de α̂, β̂ y S² (C&B Teorema 11.3.3)",
  origen: "Class12-regresion.pdf, p. 14",
  hipotesis: [
    - Modelo normal condicional $Y_i tilde Normal(alpha + beta x_i, sigma^2)$ independientes, con $n >= 3$ y $S_(x x) > 0$.
  ],
  enunciado: [
    Las distribuciones muestrales de $est(alpha)$, $est(beta)$ y $S^2$ satisfacen:
    $
      est(alpha) tilde Normal(alpha, sigma^2 / (n S_(x x)) sum_(i=1)^n x_i^2), quad
      est(beta) tilde Normal(beta, sigma^2 / S_(x x)), quad
      Cov(est(alpha), est(beta)) = (-sigma^2 prom(x)) / S_(x x).
    $
    Además, $(est(alpha), est(beta))$ y $S^2$ son independientes, y:
    $
      ((n - 2) S^2) / sigma^2 tilde chi_(n-2)^2.
    $
    *(Nota de la p. 14: en la edición citada de C&B falta el signo igual en $Cov(est(alpha), est(beta)) = -sigma^2 prom(x)/S_(x x)$, aquí corregido.)*
  ],
  idea: [
    Escribir $est(beta)$ y $est(alpha)$ como combinaciones lineales de $Y_1, dots, Y_n$ para calcular sus medias, varianzas, covarianza y normalidad. Usar una base ortonormal (extensión de Helmert) para separar el subespacio de $(1, x)$ (dimensión 2) del subespacio de residuos (dimensión $n - 2$).
  ],
  demostracion: [
    Como $sum_(i=1)^n (x_i - prom(x)) prom(Y) = 0$, podemos escribir $est(beta) = sum_(i=1)^n w_i Y_i$ con pesos determinísticos $w_i = (x_i - prom(x))/S_(x x)$, que cumplen $sum w_i = 0$, $sum w_i x_i = 1$ y $sum w_i^2 = 1/S_(x x)$.

    - *Para $est(beta)$:* al ser combinación lineal de normales independientes, es normal con:
      $
        Esp(est(beta)) = sum_(i=1)^n w_i (alpha + beta x_i) = alpha dot 0 + beta dot 1 = beta, quad
        Var(est(beta)) = sum_(i=1)^n w_i^2 sigma^2 = sigma^2 / S_(x x).
      $
    - *Covarianza entre $prom(Y)$ y $est(beta)$:* $Cov(prom(Y), est(beta)) = sum_(i=1)^n (1/n) w_i sigma^2 = 0$, pues $sum w_i = 0$.
    - *Para $est(alpha) = prom(Y) - est(beta) prom(x)$:* es combinación lineal de normales independientes, luego normal con:
      $
        Esp(est(alpha)) = Esp(prom(Y)) - prom(x) Esp(est(beta)) = (alpha + beta prom(x)) - beta prom(x) = alpha, \
        Var(est(alpha)) = Var(prom(Y)) + prom(x)^2 Var(est(beta)) = sigma^2 (1 / n + prom(x)^2 / S_(x x)) = sigma^2 / (n S_(x x)) (S_(x x) + n prom(x)^2) = sigma^2 / (n S_(x x)) sum_(i=1)^n x_i^2,
      $
      usando $S_(x x) + n prom(x)^2 = sum_(i=1)^n x_i^2$.
    - *Covarianza:* $Cov(est(alpha), est(beta)) = Cov(prom(Y) - est(beta) prom(x), est(beta)) = 0 - prom(x) Var(est(beta)) = -sigma^2 prom(x)/S_(x x)$.
    - *Para $S^2$ e independencia (esbozo):* sea $A$ una matriz ortogonal $n times n$ cuyas dos primeras filas sean los vectores unitarios ortogonales $u_1 = (1/sqrt(n), dots, 1/sqrt(n))$ y $u_2 = ((x_1 - prom(x))/sqrt(S_(x x)), dots, (x_n - prom(x))/sqrt(S_(x x)))$. Para $Z = A (Y - alpha bold(1) - beta bold(x))/sigma iid Normal(0, 1)$, $(est(alpha), est(beta))$ dependen solo de $(Z_1, Z_2)$, mientras que $RSS/sigma^2 = sum_(i=3)^n Z_i^2 tilde chi_(n-2)^2$, lo que prueba simultáneamente la distribución de $(n-2)S^2/sigma^2$ y su independencia respecto de $(est(alpha), est(beta))$.
  ],
  aplicacion: [
    Permite construir estadísticos $t$ exactos para $alpha$ y $beta$, así como la tabla ANOVA y las bandas de confianza de la recta.
  ],
)

#teorema-bloque(
  tipo: "Corolario",
  "Estadísticos t pivote para α y β (C&B 11.3.32–11.3.33)",
  origen: "Class12-regresion.pdf, p. 15",
  hipotesis: [
    - Las mismas del Teorema 11.3.3 ($n >= 3$, $S_(x x) > 0$).
  ],
  enunciado: [
    $
      (est(alpha) - alpha) / (S sqrt((sum_(i=1)^n x_i^2) / (n S_(x x)))) tilde t_(n-2),
      quad "y" quad
      (est(beta) - beta) / (S / sqrt(S_(x x))) tilde t_(n-2).
    $
  ],
  idea: [
    Dividir numerador y denominador por $sigma$ y aplicar la definición constructiva de la distribución $t_(n-2)$.
  ],
  demostracion: [
    Para $est(beta)$:
    $
      (est(beta) - beta) / (S / sqrt(S_(x x))) = ((est(beta) - beta) / (sigma / sqrt(S_(x x)))) / sqrt(((n - 2) S^2 / sigma^2) / (n - 2)).
    $
    Por el Teorema 11.3.3, el numerador es $Normal(0, 1)$, la expresión dentro de la raíz en el denominador es $chi_(n-2)^2 / (n - 2)$, y ambos son independientes. Luego el cociente sigue $t_(n-2)$. La demostración para $est(alpha)$ es idéntica.
  ],
  aplicacion: [
    Fundamenta las inferencias individuales sobre cada parámetro. (Si se quisiera inferencia *simultánea* sobre $(alpha, beta)$, se usaría la distribución $t$ de Student bivariada o el enfoque $F$ de la Sección 11.3.6.)
  ],
)

=== Contraste de hipótesis e intervalo de confianza para β

+ *Intervalo de confianza de nivel $1 - alpha$ para $beta$ (p. 19, C&B 11.3.37):*
  $
    est(beta) - t_(n-2, alpha/2) S / sqrt(S_(x x)) < beta < est(beta) + t_(n-2, alpha/2) S / sqrt(S_(x x)).
  $
+ *Test bilateral general (p. 19, C&B 11.3.38):* para $H_0: beta = beta_0$ vs. $H_1: beta != beta_0$, se rechaza $H_0$ a nivel $alpha$ si:
  $
    abs((est(beta) - beta_0) / (S / sqrt(S_(x x)))) > t_(n-2, alpha/2).
  $
+ *Test de significancia de la pendiente ($H_0: beta = 0$ vs. $H_1: beta != 0$, p. 16, C&B 11.3.34–11.3.35):* \
  Se rechaza $H_0$ si $abs(est(beta) / (S / sqrt(S_(x x)))) > t_(n-2, alpha/2)$, o *equivalentemente* elevando al cuadrado:
  $
    F = est(beta)^2 / (S^2 / S_(x x)) > F_(1, n-2, alpha),
  $
  donde $F_(1, n-2)$ es la *distribución $F$ de Snedecor–Fisher* (cociente de dos $chi^2$ independientes divididas por sus grados de libertad; si $T tilde t_nu$, entonces $T^2 tilde F_(1, nu)$ y $t_(nu, alpha/2)^2 = F_(1, nu, alpha)$). Usando $est(beta) = S_(x y)/S_(x x)$ y $S^2 = RSS/(n-2)$:
  $
    est(beta)^2 / (S^2 / S_(x x)) = (S_(x y)^2 / S_(x x)) / (RSS / (n - 2)) = "Suma de cuadrados de la regresión (SSR)" / ("Suma de cuadrados residual (RSS)" / (n - 2)).
  $

#teorema-bloque(
  "Descomposición de la suma de cuadrados (C&B 11.3.36)",
  origen: "Class12-regresion.pdf, p. 17",
  hipotesis: [
    - $est(y)_i = est(alpha) + est(beta) x_i$ son los valores ajustados por mínimos cuadrados.
  ],
  enunciado: [
    La suma total de cuadrados ($SST$) se descompone en la suma de cuadrados de la regresión ($SSR$) más la suma de cuadrados residual ($RSS$):
    $
      underbrace(sum_(i=1)^n (y_i - prom(y))^2, SST = S_(y y)) = underbrace(sum_(i=1)^n (est(y)_i - prom(y))^2, SSR = S_(x y)^2 / S_(x x)) + underbrace(sum_(i=1)^n (y_i - est(y)_i)^2, RSS = sum est(epsilon.alt)_i^2).
    $
  ],
  idea: [
    Sumar y restar $est(y)_i$ dentro de $(y_i - prom(y))^2$ y verificar que el término cruzado se anula.
  ],
  demostracion: [
    $
      sum_(i=1)^n (y_i - prom(y))^2 = sum_(i=1)^n ((y_i - est(y)_i) + (est(y)_i - prom(y)))^2 = sum_(i=1)^n (y_i - est(y)_i)^2 + sum_(i=1)^n (est(y)_i - prom(y))^2 + 2 sum_(i=1)^n (y_i - est(y)_i)(est(y)_i - prom(y)).
    $
    Como $est(y)_i - prom(y) = (prom(y) + est(beta)(x_i - prom(x))) - prom(y) = est(beta)(x_i - prom(x))$ y $y_i - est(y)_i = (y_i - prom(y)) - est(beta)(x_i - prom(x))$, el término cruzado vale:
    $
      2 est(beta) sum_(i=1)^n ((y_i - prom(y)) - est(beta)(x_i - prom(x)))(x_i - prom(x)) = 2 est(beta) (S_(x y) - est(beta) S_(x x)) = 0,
    $
    pues $est(beta) = S_(x y)/S_(x x)$. Además, $SSR = sum_(i=1)^n est(beta)^2 (x_i - prom(x))^2 = (S_(x y)/S_(x x))^2 S_(x x) = S_(x y)^2 / S_(x x)$.
  ],
  aplicacion: [
    Es la base de la *tabla ANOVA* de regresión y del coeficiente de determinación $r^2$.
  ],
)

#ecuacion-bloque(
  "Tabla ANOVA para regresión lineal simple (C&B Tabla 11.3.2)",
  origen: "Class12-regresion.pdf, p. 18",
  [
    #align(center)[
      #table(
        columns: (auto, auto, auto, auto, auto),
        align: (left, center, center, center, center),
        [*Fuente de variación*], [*Grados de libertad*], [*Suma de cuadrados*], [*Cuadrado medio*], [*Estadístico $F$*],
        [Regresión (pendiente)], [$1$], [$SSR = S_(x y)^2 / S_(x x)$], [$"MS(Reg)" = SSR$], [$F = "MS(Reg)" / "MS(Resid)"$],
        [Residual], [$n - 2$], [$RSS = sum est(epsilon.alt)_i^2$], [$"MS(Resid)" = RSS / (n - 2)$], [],
        [Total], [$n - 1$], [$SST = sum (y_i - prom(y))^2$], [], [],
      )
    ]
    *Ejemplo de la p. 18 (_grape data_):* con $n = 12$ ($"df"_"total" = 11$, $"df"_"reg" = 1$, $"df"_"res" = 10$), $SSR = 6.66$, $RSS = 1.33$, $SST = 7.99$, $"MS(Reg)" = 6.66$, $"MS(Resid)" = 0.133$, $F = 50.23$. Un $F$ tan grande implica un $p$-valor muy chico: la pendiente $beta$ es significativamente distinta de cero.
  ],
)

#definicion-bloque(
  "Coeficiente de determinación r² (bondad del ajuste)",
  origen: "Class12-regresion.pdf, pp. 20–21",
  [
    El *coeficiente de determinación* cuantifica qué proporción de la variación total de $y_1, dots, y_n$ es explicada por la recta ajustada:
    $
      r^2 = SSR / SST = (sum_(i=1)^n (est(y)_i - prom(y))^2) / (sum_(i=1)^n (y_i - prom(y))^2) = S_(x y)^2 / (S_(x x) S_(y y)) = 1 - RSS / SST.
    $
    Por la descomposición $SST = SSR + RSS$, siempre cumple $0 <= r^2 <= 1$.
  ],
  intuicion: [
    Si todos los puntos caen exactamente sobre la recta, $RSS = 0$ y $r^2 = 1$. Si la recta no explica casi nada de la variabilidad de $Y$, $RSS approx SST$ y $r^2 approx 0$. En regresión lineal simple, $r^2$ coincide con el cuadrado del coeficiente de correlación muestral entre $(x_i, y_i)$ (y también entre $(y_i, est(y)_i)$).
  ],
)

== Estimaciones e intervalos de confianza simultáneos (Sección 11.3.6)

Si queremos estimar la recta media $alpha + beta x$ en un punto $x$ fijo, usamos $est(alpha) + est(beta) x$. Como $Var(est(alpha) + est(beta) x) = sigma^2 (1/n + (x - prom(x))^2 / S_(x x))$, el IC puntual de nivel $1 - alpha$ es:
$
  est(alpha) + est(beta) x plus.minus t_(n-2, alpha/2) S sqrt(1 / n + (x - prom(x))^2 / S_(x x)).
$
Sin embargo, si queremos cubrir *simultáneamente* la recta para varios (o *todos*) los valores de $x in RR$ (como muestra la p. 22, comparando un IC $t$ puntual en $x = 3.5$, dos IC de Bonferroni en $x = 1, 3$ y las bandas de Scheffé), necesitamos un factor crítico mayor que $t_(n-2, alpha/2)$.

#teorema-bloque(
  "Banda de confianza simultánea de Scheffé / Working–Hotelling (C&B Teorema 11.3.6)",
  origen: "Class12.txt (Secc. 11.3.6, C&B) — Class12-regresion.pdf, pp. 22–23",
  hipotesis: [
    - Modelo normal condicional $Y_i tilde Normal(alpha + beta x_i, sigma^2)$ independientes, con $n >= 3$ y $S_(x x) > 0$.
  ],
  enunciado: [
    Con probabilidad al menos $1 - alpha$, se cumple *simultáneamente para todo $x in RR$*:
    $
      est(alpha) + est(beta) x - M_alpha S sqrt(1 / n + (x - prom(x))^2 / S_(x x))
      < alpha + beta x <
      est(alpha) + est(beta) x + M_alpha S sqrt(1 / n + (x - prom(x))^2 / S_(x x)),
    $
    donde $M_alpha = sqrt(2 F_(2, n-2, alpha))$.
  ],
  idea: [
    Construir una región de confianza elíptica conjunta de nivel $1 - alpha$ para $(alpha, beta)$ usando una $F_(2, n-2)$, y luego proyectarla sobre todas las direcciones $(1, x)$ mediante la desigualdad de Cauchy–Schwarz. *(Nota: la p. 23 comenta brevemente «sin demostración... usa Bonferroni»; en rigor, Bonferroni se usa en C&B Secc. 11.3.6 para un número finito $m$ de puntos $x$ —reemplazando $t_(n-2, alpha/2)$ por $t_(n-2, alpha/(2m))$—, mientras que la banda simultánea sobre todos los infinitos $x in RR$ usa el método de Scheffé vía Cauchy–Schwarz.)*
  ],
  demostracion: [
    *(Esbozo)* Por la independencia y normalidad de $prom(Y)$ y $est(beta)$ (Teorema 11.3.3), con $mu_(prom(x)) = alpha + beta prom(x)$, las variables $sqrt(n)(prom(Y) - mu_(prom(x)))/sigma$ y $sqrt(S_(x x))(est(beta) - beta)/sigma$ son $Normal(0, 1)$ independientes e independientes de $(n-2)S^2/sigma^2 tilde chi_(n-2)^2$. Por lo tanto:
    $
      (n (prom(Y) - mu_(prom(x)))^2 + S_(x x) (est(beta) - beta)^2) / (2 S^2) tilde F_(2, n-2),
    $
    de modo que el evento $n (prom(Y) - mu_(prom(x)))^2 + S_(x x) (est(beta) - beta)^2 <= 2 F_(2, n-2, alpha) S^2 = M_alpha^2 S^2$ tiene probabilidad exacta $1 - alpha$.

    Por otro lado, para cualquier $x in RR$, aplicando Cauchy–Schwarz:
    $
      abs((est(alpha) + est(beta) x) - (alpha + beta x)) &= abs(1/sqrt(n) dot sqrt(n)(prom(Y) - mu_(prom(x))) + (x - prom(x))/sqrt(S_(x x)) dot sqrt(S_(x x))(est(beta) - beta)) \
      &<= sqrt(1 / n + (x - prom(x))^2 / S_(x x)) dot sqrt(n (prom(Y) - mu_(prom(x)))^2 + S_(x x) (est(beta) - beta)^2).
    $
    Sustituyendo la cota $M_alpha S$ (y notando que el supremo sobre $x$ la alcanza) se obtiene la banda simultánea para todo $x in RR$.
  ],
  aplicacion: [
    Las bandas tienen forma hiperbólica: son más angostas en $x = prom(x)$ y se ensanchan al alejarse de $prom(x)$ (donde crece $(x - prom(x))^2$), reflejando la mayor incertidumbre al extrapolar.
  ],
)

#ejemplo-bloque(
  "Cálculo completo con los datos de la diapositiva 2",
  origen: "Class12-regresion.pdf, p. 2 (resolución completa)",
  [
    La tabla de la p. 2 (Casella & Berger, Secc. 11.3) resume $n = 24$ pares $(x_i, y_i)$ con:
    $
      prom(x) = 1.95, quad prom(y) = 3.18, quad S_(x x) = 22.82, quad S_(y y) = 43.62, quad S_(x y) = 15.48.
    $
    Obtenga la recta ajustada, la descomposición de sumas de cuadrados, $r^2$, el test para $H_0: beta = 0$ y el IC del $95\%$ para $beta$.
  ],
  resolucion: [
    + *Recta ajustada:*
      $
        est(beta) = 15.48 / 22.82 approx 0.6784, quad
        est(alpha) = 3.18 - 0.67835 dot 1.95 approx 1.8572.
      $
      Luego $est(y) approx 1.857 + 0.678 x$. (Si en cambio hiciéramos la regresión invertida de $X$ sobre $Y$, obtendríamos $b' = 15.48/43.62 approx 0.3549$, cuya pendiente invertida es $1/b' approx 2.818 != 0.678$.)

    + *Sumas de cuadrados, $S^2$ y $r^2$:*
      $
        SSR = 15.48^2 / 22.82 approx 10.501, quad
        RSS = S_(y y) - SSR = 43.62 - 10.501 = 33.119, \
        S^2 = 33.119 / (24 - 2) = 33.119 / 22 approx 1.5054 imp S approx 1.2270, \
        r^2 = 10.501 / 43.62 approx 0.2407 quad ("la recta explica el " 24.1% " de la variación de " y).
      $

    + *Test para $H_0: beta = 0$ vs. $H_1: beta != 0$ ($alpha = 0.05$):* \
      El error estándar de $est(beta)$ es $S / sqrt(S_(x x)) approx 1.2270 / sqrt(22.82) approx 0.2568$. Luego:
      $
        t_"obs" = 0.6784 / 0.2568 approx 2.641, quad "y equivalentemente " F_"obs" = t_"obs"^2 = 10.501 / 1.5054 approx 6.975.
      $
      Con $n - 2 = 22$ grados de libertad, $t_(22, 0.025) approx 2.0739$ (y $F_(1, 22, 0.05) approx 4.301$). Como $2.641 > 2.0739$, se rechaza $H_0$ al $5\%$.

    + *IC del $95\%$ para $beta$:*
      $
        0.6784 plus.minus 2.0739 dot 0.2568 approx 0.6784 plus.minus 0.5327 = [0.146 ; quad 1.211].
      $
      Por dualidad, el $0$ queda fuera del intervalo, confirmando el rechazo de $H_0: beta = 0$.
  ],
)
