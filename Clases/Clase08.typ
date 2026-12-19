#import "template.typ": *

#clase-header(
  8,
  "Teorema Central del Límite y estimación puntual",
  fuente: "Clases/Class8.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Secciones 5.3, 5.5, 7.1, 7.2 y 7.3. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado).],
)

== Teorema Central del Límite (Secciones 5.3 y 5.5)

#teorema-bloque(
  "Propiedades de la media y varianza muestrales de una normal",
  origen: "Casella & Berger (2024), Teo. 5.3.1 — Class8.txt",
  hipotesis: [
    - $X_1, X_2, dots, X_n iid Normal(mu, sigma^2)$ con $n >= 2$, $mu in RR$ y $sigma^2 > 0$.
    - $prom(X) = frac(1, n) sum_(i=1)^n X_i$ y $S^2 = frac(1, n - 1) sum_(i=1)^n (X_i - prom(X))^2$.
  ],
  enunciado: [
    Se verifican las siguientes tres propiedades exactas (para *todo* tamaño muestral $n$, no solo asintóticamente):
    + $prom(X)$ y $S^2$ son variables aleatorias *independientes*.
    + $prom(X) tilde.op Normal(mu, sigma^2 / n)$.
    + $frac((n - 1) S^2, sigma^2) tilde.op chi^2_(n - 1)$ (distribución chi-cuadrado con $n - 1$ grados de libertad).
  ],
  idea: [
    Sin pérdida de generalidad se puede estandarizar $Z_i = (X_i - mu) / sigma iid Normal(0, 1)$. La parte (b) sale directamente usando la FGM de una suma de normales independientes (Teo. 4.2.14). La parte (a) se prueba expresando $S^2$ únicamente en función del vector de diferencias $(X_2 - prom(X), dots, X_n - prom(X))$ y verificando mediante transformación ortogonal (o independencia del vector normal conjunto) que es independiente de $prom(X)$. La parte (c) combina (a) y la descomposición del Teorema 5.2.4 en la FGM: como el lado izquierdo es $chi^2_n$ y $n (prom(X) - mu)^2 / sigma^2 tilde.op chi^2_1$, despejando las FGM resulta $chi^2_(n - 1)$.
  ],
  demostracion: [
    + *Independencia de $prom(X)$ y $S^2$ (esquema):* observamos que $X_1 - prom(X) = -sum_(i=2)^n (X_i - prom(X))$, de modo que $S^2$ es función únicamente del vector $(X_2 - prom(X), dots, X_n - prom(X))$. Consideremos la densidad conjunta de $bold(X) = (X_1, dots, X_n)$ y apliquemos el cambio de variables lineal $Y_1 = prom(X)$ e $Y_i = X_i - prom(X)$ para $i = 2, dots, n$ (cuyo jacobiano es constante, igual a $n$). Usando la identidad del Teorema 5.2.4:
      $
        sum_(i=1)^n (x_i - mu)^2 = n (y_1 - mu)^2 + sum_(i=2)^n y_i^2 + (sum_(i=2)^n y_i)^2,
      $
      la densidad conjunta de $(Y_1, Y_2, dots, Y_n)$ resulta:
      $
        f(y_1, y_2, dots, y_n)
        = underbrace(n frac(1, (2 pi sigma^2)^(n/2)) exp(-frac(n (y_1 - mu)^2, 2 sigma^2)), g(y_1))
        dot.op underbrace(exp(-frac(sum_(i=2)^n y_i^2 + (sum_(i=2)^n y_i)^2, 2 sigma^2)), h(y_2, dots, y_n)).
      $
      Por el criterio de factorización (Lema 4.2.7), $Y_1 = prom(X)$ es independiente de $(Y_2, dots, Y_n)$. Como $S^2$ es función de $(Y_2, dots, Y_n)$, concluimos que $prom(X)$ y $S^2$ son independientes.

    + *Distribución de $prom(X)$:* calculamos la FGM de $prom(X)$ usando la independencia (Teo. 4.2.10):
      $
        M_(prom(X))(t)
        &= Esp[exp(frac(t, n) sum_(i=1)^n X_i)]
        = product_(i=1)^n M_(X_i)(frac(t, n))
        = (exp(mu frac(t, n) + frac(1, 2) sigma^2 frac(t^2, n^2)))^n \
        &= exp(mu t + frac(1, 2) (frac(sigma^2, n)) t^2),
      $
      que es la FGM de $Normal(mu, sigma^2 / n)$. Por unicidad, $prom(X) tilde.op Normal(mu, sigma^2 / n)$.

    + *Distribución de $(n - 1) S^2 / sigma^2$:* dividimos la identidad del Teorema 5.2.4 ($a = mu$) por $sigma^2$:
      $
        underbrace(sum_(i=1)^n (frac(X_i - mu, sigma))^2, U)
        = underbrace(frac((n - 1) S^2, sigma^2), V)
        + underbrace((frac(prom(X) - mu, sigma / sqrt(n)))^2, W).
      $
      Como cada $(X_i - mu) / sigma iid Normal(0, 1)$, su cuadrado es $chi^2_1$, y la suma de $n$ variables $chi^2_1$ independientes satisface $U tilde.op chi^2_n$. Por (b), $(prom(X) - mu) / (sigma / sqrt(n)) tilde.op Normal(0, 1)$, luego $W tilde.op chi^2_1$. Por (a), $V$ y $W$ son independientes, de modo que para $t < 1 / 2$:
      $
        M_U(t) = M_V(t) M_W(t)
        imp (1 - 2 t)^(-n / 2) = M_V(t) (1 - 2 t)^(-1 / 2)
        imp M_V(t) = (1 - 2 t)^(-(n - 1) / 2).
      $
      Reconocemos la FGM de una distribución $chi^2_(n - 1)$. Por unicidad, $V = (n - 1) S^2 / sigma^2 tilde.op chi^2_(n - 1)$.
  ],
  aplicacion: [
    Es uno de los teoremas más importantes de la estadística inferencial (de hecho, la independencia entre $prom(X)$ y $S^2$ *caracteriza* a la distribución normal). De (a), (b) y (c) se deduce de inmediato que $T = (prom(X) - mu) / (S / sqrt(n)) tilde.op t_(n - 1)$ (base de los intervalos de confianza y tests $t$ de Student), y de (c) se obtienen intervalos de confianza para $sigma^2$ así como la varianza de $S^2$: $Var(S^2) = frac(2 sigma^4, n - 1)$ (ya que si $V tilde.op chi^2_(n-1)$, $Var(V) = 2(n - 1)$).
  ],
)

