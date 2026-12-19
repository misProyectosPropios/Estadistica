#import "template.typ": *

#clase-header(
  9,
  "Intervalos de confianza",
  fuente: "Clases/Class09-intervalos de confianza.pdf",
  modalidad: "slides",
  notas: [Clase solo en diapositivas: el archivo `Clases/Class9.txt` se encuentra vacío (0 bytes). Se incorporan bloques de profundización con conexiones a clases previas, demostraciones detalladas y ejemplos numéricos adicionales.],
)

== Distribuciones muestrales auxiliares

Antes de construir intervalos de confianza para los parámetros de una población normal, se introducen dos distribuciones continuas fundamentales que aparecen de manera natural al estandarizar la media y la varianza muestrales.

#definicion-bloque(
  "Distribución chi-cuadrado",
  origen: "Class09-intervalos de confianza.pdf, p. 1",
  [
    Una variable aleatoria continua $X > 0$ sigue una *distribución chi-cuadrado con $k$ grados de libertad* ($k in NN$, $k >= 1$), y se escribe $X tilde chi_k^2$, si su función de densidad de probabilidad es:
    $
      f(x) = 1 / (2^(k/2) Gamma(k/2)) x^(k/2 - 1) e^(-x/2), quad x > 0,
    $
    donde $Gamma$ denota la función gamma. Sus primeros dos momentos son:
    $
      Esp(X) = k, quad Var(X) = 2k.
    $
    *Construcción a partir de normales:* si $Z_1, dots, Z_k iid Normal(0, 1)$, entonces
    $
      X = sum_(i=1)^k Z_i^2 tilde chi_k^2.
    $
  ],
  intuicion: [
    Mide la magnitud cuadrática total de $k$ errores gaussianos estándar independientes. Al ser una suma de cuadrados, es estrictamente positiva y asimétrica a derecha; a medida que $k$ crece, se desplaza hacia la derecha y se vuelve cada vez más simétrica (por el Teorema Central del Límite).
  ],
)

#definicion-bloque(
  "Distribución t de Student",
  origen: "Class09-intervalos de confianza.pdf, pp. 2–3",
  [
    Una variable aleatoria continua $T in RR$ sigue una *distribución $t$ de Student con $nu$ grados de libertad* ($nu > 0$), denotada $T tilde t_nu$ (o $"Student"(nu)$), si su función de densidad de probabilidad es:
    $
      f(t) = Gamma((nu + 1)/2) / (sqrt(pi nu) Gamma(nu/2)) (1 + t^2 / nu)^(-(nu + 1)/2), quad t in RR.
    $
    Sus primeros dos momentos son:
    - $Esp(T) = 0$ si $nu > 1$ (indefinida si $nu <= 1$; para $nu = 1$ es la distribución de Cauchy).
    - $Var(T) = nu / (nu - 2)$ si $nu > 2$ (infinita para $1 < nu <= 2$ e indefinida para $nu <= 1$).
  ],
  intuicion: [
    Tiene forma acampanada y simétrica alrededor de $0$, como la normal estándar, pero con *colas más pesadas* cuando $nu$ es pequeño. Ese peso extra en las colas refleja la incertidumbre adicional de estimar la varianza poblacional con pocos datos.
  ],
)

