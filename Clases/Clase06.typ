#import "template.typ": *

#clase-header(
  6,
  "Desigualdad de Chebychev y distribuciones conjuntas",
  fuente: "Clases/Class6.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Secciones 3.6, 4.1 y 4.2. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado).],
)

== Desigualdad de Chebychev (Sección 3.6)

#teorema-bloque(
  "Desigualdad de Chebychev",
  origen: "Casella & Berger (2024), Teo. 3.6.1 — Class6.txt",
  hipotesis: [
    - $X$ es una variable aleatoria (discreta o continua).
    - $g(x)$ es una función no negativa ($g(x) >= 0$ para todo $x in RR$) tal que $Esp[g(X)] < infinity$ (si es infinita, la cota es trivialmente cierta).
    - $r > 0$ es una constante real positiva.
  ],
  enunciado: [
    Para todo $r > 0$, se verifica:
    $
      P(g(X) >= r) <= frac(Esp[g(X)], r).
    $
  ],
  idea: [
    Se restringe la integral (o suma) que define $Esp[g(X)]$ únicamente a la región donde $g(x) >= r$. Como $g$ es no negativa, descartar el resto solo achica la integral, y sobre esa región se puede reemplazar $g(x)$ por su cota inferior $r$.
  ],
  demostracion: [
    Presentamos la prueba para $X$ continua con densidad $f_X(x)$ (en el caso discreto basta sustituir las integrales por sumatorias y $f_X$ por la fmp). Sea $A = {x in RR : g(x) >= r}$. Como $g(x) >= 0$ y $f_X(x) >= 0$ en todo $RR$:
    $
      Esp[g(X)]
      &= integral_(-infinity)^infinity g(x) f_X(x) dd(x) \
      &= integral_A g(x) f_X(x) dd(x) + integral_(A^c) g(x) f_X(x) dd(x) \
      &>= integral_A g(x) f_X(x) dd(x) \
      &>= integral_A r f_X(x) dd(x) = r integral_A f_X(x) dd(x) = r P(g(X) >= r).
    $
    Dividiendo ambos miembros por $r > 0$, resulta $P(g(X) >= r) <= Esp[g(X)] / r$.
  ],
  aplicacion: [
    Esta versión general (también llamada desigualdad de Markov) permite acotar probabilidades de colas *sin conocer la distribución exacta de $X$*, usando solo un momento. Con $g(x) = (x - mu)^2$ produce la forma clásica de Chebychev (Ej. 3.6.2), que será la pieza clave para demostrar la Ley Débil de los Grandes Números (Clase 8).
  ],
)

#ejemplo-bloque(
  "Cotas para una variable normalizada",
  origen: "Casella & Berger (2024), Ej. 3.6.2 — Class6.txt",
  [
    Sea $X$ una variable aleatoria con media $mu = Esp[X]$ y varianza finita $sigma^2 = Var(X) > 0$. Aplique la desigualdad de Chebychev para acotar la probabilidad de que $X$ se aleje de su media en al menos $t$ desvíos estándar ($t > 0$), y evalúe para $t = 2$.
  ],
  resolucion: [
    Definimos $g(x) = ((x - mu) / sigma)^2 >= 0$ y tomamos $r = t^2 > 0$. Entonces $Esp[g(X)] = Esp[(X - mu)^2] / sigma^2 = sigma^2 / sigma^2 = 1$.

    Aplicando el Teorema 3.6.1:
    $
      P(frac((X - mu)^2, sigma^2) >= t^2) <= frac(1, t^2).
    $
    Como $(X - mu)^2 / sigma^2 >= t^2$ equivale a $abs(X - mu) >= t sigma$, se obtiene la *forma clásica de la desigualdad de Chebychev*:
    $
      P(abs(X - mu) >= t sigma) <= frac(1, t^2),
      quad "o equivalentemente," quad
      P(abs(X - mu) < t sigma) >= 1 - frac(1, t^2).
    $

    Para $t = 2$:
    $
      P(abs(X - mu) >= 2 sigma) <= frac(1, 4) = 0.25,
      quad P(abs(X - mu) < 2 sigma) >= 0.75.
    $
    Para cualquier distribución con varianza finita, al menos el $75\%$ de la probabilidad se concentra dentro de $2 sigma$ de la media (y al menos el $88.9\%$ dentro de $3 sigma$). Es una cota *conservadora* (en una normal, $P(abs(X - mu) >= 2 sigma) approx 0.0455$), pero su valor reside en que no exige ninguna suposición sobre la forma de la distribución.
  ],
)

== Vectores aleatorios y distribuciones conjuntas (Sección 4.1)