#definicion-bloque(
  "Convergencia en probabilidad",
  origen: "Casella & Berger (2024), Def. 5.5.1 — Class8.txt",
  [
    Una sucesión de variables aleatorias $X_1, X_2, dots$ *converge en probabilidad* a una variable aleatoria $X$ (notación: $X_n convp X$) si, para todo $epsilon > 0$:
    $
      lim_(n arrow.r infinity) P(abs(X_n - X) >= epsilon) = 0,
    $
    o equivalentemente, $lim_(n arrow.r infinity) P(abs(X_n - X) < epsilon) = 1$.
  ],
  intuicion: [
    A medida que $n$ crece, la probabilidad de que $X_n$ se desvíe de $X$ en más de cualquier tolerancia fija $epsilon$ (por pequeña que sea) se vuelve arbitrariamente cercana a cero. En estadística, el caso más frecuente es cuando el límite $X = c$ es una *constante* (por ejemplo, un parámetro verdadero $theta$): una sucesión de estimadores $est(theta)_n$ que cumple $est(theta)_n convp theta$ se denomina *consistente*.
  ],
)

#teorema-bloque(
  "Ley de los grandes números (Ley débil, LDGN)",
  origen: "Casella & Berger (2024), Teo. 5.5.2 — Class8.txt",
  hipotesis: [
    - $X_1, X_2, dots$ son variables aleatorias iid con media $Esp[X_i] = mu$ y varianza finita $Var(X_i) = sigma^2 < infinity$.
    - $prom(X)_n = frac(1, n) sum_(i=1)^n X_i$ es la media muestral de las primeras $n$ observaciones.
  ],
  enunciado: [
    Para todo $epsilon > 0$:
    $
      lim_(n arrow.r infinity) P(abs(prom(X)_n - mu) < epsilon) = 1,
    $
    es decir, $prom(X)_n convp mu$ cuando $n arrow.r infinity$.
  ],
  idea: [
    Se aplica la desigualdad de Chebychev (Teo. 3.6.1) a la variable aleatoria $prom(X)_n$ con $g(x) = (x - mu)^2$ y $r = epsilon^2$. Como $Var(prom(X)_n) = sigma^2 / n arrow.r 0$, la cota superior tiende a cero.
  ],
  demostracion: [
    Sea $epsilon > 0$. Por el Teorema 5.2.6 sabemos que $Esp[prom(X)_n] = mu$ y $Var(prom(X)_n) = sigma^2 / n$. Aplicando la desigualdad de Chebychev (Teo. 3.6.1) con $g(x) = (x - mu)^2 >= 0$ y $r = epsilon^2 > 0$:
    $
      0 <= P(abs(prom(X)_n - mu) >= epsilon)
      = P((prom(X)_n - mu)^2 >= epsilon^2)
      <= frac(Esp[(prom(X)_n - mu)^2], epsilon^2)
      = frac(Var(prom(X)_n), epsilon^2)
      = frac(sigma^2, n epsilon^2).
    $
    Como $sigma^2 < infinity$ y $epsilon > 0$ son fijos, al tomar límite cuando $n arrow.r infinity$ se tiene $sigma^2 / (n epsilon^2) arrow.r 0$. Por el teorema del sándwich, $lim_(n arrow.r infinity) P(abs(prom(X)_n - mu) >= epsilon) = 0$, luego:
    $
      lim_(n arrow.r infinity) P(abs(prom(X)_n - mu) < epsilon) = 1.
    $
  ],
  aplicacion: [
    Justifica matemáticamente la interpretación frecuentista de la probabilidad (tomando $X_i iid Bern(p)$, la proporción muestral de éxitos converge en probabilidad a $p$) y el método de integración por Monte Carlo (el promedio de $g(X_i)$ aproxima $Esp[g(X)]$). Prueba también que $prom(X)_n$ es un estimador *consistente* de $mu$. *(Nota: la LDGN de Khintchine vale incluso si $sigma^2 = infinity$, exigiendo únicamente $Esp[abs(X_1)] < infinity$; pero la hipótesis $sigma^2 < infinity$ permite esta demostración elemental de dos líneas.)*
  ],
)

#definicion-bloque(
  "Convergencia en distribución",
  origen: "Casella & Berger (2024), Def. 5.5.10 — Class8.txt",
  [
    Una sucesión de variables aleatorias $X_1, X_2, dots$ *converge en distribución* a una variable aleatoria $X$ (notación: $X_n convd X$) si:
    $
      lim_(n arrow.r infinity) F_(X_n)(x) = F_X(x)
    $
    en *todos los puntos $x in RR$ donde $F_X(x)$ es continua*.
  ],
  intuicion: [
    Es una noción de convergencia *más débil* que la convergencia en probabilidad (de hecho, $X_n convp X imp X_n convd X$, pero no al revés en general, salvo cuando $X$ es una constante). No exige que las variables $X_n$ y $X$ se acerquen entre sí (ni siquiera tienen que estar en el mismo espacio de probabilidad), sino únicamente que las *formas* de sus distribuciones (sus FDA) se parezcan cada vez más. La restricción a puntos de continuidad de $F_X$ evita patologías en saltos (por ejemplo, si $X_n = 1/n$ constante, $F_(X_n)(0) = 0$ para todo $n$, pero $F_0(0) = 1$; como $0$ es punto de discontinuidad de $F_0$, no afecta y se cumple $1/n convd 0$).
  ],
)

