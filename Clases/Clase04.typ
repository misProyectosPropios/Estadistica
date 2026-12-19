#import "template.typ": *

#clase-header(
  4,
  "Familias comunes de distribuciones discretas y continuas",
  fuente: "Clases/Class4.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Secciones 3.2 y 3.3. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado).],
)

== Familias comunes de distribuciones discretas (Sección 3.2)

#ecuacion-bloque(
  "Ecuación 3.2.1: Distribución uniforme discreta",
  origen: "Casella & Berger (2024), Ec. 3.2.1 — Class4.txt",
  [
    $X$ sigue una *distribución uniforme discreta* en ${1, 2, dots, N}$ (parámetro entero $N >= 1$) si:
    $
      P(X = x given N) = frac(1, N), quad x = 1, 2, dots, N.
    $
    *Media y varianza:*
    $
      Esp(X) = frac(N + 1, 2), quad Var(X) = frac((N + 1)(N - 1), 12) = frac(N^2 - 1, 12).
    $
  ],
  comentario: [
    Modela cualquier elección equiprobable entre $N$ resultados (un dado equilibrado tiene $N = 6$, una carta de un mazo $N = 52$).
  ],
)

#ecuacion-bloque(
  "Ecuación 3.2.3: Distribución de Bernoulli",
  origen: "Casella & Berger (2024), Ec. 3.2.3 — Class4.txt",
  [
    $X tilde Bern(p)$ (con $0 <= p <= 1$) modela un único experimento con dos resultados posibles: «éxito» ($X = 1$) con probabilidad $p$ y «fracaso» ($X = 0$) con probabilidad $1 - p$:
    $
      P(X = x given p) = p^x (1 - p)^(1 - x), quad x in {0, 1}.
    $
    *Media y varianza:*
    $
      Esp(X) = p, quad Var(X) = p (1 - p).
    $
  ],
  comentario: [
    Note que $X^2 = X$ para $x in {0, 1}$, por lo que $Esp(X^2) = p$ y $Var(X) = p - p^2 = p(1 - p)$. La varianza alcanza su máximo ($1/4$) en $p = 1/2$ (máxima incertidumbre).
  ],
)

#teorema-bloque(
  "Teorema del binomio y distribución binomial",
  origen: "Casella & Berger (2024), Teo. 3.2.2 — Class4.txt",
  hipotesis: [
    - Para el teorema del binomio: $x, y in RR$ y $n$ es un entero no negativo.
    - Para la distribución binomial: se realizan $n$ ensayos de Bernoulli independientes, cada uno con probabilidad de éxito $p in [0, 1]$, y $X$ cuenta el número total de éxitos.
  ],
  enunciado: [
    + *Teorema del binomio:*
      $
        (x + y)^n = sum_(k=0)^n comb(n, k) x^k y^(n - k).
      $
    + *Distribución binomial:* $X tilde Bin(n, p)$ tiene fpp:
      $
        P(X = k given n, p) = comb(n, k) p^k (1 - p)^(n - k), quad k = 0, 1, dots, n.
      $
      Además, $Esp(X) = n p$ y $Var(X) = n p (1 - p)$.
  ],
  idea: [
    En el producto $(x + y)(x + y) dots.c (x + y)$ ($n$ factores), el término $x^k y^(n - k)$ aparece tantas veces como formas haya de elegir $k$ paréntesis de donde sacar $x$ (y sacar $y$ de los $n - k$ restantes), que es $comb(n, k)$. Exactamente la misma lógica cuenta las secuencias de $k$ éxitos y $n - k$ fracasos en $n$ ensayos independientes; la suma de probabilidades vale $1$ tomando $x = p$ e $y = 1 - p$.
  ],
  demostracion: [
    - *Validez de la fpp:* claramente $P(X = k) >= 0$ para todo $k$. Cada secuencia específica con $k$ éxitos y $n - k$ fracasos tiene probabilidad $p^k (1 - p)^(n - k)$ (por independencia y Teo. 1.3.9), y hay $comb(n, k)$ secuencias disjuntas posibles. Sumando sobre $k = 0, dots, n$ y aplicando el teorema del binomio:
      $
        sum_(k=0)^n comb(n, k) p^k (1 - p)^(n - k) = (p + (1 - p))^n = 1^n = 1.
      $
    - *Esperanza:* el término $k = 0$ es nulo. Usando $k comb(n, k) = n comb(n - 1, k - 1)$ y cambiando de índice $j = k - 1$:
      $
        Esp(X)
        &= sum_(k=1)^n k comb(n, k) p^k (1 - p)^(n - k)
        = n p sum_(k=1)^n comb(n - 1, k - 1) p^(k - 1) (1 - p)^((n - 1) - (k - 1)) \
        &= n p sum_(j=0)^(n - 1) comb(n - 1, j) p^j (1 - p)^(n - 1 - j)
        = n p (p + 1 - p)^(n - 1) = n p.
      $
    - *Varianza:* calculamos primero $Esp(X(X - 1))$ con la identidad $k(k - 1) comb(n, k) = n(n - 1) comb(n - 2, k - 2)$ (para $n >= 2$):
      $
        Esp(X(X - 1)) = n(n - 1) p^2 sum_(k=2)^n comb(n - 2, k - 2) p^(k - 2) (1 - p)^(n - k) = n(n - 1) p^2.
      $
      Como $Esp(X^2) = Esp(X(X - 1)) + Esp(X) = n(n - 1) p^2 + n p$, resulta:
      $
        Var(X) = n(n - 1) p^2 + n p - (n p)^2 = n p - n p^2 = n p (1 - p).
      $
  ],
  aplicacion: [
    Modela el conteo de éxitos en $n$ pruebas independientes *con reposición* (o en una población muy grande): número de pacientes que responden a un tratamiento, caras en $n$ monedas, ítems defectuosos al muestrear con reposición, o votos a favor en una encuesta.
  ],
)

