#import "template.typ": *

#show: guia.with(
  numero: 3,
  titulo: "Distribuciones conjuntas",
)

== Vectores Aleatorios

#ejercicio(
  titulo: [[ProbEst 2024, guía 4 (1)]],
  [
    Sea $(X, Y)$ un vector aleatorio con función de densidad conjunta $f_(X Y)(x, y) = k (x^2 + y^2)$ con $2 <= x, y <= 3$ (cero en otro caso).
    #incisos(numbering: "a)")[
      + ¿Cuál es el valor de $k$?
      + ¿Cuál es la probabilidad de que $op("máx")(X, Y) < 2.6$?
      + Hallar las funciones de densidad marginales $f_X(x)$ y $f_Y(y)$.
    ]
  ],
  [
    #incisos(numbering: "a)")[
      + Definimos el soporte $S = [2, 3] times [2, 3]$, de modo que podemos escribir la densidad conjunta usando la función indicadora (`ind`):
        $ f_(X Y) (x, y) = k (x^2 + y^2) ind_([2, 3] times [2, 3]) (x, y). $
        Para que $f_(X Y)$ sea una función de densidad válida necesitamos $f_(X Y) (x, y) >= 0$ (lo que exige $k > 0$, pues $x^2 + y^2 > 0$ en $S$) y que integre $1$ en todo $RR^2$:
        $
          1 &= integral_(-infinity)^(infinity) integral_(-infinity)^(infinity) f_(X Y) (x, y) dd(x) dd(y) \
          &= integral_(-infinity)^(infinity) integral_(-infinity)^(infinity) k (x^2 + y^2) ind_([2, 3] times [2, 3]) (x, y) dd(x) dd(y) \
          &= k integral_2^3 (integral_2^3 (x^2 + y^2) dd(x)) dd(y) \
          &= k integral_2^3 lr([x^3 / 3 + x y^2])_(x = 2)^(x = 3) dd(y) \
          &= k integral_2^3 ((27 / 3 - 8 / 3) + (3 - 2) y^2) dd(y) \
          &= k integral_2^3 (19 / 3 + y^2) dd(y) \
          &= k lr([19 / 3 y + y^3 / 3])_(y = 2)^(y = 3) \
          &= k (19 / 3 (3 - 2) + (27 - 8) / 3) \
          &= 38 / 3 k.
        $
      +
    ]
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 4 (2)]],
  [
    De un grupo de tres profesorxs, dos graduadxs y un alumnx debe seleccionarse al azar una comisión de dos personas. Sea $X$ el número de profesorxs e $Y$ el número de graduadxs en la comisión.
    #incisos(numbering: "a)")[
      + Hallar la función de probabilidad puntual conjunta del par $(X, Y)$ y las marginales de $X$ e $Y$.
      + ¿Cuál es la probabilidad de que el alumnx no forme parte de la comisión?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 4 (7,10)]],
  [
    En los ejercicios 1 y 2:
    #incisos(numbering: "a)")[
      + Hallar las funciones de probabilidad puntual condicional o de densidad condicional, según corresponda.
      + Decidir si $X$ e $Y$ son independientes.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    #incisos(numbering: "a)")[
      + Para el vector $(X, Y)$ del ejercicio 2, calcular $Cov(X, Y)$ y el coeficiente de correlación $rho_(X Y)$. Interpretar el signo obtenido en términos del problema: ¿por qué era esperable?
      + Demostrar que, para cualquier par de variables aleatorias con varianza finita,
        $ Var(X + Y) = Var(X) + Var(Y) + 2 Cov(X, Y). $
        ¿Bajo qué condición vale distribuir la varianza con respecto a los sumandos: $Var(X + Y) = Var(X) + Var(Y)$? ¿Es esa condición necesaria, suficiente, o ambas?
      + Sean $a, b, c, d$ constantes con $a, c != 0$. Demostrar que $Cov(a X + b, c Y + d) = a c Cov(X, Y)$ y deducir que $rho_(a X + b, thin c Y + d) = op("signo")(a c) rho_(X Y)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 4 (7,10)]],
  [
    En los ejercicios 1 y 2, calcular $Esp(X + Y)$ y $Var(X + Y)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [(Esperanza condicional y ley de esperanza total.)],
  [
    Se lanza un dado equilibrado y se obtiene el número $X$. A continuación se elige al azar un número entero $Y$ entre 1 y $X$, todos con igual probabilidad.
    #incisos(numbering: "a)")[
      + Calcule $Esp(Y given X = x)$ para cada uno de los seis valores posibles de $x$, y escriba el resultado como una fórmula única en función de $x$.
      + Observar que $Esp(Y given X)$ no es un número sino una función de $X$, es decir, una _variable aleatoria_: dar su distribución (qué valores toma y con qué probabilidad) y calcular $Esp(Esp(Y given X))$.
      + El camino directo para obtener $Esp(Y)$ sería hallar la marginal $p_Y(y)$ y sumar $sum_y y p_Y(y)$. Escribir la expresión general de $p_Y(y)$ (sin evaluarla) y calcular únicamente $p_Y(1)$ y $p_Y(6)$. Comparar el esfuerzo con el del ítem b).
      + Demostrar la _ley de esperanza total_ en general: si $Esp abs(Y) < infinity$, entonces
        $ Esp(Y) = Esp(Esp(Y given X)). $
        Hacerlo primero en el caso discreto y luego en el continuo.
      + A un local llegan $N$ clientes en un día, con $Esp(N) = nu$. Cada cliente $i$ gasta $X_i$, con $Esp(X_i) = mu$, siendo las $X_i$ independientes entre sí e independientes de $N$. Sea $T = sum_(i=1)^N X_i$ el gasto total del día. Mostrar que $Esp(T) = nu mu$. _Sugerencia:_ condicionar en $N = n$ y aplicar el ítem d). Notar que $T$ es una suma con una cantidad _aleatoria_ de términos, así que $Esp(T) = Esp(N) Esp(X)$ no es una consecuencia inmediata de la linealidad.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea $X$ una v.a. con distribución $cal(U)(-1, 1)$ y sea $Y$ una v.a. tal que, dado $X = x$, sigue una distribución uniforme en el intervalo $(0, 1 - abs(x))$, es decir
    $ Y given X = x tilde cal(U)(0, 1 - abs(x)), quad -1 < x < 1. $
    #incisos(numbering: "a)")[
      + Hallar la densidad conjunta $f_(X, Y)(x, y)$ del vector aleatorio $(X, Y)$, identificar su soporte y graficarlo en el plano $(x, y)$.
      + Hallar la densidad marginal $f_Y(y)$ de la variable aleatoria $Y$.
      + Calcular el valor esperado $Esp(Y)$ y calcular la covarianza $Cov(X, Y)$. Establecer si las variables $X$ e $Y$ son independientes.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (2.14) (11)]],
  [
    Considere una moneda con probabilidad $p$ de salir cara.
    #incisos(numbering: "a)")[
      + Se lanza la moneda una vez, sea $X$ el número de caras y $Y$ el número de cruces. Demuestre que $X$ e $Y$ no son independientes.
      + Sea $N tilde Poi(lambda)$ y suponga que lanzamos una moneda $N$ veces. Sean $X$ e $Y$ el número de caras y cruces. Demuestre que $X$ e $Y$ son independientes. \
        _Sugerencia:_ Considere el vector aleatorio condicional $(X, Y given N = X + Y)$
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

== Suma de variables aleatorias independientes, transformaciones

#ejercicio(
  titulo: [(Convolución)],
  [
    Sean $X$ e $Y$ variables aleatorias _independientes_ y sea $Z = X + Y$.
    #incisos(numbering: "a)")[
      + Deducir la _fórmula de convolución_ para la distribución de $Z$:
        $
          p_Z(z) = sum_x p_X(x) p_Y(z - x) quad "y" quad f_Z(z) = integral_(-infinity)^infinity f_X(x) f_Y(z - x) dd(x)
        $
        en el caso discreto y en el continuo respectivamente.
      + Deducir la fórmula análoga para la diferencia $W = X - Y$.
      + Si $X tilde Bin(n, p)$ e $Y tilde Bin(m, p)$ con el mismo $p$, probar que $Z tilde Bin(n + m, p)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 4 (19)]],
  [
    Un laboratorio posee 14 ratas de la especie A y 11 de la especie B para experimentación. La probabilidad de que cualquiera de ellas muera en un experimento es 0.1, y se considera que las ratas mueren en forma independiente.
    #incisos(numbering: "a)")[
      + ¿Cuál es la probabilidad de que mueran más de 4 ratas?
      + Si murieron 2, ¿cuál es la probabilidad de que ambas hayan sido de la especie A?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (2.13) (14)]],
  [
    Sea $(X, Y)$ distribuido uniformemente en el disco unitario ${(x, y) : x^2 + y^2 <= 1}$. Sea $R = sqrt(X^2 + Y^2)$. Encuentre la fda y la fdp de $R$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (2.13) (20)]],
  [
    Sean $X, Y tilde Unif(0, 1)$ dos variables aleatorias iid. Encuentre la fdp para $Z = X - Y$ y $Z = X / Y$. Calcule en ambos casos, si es posible, $Esp(Z)$
  ],
  [
    // Escribir la solución aquí
  ],
)