#teorema-bloque(
  "Teorema Central del Límite (TCL)",
  origen: "Casella & Berger (2024), Teo. 5.5.15 — Class8.txt",
  hipotesis: [
    - $X_1, X_2, dots$ es una sucesión de variables aleatorias iid.
    - Su media es $Esp[X_i] = mu$ ($abs(mu) < infinity$) y su varianza es finita y positiva: $0 < Var(X_i) = sigma^2 < infinity$.
    - *(En la demostración elemental abajo se asume además que la FGM de $X_i$ existe en un entorno de $0$; el enunciado general de Lindeberg-Lévy vale sin esa suposición.)*
  ],
  enunciado: [
    Sea $prom(X)_n = frac(1, n) sum_(i=1)^n X_i$, y defina la media muestral estandarizada $Z_n = frac(prom(X)_n - mu, sigma / sqrt(n)) = frac(sqrt(n)(prom(X)_n - mu), sigma)$. Entonces, para todo $x in RR$:
    $
      lim_(n arrow.r infinity) P(frac(sqrt(n)(prom(X)_n - mu), sigma) <= x) = Phi(x) = integral_(-infinity)^x frac(1, sqrt(2 pi)) e^(-t^2 / 2) dd(t),
    $
    es decir:
    $
      frac(sqrt(n)(prom(X)_n - mu), sigma) convd Normal(0, 1).
    $
  ],
  idea: [
    Se estandariza cada observación $Y_i = (X_i - mu) / sigma$ (media $0$, varianza $1$), de modo que $Z_n = frac(1, sqrt(n)) sum_(i=1)^n Y_i$. La FGM de $Z_n$ es $(M_Y(t / sqrt(n)))^n$. Expandiendo $M_Y(s)$ por Taylor alrededor de $s = 0$ hasta orden $2$, resulta $M_Y(s) approx 1 + s^2 / 2$. Al sustituir $s = t / sqrt(n)$ y elevar a la $n$, aparece el límite clásico $(1 + t^2 / (2 n))^n arrow.r e^(t^2 / 2)$, que es la FGM de $Normal(0, 1)$.
  ],
  demostracion: [
    *(Bajo existencia de la FGM en un entorno $(-h, h)$ de $0$; Casella & Berger, Teo. 5.5.14 / 5.5.15.)*

    Definamos $Y_i = (X_i - mu) / sigma$ para $i = 1, 2, dots$. Las $Y_i$ son iid con $Esp[Y_i] = 0$, $Var(Y_i) = 1$, y FGM común $M_Y(s)$ finita para $abs(s) < h$. Además:
    $
      Z_n = frac(sqrt(n)(prom(X)_n - mu), sigma) = frac(1, sqrt(n)) sum_(i=1)^n Y_i.
    $
    Por independencia, la FGM de $Z_n$ es:
    $
      M_(Z_n)(t) = Esp[exp(frac(t, sqrt(n)) sum_(i=1)^n Y_i)] = (M_Y(frac(t, sqrt(n))))^n,
    $
    válida para $n$ suficientemente grande tal que $abs(t) / sqrt(n) < h$.

    Expandiendo $M_Y(s)$ por el teorema de Taylor alrededor de $s = 0$ hasta segundo orden:
    $
      M_Y(s) = M_Y(0) + M_Y'(0) s + frac(M_Y''(0), 2!) s^2 + R_Y(s),
    $
    donde $R_Y(s)$ es el resto de Taylor, que satisface $lim_(s arrow.r 0) R_Y(s) / s^2 = 0$. Como $M_Y(0) = 1$, $M_Y'(0) = Esp[Y_1] = 0$ y $M_Y''(0) = Esp[Y_1^2] = Var(Y_1) = 1$, resulta:
    $
      M_Y(s) = 1 + frac(s^2, 2) + R_Y(s).
    $
    Sustituyendo $s = t / sqrt(n)$ (con $t != 0$ fijo):
    $
      M_(Z_n)(t) = (1 + frac(t^2 / 2 + n R_Y(t / sqrt(n)), n))^n.
    $
    Observemos que:
    $
      lim_(n arrow.r infinity) n R_Y(frac(t, sqrt(n))) = t^2 lim_(n arrow.r infinity) frac(R_Y(t / sqrt(n)), (t / sqrt(n))^2) = t^2 dot.op 0 = 0.
    $
    Usando el lema de cálculo $lim_(n arrow.r infinity) (1 + c_n / n)^n = e^c$ siempre que $c_n arrow.r c$, concluimos que para todo $t in RR$ (para $t = 0$ es trivialmente $1$):
    $
      lim_(n arrow.r infinity) M_(Z_n)(t) = e^(t^2 / 2).
    $
    Esta es exactamente la FGM de $Normal(0, 1)$. Por el teorema de continuidad de la FGM (convergencia puntual de FGM implica convergencia en distribución), se concluye que $Z_n convd Normal(0, 1)$. *(En el caso general sin existencia de FGM, la misma demostración funciona reemplazando la FGM por la función característica $phi_Y(s) = Esp[e^(i s Y)]$, que siempre existe para toda variable aleatoria.)*
  ],
  aplicacion: [
    Explica la ubicuidad de la distribución normal en la naturaleza y en la estadística: para $n$ suficientemente grande, $prom(X)_n approx Normal(mu, sigma^2 / n)$ y $sum_(i=1)^n X_i approx Normal(n mu, n sigma^2)$ *sin importar la distribución original de $X_i$* (siempre que tenga varianza finita). Permite construir intervalos de confianza y pruebas de hipótesis aproximados (como la aproximación normal a la binomial) cuando la distribución poblacional es desconocida. *(Atención: si la varianza no es finita, como en la distribución de Cauchy, el TCL NO aplica.)*
  ],
)