#definicion-bloque(
  [Vector aleatorio $n$-dimensional],
  origen: "Casella & Berger (2024), Def. 4.1.1 — Class6.txt",
  [
    Un *vector aleatorio $n$-dimensional* es una función del espacio muestral $S$ en $RR^n$ (el espacio euclidiano $n$-dimensional):
    $
      bold(X) = (X_1, X_2, dots, X_n),
    $
    donde cada componente $X_i : S arrow.r RR$ es una variable aleatoria real.
  ],
  intuicion: [
    En la práctica, al realizar un experimento solemos medir varias cantidades a la vez (por ejemplo, altura y peso de una persona, o temperatura y presión de un reactor). Un vector aleatorio agrupa todas esas variables para estudiar tanto su comportamiento individual como su relación conjunta.
  ],
)

#ejemplo-bloque(
  "Tirada de dados pensada como bidimensional",
  origen: "Casella & Berger (2024), Ej. 4.1.2 — Class6.txt",
  [
    Considere el experimento de lanzar dos dados equilibrados (o un dado rojo y uno azul). Sea $X$ el resultado del primer dado e $Y$ el resultado del segundo. Describa el vector aleatorio $(X, Y)$ y calcule la probabilidad de los eventos $A = {X = Y}$ y $B = {X + Y <= 4}$.
  ],
  resolucion: [
    El espacio muestral está formado por los $36$ pares ordenados $(x, y)$ con $x, y in {1, 2, 3, 4, 5, 6}$, todos equiprobables con probabilidad $1 / 36$. El vector aleatorio $(X, Y)$ toma valores en el subconjunto discreto ${1, dots, 6} times {1, dots, 6} subset RR^2$, asignando $P(X = x, Y = y) = 1 / 36$ a cada par.

    - *Evento $A = {X = Y}$:* corresponde a los $6$ pares de la diagonal ${(1,1), (2,2), (3,3), (4,4), (5,5), (6,6)}$, luego $P(A) = 6 / 36 = 1 / 6$.
    - *Evento $B = {X + Y <= 4}$:* corresponde a los pares ${(1,1), (1,2), (1,3), (2,1), (2,2), (3,1)}$ ($6$ pares), luego $P(B) = 6 / 36 = 1 / 6$.

    A diferencia de definir solo $Z = X + Y$ (donde perdemos la información individual de cada dado), el enfoque bidimensional $(X, Y)$ conserva toda la estructura del experimento y permite evaluar eventos que involucran simultáneamente ambas variables.
  ],
)

#definicion-bloque(
  "FMP conjunta y esperanza de una función de dos v.a. discretas",
  origen: "Casella & Berger (2024), Def. 4.1.3 — Class6.txt",
  [
    Sea $(X, Y)$ un vector aleatorio discreto bivariado (es decir, toma valores en un conjunto finito o infinito numerable de pares $(x, y) in RR^2$). La función $f(x, y)$ definida para todo $(x, y) in RR^2$ por:
    $
      f(x, y) = P(X = x, Y = y)
    $
    se llama *función de probabilidad puntual (o de masa de probabilidad) conjunta* de $(X, Y)$, y a veces se denota $f_(X, Y)(x, y)$.

    Para cualquier conjunto $A subset RR^2$, $P((X, Y) in A) = sum_((x, y) in A) f(x, y)$.

    *Valor esperado de una función de dos variables discretas:* si $g(x, y)$ es una función real, el valor esperado de $g(X, Y)$ se define como:
    $
      Esp[g(X, Y)] = sum_((x, y) in RR^2) g(x, y) f(x, y),
    $
    siempre que la serie converja absolutamente ($sum_((x, y)) abs(g(x, y)) f(x, y) < infinity$).
  ],
  intuicion: [
    Es la extensión natural de la fórmula del estadístico inconsciente (LOTUS) a dos dimensiones: para calcular la esperanza de $X + Y$, $X Y$ o $max(X, Y)$ no hace falta hallar primero la distribución de esa nueva variable; basta promediar $g(x, y)$ ponderado por las probabilidades conjuntas $f(x, y)$.
  ],
)