#ejemplo-bloque(
  "Sacar un 6 o un doble 6 (problema de de Méré)",
  origen: "Casella & Berger (2024), Ej. 3.2.3 — Class4.txt",
  [
    ¿Qué es más probable: (a) obtener al menos un 6 al lanzar *un dado* equilibrado 4 veces, o (b) obtener al menos un *doble 6* al lanzar *dos dados* equilibrados 24 veces?
  ],
  resolucion: [
    + Sea $X tilde Bin(n = 4, p = 1/6)$ el número de 6 obtenidos:
      $
        P(X >= 1) = 1 - P(X = 0) = 1 - comb(4, 0) (frac(1, 6))^0 (frac(5, 6))^4 = 1 - frac(625, 1296) = frac(671, 1296) approx 0.5177.
      $
    + Sea $Y tilde Bin(n = 24, p = 1/36)$ el número de dobles 6 obtenidos:
      $
        P(Y >= 1) = 1 - P(Y = 0) = 1 - (frac(35, 36))^24 approx 1 - 0.5086 = 0.4914.
      $
    Aunque el número esperado de éxitos es igual en ambos ($Esp(X) = 4/6 = 2/3$ y $Esp(Y) = 24/36 = 2/3$), es *más probable* sacar al menos un 6 en 4 tiradas ($51.8%$ vs. $49.1%$).
  ],
)

#ecuacion-bloque(
  "Ecuación 3.2.5: Distribución de Poisson",
  origen: "Casella & Berger (2024), Ec. 3.2.5 — Class4.txt",
  [
    $X tilde Poi(lambda)$ (parámetro de tasa $lambda > 0$) modela el número de eventos que ocurren en un intervalo fijo de tiempo o espacio:
    $
      P(X = x given lambda) = frac(e^(-lambda) lambda^x, x!), quad x = 0, 1, 2, dots
    $
    *Media y varianza:*
    $
      Esp(X) = lambda, quad Var(X) = lambda.
    $
  ],
  comentario: [
    La suma vale $1$ por la serie de Taylor $sum_(x=0)^infinity lambda^x / x! = e^lambda$. Además, la Poisson surge como límite de la binomial cuando $n arrow.r infinity$, $p arrow.r 0$ con $n p = lambda$ fijo (eventos raros).
  ],
)