== Estimación puntual (Secciones 7.1, 7.2 y 7.3)

#definicion-bloque(
  "Estimador puntual",
  origen: "Casella & Berger (2024), Def. 7.1.1 — Class8.txt",
  [
    Un *estimador puntual* es cualquier *estadístico* $W = W(X_1, X_2, dots, X_n)$ utilizado para estimar un parámetro poblacional desconocido $theta$ (o una función $tau(theta)$ de él). Se suele denotar $est(theta) = W(bold(X))$.

    - *Estimador:* la *función* (o variable aleatoria) $W(X_1, dots, X_n)$ de la muestra.
    - *Estimación:* el *valor numérico* concreto $W(x_1, dots, x_n)$ que se obtiene al evaluar el estimador en una muestra observada $(x_1, dots, x_n)$.
  ],
  intuicion: [
    *Ejemplo con Bernoulli:* sea $X_1, dots, X_n iid Bern(p)$, donde $p in [0, 1]$ es desconocido. La proporción muestral de éxitos $est(p) = prom(X) = frac(1, n) sum_(i=1)^n X_i$ es un estimador puntual de $p$ (no depende de $p$). Si en $n = 100$ ensayos observamos $63$ éxitos, la *estimación* es $0.63$. Notar que la definición 7.1.1 no exige ninguna propiedad de calidad: incluso $W(bold(X)) = X_1$ o $W(bold(X)) = 0.5$ son estimadores válidos (aunque muy malos). Por eso la Sección 7.2 estudia *cómo hallar* buenos estimadores y la Sección 7.3 *cómo evaluarlos*.
  ],
)

#ecuacion-bloque(
  "Método de los momentos",
  origen: "Casella & Berger (2024), Sec. 7.2.1 — Class8.txt",
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una población con fdp o fmp $f(x given theta_1, dots, theta_k)$, donde $k$ es la cantidad de parámetros desconocidos. Definimos los *momentos muestrales* $m_j$ y los *momentos poblacionales* $mu'_j$ (que son funciones de $theta_1, dots, theta_k$):
    $
      m_j = frac(1, n) sum_(i=1)^n X_i^j,
      quad quad
      mu'_j = Esp[X_1^j] = mu'_j(theta_1, dots, theta_k),
      quad quad j = 1, 2, dots, k.
    $
    El *estimador de momentos* $(tilde(theta)_1, dots, tilde(theta)_k)$ se obtiene igualando los primeros $k$ momentos muestrales a los correspondientes momentos poblacionales y despejando los parámetros del sistema:
    $
      cases(
        m_1 &= mu'_1(theta_1, dots, theta_k),
        m_2 &= mu'_2(theta_1, dots, theta_k),
        &dots.v,
        m_k &= mu'_k(theta_1, dots, theta_k).
      )
    $
  ],
  comentario: [
    Es el método más antiguo y suele producir estimadores muy fáciles de calcular algebraicamente (además de consistentes bajo condiciones suaves, pues por la LDGN $m_j convp mu'_j$). Si algún $mu'_j$ no depende de los parámetros (por ejemplo, por simetría), se pasa al momento siguiente. Sin embargo, los estimadores de momentos *no siempre* son los más eficientes (pueden tener mayor varianza que el EMV) y en ocasiones pueden incluso caer fuera del espacio paramétrico.
  ],
)

#ejemplo-bloque(
  "Estimar los parámetros de una distribución uniforme (método de los momentos)",
  origen: "Casella & Berger (2024), Sec. 7.2.1 — Class8.txt",
  [
    Sea $X_1, dots, X_n iid Unif(a, b)$ con ambos parámetros $a < b$ desconocidos. Halle los estimadores de $a$ y $b$ mediante el método de los momentos. (Indique también el caso particular $Unif(0, theta)$.)
  ],
  resolucion: [
    Para $X tilde.op Unif(a, b)$, recordamos la media y la varianza:
    $
      mu'_1 = Esp[X] = frac(a + b, 2),
      quad quad
      Var(X) = frac((b - a)^2, 12).
    $
    Como $mu'_2 = Var(X) + (mu'_1)^2$, igualar $(m_1, m_2)$ a $(mu'_1, mu'_2)$ equivale a igualar $m_1 = prom(X)$ a $Esp[X]$ y la varianza muestral sin corregir $est(sigma)^2_n = m_2 - m_1^2 = frac(1, n) sum_(i=1)^n (X_i - prom(X))^2$ a $Var(X)$:
    $
      prom(X) = frac(a + b, 2),
      quad quad
      est(sigma)^2_n = frac((b - a)^2, 12).
    $
    De la segunda ecuación (usando $b > a$) despejamos $b - a = sqrt(12 est(sigma)^2_n) = 2 sqrt(3) est(sigma)_n$, y de la primera $a + b = 2 prom(X)$. Sumando y restando ambas ecuaciones:
    $
      tilde(a) = prom(X) - sqrt(3) est(sigma)_n,
      quad quad
      tilde(b) = prom(X) + sqrt(3) est(sigma)_n.
    $

    *Caso particular $Unif(0, theta)$:* hay un solo parámetro desconocido ($k = 1$). Como $mu'_1 = theta / 2$, igualar $prom(X) = theta / 2$ produce $tilde(theta) = 2 prom(X)$. *(Observación curiosa: en una muestra concreta puede ocurrir que $tilde(theta) < max_i x_i$, dando un estimador imposible según los propios datos; por ejemplo, si la muestra es $(1, 1, 10)$, $prom(x) = 4$ y $tilde(theta) = 8 < 10$.)*
  ],
)