#ejemplo-bloque(
  "Valor esperado del producto de dos dados",
  origen: "Casella & Berger (2024), Ej. 4.1.4 — Class6.txt",
  [
    Para el experimento de lanzar dos dados equilibrados (Ej. 4.1.2), con $f(x, y) = 1 / 36$ para $x, y in {1, dots, 6}$, calcule $Esp[X Y]$.
  ],
  resolucion: [
    Aplicando la definición con $g(x, y) = x y$:
    $
      Esp[X Y]
      &= sum_(x=1)^6 sum_(y=1)^6 x y dot.op frac(1, 36)
      = frac(1, 36) (sum_(x=1)^6 x) (sum_(y=1)^6 y)
      = frac(1, 36) dot.op 21 dot.op 21
      = frac(441, 36)
      = frac(49, 4) = 12.25.
    $
    Notar que $Esp[X] = Esp[Y] = 21 / 6 = 3.5$, y en este caso $Esp[X Y] = 3.5 dot.op 3.5 = Esp[X] Esp[Y]$ (esto se debe a que $X$ e $Y$ son independientes, como se formalizará en el Teorema 4.2.10).
  ],
)

#ecuacion-bloque(
  "Propiedades del valor esperado y de la fmp conjunta",
  origen: "Casella & Berger (2024), Sec. 4.1 — Class6.txt",
  [
    *Propiedades del valor esperado:* para dos funciones $g_1(x, y)$ y $g_2(x, y)$ con esperanzas finitas y constantes $a, b, c in RR$:
    + *Linealidad:* $Esp[a g_1(X, Y) + b g_2(X, Y) + c] = a Esp[g_1(X, Y)] + b Esp[g_2(X, Y)] + c$.
    + *Monotonía:* si $g_1(x, y) <= g_2(x, y)$ para todo $(x, y)$, entonces $Esp[g_1(X, Y)] <= Esp[g_2(X, Y)]$.
    + *Caso particular de la suma:* $Esp[X + Y] = Esp[X] + Esp[Y]$ (vale *siempre*, aunque $X$ e $Y$ no sean independientes).

    *Propiedades de una fmp conjunta:* una función $f(x, y)$ definida sobre $RR^2$ es una fmp conjunta válida de algún vector aleatorio discreto $(X, Y)$ si y solo si:
    + *No negatividad:* $f(x, y) >= 0$ para todo $(x, y) in RR^2$ (con $f(x, y) > 0$ solo en un conjunto a lo sumo numerable).
    + *Normalización:* $sum_((x, y) in RR^2) f(x, y) = 1$.
  ],
  comentario: [
    La linealidad de la esperanza en el caso discreto es inmediata de la linealidad de las sumatorias absolutamente convergentes. Del mismo modo, si se trabaja con la FDA conjunta $F(x, y) = P(X <= x, Y <= y)$, esta es no decreciente en cada argumento, continua por derecha en cada variable, con $lim_(x arrow.r -infinity) F(x, y) = lim_(y arrow.r -infinity) F(x, y) = 0$, $lim_(x, y arrow.r +infinity) F(x, y) = 1$, y satisface la condición de rectángulo $F(x_2, y_2) - F(x_1, y_2) - F(x_2, y_1) + F(x_1, y_1) >= 0$ para $x_1 <= x_2, y_1 <= y_2$.
  ],
)

#ejemplo-bloque(
  "Una función de distribución conjunta, muchos espacios muestrales posibles",
  origen: "Casella & Berger (2024), Ej. 4.1.5 — Class6.txt",
  [
    Considere la fmp conjunta $f(x, y) = (x + y) / 30$ para $x in {1, 2, 3}$ e $y in {1, 2}$ (y $0$ en otro caso), o bien la tabla con soporte $cal(X) = {0, 1} times {0, 1}$. Muestre cómo una misma función de probabilidad conjunta $f(x, y)$ puede provenir de experimentos y espacios muestrales completamente distintos.
  ],
  resolucion: [
    Verifiquemos primero que $f(x, y) = 1 / 4$ para $(x, y) in {(0, 0), (0, 1), (1, 0), (1, 1)}$ (y $0$ fuera de allí) es una fmp conjunta válida: es no negativa y suma $4 dot.op (1 / 4) = 1$.

    Esta *exacta misma* $f(x, y)$ describe al menos tres experimentos físicos distintos:
    + Lanzar dos monedas equilibradas: $X = 1$ si la primera es cara, $Y = 1$ si la segunda es cara ($S_1 = {C, K}^2$).
    + Extraer una carta de un mazo estándar: $X = 1$ si es de color rojo, $Y = 1$ si el palo es diamantes o tréboles ($S_2$ tiene $52$ elementos).
    + Elegir un punto $u$ al azar en $(0, 1)$: $X = ind_("[0.5, 1)")(u)$, $Y = ind_("[0.25, 0.75)")(u)$ ($S_3 = (0, 1)$, infinito no numerable).

    De manera similar, la fmp conjunta $f(x, y) = 1 / 36$ para $x, y in {1, dots, 6}$ puede surgir de tirar dos dados, de sacar una bolilla de una urna con $36$ pares numerados, o de medir dos intervalos equiparticionados de un reloj continuo. En inferencia probabilística, una vez conocida $f(x, y)$, *el espacio muestral original $S$ es irrelevante*.
  ],
)