#ecuacion-bloque(
  "Casos particulares de la densidad t de Student",
  origen: "Class09-intervalos de confianza.pdf, p. 3",
  [
    #align(center)[
      #table(
        columns: (auto, auto, auto),
        align: (center, center, left),
        [*$nu$*], [*Densidad $f(t)$*], [*Observación*],
        [$1$], [$1 / (pi (1 + t^2))$], [Distribución de Cauchy (sin media finita)],
        [$2$], [$1 / (2 sqrt(2) (1 + t^2/2)^(3/2))$], [Media $0$, varianza infinita],
        [$3$], [$2 / (pi sqrt(3) (1 + t^2/3)^2)$], [Varianza $3$],
        [$4$], [$3 / (8 (1 + t^2/4)^(5/2))$], [Varianza $2$],
        [$5$], [$8 / (3 pi sqrt(5) (1 + t^2/5)^3)$], [Varianza $5/3$],
        [$infinity$], [$1 / sqrt(2 pi) e^(-t^2/2)$], [Distribución normal estándar $Normal(0, 1)$],
      )
    ]
  ],
  comentario: [
    Conforme $nu$ aumenta, la varianza $nu / (nu - 2)$ decrece hacia $1$ y las colas se adelgazan hasta coincidir en el límite con la $Normal(0, 1)$.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Construcción de la distribución t de Student",
  origen: "Class09-intervalos de confianza.pdf, p. 4",
  hipotesis: [
    - $U tilde Normal(0, 1)$.
    - $V tilde chi_k^2$ con $k >= 1$.
    - $U$ y $V$ son independientes.
  ],
  enunciado: [
    La variable aleatoria
    $
      T = U / sqrt(V / k)
    $
    tiene distribución $t$ de Student con $k$ grados de libertad ($T tilde t_k$).
  ],
  idea: [
    Se escribe la densidad conjunta de $(U, V)$ como el producto de sus marginales, se aplica el cambio de variables $(T, W) = (U / sqrt(V/k), V)$ y se integra la variable auxiliar $w in (0, infinity)$ reconociendo una función gamma.
  ],
  demostracion: [
    Por independencia, la densidad conjunta de $(U, V)$ para $u in RR$ y $v > 0$ es:
    $
      f_(U, V)(u, v) = 1 / sqrt(2 pi) e^(-u^2 / 2) dot 1 / (2^(k/2) Gamma(k/2)) v^(k/2 - 1) e^(-v/2).
    $
    Definimos la transformación biyectiva $t = u / sqrt(v/k)$ y $w = v$, cuya inversa es $u = t sqrt(w/k)$ y $v = w$. El jacobiano vale:
    $
      abs(J) = abs(det mat(sqrt(w/k), t / (2 sqrt(k w)); 0, 1)) = sqrt(w / k).
    $
    La densidad conjunta de $(T, W)$ para $t in RR$, $w > 0$ resulta:
    $
      f_(T, W)(t, w) = 1 / (sqrt(2 pi k) 2^(k/2) Gamma(k/2)) w^((k+1)/2 - 1) exp(- w/2 (1 + t^2 / k)).
    $
    Integrando respecto de $w in (0, infinity)$ con el cambio $z = w/2 (1 + t^2/k)$, de modo que $dd(w) = 2 (1 + t^2/k)^(-1) dd(z)$:
    $
      f_T(t) &= 1 / (sqrt(pi k) 2^((k+1)/2) Gamma(k/2)) (2 / (1 + t^2/k))^((k+1)/2) integral_0^infinity z^((k+1)/2 - 1) e^(-z) dd(z) \
      &= Gamma((k+1)/2) / (sqrt(pi k) Gamma(k/2)) (1 + t^2 / k)^(-(k+1)/2).
    $
  ],
  aplicacion: [
    Permite deducir la distribución exacta del estadístico estudentizado cuando se reemplaza una desviación estándar desconocida $sigma$ por la desviación estándar muestral $S$.
  ],
)

#teorema-bloque(
  "Distribución conjunta de la media y la varianza muestrales normales",
  origen: "Class09-intervalos de confianza.pdf, pp. 7, 16–17",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu, sigma^2)$ con $n >= 2$ y $sigma^2 > 0$.
    - $prom(X) = 1/n sum_(i=1)^n X_i$ y $S^2 = 1/(n-1) sum_(i=1)^n (X_i - prom(X))^2$.
  ],
  enunciado: [
    Se cumplen simultáneamente:
    + $prom(X) tilde Normal(mu, sigma^2 / n)$, y por lo tanto $U = (prom(X) - mu) / (sigma / sqrt(n)) = sqrt(n) (prom(X) - mu) / sigma tilde Normal(0, 1)$.
    + $(n - 1) S^2 / sigma^2 tilde chi_(n-1)^2$.
    + $prom(X)$ y $S^2$ son variables aleatorias independientes.
  ],
  idea: [
    La propiedad (1) sigue de la estabilidad de la normal por combinaciones lineales. Para (2) y (3) se descompone la suma total de cuadrados alrededor de $mu$ y se aplica una transformación ortogonal (matriz de Helmert) que separa la dirección de $prom(X)$ de las $n - 1$ direcciones de los desvíos $X_i - prom(X)$.
  ],
  demostracion: [
    *(1)* Como $prom(X)$ es combinación lineal de normales independientes, es normal con $Esp(prom(X)) = 1/n sum Esp(X_i) = mu$ y $Var(prom(X)) = 1/n^2 sum Var(X_i) = sigma^2/n$. Estandarizando se obtiene $U tilde Normal(0, 1)$.

    *(2) y (3)* Sean $Z_i = (X_i - mu)/sigma iid Normal(0, 1)$. Sea $A in RR^(n times n)$ una matriz ortogonal ($A^top A = I_n$) cuya primera fila sea $(1/sqrt(n), dots, 1/sqrt(n))$ (matriz de Helmert), y definamos $Y = A Z$. Como $A$ es ortogonal, $Y_1, dots, Y_n iid Normal(0, 1)$, con $Y_1 = sqrt(n) (prom(X) - mu)/sigma$.

    Al conservarse la norma euclidiana, $sum_(i=1)^n Y_i^2 = sum_(i=1)^n Z_i^2$. Por otro lado, sumando y restando $prom(X)$:
    $
      sum_(i=1)^n (X_i - mu)^2 = sum_(i=1)^n (X_i - prom(X))^2 + n (prom(X) - mu)^2,
    $
    ya que el término cruzado $2 (prom(X) - mu) sum_(i=1)^n (X_i - prom(X))$ es nulo. Dividiendo por $sigma^2$ y restando $Y_1^2 = n(prom(X) - mu)^2 / sigma^2$ queda:
    $
      (n - 1) S^2 / sigma^2 = sum_(i=2)^n Y_i^2.
    $
    Como $Y_2, dots, Y_n iid Normal(0, 1)$, resulta $(n - 1) S^2 / sigma^2 tilde chi_(n-1)^2$. Además, $prom(X)$ depende solo de $Y_1$, mientras que $S^2$ depende solo de $(Y_2, dots, Y_n)$; por independencia de las coordenadas de $Y$, se concluye que $prom(X) indep S^2$.
  ],
  aplicacion: [
    Es la piedra angular de la inferencia exacta bajo normalidad: fundamenta los intervalos y tests $t$ para la media y $chi^2$ para la varianza.
  ],
)