#ejemplo-bloque(
  "Estimar los parámetros de una distribución normal (método de los momentos)",
  origen: "Casella & Berger (2024), Ej. 7.2.1 — Class8.txt",
  [
    Sea $X_1, dots, X_n iid Normal(theta, sigma^2)$ con ambos parámetros $theta in RR$ y $sigma^2 > 0$ desconocidos. Encuentre los estimadores por el método de los momentos.
  ],
  resolucion: [
    Aquí $k = 2$. Los dos primeros momentos poblacionales son:
    $
      mu'_1 = Esp[X_1] = theta,
      quad quad
      mu'_2 = Esp[X_1^2] = Var(X_1) + (Esp[X_1])^2 = sigma^2 + theta^2.
    $
    Igualamos a los dos primeros momentos muestrales $m_1 = prom(X)$ y $m_2 = frac(1, n) sum_(i=1)^n X_i^2$:
    $
      m_1 = tilde(theta),
      quad quad
      m_2 = tilde(sigma)^2 + tilde(theta)^2.
    $
    Resolviendo el sistema y aplicando la identidad del Teorema 5.2.4(b):
    $
      tilde(theta) = m_1 = prom(X),
      quad quad
      tilde(sigma)^2 = m_2 - m_1^2 = frac(1, n) sum_(i=1)^n X_i^2 - prom(X)^2 = frac(1, n) sum_(i=1)^n (X_i - prom(X))^2.
    $
    Notar que el estimador de momentos de $sigma^2$ divide por $n$ y *no* por $n - 1$ (a diferencia de $S^2$).
  ],
)

#ejemplo-bloque(
  "Estimadores que no son intuitivos: uniforme simétrica y Cauchy",
  origen: "Casella & Berger (2024), Sec. 7.2.1 — Class8.txt",
  [
    Analice dos situaciones en las que la media muestral $prom(X)$ *falla* como estimador y se requieren estimadores menos intuitivos:
    + $X_1, dots, X_n iid Unif(-theta, theta)$ con $theta > 0$ desconocido.
    + $X_1, dots, X_n iid Cauchy(theta, 1)$, con densidad $f(x given theta) = frac(1, pi (1 + (x - theta)^2))$ para $x in RR$, donde $theta in RR$ es el parámetro de posición.
  ],
  resolucion: [
    + *Uniforme simétrica $Unif(-theta, theta)$:*
      El primer momento poblacional es $mu'_1 = Esp[X_1] = 0$ (no depende de $theta$), por lo que $prom(X)$ no sirve para estimar $theta$. Pasamos al *segundo* momento:
      $
        mu'_2 = Var(X_1) = frac((theta - (-theta))^2, 12) = frac(theta^2, 3).
      $
      Igualando a $m_2 = frac(1, n) sum_(i=1)^n X_i^2$ obtenemos el estimador de momentos:
      $
        tilde(theta)_"MM" = sqrt(frac(3, n) sum_(i=1)^n X_i^2).
      $
      *(Más aún, como $abs(X_i) <= theta$, un estimador natural alternativo —y de hecho el EMV— es $est(theta)_"EMV" = max_(1 <= i <= n) abs(X_i)$, que nunca contradice a los datos y converge mucho más rápido, a tasa $1/n$ en lugar de $1/sqrt(n)$.)*

    + *Parámetro de posición en $Cauchy(theta, 1)$:*
      La distribución de Cauchy tiene colas tan pesadas que *ninguno de sus momentos existe* ($Esp[abs(X)] = infinity$). Más dramáticamente, se puede probar que $prom(X) tilde.op Cauchy(theta, 1)$ para *cualquier* $n$: promediar un millón de observaciones no es más preciso que tomar una sola observación $X_1$ (no aplica la LDGN ni el TCL). En cambio, la *mediana poblacional* de $Cauchy(theta, 1)$ es exactamente $theta$, por lo que la *mediana muestral* $tilde(theta) = "Med"(X_1, dots, X_n)$ sí es un estimador consistente y asintóticamente normal de $theta$ (con varianza asintótica $pi^2 / (4 n)$).
  ],
)

#ejemplo-bloque(
  "Motivación de máxima verosimilitud: valores más probables dada una muestra",
  origen: "Casella & Berger (2024), Sec. 7.2.2 — Class8.txt",
  [
    Suponga que lanzamos una moneda $n = 10$ veces de manera independiente (modelo $X_i iid Bern(p)$) y observamos $7$ caras y $3$ cruces (por ejemplo, $x = (1, 0, 1, 1, 1, 0, 1, 1, 0, 1)$). ¿Cuál de los valores candidatos $p = 0.2$, $p = 0.5$ o $p = 0.7$ hace más «verosímil» haber observado esta muestra? ¿Qué valor de $p in [0, 1]$ la maximiza?
  ],
  resolucion: [
    La probabilidad conjunta de observar esa secuencia exacta, para un $p$ dado, es:
    $
      P_p(X_1 = x_1, dots, X_(10) = x_(10)) = product_(i=1)^(10) p^(x_i) (1 - p)^(1 - x_i) = p^7 (1 - p)^3.
    $
    Evaluamos esta expresión (que llamamos $L(p given bold(x))$) en los tres candidatos:
    - $p = 0.2$: $L(0.2) = (0.2)^7 (0.8)^3 approx 6.55 times 10^(-6)$.
    - $p = 0.5$: $L(0.5) = (0.5)^7 (0.5)^3 = 0.5^(10) approx 9.77 times 10^(-4)$.
    - $p = 0.7$: $L(0.7) = (0.7)^7 (0.3)^3 approx 2.22 times 10^(-3)$.

    Entre los tres, $p = 0.7$ es más del doble de verosímil que $p = 0.5$ y unas $340$ veces más verosímil que $p = 0.2$. Derivando $ln L(p) = 7 ln p + 3 ln(1 - p)$ e igualando a cero:
    $
      frac(7, p) - frac(3, 1 - p) = 0 imp 7(1 - p) = 3 p imp est(p) = frac(7, 10) = 0.7.
    $
    Este es el principio intuitivo del método de máxima verosimilitud: *mantener fijos los datos observados y elegir el parámetro $theta$ que maximiza la probabilidad (o densidad) de haberlos obtenido*.
  ],
)