#teorema-bloque(
  "Función de probabilidad puntual marginal",
  origen: "Casella & Berger (2024), Teo. 4.1.6 — Class6.txt",
  hipotesis: [
    - $(X, Y)$ es un vector aleatorio discreto con fmp conjunta $f(x, y)$.
    - $cal(X)$ y $cal(Y)$ son los conjuntos (finitos o numerables) de valores posibles de $X$ e $Y$, respectivamente.
  ],
  enunciado: [
    Las *funciones de probabilidad puntual marginales* de $X$ e $Y$, denotadas $f_X(x) = P(X = x)$ y $f_Y(y) = P(Y = y)$, están dadas por:
    $
      f_X(x) = sum_(y in cal(Y)) f(x, y) quad "para todo " x in cal(X),
      quad quad
      f_Y(y) = sum_(x in cal(X)) f(x, y) quad "para todo " y in cal(Y).
    $
  ],
  idea: [
    Para un valor fijo $x$, el evento ${X = x}$ se descompone como la unión disjunta de los eventos ${X = x, Y = y}$ al recorrer todos los valores posibles de $y$. Luego se aplica la aditividad numerable de la probabilidad.
  ],
  demostracion: [
    Fijemos $x in cal(X)$. Los eventos $A_y = {X = x, Y = y}$ para $y in cal(Y)$ son disjuntos dos a dos (ya que $Y$ no puede tomar dos valores distintos simultáneamente) y su unión es exactamente ${X = x}$:
    $
      {X = x} = union.big_(y in cal(Y)) {X = x, Y = y}.
    $
    Por el axioma de aditividad numerable:
    $
      f_X(x) = P(X = x) = P(union.big_(y in cal(Y)) {X = x, Y = y}) = sum_(y in cal(Y)) P(X = x, Y = y) = sum_(y in cal(Y)) f(x, y).
    $
    La demostración para $f_Y(y)$ es completamente simétrica fijando $y in cal(Y)$ y sumando sobre $x in cal(X)$.
  ],
  aplicacion: [
    En una tabla de contingencia de $f(x, y)$, las marginales se obtienen literalmente sumando cada fila y cada columna (de ahí el nombre «marginal», pues se escriben en los márgenes de la tabla). La conjunta *siempre* determina unívocamente a las marginales.
  ],
)

#ejemplo-bloque(
  "Probabilidad marginal para los dados y no unicidad de la conjunta",
  origen: "Casella & Berger (2024), Ej. 4.1.7 — Class6.txt",
  [
    + Para los dos dados equilibrados (Ej. 4.1.2), calcule las fmp marginales $f_X(x)$ y $f_Y(y)$.
    + Muestre mediante un ejemplo concreto que *dos distribuciones conjuntas distintas* pueden tener *exactamente las mismas* distribuciones marginales.
  ],
  resolucion: [
    + *Marginales de los dados:* para cada $x in {1, dots, 6}$:
      $
        f_X(x) = sum_(y=1)^6 f(x, y) = sum_(y=1)^6 frac(1, 36) = frac(6, 36) = frac(1, 6).
      $
      Análogamente, $f_Y(y) = 1 / 6$ para cada $y in {1, dots, 6}$. Ambas marginales son uniformes discretas en ${1, dots, 6}$, como corresponde a un dado equilibrado.

    + *Diferentes conjuntas con iguales marginales:* considere dos vectores aleatorios $(X, Y)$ en ${0, 1} times {0, 1}$ con las siguientes fmp conjuntas $f_1$ y $f_2$:
      #align(center)[
        #grid(
          columns: (auto, 1.5cm, auto),
          table(
            columns: 4,
            align: center,
            [$f_1(x, y)$], [$y = 0$], [$y = 1$], [$f_X(x)$],
            [$x = 0$], [$1/4$], [$1/4$], [$1/2$],
            [$x = 1$], [$1/4$], [$1/4$], [$1/2$],
            [$f_Y(y)$], [$1/2$], [$1/2$], [$1$],
          ),
          [],
          table(
            columns: 4,
            align: center,
            [$f_2(x, y)$], [$y = 0$], [$y = 1$], [$f_X(x)$],
            [$x = 0$], [$1/2$], [$0$], [$1/2$],
            [$x = 1$], [$0$], [$1/2$], [$1/2$],
            [$f_Y(y)$], [$1/2$], [$1/2$], [$1$],
          ),
        )
      ]
      Tanto bajo $f_1$ (variables independientes) como bajo $f_2$ (variables idénticas, $P(X = Y) = 1$), las marginales son $Bern(1/2)$. Por lo tanto, *las marginales no determinan la distribución conjunta* (porque pierden la información sobre la dependencia entre $X$ e $Y$).
  ],
)