#profundizacion(titulo: "Conexiones con clases previas: Gamma y límite normal de la t")[
  - *Chi-cuadrado como caso particular de Gamma:* comparando su densidad con la de $GammaDist(alpha, beta)$ (parametrización escala), $chi_k^2 = GammaDist(k/2, 2)$. De allí se verifican de inmediato $Esp(X) = alpha beta = k$ y $Var(X) = alpha beta^2 = 2k$. Además, si $Z tilde Normal(0, 1)$, un cambio de variable muestra $Z^2 tilde GammaDist(1/2, 2) = chi_1^2$; por aditividad de la Gamma (vía función generadora de momentos), la suma de $k$ variables $chi_1^2$ independientes es $chi_k^2$.
  - *Por qué $t_nu convd Normal(0, 1)$:* en la representación $T = U / sqrt(V/nu)$, tenemos $V/nu = 1/nu sum_(i=1)^nu Z_i^2 convp Esp(Z_i^2) = 1$ por la Ley Débil de los Grandes Números (LDGN). Por el teorema de la aplicación continua, $sqrt(V/nu) convp 1$, y por el *Teorema de Slutsky*, $T convd U tilde Normal(0, 1)$. Analíticamente, en la densidad se observa también que $(1 + t^2/nu)^(-(nu+1)/2) -> e^(-t^2/2)$ cuando $nu -> infinity$.
  - *Pérdida de un grado de libertad en $S^2$:* aunque $S^2$ suma $n$ desvíos al cuadrado, estos satisfacen la restricción lineal $sum_(i=1)^n (X_i - prom(X)) = 0$, por lo que solo $n - 1$ son linealmente independientes.
]

== Concepto e interpretación de un intervalo de confianza

Para motivar la idea, supongamos primero una sola observación $X tilde Normal(mu, sigma^2)$ con $sigma$ conocido (pp. 5–6). Como $Z = (X - mu)/sigma tilde Normal(0, 1)$, se cumple:
$
  P(-1.96 <= (X - mu) / sigma <= 1.96) = 0.95.
$
En lugar de despejar $X$ (lo que da $P(mu - 1.96 sigma <= X <= mu + 1.96 sigma) = 0.95$), podemos *despejar $mu$*:
$
  P(X - 1.96 sigma <= mu <= X + 1.96 sigma) = 0.95.
$
Así, dado un valor aleatorio $X_1$, el intervalo $[X_1 - 1.96 sigma; X_1 + 1.96 sigma]$ tiene probabilidad $0.95$ de contener a $mu$.

Para reducir la incertidumbre, usamos una *muestra* $X_1, dots, X_n iid Normal(mu, sigma^2)$ en vez de un solo dato (pp. 7–10). Con $U = (prom(X) - mu)/(sigma/sqrt(n)) tilde Normal(0, 1)$:
$
  P(prom(X) - 1.96 sigma / sqrt(n) <= mu <= prom(X) + 1.96 sigma / sqrt(n)) = 0.95.
$
El intervalo $[prom(X) - 1.96 sigma / sqrt(n); prom(X) + 1.96 sigma / sqrt(n)]$ es el *intervalo de confianza de nivel 95%* para $mu$ con $sigma^2$ conocida. Su longitud disminuye a razón de $1/sqrt(n)$ (p. 9).

*Pregunta clave de la p. 10: ¿Cuál es la variable aleatoria en este caso?* El parámetro $mu$ es una constante fija (aunque desconocida); *los extremos del intervalo* (a través de $prom(X)$) son las variables aleatorias. Si repetimos el muestreo muchas veces, cada muestra produce un intervalo distinto, y aproximadamente el $95\%$ de ellos cubrirá la línea vertical fija en $mu$.