#ecuacion-bloque(
  "Método de máxima verosimilitud (EMV)",
  origen: "Casella & Berger (2024), Sec. 7.2.2 (Def. 7.2.4) — Class8.txt",
  [
    Sea $bold(X) = (X_1, dots, X_n)$ una muestra con fdp o fmp conjunta $f(bold(x) given theta)$ para $theta in Theta$ (si es iid, $f(bold(x) given theta) = product_(i=1)^n f(x_i given theta)$). Dada la muestra observada $bold(x) = (x_1, dots, x_n)$, la *función de verosimilitud* es la función de $theta$ definida por:
    $
      L(theta given bold(x)) = f(bold(x) given theta), quad theta in Theta.
    $
    Para cada punto muestral $bold(x)$, un *estimador de máxima verosimilitud (EMV)* $est(theta)(bold(x))$ es un valor del parámetro $theta in Theta$ en el cual $L(theta given bold(x))$ alcanza su máximo global:
    $
      L(est(theta)(bold(x)) given bold(x)) = sup_(theta in Theta) L(theta given bold(x)),
      quad "es decir," quad
      est(theta)(bold(x)) = argmax_(theta in Theta) L(theta given bold(x)).
    $

    Como la función $ln(dot.op)$ es estrictamente creciente, maximizar $L(theta given bold(x))$ equivale a maximizar la *log-verosimilitud*:
    $
      ell(theta given bold(x)) = ln L(theta given bold(x)) = sum_(i=1)^n ln f(x_i given theta) quad "(en el caso iid)."
    $
    Cuando $ell$ es diferenciable en el interior de $Theta$, los candidatos a máximo se obtienen resolviendo las *ecuaciones de verosimilitud* $pderiv(ell(theta given bold(x)), theta_j) = 0$ ($j = 1, dots, k$), verificando luego que efectivamente sea un máximo global (y revisando los bordes de $Theta$).
  ],
  comentario: [
    *Distinción conceptual clave:* $f(bold(x) given theta)$ es una función de $bold(x)$ con $theta$ fijo (e integra/suma $1$); $L(theta given bold(x))$ es la *misma fórmula* pero vista como función de $theta$ con $bold(x)$ fijo (y *no* es una densidad en $theta$, por lo que en general $integral L(theta given bold(x)) dd(theta) != 1$). Propiedad útil: *invariancia del EMV* — si $est(theta)$ es el EMV de $theta$, entonces $tau(est(theta))$ es el EMV de $tau(theta)$.
  ],
)

#ejemplo-bloque(
  "EMV del parámetro de posición de una normal",
  origen: "Casella & Berger (2024), Ej. 7.2.5 — Class8.txt",
  [
    Sea $X_1, dots, X_n iid Normal(theta, 1)$ (varianza conocida, igual a $1$; análogo para cualquier $sigma^2 > 0$ conocida). Halle el EMV de $theta in RR$.
  ],
  resolucion: [
    La función de verosimilitud para una muestra observada $bold(x) = (x_1, dots, x_n)$ es:
    $
      L(theta given bold(x))
      = product_(i=1)^n frac(1, sqrt(2 pi)) exp(-frac((x_i - theta)^2, 2))
      = frac(1, (2 pi)^(n / 2)) exp(-frac(1, 2) sum_(i=1)^n (x_i - theta)^2).
    $
    Tomando logaritmo natural:
    $
      ell(theta given bold(x)) = -frac(n, 2) ln(2 pi) - frac(1, 2) sum_(i=1)^n (x_i - theta)^2.
    $
    *Método 1 (cálculo diferencial):* derivamos respecto de $theta$ e igualamos a cero:
    $
      deriv(ell, theta) = sum_(i=1)^n (x_i - theta) = 0 imp n theta = sum_(i=1)^n x_i imp est(theta) = prom(x).
    $
    La segunda derivada es $frac(dif^2 ell, dif theta^2) = -n < 0$ para todo $theta in RR$, lo que garantiza que $est(theta) = prom(x)$ es el *máximo global* único.

    *Método 2 (directo, sin derivar):* maximizar $ell(theta given bold(x))$ equivale a minimizar $sum_(i=1)^n (x_i - theta)^2$, cuyo mínimo único es $est(theta) = prom(x)$ por el Teorema 5.2.4. Luego el EMV es $est(theta) = prom(X)$.
  ],
)