#ejemplo-bloque(
  "Llegada de llamadas telefónicas",
  origen: "Casella & Berger (2024), Ej. 3.2.4 — Class4.txt",
  [
    Una central recibe en promedio $lambda = 5$ llamadas por hora (o en general, $lambda$ por unidad de tiempo), siguiendo una distribución $Poi(lambda)$. Si $X tilde Poi(5)$, calcule la probabilidad de recibir exactamente $0$ llamadas y de recibir al menos $2$ llamadas en una hora.
  ],
  resolucion: [
    - $P(X = 0) = frac(e^(-5) 5^0, 0!) = e^(-5) approx 0.0067$.
    - $P(X >= 2) = 1 - P(X = 0) - P(X = 1) = 1 - e^(-5) - 5 e^(-5) = 1 - 6 e^(-5) approx 0.9596$.
    *(Si el intervalo dura $t$ horas, la tasa escala proporcionalmente a $lambda t$, y el tiempo de espera hasta la primera llamada sigue una distribución exponencial.)*
  ],
)

#ecuacion-bloque(
  "Ecuaciones 3.2.6 y 3.2.7: Relaciones de recursión (Binomial y Poisson)",
  origen: "Casella & Berger (2024), Ecs. 3.2.6–3.2.7 — Class4.txt",
  [
    - *Binomial (Ec. 3.2.6):* para $x = 1, 2, dots, n$,
      $
        P(X = x given n, p) = frac(n - x + 1, x) dot frac(p, 1 - p) dot P(X = x - 1 given n, p).
      $
    - *Poisson (Ec. 3.2.7):* para $x = 1, 2, dots$,
      $
        P(X = x given lambda) = frac(lambda, x) dot P(X = x - 1 given lambda).
      $
  ],
  comentario: [
    Muy útiles en cálculo numérico/computacional (evitan desbordamiento al calcular factoriales grandes $n!$ o $x!$) y para hallar la *moda* (ver cuándo $P(X = x) / P(X = x - 1) >= 1$).
  ],
)

#teorema-bloque(
  tipo: "Propiedad",
  "Distribución geométrica y propiedad «sin memoria»",
  origen: "Casella & Berger (2024), Ec. 3.2.11 — Class4.txt",
  hipotesis: [
    - $X tilde Geom(p)$ con $p in (0, 1)$, definida como el número de ensayos de Bernoulli independientes necesarios hasta obtener el *primer éxito*: $P(X = x) = p (1 - p)^(x - 1)$ para $x = 1, 2, dots$
    - $s > t$ son enteros positivos cualesquiera.
  ],
  enunciado: [
    + *Media y varianza:* $Esp(X) = frac(1, p)$ y $Var(X) = frac(1 - p, p^2)$.
    + *Propiedad sin memoria:*
      $
        P(X > s given X > t) = P(X > s - t).
      $
      *(En forma equivalente, para $m, n >= 1$: $P(X > m + n given X > n) = P(X > m)$.)*
  ],
  idea: [
    Que $X > t$ significa simplemente que los primeros $t$ ensayos fueron fracasos. Como los ensayos son independientes, «reiniciar el conteo» después de $t$ fracasos deja exactamente la misma probabilidad de esperar más de $s - t$ ensayos adicionales que al comienzo.
  ],
  demostracion: [
    Primero observamos que para todo entero $k >= 1$, $P(X > k) = P("los primeros " k " ensayos fallan") = (1 - p)^k$ (también se ve de la fda en el Ej. 1.5.4: $1 - F_X (k) = (1 - p)^k$).

    Como $s > t$, se cumple ${X > s} subset {X > t}$, por lo que ${X > s} inter {X > t} = {X > s}$. Aplicando la definición de probabilidad condicional:
    $
      P(X > s given X > t)
      = frac(P(X > s inter X > t), P(X > t))
      = frac(P(X > s), P(X > t))
      = frac((1 - p)^s, (1 - p)^t)
      = (1 - p)^(s - t)
      = P(X > s - t).
    $
  ],
  aplicacion: [
    La geométrica es la *única* distribución discreta sin memoria. Aclara la *falacia del apostador*: si una moneda equilibrada salió ceca 10 veces seguidas, la probabilidad de esperar más de 2 lanzamientos extra sigue siendo la misma que al empezar.
  ],
)