== Muestra aleatoria, LGN y TCL

#ejercicio(
  titulo: [[Casella Berger 2024 (5.1)]],
  [
    El daltonismo (o ceguera a determinado color) aparece aproximadamente en 1 % de cierta población. ¿Cuán grande debería ser una muestra para que la probabilidad de encontrar en ella alguna persona daltónica sea de al menos 0.95? (Suponga que la población es lo suficientemente grande como para considerar que el muestreo es con reposición.)
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (5.31)]],
  [
    Suponga que $prom(X)$ es la media de 100 observaciones de una población con valor medio $mu$ y varianza $sigma^2 = 9$. Calcule límites entre los cuales se hallará $prom(X) - mu$ con probabilidad de al menos 0.90. Use la desigualdad de Chebychev y el teorema del límite central y comente sobre cada uno.
  ],
  [
    // Escribir la solución aquí
  ],
)

= Ejercicios resueltos

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 4.1.12)]],
  [
    Sea la función de densidad de probabilidad conjunta $f_(X, Y)(x, y) = e^(-y)$ si $0 < x < y < infinity$.
    #incisos(numbering: "a)")[
      + Confirme que $f_(X, Y)$ es una fdp.
      + Calcule $Prob(X + Y >= 1)$.
      + Calcule la distribución marginal $f_X(x)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 4.2.6)]],
  [
    Considere el vector aleatorio $(X, Y)$ que tiene la siguiente fpp conjunta: $f(10, 1) = f(20, 1) = f(20, 2) = 1/10$; $f(10, 2) = f(10, 3) = 1/5$; $f(20, 3) = 3/10$. Determine si las variables $X$ e $Y$ son independientes.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Lema 4.2.7)]],
  [
    Sean $X$ e $Y$ variables aleatorias con distribución conjunta $f(x, y)$ (discreta o continua). Demuestre que $X$ e $Y$ son independientes si y solo si existen $g(x)$ y $h(y)$ tales que $f(x, y) = g(x) h(y)$ para todo $x, y in RR$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 4.2.8)]],
  [
    Sea $f(x, y) = frac(1, 384) x^2 y^4 e^(-y - (x / 2))$ una fdp conjunta, con $x > 0$ and $y > 0$. Use el Lema 4.2.7 (“independientes $iff$ conjunta factorizable”) y muestre que $X$ e $Y$ son independientes sin calcular las probabilidades marginales.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Teorema 5.2.6)]],
  [
    (Relaciones entre valores esperados de media y varianza muestral y sus pares poblacionales.) Sea $X_1, dots, X_n$ una muestra aleatoria de una población con valor medio $mu$ y varianza $sigma^2 < infinity$. Entonces se cumple que: $Esp prom(X) = mu$; $Var prom(X) = sigma^2 / n$; $Esp S^2 = sigma^2$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Teorema 5.5.2)]],
  [
    (Ley de los grandes números.) Sea $X_1, dots, X_n$ una muestra aleatoria de una población con valor medio $mu$ y varianza $sigma^2 < infinity$. Entonces se cumple que: $prom(X)_n attach(arrow.r.long, t: script(op("P")), b: script(n arrow.r infinity)) mu$, es decir, $prom(X)_n$ converge en probabilidad a $mu$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 5.5.16)]],
  [
    (Aproximación normal para una binomial negativa.) Sea $X_1, dots, X_30$ una muestra aleatoria proveniente de una binomial negativa con $r = 10$ y $p = 1/2$. Exprese $Prob(prom(X) <= 11)$; intente calcularlo y no pueda (el resultado numérico es $0.8916 dots$). En cambio, aproxime dicha probabilidad utilizando el Teorema del Límite Central.
  ],
  [
    // Escribir la solución aquí
  ],
)