#ejemplo-bloque(
  "EMV de los dos parámetros de una normal",
  origen: "Casella & Berger (2024), Sec. 7.2.2 (Ej. 7.2.11 / 7.2.12) — Class8.txt",
  [
    Sea $X_1, dots, X_n iid Normal(theta, sigma^2)$ con *ambos* parámetros $theta in RR$ y $sigma^2 > 0$ desconocidos. Halle el EMV conjunto $(est(theta), est(sigma)^2)$.
  ],
  resolucion: [
    Escribimos $v = sigma^2 > 0$ para derivar cómodamente respecto de la varianza. La log-verosimilitud es:
    $
      ell(theta, v given bold(x))
      = -frac(n, 2) ln(2 pi) - frac(n, 2) ln v - frac(1, 2 v) sum_(i=1)^n (x_i - theta)^2.
    $
    Calculamos ambas derivadas parciales y las igualamos a cero:
    + Respecto de $theta$:
      $
        pderiv(ell, theta) = frac(1, v) sum_(i=1)^n (x_i - theta) = 0 imp est(theta) = prom(x)
      $
      (independiente del valor de $v > 0$; además, para todo $v > 0$ fijo, $prom(x)$ maximiza globalmente $ell(theta, v)$).

    + Respecto de $v$ (reemplazando $theta = est(theta) = prom(x)$, lo que equivale a maximizar la log-verosimilitud perfilada $ell(prom(x), v)$):
      $
        pderiv(ell, v) = -frac(n, 2 v) + frac(1, 2 v^2) sum_(i=1)^n (x_i - prom(x))^2 = 0
        imp est(v) = est(sigma)^2 = frac(1, n) sum_(i=1)^n (x_i - prom(x))^2.
      $
      Verificación de máximo global: la derivada de $g(v) = ell(prom(x), v)$ es positiva para $0 < v < est(v)$ y negativa para $v > est(v)$, y además $g(v) arrow.r -infinity$ tanto cuando $v arrow.r 0^+$ como cuando $v arrow.r +infinity$. Por ende, $(prom(x), est(v))$ es el máximo global único (siempre que no todas las $x_i$ sean iguales).

    En conclusión, los EMV son:
    $
      est(theta) = prom(X),
      quad quad
      est(sigma)^2 = frac(1, n) sum_(i=1)^n (X_i - prom(X))^2 = frac(n - 1, n) S^2.
    $
    *(Coinciden con los estimadores del método de los momentos del Ej. 7.2.1.)*
  ],
)

#ejemplo-bloque(
  "EMV del parámetro de una distribución uniforme",
  origen: "Casella & Berger (2024), Sec. 7.2.2 — Class8.txt",
  [
    Sea $X_1, dots, X_n iid Unif(0, theta)$ con $theta > 0$ desconocido. Halle el EMV de $theta$.
  ],
  resolucion: [
    La densidad de cada observación es $f(x_i given theta) = frac(1, theta) ind_([0, theta])(x_i)$ (¡es *indispensable* conservar la función indicadora porque el soporte depende de $theta$!). La verosimilitud conjunta es:
    $
      L(theta given bold(x))
      = product_(i=1)^n (frac(1, theta) ind_([0, theta])(x_i))
      = frac(1, theta^n) product_(i=1)^n ind_([0, theta])(x_i).
    $
    El producto de indicadoras vale $1$ si y solo si $0 <= x_i <= theta$ para *todo* $i = 1, dots, n$, lo cual equivale a que $theta >= max_(1 <= i <= n) x_i = x_((n))$ (el máximo muestral). Luego:
    $
      L(theta given bold(x)) = cases(
        theta^(-n) &" si " theta >= x_((n)),
        0 &" si " theta < x_((n)).
      )
    $
    *Aquí NO se puede derivar e igualar a cero:* para $theta > x_((n))$, la derivada es $-n theta^(-n - 1) < 0$, lo que indica que $L(theta given bold(x))$ es *estrictamente decreciente* en $[x_((n)), infinity)$, mientras que salta bruscamente a $0$ a la izquierda de $x_((n))$. Por lo tanto, el máximo global se alcanza exactamente en el *borde* $theta = x_((n))$:
    $
      est(theta) = X_((n)) = max_(1 <= i <= n) X_i.
    $
    *(Notar que si el intervalo fuera abierto $(0, theta)$, $L$ tendría un salto con $L(x_((n))) = 0$, pero por convención —y porque modificar un punto no cambia una densidad continua— se toma la densidad con soporte $[0, theta]$, obteniendo el mismo $est(theta) = X_((n))$.)*
  ],
)

#definicion-bloque(
  "Error cuadrático medio (ECM) de un estimador",
  origen: "Casella & Berger (2024), Def. 7.3.1 — Class8.txt",
  [
    El *error cuadrático medio (ECM)* de un estimador $W$ de un parámetro $theta$ es una función de $theta$ definida como:
    $
      ECM_theta(W) = Esp_theta[(W - theta)^2].
    $
    Sumando y restando $Esp_theta[W]$ dentro del cuadrado y expandiendo, se obtiene la *descomposición fundamental del ECM*:
    $
      ECM_theta(W)
      &= Esp_theta[((W - Esp_theta[W]) + (Esp_theta[W] - theta))^2] \
      &= Esp_theta[(W - Esp_theta[W])^2] + (Esp_theta[W] - theta)^2 \
      &= Var_theta(W) + (Esp_theta[W] - theta)^2.
    $
    *(El término cruzado $2(Esp_theta[W] - theta) Esp_theta[W - Esp_theta[W]]$ se anula porque $Esp_theta[W - Esp_theta[W]] = 0$.)*
  ],
  intuicion: [
    Mide la distancia cuadrática promedio entre el estimador $W$ y el parámetro verdadero $theta$. Un buen estimador tiene $ECM_theta(W)$ pequeño para todos (o la mayoría de) los valores de $theta$. La descomposición muestra que $ECM_theta(W)$ combina dos fuentes de error: la *precisión* ($Var_theta(W)$, cuánto varía $W$ de muestra en muestra) y la *exactitud* ($(Esp_theta[W] - theta)^2$, el cuadrado del sesgo).
  ],
)