#ecuacion-bloque(
  "Ecuación 3.2.9: Distribución binomial negativa",
  origen: "Casella & Berger (2024), Ec. 3.2.9 — Class4.txt",
  [
    $X tilde BinNeg(r, p)$ (con entero $r >= 1$ y $p in (0, 1)$) es el número total de ensayos de Bernoulli independientes necesarios hasta obtener el *$r$-ésimo éxito*:
    $
      P(X = x given r, p) = comb(x - 1, r - 1) p^r (1 - p)^(x - r), quad x = r, r + 1, r + 2, dots
    $
    *Media y varianza:*
    $
      Esp(X) = frac(r, p), quad Var(X) = frac(r (1 - p), p^2).
    $
  ],
  comentario: [
    El ensayo $x$-ésimo *debe* ser el $r$-ésimo éxito, y en los $x - 1$ ensayos previos debe haber exactamente $r - 1$ éxitos (de ahí $comb(x - 1, r - 1)$). Para $r = 1$ se recupera la geométrica. *(También se puede pensar como suma de $r$ variables $Geom(p)$ independientes. ¡Ojo! Algunos libros parametrizan $Y = X - r$, el número de fracasos antes del $r$-ésimo éxito, con soporte $0, 1, 2, dots$ y media $r(1-p)/p$.)*
  ],
)

#ecuacion-bloque(
  "Ecuación 3.2.2: Distribución hipergeométrica",
  origen: "Casella & Berger (2024), Ec. 3.2.2 — Class4.txt",
  [
    De una población finita de $N$ elementos que contiene exactamente $M$ éxitos (y $N - M$ fracasos), se extrae una muestra de tamaño $K$ *sin reposición*. Sea $X$ el número de éxitos en la muestra:
    $
      P(X = x given N, M, K) = frac(comb(M, x) comb(N - M, K - x), comb(N, K)),
    $
    para $max(0, K - (N - M)) <= x <= min(K, M)$.

    *Media y varianza:*
    $
      Esp(X) = K frac(M, N), quad Var(X) = K frac(M, N) (1 - frac(M, N)) underbrace(frac(N - K, N - 1), "factor de corrección").
    $
  ],
  comentario: [
    Es la contraparte *sin reposición* de la binomial. Cuando $N$ es muy grande respecto de $K$, el factor $(N - K)/(N - 1) approx 1$ y la hipergeométrica se aproxima a $Bin(K, p = M / N)$.
  ],
)

#ejemplo-bloque(
  "Ítems defectuosos en un lote",
  origen: "Casella & Berger (2024), Ej. 3.2.1 — Class4.txt",
  [
    En un control de calidad, un lote contiene $N = 10$ artículos de los cuales $M = 2$ son defectuosos. Se inspecciona una muestra de $K = 3$ artículos elegidos al azar *sin reposición*. Sea $X =$ número de defectuosos en la muestra. Calcule $P(X = 0)$ y $P(X = 1)$.
  ],
  resolucion: [
    Aquí $X tilde Hiper(N = 10, M = 2, K = 3)$. El total de muestras es $comb(10, 3) = 120$.
    - $P(X = 0) = frac(comb(2, 0) comb(8, 3), comb(10, 3)) = frac(1 dot 56, 120) = frac(7, 15) approx 0.4667$.
    - $P(X = 1) = frac(comb(2, 1) comb(8, 2), comb(10, 3)) = frac(2 dot 28, 120) = frac(7, 15) approx 0.4667$.
    *(Y $P(X = 2) = 1 - 14/15 = 1/15 approx 0.0667$. Note que $Esp(X) = 3 dot 2/10 = 0.6$.)*
  ],
)

== Familias comunes de distribuciones continuas (Sección 3.3)