= Ejercicios con implementación computacional

#ejercicio(
  titulo: [[Teórica (ley de los grandes números y teorema del límite central)]],
  [
    Determine gráficamente la validez de lo siguiente. En todos los casos, para comparar histogramas superpuestos es mejor graficarlos con puntos unidos por segmentos (en vez de columnas).
    #incisos(numbering: "a)")[
      + Que a mayor tamaño de muestra mejor representada la distribución subyacente. Sugerencia: genere muestras de tamaño creciente de variables aleatorias provenientes de diferentes distribuciones conocidas (Uniforme, Normal, Binomial, Poisson, etc) y grafique los histogramas.
      + (ley de los grandes números) Que a partir de cierta cantidad de datos la media muestral y la desviación estándar muestral prácticamente no cambian con el tamaño de la muestra. (¿Pero qué pasa con la distribución de Cauchy?) Compare con el valor medio y la desviación estándar de la distribución subyacente.
      + (teorema del límite central) Que la distribución de valores medios de muestras de un dado tamaño (grande) para cualquier distribución subyacente es aproximadamente normal. Sugerencia: con un renglón para cada distribución, en la columna 1 grafique la función teórica de densidad de probabilidad subyacente; en columna 2 el histograma de 10000 medias muestrales con tamaño de muestra $n = 100$. (¿Pero qué pasa con la distribución de Cauchy?)
      + (forma de la distribución de medias muestrales) Que la forma de la distribución de medias muestrales es similar a la distribución subyacente si el tamaño de muestra es chico, pero se parece cada vez más a una normal si el tamaño de muestra es grande. Sugerencia: elija una distribución y grafique en dos paneles: a la izquierda la distribución teórica subyacente; a la derecha, superpuestos, un histograma de 10000 datos provenientes de la distribución (o sea tamaño de muestra $n = 1$), un histograma de 10000 medias muestrales con tamaño de muestra $n = 2$, un histograma similar pero con tamaño de muestra $n = 5$, ídem con $n = 10$ y $n = 20$. (¿pero qué pasa con la distribución de Cauchy?)
      + (desviación estándar de la distribución de medias muestrales) Que el ancho de la distribución de medias muestrales disminuye al aumentar el tamaño de la muestra. Sugerencia: elija una distribución cualquiera y calcule el histograma de 10000 medias muestrales para cada tamaño de muestra $n = 10, 20, 50, 100$. Grafique los histogramas superpuestos y compare. (¿pero qué pasa con la distribución de Cauchy?) Compare con el ítem b.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#seccion-extra()

// Ejemplo de uso para agregar un ejercicio de fuente externa:
// #ejercicio-extra(
//   titulo: [Título opcional],
//   fuente: [Libro / parcial / web],
//   [
//     Enunciado del ejercicio...
//   ],
//   [
//     // Escribir la solución aquí
//   ],
// )