#definicion-bloque(
  "Intervalo de confianza de nivel 1 - α",
  origen: "Class09-intervalos de confianza.pdf, p. 11",
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una distribución con parámetro desconocido $theta$. Si $a(X_1, dots, X_n)$ y $b(X_1, dots, X_n)$ son dos funciones de la muestra (estadísticos, con $a <= b$) tales que
    $
      P(a(X_1, dots, X_n) <= theta <= b(X_1, dots, X_n)) = 1 - alpha
    $
    (con $alpha in (0, 1)$ pequeño, típicamente $0.05$ o $0.01$), entonces el intervalo aleatorio
    $
      [a(X_1, dots, X_n); b(X_1, dots, X_n)]
    $
    se denomina *intervalo de confianza de nivel $1 - alpha$* para $theta$.
  ],
  intuicion: [
    En vez de entregar un único número (estimación puntual), entregamos un rango plausible acompañado de una garantía probabilística sobre el *procedimiento* de construcción.
  ],
)

#ecuacion-bloque(
  "Interpretaciones incorrectas y correctas del intervalo de confianza",
  origen: "Class09-intervalos de confianza.pdf, pp. 12–13",
  [
    *Interpretaciones incorrectas (FALSO):*
    + _«Un intervalo de confianza del 95% contiene el 95% de los datos de la población.»_ \
      *Falso:* es un rango de estimación para un *parámetro* (ej. $mu$), no para valores individuales de la variable aleatoria $X$.
    + _«Hay 95% de probabilidad de que la media muestral caiga dentro del IC del 95% para la media.»_ \
      *Falso:* esa probabilidad es del $100\%$ por construcción (en los IC centrados en $prom(X)$).
    + _«La probabilidad de que el valor del parámetro caiga dentro del IC [ya calculado] es del 95%.»_ \
      *Falso:* una vez observado un intervalo concreto $[a(bold(x)), b(bold(x))]$, este contiene o no contiene al parámetro real (probabilidad $1$ o $0$). El parámetro no es aleatorio; el intervalo aleatorio sí lo es.

    *Interpretaciones correctas:*
    + _«La probabilidad de que el intervalo de confianza (aleatorio) contenga al valor de $mu$ es 95%»_ (en el mismo sentido de probabilidad de cualquier variable aleatoria).
    + _«Dadas muchas realizaciones de la variable aleatoria "intervalo de confianza", el 95% de ellas incluirá el valor de $mu$.»_
  ],
)

#definicion-bloque(
  "Pivote y método general",
  origen: "Class09-intervalos de confianza.pdf, p. 23",
  [
    Sea $X_1, dots, X_n$ una muestra de una distribución que depende de un parámetro $theta$. Una función $T(X_1, dots, X_n, theta)$ se denomina *pivote* (o *cantidad pivotal*) si su distribución de probabilidad *no depende de $theta$ ni de ningún otro parámetro desconocido*.

    Dado $alpha in (0, 1)$, existen constantes $a$ y $b$ (dependientes solo de la distribución conocida del pivote) tales que:
    $
      P(a <= T(X_1, dots, X_n, theta) <= b) = 1 - alpha.
    $
    Si se logra despejar $theta$ de la doble desigualdad $a <= T(X_1, dots, X_n, theta) <= b$, se obtiene un intervalo de confianza de nivel $1 - alpha$ para $theta$.
  ],
  intuicion: [
    El pivote «cancela» la escala y la ubicación desconocidas para llevar el problema a una tabla fija (como $Normal(0, 1)$, $t_nu$ o $chi_nu^2$). No es un estadístico porque involucra al parámetro $theta$ en su fórmula, pero su ley de probabilidad es completamente conocida.
  ],
)

#profundizacion(titulo: "Convención de cuantiles de cola superior")[
  A lo largo de las Clases 9 a 12, se usa la *convención de cola superior*: para cualquier variable $W$ (normal estándar, $t_nu$, $chi_nu^2$ o $F$) y $p in (0, 1)$, el cuantil $w_p$ satisface:
  $
    P(W >= w_p) = p.
  $
  Por ejemplo, $z_0.025 approx 1.96$ y $z_0.05 approx 1.645$. Para distribuciones simétricas ($Normal(0, 1)$ y $t_nu$), se cumple $w_(1-p) = -w_p$. Para distribuciones asimétricas positivas ($chi_nu^2$), no hay simetría: el extremo izquierdo de un intervalo central de área $1 - alpha$ es $chi_(nu, 1 - alpha/2)^2$ (deja $alpha/2$ a la izquierda y $1 - alpha/2$ a la derecha) y el derecho es $chi_(nu, alpha/2)^2$ (deja $alpha/2$ a la derecha), con $0 < chi_(nu, 1 - alpha/2)^2 < chi_(nu, alpha/2)^2$.
]

== Intervalos de confianza exactos para una población normal

En todos los casos siguientes asumimos una muestra aleatoria $X_1, dots, X_n iid Normal(mu, sigma^2)$.