#definicion-bloque(
  "FDP conjunta para un vector bidimensional continuo",
  origen: "Casella & Berger (2024), Def. 4.1.10 — Class6.txt",
  [
    Sea $(X, Y)$ un vector aleatorio continuo bivariado. Una función $f(x, y)$ integrable definida sobre $RR^2$ se denomina *función de densidad de probabilidad (fdp) conjunta* de $(X, Y)$ si, para todo subconjunto medible $A subset RR^2$:
    $
      P((X, Y) in A) = integral.double_A f(x, y) dd(x) dd(y).
    $
    En particular, $f(x, y)$ es una fdp conjunta válida si y solo si satisface:
    + $f(x, y) >= 0$ para todo $(x, y) in RR^2$.
    + $integral_(-infinity)^infinity integral_(-infinity)^infinity f(x, y) dd(x) dd(y) = 1$.
  ],
  intuicion: [
    Geométricamente, $z = f(x, y)$ es una superficie no negativa sobre el plano $x y$ cuyo volumen total bajo la superficie es $1$. La probabilidad de que $(X, Y)$ caiga en una región $A$ es el volumen encerrado sobre $A$ y debajo de la superficie. Cualquier curva o punto individual tiene área cero y, por ende, probabilidad $0$.
  ],
)

#ecuacion-bloque(
  "Valor esperado de una función de dos variables continuas",
  origen: "Casella & Berger (2024), Ec. 4.1.1 — Class6.txt",
  [
    Si $(X, Y)$ es un vector aleatorio continuo con fdp conjunta $f(x, y)$ y $g(x, y)$ es una función real, entonces:
    $
      Esp[g(X, Y)] = integral_(-infinity)^infinity integral_(-infinity)^infinity g(x, y) f(x, y) dd(x) dd(y),
    $
    siempre que la integral converja absolutamente ($integral_(-infinity)^infinity integral_(-infinity)^infinity abs(g(x, y)) f(x, y) dd(x) dd(y) < infinity$).
  ],
  comentario: [
    Al igual que en el caso discreto, la esperanza es lineal: $Esp[a g_1(X, Y) + b g_2(X, Y) + c] = a Esp[g_1(X, Y)] + b Esp[g_2(X, Y)] + c$, y en particular $Esp[X + Y] = Esp[X] + Esp[Y]$.
  ],
)

#ecuacion-bloque(
  "Funciones de densidad de probabilidad marginales (continuas)",
  origen: "Casella & Berger (2024), Ec. 4.1.2 — Class6.txt",
  [
    Las *fdp marginales* de $X$ e $Y$ se obtienen «integrando hacia afuera» la otra variable:
    $
      f_X(x) = integral_(-infinity)^infinity f(x, y) dd(y), quad x in RR,
      quad quad
      f_Y(y) = integral_(-infinity)^infinity f(x, y) dd(x), quad y in RR.
    $
  ],
  comentario: [
    ¡Cuidado con los límites de integración cuando el soporte de $(X, Y)$ no es un rectángulo! Si $f(x, y) > 0$ solo en una región triangular (por ejemplo $0 < x < y < 1$), al integrar respecto de $y$ fijando $x$ se integra entre $x$ y $1$, y no entre $0$ y $1$.
  ],
)

#ecuacion-bloque(
  "Función de distribución acumulada conjunta (continuas)",
  origen: "Casella & Berger (2024), Ec. 4.1.3 — Class6.txt",
  [
    La *FDA conjunta* de $(X, Y)$ se define (tanto para el caso discreto como continuo) por $F(x, y) = P(X <= x, Y <= y)$. Cuando $(X, Y)$ es continuo con fdp conjunta $f(x, y)$:
    $
      F(x, y) = integral_(-infinity)^x integral_(-infinity)^y f(s, t) dd(t) dd(s), quad (x, y) in RR^2.
    $
    Recíprocamente, en todo punto $(x, y)$ donde $f$ sea continua, se recupera la densidad conjunta mediante la derivada parcial mixta:
    $
      frac(partial^2 F(x, y), partial x partial y) = f(x, y).
    $
  ],
  comentario: [
    Además, las FDA marginales se obtienen tomando límites: $F_X(x) = lim_(y arrow.r infinity) F(x, y)$ y $F_Y(y) = lim_(x arrow.r infinity) F(x, y)$.
  ],
)