#ecuacion-bloque(
  "Ecuación 3.3.1: Distribución uniforme continua",
  origen: "Casella & Berger (2024), Ec. 3.3.1 — Class4.txt",
  [
    $X tilde Unif(a, b)$ (con $a < b$) tiene densidad constante sobre $[a, b]$:
    $
      f(x given a, b) = cases(
        frac(1, b - a) & "si " a <= x <= b,
        0 & "en otro caso."
      )
    $
    *Media y varianza:*
    $
      Esp(X) = frac(a + b, 2), quad Var(X) = frac((b - a)^2, 12).
    $
  ],
  comentario: [
    La probabilidad de caer en cualquier subintervalo $[c, d] subset [a, b]$ depende *solo* de su longitud: $(d - c) / (b - a)$.
  ],
)

#ecuacion-bloque(
  "Ecuación 3.3.13: Distribución normal (gaussiana)",
  origen: "Casella & Berger (2024), Ec. 3.3.13 — Class4.txt",
  [
    $X tilde Normal(mu, sigma^2)$ (con media $mu in RR$ y varianza $sigma^2 > 0$) tiene fdp:
    $
      f(x given mu, sigma^2) = frac(1, sqrt(2 pi) sigma) exp(- frac((x - mu)^2, 2 sigma^2)), quad -infinity < x < infinity.
    $
    *Media y varianza:* $Esp(X) = mu$, $Var(X) = sigma^2$.

    *Probabilidades y desviación estándar (regla empírica):* si $X tilde Normal(mu, sigma^2)$, entonces $Z = (X - mu) / sigma tilde Normal(0, 1)$, y además:
    - $P(abs(X - mu) <= sigma) approx 0.6827$ ($approx 68%$),
    - $P(abs(X - mu) <= 2 sigma) approx 0.9545$ ($approx 95%$; y $0.95$ exacto corresponde a $plus.minus 1.96 sigma$),
    - $P(abs(X - mu) <= 3 sigma) approx 0.9973$ ($approx 99.7%$).
  ],
  comentario: [
    Su fda no tiene primitiva elemental; todas las probabilidades se calculan estandarizando a $Z tilde Normal(0, 1)$. Es la distribución central de la estadística gracias al Teorema Central del Límite.
  ],
)

#ecuacion-bloque(
  "Ecuación 3.3.6: Distribución gamma",
  origen: "Casella & Berger (2024), Ec. 3.3.6 — Class4.txt",
  [
    $X tilde GammaDist(alpha, beta)$ (parámetro de forma $alpha > 0$ y de escala $beta > 0$) tiene fdp:
    $
      f(x given alpha, beta) = frac(1, Gamma(alpha) beta^alpha) x^(alpha - 1) e^(-x / beta), quad 0 < x < infinity,
    $
    donde la *función Gamma* es $Gamma(alpha) = integral_0^infinity t^(alpha - 1) e^(-t) dd(t)$ (cumple $Gamma(alpha + 1) = alpha Gamma(alpha)$, y para enteros positivos $Gamma(n) = (n - 1)!$; además $Gamma(1/2) = sqrt(pi)$).

    *Media y varianza:*
    $
      Esp(X) = alpha beta, quad Var(X) = alpha beta^2.
    $
  ],
  comentario: [
    Es el análogo continuo de la binomial negativa: si $alpha$ es entero, modela el tiempo de espera hasta el $alpha$-ésimo evento de un proceso de Poisson. *(Casos especiales: $alpha = 1$ da la exponencial; $alpha = p / 2, beta = 2$ da la chi-cuadrado $chi_p^2$.)*
  ],
)