#teorema-bloque(
  tipo: "Proposición",
  "Caso 1: IC para μ con σ² conocida",
  origen: "Class09-intervalos de confianza.pdf, p. 14",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu, sigma^2)$ con $sigma^2$ conocida.
    - Nivel de confianza $1 - alpha$ con $alpha in (0, 1)$.
  ],
  enunciado: [
    Un intervalo de confianza exacto de nivel $1 - alpha$ para $mu$ es:
    $
      [prom(X) - z_(alpha/2) sigma / sqrt(n) ; quad prom(X) + z_(alpha/2) sigma / sqrt(n)].
    $
  ],
  idea: [
    Usar el pivote normal $Z = sqrt(n)(prom(X) - mu)/sigma tilde Normal(0, 1)$ y despejar $mu$.
  ],
  demostracion: [
    Como $Z tilde Normal(0, 1)$ y es simétrica, $P(-z_(alpha/2) <= Z <= z_(alpha/2)) = 1 - alpha$. Sustituyendo $Z$:
    $
      -z_(alpha/2) <= sqrt(n) (prom(X) - mu) / sigma <= z_(alpha/2)
      &iff -z_(alpha/2) sigma / sqrt(n) <= prom(X) - mu <= z_(alpha/2) sigma / sqrt(n) \
      &iff prom(X) - z_(alpha/2) sigma / sqrt(n) <= mu <= prom(X) + z_(alpha/2) sigma / sqrt(n),
    $
    donde se multiplicó por $sigma/sqrt(n) > 0$, se restó $prom(X)$ y se multiplicó por $-1$ invirtiendo las desigualdades.
  ],
  aplicacion: [
    Es el caso de referencia (por ejemplo, mediciones de un instrumento cuya varianza de error está calibrada de fábrica) y sirve de base para la aproximación asintótica.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Caso 2: IC para μ con σ² desconocida",
  origen: "Class09-intervalos de confianza.pdf, pp. 15–18",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu, sigma^2)$ con $sigma^2$ desconocida y $n >= 2$.
    - $S^2 = 1/(n-1) sum_(i=1)^n (X_i - prom(X))^2$.
  ],
  enunciado: [
    Un intervalo de confianza exacto de nivel $1 - alpha$ para $mu$ es:
    $
      [prom(X) - t_(n-1, alpha/2) S / sqrt(n) ; quad prom(X) + t_(n-1, alpha/2) S / sqrt(n)].
    $
  ],
  idea: [
    Al desconocer $sigma$, se reemplaza por $S$. El cociente resultante $T$ es un pivote con distribución $t_(n-1)$.
  ],
  demostracion: [
    Reescribimos $T = sqrt(n)(prom(X) - mu)/S$ dividiendo numerador y denominador por $sigma$:
    $
      T = ((prom(X) - mu) / (sigma / sqrt(n))) / sqrt(S^2 / sigma^2) = ((prom(X) - mu) / (sigma / sqrt(n))) / sqrt(((n-1) S^2 / sigma^2) / (n - 1)).
    $
    Por el teorema de distribución muestral normal, el numerador $U tilde Normal(0, 1)$, en el denominador $V = (n-1)S^2/sigma^2 tilde chi_(n-1)^2$, y $U indep V$ (pues $prom(X) indep S^2$). Luego $T tilde t_(n-1)$, que no depende de ningún parámetro desconocido. Como $t_(n-1)$ es simétrica:
    $
      1 - alpha = P(-t_(n-1, alpha/2) <= sqrt(n) (prom(X) - mu) / S <= t_(n-1, alpha/2)) = P(prom(X) - t_(n-1, alpha/2) S / sqrt(n) <= mu <= prom(X) + t_(n-1, alpha/2) S / sqrt(n)),
    $
    dado que $S > 0$ casi seguramente.
  ],
  aplicacion: [
    Es el intervalo más utilizado en la práctica para estimar una media cuando se desconoce la dispersión poblacional. Nótese que tanto su centro como su ancho son aleatorios.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Caso 3: IC para σ² con μ conocida",
  origen: "Class09-intervalos de confianza.pdf, pp. 19–21",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu_0, sigma^2)$ con $mu = mu_0$ conocida y $sigma^2 > 0$ desconocida.
  ],
  enunciado: [
    Un intervalo de confianza exacto de nivel $1 - alpha$ para $sigma^2$ es:
    $
      [(sum_(i=1)^n (X_i - mu_0)^2) / chi_(n, alpha/2)^2 ; quad (sum_(i=1)^n (X_i - mu_0)^2) / chi_(n, 1 - alpha/2)^2].
    $
  ],
  idea: [
    Estandarizar cada $X_i$ y sumar sus cuadrados produce un pivote $chi_n^2$. Como $chi_n^2$ no es simétrica, se dejan colas iguales de probabilidad $alpha/2$ y al invertir fracciones se intercambian los cuantiles.
  ],
  demostracion: [
    Cada $(X_i - mu_0)/sigma tilde Normal(0, 1)$, luego $((X_i - mu_0)/sigma)^2 tilde chi_1^2$. Por independencia:
    $
      W = sum_(i=1)^n ((X_i - mu_0) / sigma)^2 = (sum_(i=1)^n (X_i - mu_0)^2) / sigma^2 tilde chi_n^2.
    $
    Usando cuantiles de cola superior ($P(W <= chi_(n, 1-alpha/2)^2) = alpha/2$ y $P(W >= chi_(n, alpha/2)^2) = alpha/2$):
    $
      1 - alpha = P(chi_(n, 1 - alpha/2)^2 <= (sum_(i=1)^n (X_i - mu_0)^2) / sigma^2 <= chi_(n, alpha/2)^2).
    $
    Como todos los términos son estrictamente positivos, tomar recíprocos invierte las desigualdades y multiplicar por $sum_(i=1)^n (X_i - mu_0)^2$ da:
    $
      (sum_(i=1)^n (X_i - mu_0)^2) / chi_(n, alpha/2)^2 <= sigma^2 <= (sum_(i=1)^n (X_i - mu_0)^2) / chi_(n, 1 - alpha/2)^2.
    $
  ],
  aplicacion: [
    Útil para cuantificar la precisión (varianza) de un proceso cuyo valor medio objetivo $mu_0$ se conoce con exactitud.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Caso 4: IC para σ² con μ desconocida",
  origen: "Class09-intervalos de confianza.pdf, p. 22",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu, sigma^2)$ con $mu$ y $sigma^2$ desconocidas, $n >= 2$.
  ],
  enunciado: [
    Un intervalo de confianza exacto de nivel $1 - alpha$ para $sigma^2$ es:
    $
      [((n - 1) S^2) / chi_(n-1, alpha/2)^2 ; quad ((n - 1) S^2) / chi_(n-1, 1 - alpha/2)^2].
    $
  ],
  idea: [
    Idéntico al Caso 3, reemplazando $sum (X_i - mu_0)^2 / sigma^2 tilde chi_n^2$ por el pivote $(n-1)S^2/sigma^2 tilde chi_(n-1)^2$.
  ],
  demostracion: [
    Sabemos que $(n - 1) S^2 / sigma^2 tilde chi_(n-1)^2$. Por tanto:
    $
      P(chi_(n-1, 1 - alpha/2)^2 <= ((n - 1) S^2) / sigma^2 <= chi_(n-1, alpha/2)^2) = 1 - alpha.
    $
    Invirtiendo los tres miembros positivos y multiplicando por $(n - 1) S^2 > 0$ (c.s.) se obtiene el intervalo buscado.
  ],
  aplicacion: [
    Control de calidad y estimación de variabilidad experimental sin conocer la media. Tomando raíz cuadrada en ambos extremos se obtiene un IC de nivel $1 - alpha$ para la desviación estándar $sigma$.
  ],
)