== Distribuciones condicionales e independencia (Sección 4.2)

#definicion-bloque(
  "Distribución condicional para variables discretas",
  origen: "Casella & Berger (2024), Def. 4.2.1 — Class6.txt",
  [
    Sea $(X, Y)$ un vector aleatorio discreto con fmp conjunta $f(x, y)$ y marginales $f_X(x)$ y $f_Y(y)$. Para cualquier $x$ tal que $P(X = x) = f_X(x) > 0$, la *fmp condicional de $Y$ dado que $X = x$* se define como:
    $
      f(y given x) = P(Y = y given X = x) = frac(f(x, y), f_X(x)).
    $
    Análogamente, para cualquier $y$ tal que $f_Y(y) > 0$, la *fmp condicional de $X$ dado que $Y = y$* es:
    $
      f(x given y) = P(X = x given Y = y) = frac(f(x, y), f_Y(y)).
    $
  ],
  intuicion: [
    Si conocemos que ocurrió $X = x$, recortamos la fila correspondiente de la tabla conjunta y la dividimos por su suma $f_X(x)$ para renormalizarla a $1$. En efecto, $f(y given x) >= 0$ y $sum_y f(y given x) = (sum_y f(x, y)) / f_X(x) = f_X(x) / f_X(x) = 1$, luego es una fmp legítima.
  ],
)

#definicion-bloque(
  "Distribución condicional continua y valor esperado condicional",
  origen: "Casella & Berger (2024), Def. 4.2.3 — Class6.txt",
  [
    Sea $(X, Y)$ un vector aleatorio continuo con fdp conjunta $f(x, y)$ y marginales $f_X(x)$ y $f_Y(y)$. Para cualquier $x$ tal que $f_X(x) > 0$, la *fdp condicional de $Y$ dado $X = x$* es la función de $y$ definida por:
    $
      f(y given x) = frac(f(x, y), f_X(x)).
    $
    Análogamente, para cualquier $y$ con $f_Y(y) > 0$, la *fdp condicional de $X$ dado $Y = y$* es $f(x given y) = f(x, y) / f_Y(y)$.

    *Valor esperado condicional:* para una función real $g(y)$, la esperanza condicional de $g(Y)$ dado $X = x$ (siempre que exista) es:
    $
      Esp[g(Y) given X = x] = cases(
        sum_y g(y) f(y given x) &" si " (X, Y) " es discreto,",
        integral_(-infinity)^infinity g(y) f(y given x) dd(y) &" si " (X, Y) " es continuo."
      )
    $
    (En la práctica suele abreviarse $Esp[g(Y) given x]$.)
  ],
  intuicion: [
    En el caso continuo no podemos escribir $P(Y = y given X = x)$ directamente porque $P(X = x) = 0$; en cambio, definimos la *densidad* condicional renormalizando el corte vertical $y arrow.r.bar f(x, y)$ por su área $f_X(x)$. Notar que $Esp[Y given X = x]$ es una *función de $x$* (un número para cada $x$ fijado), y de allí también se define la varianza condicional $Var(Y given X = x) = Esp[(Y - Esp[Y given x])^2 given x] = Esp[Y^2 given x] - (Esp[Y given x])^2$.
  ],
)

#definicion-bloque(
  "Variables aleatorias independientes",
  origen: "Casella & Berger (2024), Def. 4.2.5 — Class6.txt",
  [
    Sea $(X, Y)$ un vector aleatorio bivariado con fdp o fmp conjunta $f(x, y)$ y marginales $f_X(x)$ y $f_Y(y)$. Se dice que $X$ e $Y$ son *variables aleatorias independientes* (notación: $X indep Y$) si, para todo $x in RR$ y todo $y in RR$:
    $
      f(x, y) = f_X(x) f_Y(y).
    $
  ],
  intuicion: [
    Equivalentemente, siempre que $f_X(x) > 0$, resulta $f(y given x) = f(x, y) / f_X(x) = f_Y(y)$: conocer el valor que tomó $X$ *no aporta ninguna información* sobre la distribución de $Y$. También equivale a que $F(x, y) = F_X(x) F_Y(y)$ para todo $(x, y) in RR^2$.
  ],
)