#definicion-bloque(
  "Sesgo de un estimador",
  origen: "Casella & Berger (2024), Def. 7.3.2 — Class8.txt",
  [
    El *sesgo* (o *bias*) de un estimador puntual $W$ de un parámetro $theta$ es la diferencia entre el valor esperado de $W$ y $theta$:
    $
      Sesgo_theta(W) = Esp_theta[W] - theta.
    $
    Se dice que $W$ es un *estimador insesgado* de $theta$ si $Sesgo_theta(W) = 0$ para todo $theta in Theta$; es decir, si $Esp_theta[W] = theta$ para todo $theta in Theta$.

    Con esta notación, la descomposición del ECM se escribe:
    $
      ECM_theta(W) = Var_theta(W) + (Sesgo_theta(W))^2.
    $
    En particular, si $W$ es insesgado, entonces $ECM_theta(W) = Var_theta(W)$.
  ],
  intuicion: [
    Que un estimador sea insesgado significa que, *en promedio* sobre infinitas repeticiones del experimento, acierta al verdadero valor $theta$ (no tiene error sistemático por encima ni por debajo). Sin embargo, insesgadez por sí sola *no* garantiza un buen estimador: un estimador insesgado con varianza enorme puede ser mucho peor (en ECM) que uno ligeramente sesgado con varianza pequeña.
  ],
)

#ejemplo-bloque(
  "Sesgo, ECM y compromiso sesgo-varianza para $est(sigma)^2$ y $S^2$",
  origen: "Casella & Berger (2024), Ej. 7.3.4 — Class8.txt",
  [
    Sea $X_1, dots, X_n iid Normal(mu, sigma^2)$ ($n >= 2$). Compare el estimador EMV (que coincide con el de momentos) de $sigma^2$,
    $
      est(sigma)^2 = frac(1, n) sum_(i=1)^n (X_i - prom(X))^2 = frac(n - 1, n) S^2,
    $
    con la varianza muestral $S^2 = frac(1, n - 1) sum_(i=1)^n (X_i - prom(X))^2$, calculando el *sesgo*, la *varianza* y el *ECM* de ambos. Analice el *compromiso sesgo-varianza*.
  ],
  resolucion: [
    Por el Teorema 5.3.1, $V = frac((n - 1) S^2, sigma^2) tilde.op chi^2_(n - 1)$, por lo que $Esp[V] = n - 1$ y $Var(V) = 2(n - 1)$.

    + *Varianza muestral $S^2$ (estimador corregido):*
      - *Esperanza y sesgo:* $Esp[S^2] = frac(sigma^2, n - 1) (n - 1) = sigma^2$, luego $Sesgo(S^2) = 0$ (es *insesgado*).
      - *Varianza:* $Var(S^2) = frac(sigma^4, (n - 1)^2) dot.op 2(n - 1) = frac(2 sigma^4, n - 1)$.
      - *ECM:* como es insesgado,
        $
          ECM(S^2) = Var(S^2) + 0 = frac(2 sigma^4, n - 1).
        $

    + *Estimador EMV (y de momentos) $est(sigma)^2 = frac(n - 1, n) S^2$:*
      - *Esperanza y sesgo:* $Esp[est(sigma)^2] = frac(n - 1, n) Esp[S^2] = frac(n - 1, n) sigma^2$, luego:
        $
          Sesgo(est(sigma)^2) = frac(n - 1, n) sigma^2 - sigma^2 = -frac(sigma^2, n) < 0.
        $
        Es *sesgado hacia abajo* (subestima $sigma^2$ en promedio, aunque es *asintóticamente insesgado* pues $-sigma^2 / n arrow.r 0$).
      - *Varianza:*
        $
          Var(est(sigma)^2) = (frac(n - 1, n))^2 Var(S^2) = frac((n - 1)^2, n^2) dot.op frac(2 sigma^4, n - 1) = frac(2(n - 1), n^2) sigma^4.
        $
      - *ECM:*
        $
          ECM(est(sigma)^2)
          = Var(est(sigma)^2) + (Sesgo(est(sigma)^2))^2
          = frac(2(n - 1), n^2) sigma^4 + frac(1, n^2) sigma^4
          = frac(2 n - 1, n^2) sigma^4.
        $

    + *Comparación y compromiso sesgo-varianza:*
      Comparemos los coeficientes de $sigma^4$ en ambos ECM:
      $
        frac(2 n - 1, n^2) < frac(2, n - 1)
        iff (2 n - 1)(n - 1) < 2 n^2
        iff 2 n^2 - 3 n + 1 < 2 n^2
        iff -3 n + 1 < 0,
      $
      lo cual se cumple para *todo* $n >= 2$ y *todo* $sigma^2 > 0$.

      Por lo tanto, aunque $est(sigma)^2$ es *sesgado*, ¡tiene *menor error cuadrático medio* que el estimador insesgado $S^2$ para todo tamaño muestral! Al multiplicar $S^2$ por $frac(n - 1, n)$ (encogerlo levemente), introducimos un sesgo cuadrático pequeño ($sigma^4 / n^2$) pero reducimos la varianza en una cantidad *mayor*: $Var(S^2) - Var(est(sigma)^2) = frac(2(2 n - 1), n^2 (n - 1)) sigma^4 > frac(1, n^2) sigma^4$. Este fenómeno —aceptar un pequeño sesgo a cambio de una reducción más grande en la varianza para disminuir el ECM total— se conoce como el *compromiso sesgo-varianza* (*bias-variance tradeoff*). *(De hecho, en la familia $c S^2$, el estimador con menor ECM es $frac(1, n + 1) sum_(i=1)^n (X_i - prom(X))^2$, con $ECM = frac(2, n + 1) sigma^4$.)*
  ],
)