#ecuacion-bloque(
  "Resumen de intervalos de confianza exactos (población normal)",
  origen: "Class09-intervalos de confianza.pdf, pp. 14–22",
  [
    #align(center)[
      #table(
        columns: (auto, auto, auto, auto),
        align: (center, center, center, center),
        [*Parámetro*], [*Supuesto*], [*Pivote y distribución*], [*IC de nivel $1 - alpha$*],
        [$mu$], [$sigma^2$ conocida], [$sqrt(n) (prom(X) - mu)/sigma tilde Normal(0, 1)$], [$[prom(X) plus.minus z_(alpha/2) sigma/sqrt(n)]$],
        [$mu$], [$sigma^2$ desconocida], [$sqrt(n) (prom(X) - mu)/S tilde t_(n-1)$], [$[prom(X) plus.minus t_(n-1, alpha/2) S/sqrt(n)]$],
        [$sigma^2$], [$mu = mu_0$ conocida], [$sum (X_i - mu_0)^2 / sigma^2 tilde chi_n^2$], [$[(sum (X_i - mu_0)^2)/chi_(n, alpha/2)^2 ; (sum (X_i - mu_0)^2)/chi_(n, 1-alpha/2)^2]$],
        [$sigma^2$], [$mu$ desconocida], [$(n-1) S^2 / sigma^2 tilde chi_(n-1)^2$], [$[((n-1) S^2)/chi_(n-1, alpha/2)^2 ; ((n-1) S^2)/chi_(n-1, 1-alpha/2)^2]$],
      )
    ]
  ],
)

== Intervalos de confianza asintóticos

Cuando desconocemos la distribución subyacente de los datos, no podemos hallar la distribución exacta de un pivote, pero sí su distribución *límite* cuando $n -> infinity$.