#teorema-bloque(
  tipo: "Lema",
  "Criterio de factorización para independencia",
  origen: "Casella & Berger (2024), Lema 4.2.7 — Class6.txt",
  hipotesis: [
    - $(X, Y)$ es un vector aleatorio con fdp o fmp conjunta $f(x, y)$.
  ],
  enunciado: [
    Las variables $X$ e $Y$ son independientes *si y solo si* existen funciones $g(x)$ y $h(y)$, no negativas, tales que $g$ depende únicamente de $x$, $h$ depende únicamente de $y$, y para todo $x in RR$ y todo $y in RR$:
    $
      f(x, y) = g(x) h(y).
    $
    *(No es necesario que $g$ y $h$ sean densidades o fmp, es decir, no necesitan integrar/sumar $1$.)*
  ],
  idea: [
    La implicación directa es trivial tomando $g = f_X$ y $h = f_Y$. Para la recíproca, se integran (o suman) $g$ y $h$ por separado para hallar las marginales; la condición de que $f$ integra $1$ fuerza a que el producto de las constantes de normalización de $g$ y $h$ sea exactamente $1$.
  ],
  demostracion: [
    Lo probamos para el caso continuo (el discreto es análogo reemplazando integrales por sumas).

    - *($imp$)* Si $X$ e $Y$ son independientes, por Definición 4.2.5 se tiene $f(x, y) = f_X(x) f_Y(y)$, por lo que basta elegir $g(x) = f_X(x)$ y $h(y) = f_Y(y)$.

    - *($arrow.l.double$)* Supongamos que $f(x, y) = g(x) h(y)$ para todo $(x, y) in RR^2$, con $g, h >= 0$. Definamos las constantes:
      $
        c = integral_(-infinity)^infinity g(x) dd(x),
        quad quad
        d = integral_(-infinity)^infinity h(y) dd(y).
      $
      Como $f(x, y)$ es una fdp conjunta, su integral doble vale $1$:
      $
        1 = integral_(-infinity)^infinity integral_(-infinity)^infinity g(x) h(y) dd(x) dd(y)
        = (integral_(-infinity)^infinity g(x) dd(x)) (integral_(-infinity)^infinity h(y) dd(y)) = c d.
      $
      En particular, $c > 0$ y $d > 0$ son finitas y $c d = 1$. Calculamos ahora las marginales:
      $
        f_X(x) = integral_(-infinity)^infinity g(x) h(y) dd(y) = g(x) d,
        quad quad
        f_Y(y) = integral_(-infinity)^infinity g(x) h(y) dd(x) = h(y) c.
      $
      Multiplicando ambas expresiones:
      $
        f_X(x) f_Y(y) = (g(x) d)(h(y) c) = (c d) g(x) h(y) = 1 dot.op f(x, y) = f(x, y).
      $
      Por lo tanto, $X$ e $Y$ son independientes.
  ],
  aplicacion: [
    Ahorra enormemente el trabajo de calcular integrales marginales para verificar independencia. *Atención:* la factorización debe valer en *todo* $RR^2$, incluyendo las funciones indicadoras del soporte. Un requisito indispensable es que el soporte de $(X, Y)$ sea un *producto cartesiano* (un rectángulo): por ejemplo, $f(x, y) = 2 ind_({0 < x < y < 1})(x, y)$ *no* se puede factorizar porque el triángulo no es un rectángulo, luego $X$ e $Y$ no son independientes.
  ],
)

#teorema-bloque(
  "Eventos independientes y esperanza del producto",
  origen: "Casella & Berger (2024), Teo. 4.2.10 — Class6.txt",
  hipotesis: [
    - $X$ e $Y$ son variables aleatorias independientes.
  ],
  enunciado: [
    + Para cualesquiera conjuntos medibles $A, B subset RR$:
      $
        P(X in A, Y in B) = P(X in A) P(Y in B).
      $
      Es decir, los eventos ${X in A}$ y ${Y in B}$ son independientes.
    + Si $g(x)$ es una función solo de $x$ y $h(y)$ es una función solo de $y$, entonces (suponiendo que las esperanzas existen y son finitas):
      $
        Esp[g(X) h(Y)] = Esp[g(X)] Esp[h(Y)].
      $
  ],
  idea: [
    Al sustituir $f(x, y) = f_X(x) f_Y(y)$, la integral doble (o suma doble) se separa como el producto de dos integrales (o sumas) simples. Además, (a) es en realidad el caso particular de (b) con $g = ind_A$ y $h = ind_B$.
  ],
  demostracion: [
    Presentamos la prueba en el caso continuo (el discreto es análogo). Como $X indep Y$, se tiene $f(x, y) = f_X(x) f_Y(y)$ para todo $(x, y) in RR^2$.

    + Para la parte (a):
      $
        P(X in A, Y in B)
        &= integral_A integral_B f(x, y) dd(y) dd(x)
        = integral_A integral_B f_X(x) f_Y(y) dd(y) dd(x) \
        &= (integral_A f_X(x) dd(x)) (integral_B f_Y(y) dd(y))
        = P(X in A) P(Y in B).
      $

    + Para la parte (b), aplicando la Ec. 4.1.1 y el teorema de Fubini:
      $
        Esp[g(X) h(Y)]
        &= integral_(-infinity)^infinity integral_(-infinity)^infinity g(x) h(y) f_X(x) f_Y(y) dd(y) dd(x) \
        &= (integral_(-infinity)^infinity g(x) f_X(x) dd(x)) (integral_(-infinity)^infinity h(y) f_Y(y) dd(y)) \
        &= Esp[g(X)] Esp[h(Y)].
      $
  ],
  aplicacion: [
    Implica de inmediato que $Esp[X Y] = Esp[X] Esp[Y]$ cuando $X indep Y$ (como vimos en el Ej. 4.1.4), y que la función generadora de momentos (FGM) de una suma de independientes es el producto de las FGM: $M_(X + Y)(t) = Esp[e^(t(X+Y))] = Esp[e^(t X) e^(t Y)] = M_X(t) M_Y(t)$. Además, de (a) se deduce que $U = g(X)$ y $V = h(Y)$ también son independientes.
  ],
)