#ecuacion-bloque(
  "Ecuación 3.3.11: Distribución exponencial (y parametrización alternativa)",
  origen: "Casella & Berger (2024), Ec. 3.3.11 — Class4.txt",
  [
    Caso particular de la Gamma con $alpha = 1$. Existen dos parametrizaciones equivalentes (¡siempre verificar cuál usa cada libro o software!):
    - *Por escala $beta > 0$ (Casella & Berger):*
      $
        f(x given beta) = frac(1, beta) e^(-x / beta), quad x > 0, quad Esp(X) = beta, quad Var(X) = beta^2.
      $
    - *Por tasa $lambda = 1 / beta > 0$ (parametrización alternativa):*
      $
        f(x given lambda) = lambda e^(-lambda x), quad x > 0, quad Esp(X) = frac(1, lambda), quad Var(X) = frac(1, lambda^2).
      $
  ],
  comentario: [
    Es el análogo continuo de la geométrica y la *única* distribución continua con *propiedad sin memoria*: $P(X > s given X > t) = P(X > s - t)$ para todo $s > t > 0$ (la demostración es idéntica a la geométrica usando $P(X > k) = e^(-k / beta)$).
  ],
)

#ecuacion-bloque(
  "Ecuación 3.3.19: Distribución de Cauchy",
  origen: "Casella & Berger (2024), Ec. 3.3.19 — Class4.txt",
  [
    $X tilde Cauchy(theta, sigma)$ (localización $theta in RR$ y escala $sigma > 0$; estándar cuando $theta = 0, sigma = 1$) tiene fdp:
    $
      f(x given theta, sigma) = frac(1, pi sigma) dot frac(1, 1 + ((x - theta) / sigma)^2), quad -infinity < x < infinity.
    $
    *Media y varianza:* *no existen* (las integrales divergen).
  ],
  comentario: [
    Aunque es perfectamente simétrica alrededor de $theta$ (su mediana y moda son $theta$), sus *colas son tan pesadas* (decaen como $1 / x^2$) que $Esp(abs(X)) = integral_(-infinity)^(+infinity) frac(abs(x), pi (1 + x^2)) dd(x) = +infinity$. Es el contraejemplo clásico de por qué la Def. 2.2.1 exige convergencia absoluta: ni la esperanza ni la varianza existen (y la Ley de los Grandes Números no aplica). *(También coincide con una $t$ de Student con $1$ grado de libertad.)*
  ],
)

== Resumen comparativo de distribuciones

#align(center)[
  #set text(size: 8.3pt)
  #table(
    columns: (auto, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    inset: (x: 4.5pt, y: 4.5pt),
    fill: (_, y) => if y == 0 { color-fondo-ej },
    [*Distribución*], [*Tipo*], [*Soporte*], [*$Esp(X)$*], [*$Var(X)$*],
    [$Unif$ discreta ($N$)], [Disc.], [${1, dots, N}$], [$(N + 1) / 2$], [$(N^2 - 1) / 12$],
    [$Bern(p)$], [Disc.], [${0, 1}$], [$p$], [$p(1 - p)$],
    [$Bin(n, p)$], [Disc.], [${0, dots, n}$], [$n p$], [$n p (1 - p)$],
    [$Poi(lambda)$], [Disc.], [${0, 1, 2, dots}$], [$lambda$], [$lambda$],
    [$Geom(p)$], [Disc.], [${1, 2, 3, dots}$], [$1 / p$], [$(1 - p) / p^2$],
    [$BinNeg(r, p)$], [Disc.], [${r, r+1, dots}$], [$r / p$], [$r(1 - p) / p^2$],
    [$Hiper(N, M, K)$], [Disc.], [${max(0, K-N+M), dots, min(K, M)}$], [$K M / N$], [$K frac(M, N) (1 - frac(M, N)) frac(N - K, N - 1)$],
    [$Unif(a, b)$], [Cont.], [$[a, b]$], [$(a + b) / 2$], [$(b - a)^2 / 12$],
    [$Normal(mu, sigma^2)$], [Cont.], [$RR$], [$mu$], [$sigma^2$],
    [$GammaDist(alpha, beta)$ (escala)], [Cont.], [$(0, infinity)$], [$alpha beta$], [$alpha beta^2$],
    [$Exp(beta)$ (escala)], [Cont.], [$(0, infinity)$], [$beta$], [$beta^2$],
    [$Cauchy(theta, sigma)$], [Cont.], [$RR$], [No existe], [No existe],
  )
]