#teorema-bloque(
  "Intervalo de confianza asintótico para la media",
  origen: "Class09-intervalos de confianza.pdf, pp. 24–25",
  hipotesis: [
    - $X_1, dots, X_n$ muestra i.i.d. de una distribución desconocida con $Esp(X_i) = mu$ y $Var(X_i) = sigma^2 in (0, infinity)$.
    - $S = sqrt(S^2)$ es la desviación estándar muestral.
  ],
  enunciado: [
    Cuando $n -> infinity$,
    $
      sqrt(n) (prom(X) - mu) / S convd Normal(0, 1),
    $
    y por consiguiente el intervalo
    $
      [prom(X) - z_(alpha/2) S / sqrt(n) ; quad prom(X) + z_(alpha/2) S / sqrt(n)]
    $
    es un *intervalo de confianza asintótico* (de nivel aproximado) $1 - alpha$ para $mu$, es decir:
    $
      lim_(n -> infinity) P(prom(X) - z_(alpha/2) S / sqrt(n) <= mu <= prom(X) + z_(alpha/2) S / sqrt(n)) = 1 - alpha.
    $
  ],
  idea: [
    Combinar el Teorema Central del Límite (para $prom(X)$) con la consistencia de $S^2$ (vía LDGN) mediante el Teorema de Slutsky.
  ],
  demostracion: [
    Por el Teorema Central del Límite (TLC):
    $
      sqrt(n) (prom(X) - mu) / sigma convd Normal(0, 1).
    $
    Por otro lado, $S^2 = n/(n-1) (1/n sum_(i=1)^n X_i^2 - prom(X)^2) convp Esp(X^2) - mu^2 = sigma^2$ por la LDGN. Como la función $g(u) = sigma / sqrt(u)$ es continua en $u = sigma^2 > 0$, resulta:
    $
      sigma / S convp 1.
    $
    Multiplicando ambos factores y aplicando el *Teorema de Slutsky*:
    $
      sqrt(n) (prom(X) - mu) / S = (sigma / S) dot sqrt(n) (prom(X) - mu) / sigma convd 1 dot Z tilde Normal(0, 1).
    $
    Como la normal estándar es continua en $plus.minus z_(alpha/2)$, se deduce:
    $
      P(-z_(alpha/2) <= sqrt(n) (prom(X) - mu) / S <= z_(alpha/2)) -> 1 - alpha,
    $
    y despejando $mu$ se obtiene el intervalo de nivel aproximado $1 - alpha$.
  ],
  aplicacion: [
    Permite inferir sobre $mu$ para muestras grandes sin suponer normalidad (por ejemplo, tiempos de espera, ingresos o conteos).
  ],
)

#profundizacion(titulo: "Caso particular: proporción poblacional y cautela con muestras chicas")[
  Si $X_1, dots, X_n iid Bern(p)$, entonces $mu = p$, $sigma^2 = p(1 - p)$ y $prom(X) = est(p)$. Como $est(p) convp p$, también $sqrt(p(1-p)) / sqrt(est(p)(1-est(p))) convp 1$, dando el *IC de Wald* asintótico:
  $
    [est(p) - z_(alpha/2) sqrt((est(p)(1 - est(p))) / n) ; quad est(p) + z_(alpha/2) sqrt((est(p)(1 - est(p))) / n)],
  $
  cuya lógica reaparecerá en los contrastes de proporciones de la Clase 11.

  En la práctica, para distribuciones no normales muy asimétricas o con colas pesadas, la convergencia del TLC puede requerir $n$ grande; además, con $n$ moderado muchos textos prefieren usar $t_(n-1, alpha/2)$ en lugar de $z_(alpha/2)$ para ser ligeramente más conservadores.
]

== Determinación del tamaño de una muestra

En el diseño de un experimento suele fijarse de antemano el nivel de confianza $1 - alpha$ y una *longitud máxima admisible* $L_0$ para el intervalo (pp. 26–28). En el caso normal con $sigma_0^2$ conocida, la longitud del intervalo es:
$
  L = 2 z_(alpha/2) sigma_0 / sqrt(n).
$
Esta longitud depende de:
- El nivel de confianza $1 - alpha$ (a menor $alpha$, mayor $z_(alpha/2)$ y mayor $L$).
- La varianza poblacional $sigma_0^2$ (la diapositiva p. 26 menciona por errata «varianza muestral»; en este caso es $sigma_0^2$, mientras que con varianza desconocida entra $S^2$).
- El tamaño de la muestra $n$ (a mayor $n$, menor $L$).

Imponiendo $L <= L_0$ se despeja $n$:
$
  2 z_(alpha/2) sigma_0 / sqrt(n) <= L_0
  iff sqrt(n) >= (2 z_(alpha/2) sigma_0) / L_0
  iff n >= ((2 z_(alpha/2) sigma_0) / L_0)^2.