#teorema-bloque(
  "Suma de dos variables normales independientes",
  origen: "Casella & Berger (2024), Teo. 4.2.14 — Class6.txt",
  hipotesis: [
    - $X tilde.op Normal(mu, sigma^2)$ e $Y tilde.op Normal(gamma, tau^2)$ (con $sigma^2 > 0$ y $tau^2 > 0$).
    - $X$ e $Y$ son variables aleatorias independientes.
  ],
  enunciado: [
    La variable aleatoria suma $Z = X + Y$ tiene distribución normal:
    $
      Z = X + Y tilde.op Normal(mu + gamma, sigma^2 + tau^2).
    $
    *Advertencia:* la densidad de $X + Y$ *no* es la suma de las densidades $f_X + f_Y$ (ni su promedio); es la *convolución* de $f_X$ y $f_Y$, que resulta ser nuevamente una densidad normal con media igual a la suma de las medias y varianza igual a la suma de las varianzas.
  ],
  idea: [
    Usando la independencia (Teo. 4.2.10), la FGM de $Z = X + Y$ es el producto de las FGM de $X$ e $Y$. Al multiplicar las exponenciales, los exponentes se suman y adoptan exactamente la forma de la FGM de una $Normal(mu + gamma, sigma^2 + tau^2)$. Se concluye por unicidad de la FGM.
  ],
  demostracion: [
    Recordemos que la FGM de una variable aleatoria $W tilde.op Normal(a, b^2)$ es $M_W(t) = exp(a t + frac(1, 2) b^2 t^2)$, finita para todo $t in RR$.

    Sea $Z = X + Y$. Como $X$ e $Y$ son independientes, por el Teorema 4.2.10 aplicado a $g(x) = e^(t x)$ y $h(y) = e^(t y)$:
    $
      M_Z(t)
      &= Esp[e^(t(X + Y))]
      = Esp[e^(t X) e^(t Y)]
      = Esp[e^(t X)] Esp[e^(t Y)]
      = M_X(t) M_Y(t) \
      &= exp(mu t + frac(1, 2) sigma^2 t^2) dot.op exp(gamma t + frac(1, 2) tau^2 t^2) \
      &= exp((mu + gamma) t + frac(1, 2) (sigma^2 + tau^2) t^2).
    $
    Esta expresión es válida para todo $t in RR$ y coincide con la FGM de una distribución $Normal(mu + gamma, sigma^2 + tau^2)$. Por el teorema de unicidad de la FGM, concluimos que $X + Y tilde.op Normal(mu + gamma, sigma^2 + tau^2)$.
  ],
  aplicacion: [
    Se extiende por inducción a cualquier combinación lineal de $n$ normales independientes: si $X_i tilde.op Normal(mu_i, sigma_i^2)$ independientes, entonces $sum_(i=1)^n a_i X_i tilde.op Normal(sum a_i mu_i, sum a_i^2 sigma_i^2)$. En particular, si $X_1, dots, X_n iid Normal(mu, sigma^2)$, entonces la media muestral satisface $prom(X) tilde.op Normal(mu, sigma^2 / n)$ (Clase 8). En cambio, notar que una suma ponderada de densidades $p f_X(x) + (1 - p) f_Y(x)$ corresponde a una *mezcla* de normales (a menudo bimodal), no a la suma de las variables.
  ],
)