$
Como $n$ debe ser entero, se toma el menor entero mayor o igual que dicha cota (función techo).

#ejemplo-bloque(
  "Tamaño muestral mínimo con varianza conocida",
  origen: "Class09-intervalos de confianza.pdf, p. 27",
  [
    Supongamos que $sigma_0 = 35$. ¿Qué tamaño de muestra se requiere como mínimo para obtener un intervalo de confianza de nivel $0.95$ para $mu$ de longitud menor o igual que $10$?
  ],
  resolucion: [
    Tenemos $L_0 = 10$, $sigma_0 = 35$ y, para $1 - alpha = 0.95$, $z_0.025 approx 1.96$. Aplicando la fórmula:
    $
      n >= ((2 dot 1.96 dot 35) / 10)^2 = (13.72)^2 = 188.2384 approx 188.23.
    $
    Por lo tanto, se requiere como mínimo $n >= 189$ observaciones. (Notar que si quisiéramos reducir $L_0$ a la mitad, de $10$ a $5$, necesitaríamos *cuadruplicar* el tamaño muestral.)
  ],
)

*¿Qué ocurre cuando $sigma^2$ es desconocida? (p. 28)* El intervalo es $[prom(X) plus.minus t_(n-1, alpha/2) S / sqrt(n)]$. Aparecen dos dificultades:
+ $S$ no se conoce antes de recolectar la muestra (y es una variable aleatoria).
+ El valor crítico $t_(n-1, alpha/2)$ depende del propio tamaño muestral $n$ que se busca determinar.

#profundizacion(titulo: "Cómo proceder en la práctica cuando σ² es desconocida")[
  + *Estimación previa o muestra piloto:* se reemplaza $sigma_0$ por la desviación estándar $s_"piloto"$ de una muestra preliminar pequeña o de un estudio anterior, y se calcula $n_0 = ceil((2 z_(alpha/2) s_"piloto" / L_0)^2)$.
  + *Cota conservadora:* si $X$ está acotada en $[a, b]$, se sabe que $sigma <= (b - a)/2$ (en particular, para una Bernoulli, $p(1-p) <= 1/4$, luego $sigma <= 0.5$).
  + *Ajuste iterativo con $t$:* partiendo de $n_0$, se recalcula $n_(k+1) = ceil((2 t_(n_k - 1, alpha/2) s_"piloto" / L_0)^2)$ hasta que $n$ se estabilice (usualmente en 2 o 3 pasos).
  + *Nota conceptual:* para garantizar *exactamente* longitud $<= L_0$ con probabilidad $1$ y cobertura $1 - alpha$ cuando $sigma^2$ es desconocida, se requiere un muestreo en dos etapas (procedimiento de Stein).
]

#ejemplo-bloque(
  "Ejemplo integrador: IC del 95% para μ y σ² (varianza desconocida)",
  origen: "Elaboración propia (profundización)",
  [
    Se miden los tiempos de respuesta (en milisegundos) de un servidor en $n = 16$ solicitudes independientes, suponiendo normalidad. Se obtiene una media muestral $prom(x) = 52.4$ ms y una desviación estándar muestral $s = 4.0$ ms. Construya intervalos de confianza del $95\%$ para $mu$ y para $sigma^2$.
  ],
  resolucion: [
    Aquí $n = 16$, $n - 1 = 15$ grados de libertad y $alpha = 0.05$ ($alpha/2 = 0.025$).

    + *IC del 95% para $mu$ (Caso 2):* \
      El cuantil es $t_(15, 0.025) approx 2.1315$. El margen de error resulta:
      $
        t_(15, 0.025) s / sqrt(n) = 2.1315 dot 4.0 / sqrt(16) = 2.1315 " ms".
      $
      Luego el intervalo de confianza del $95\%$ para $mu$ es:
      $
        [52.4 - 2.1315 ; quad 52.4 + 2.1315] approx [50.27 ; quad 54.53] " ms".
      $
      (Si hubiésemos usado $z_0.025 = 1.96$ erróneamente, el margen habría sido $1.96$ ms, subestimando la incertidumbre por tener solo 16 datos.)

    + *IC del 95% para $sigma^2$ (Caso 4):* \
      Tenemos $(n - 1) s^2 = 15 dot 16 = 240$. Los cuantiles de $chi_15^2$ son $chi_(15, 0.025)^2 approx 27.4884$ y $chi_(15, 0.975)^2 approx 6.2621$. Por lo tanto:
      $
        [240 / 27.4884 ; quad 240 / 6.2621] approx [8.73 ; quad 38.33] " ms"^2.
      $
      Notar la fuerte asimetría alrededor de $s^2 = 16$: el límite inferior está a distancia $7.27$ y el superior a distancia $22.33$. Tomando raíz cuadrada, el IC del $95\%$ para $sigma$ es aproximadamente $[2.95 ; 6.19]$ ms.
  ],
)
