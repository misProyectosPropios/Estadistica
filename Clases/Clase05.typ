#import "template.typ": *

#clase-header(
  5,
  "Transformación de variables aleatorias",
  fuente: "Clases/Class5.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Sección 2.1. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado).],
)

== Transformaciones de variables aleatorias (Sección 2.1)

#ecuacion-bloque(
  "Función de una variable aleatoria",
  origen: "Casella & Berger (2024), Ec. 2.1.1 — Class5.txt",
  [
    Sea $X$ una variable aleatoria con función de densidad de probabilidad (o función de masa de probabilidad) $f_X(x)$, y sea $Y = g(X)$ una nueva variable aleatoria definida mediante una función $g : cal(X) arrow.r cal(Y)$, donde $cal(X) = {x : f_X(x) > 0}$ es el espacio muestral (soporte) de $X$ y $cal(Y) = {y : y = g(x) " para algún " x in cal(X)}$ es el espacio muestral de $Y$.

    La distribución probabilística de $Y$ queda completamente determinada por la de $X$: para cualquier conjunto medible $A subset cal(Y)$,
    $
      P(Y in A) = P(g(X) in A).
    $
    Definiendo la *preimagen* (o función inversa de conjuntos) de $A$ como $g^(-1)(A) = {x in cal(X) : g(x) in A}$, la igualdad anterior se reescribe como:
    $
      P(Y in A) = P(X in g^(-1)(A)).
    $
  ],
  comentario: [
    La notación $g^(-1)(A)$ denota un *conjunto* de valores de $x$ y siempre está bien definida, incluso cuando $g$ no es inyectiva (es decir, cuando no admite función inversa puntual). Si $g$ es discreta, para un punto $y in cal(Y)$ se tiene $f_Y(y) = sum_(x in g^(-1)(y)) f_X(x)$.
  ],
)

#ecuacion-bloque(
  "FDA y región de integración de una transformación",
  origen: "Casella & Berger (2024), Ecs. 2.1.4, 2.1.8 y 2.1.9 — Class5.txt",
  [
    Sea $X$ una variable aleatoria continua con densidad $f_X(x)$ y soporte $cal(X)$, y sea $Y = g(X)$. Para cada $y in RR$, la función de distribución acumulada (FDA) de $Y$ se obtiene integrando $f_X$ sobre la región $A_y = {x in cal(X) : g(x) <= y}$:
    $
      F_Y(y) = P(Y <= y) = P(g(X) <= y) = integral_({x in cal(X) : g(x) <= y}) f_X(x) dd(x) quad "(Ec. 2.1.4)".
    $

    Cuando $g$ es estrictamente monótona sobre $cal(X)$ (y por lo tanto admite inversa puntual $g^(-1)$), la región de integración se reduce a una semirrecta:
    - *Si $g$ es estrictamente creciente en $cal(X)$:*
      $
        F_Y(y) = integral_({x in cal(X) : g(x) <= y}) f_X(x) dd(x) = integral_({x in cal(X) : x <= g^(-1)(y)}) f_X(x) dd(x) = F_X(g^(-1)(y)) quad "(Ec. 2.1.8)".
      $
    - *Si $g$ es estrictamente decreciente en $cal(X)$:*
      $
        F_Y(y) = integral_({x in cal(X) : g(x) <= y}) f_X(x) dd(x) = integral_({x in cal(X) : x >= g^(-1)(y)}) f_X(x) dd(x) = 1 - F_X(g^(-1)(y)) quad "(Ec. 2.1.9)".
      $
  ],
  comentario: [
    En el caso general (cuando $g$ no es monótona, por ejemplo $Y = X^2$), la dificultad principal consiste en identificar con precisión la región $A_y = {x in cal(X) : g(x) <= y}$. Para $Y = X^2$ y $y > 0$, resulta $A_y = [-sqrt(y), sqrt(y)] inter cal(X)$. En la Ec. 2.1.9, el paso $P(X >= g^(-1)(y)) = 1 - P(X < g^(-1)(y)) = 1 - F_X(g^(-1)(y))$ usa que $X$ es continua (por lo que $P(X = g^(-1)(y)) = 0$).
  ],
)

#teorema-bloque(
  "Función de distribución acumulada de una transformación",
  origen: "Casella & Berger (2024), Teo. 2.1.3 — Class5.txt",
  hipotesis: [
    - $X$ es una variable aleatoria con FDA $F_X(x)$, densidad o fmp $f_X(x)$ y soporte $cal(X) = {x : f_X(x) > 0}$.
    - $Y = g(X)$ con soporte $cal(Y) = {y : y = g(x) " para algún " x in cal(X)}$.
    - $g$ es estrictamente monótona (creciente o decreciente) sobre $cal(X)$.
    - Para la parte (b), se supone además que $X$ es una variable aleatoria continua (para que $F_X$ no tenga saltos).
  ],
  enunciado: [
    + Si $g$ es una función *estrictamente creciente* en $cal(X)$, entonces para todo $y in cal(Y)$:
      $
        F_Y(y) = F_X(g^(-1)(y)).
      $
    + Si $g$ es una función *estrictamente decreciente* en $cal(X)$ y $X$ es continua, entonces para todo $y in cal(Y)$:
      $
        F_Y(y) = 1 - F_X(g^(-1)(y)).
      $
  ],
  idea: [
    Una función estrictamente creciente preserva el sentido de las desigualdades al aplicar su inversa $g^(-1)$, mientras que una estrictamente decreciente lo invierte. En el segundo caso se pasa al complemento y se usa la continuidad de $X$ para descartar la igualdad puntual.
  ],
  demostracion: [
    Sea $y in cal(Y)$. Como $g$ es estrictamente monótona en $cal(X)$, existe su inversa puntual $g^(-1) : cal(Y) arrow.r cal(X)$ y tiene la misma monotonía que $g$.

    + *Caso creciente:* para todo $x in cal(X)$, la desigualdad $g(x) <= y$ equivale a $x <= g^(-1)(y)$. Por lo tanto:
      $
        F_Y(y) = P(Y <= y) = P(g(X) <= y) = P(X <= g^(-1)(y)) = F_X(g^(-1)(y)).
      $

    + *Caso decreciente:* para todo $x in cal(X)$, la desigualdad $g(x) <= y$ equivale a $x >= g^(-1)(y)$. Luego:
      $
        F_Y(y) = P(g(X) <= y) = P(X >= g^(-1)(y)) = 1 - P(X < g^(-1)(y)).
      $
      Como $X$ es continua, $P(X = g^(-1)(y)) = 0$, de modo que $P(X < g^(-1)(y)) = P(X <= g^(-1)(y)) = F_X(g^(-1)(y))$. Así se obtiene:
      $
        F_Y(y) = 1 - F_X(g^(-1)(y)).
      $
  ],
  aplicacion: [
    Proporciona el método directo (método de la FDA) para hallar la distribución de transformaciones monótonas, y además es el paso previo para derivar la fórmula del cambio de variables para densidades (Teo. 2.1.5). Notar que en la práctica conviene completar $F_Y(y) = 0$ a la izquierda de $cal(Y)$ y $F_Y(y) = 1$ a la derecha de $cal(Y)$.
  ],
)

#ejemplo-bloque(
  "Transformación uniforme-exponencial",
  origen: "Casella & Berger (2024), Ej. 2.1.4 — Class5.txt",
  [
    Sea $X tilde.op Unif(0, 1)$, cuya densidad es $f_X(x) = 1$ para $x in (0, 1)$ (y $0$ en otro caso), y cuya FDA para $x in (0, 1)$ es $F_X(x) = x$. Defina $Y = g(X) = -ln X$. Encuentre la FDA y la densidad de $Y$.
  ],
  resolucion: [
    + *Soportes y monotonía:* aquí $cal(X) = (0, 1)$. Cuando $x arrow.r 0^+$, $g(x) = -ln x arrow.r +infinity$; cuando $x arrow.r 1^-$, $g(x) arrow.r 0$. Por lo tanto $cal(Y) = (0, infinity)$. Además, $g'(x) = -1/x < 0$ para todo $x in (0, 1)$, luego $g$ es *estrictamente decreciente*.

    + *Inversa:* despejando $x$ de $y = -ln x$, obtenemos $x = g^(-1)(y) = e^(-y)$ para $y in (0, infinity)$.

    + *FDA de $Y$:* aplicando el Teorema 2.1.3 (parte b), como $X$ es continua y $g^(-1)(y) = e^(-y) in (0, 1)$:
      $
        F_Y(y) = 1 - F_X(e^(-y)) = 1 - e^(-y), quad y > 0.
      $
      Para $y <= 0$, $F_Y(y) = 0$.

    + *Densidad de $Y$:* derivando $F_Y(y)$ respecto de $y$:
      $
        f_Y(y) = deriv(F_Y(y), y) = cases(e^(-y) &" si " y > 0, 0 &" si " y <= 0.)
      $
      Es decir, $Y tilde.op Exp(1)$. (Más generalmente, si $Y = -beta ln X$ con $beta > 0$, resulta $Y tilde.op Exp("media" = beta)$.)
  ],
)

#teorema-bloque(
  "Función de densidad de probabilidad de una transformación",
  origen: "Casella & Berger (2024), Teo. 2.1.5 — Class5.txt",
  hipotesis: [
    - $X$ es una variable aleatoria continua con densidad $f_X(x)$ y soporte $cal(X) = {x : f_X(x) > 0}$.
    - $Y = g(X)$, con $cal(Y) = {y : y = g(x) " para algún " x in cal(X)}$.
    - $f_X(x)$ es continua en $cal(X)$.
    - $g$ es estrictamente monótona en $cal(X)$ y su inversa $g^(-1)(y)$ tiene derivada continua en $cal(Y)$.
  ],
  enunciado: [
    La función de densidad de probabilidad de $Y$ está dada por:
    $
      f_Y(y) = cases(
        f_X(g^(-1)(y)) abs(frac(dif, dif y) g^(-1)(y)) &" si " y in cal(Y),
        0 &" en otro caso."
      )
    $
    El factor $abs(frac(dif, dif y) g^(-1)(y))$ se denomina *jacobiano* de la transformación (en dimensión 1).
  ],
  idea: [
    Se parte de la FDA obtenida en el Teorema 2.1.3 y se aplica la regla de la cadena (junto con el Teorema Fundamental del Cálculo). El signo menos del caso decreciente se combina con el hecho de que $(g^(-1))'(y) < 0$ para producir exactamente el valor absoluto.
  ],
  demostracion: [
    Por el Teorema 2.1.3, para $y in cal(Y)$:
    $
      F_Y(y) = cases(
        F_X(g^(-1)(y)) &" si " g " es estrictamente creciente,",
        1 - F_X(g^(-1)(y)) &" si " g " es estrictamente decreciente."
      )
    $
    Como $f_X$ es continua en $cal(X)$, por el Teorema Fundamental del Cálculo se cumple $F_X'(x) = f_X(x)$. Como además $g^(-1)$ es derivable con derivada continua en $cal(Y)$, aplicamos la regla de la cadena:
    - *Si $g$ es creciente,* entonces $g^(-1)$ también es creciente y $frac(dif, dif y) g^(-1)(y) >= 0$. Luego:
      $
        f_Y(y) = deriv(F_Y(y), y) = f_X(g^(-1)(y)) frac(dif, dif y) g^(-1)(y) = f_X(g^(-1)(y)) abs(frac(dif, dif y) g^(-1)(y)).
      $
    - *Si $g$ es decreciente,* entonces $g^(-1)$ también es decreciente y $frac(dif, dif y) g^(-1)(y) <= 0$, de modo que $-frac(dif, dif y) g^(-1)(y) = abs(frac(dif, dif y) g^(-1)(y))$. Luego:
      $
        f_Y(y) = deriv(F_Y(y), y) = -f_X(g^(-1)(y)) frac(dif, dif y) g^(-1)(y) = f_X(g^(-1)(y)) abs(frac(dif, dif y) g^(-1)(y)).
      $
    Para $y in.not cal(Y)$, no hay valores de $x in cal(X)$ con $g(x) = y$, por lo que $f_Y(y) = 0$.
  ],
  aplicacion: [
    Es la fórmula estándar para calcular densidades sin pasar explícitamente por la integral de la FDA. Por ejemplo, en el Ejemplo 2.1.4 ($X tilde.op Unif(0,1)$, $Y = -ln X$), $g^(-1)(y) = e^(-y)$ y $abs(frac(dif, dif y) e^(-y)) = abs(-e^(-y)) = e^(-y)$, dando de inmediato $f_Y(y) = 1 dot.op e^(-y) = e^(-y)$ para $y > 0$. También se aplica para derivar la densidad de transformaciones lineales $Y = a X + b$ ($a != 0$): $f_Y(y) = frac(1, abs(a)) f_X(frac(y - b, a))$.
  ],
)

#teorema-bloque(
  "Transformación integral de probabilidad",
  origen: "Casella & Berger (2024), Teo. 2.1.10 — Class5.txt",
  hipotesis: [
    - $X$ es una variable aleatoria continua con FDA $F_X(x)$ (por ende continua y no decreciente en $RR$).
  ],
  enunciado: [
    Defina la variable aleatoria $Y = F_X(X)$. Entonces $Y$ se distribuye uniformemente en el intervalo $(0, 1)$, es decir:
    $
      P(Y <= y) = y, quad 0 < y < 1,
    $
    esto es, $Y tilde.op Unif(0, 1)$.
  ],
  idea: [
    Si $F_X$ es estrictamente creciente, basta aplicar el Teorema 2.1.3 con $g = F_X$: $F_Y(y) = F_X(F_X^(-1)(y)) = y$. Para cubrir el caso general donde $F_X$ puede tener *tramos planos* (intervalos donde $f_X = 0$), se define la inversa generalizada $F_X^(-1)(y) = inf{x : F_X(x) >= y}$ y se analiza con cuidado la relación entre los eventos ${F_X(X) <= y}$ y ${X <= F_X^(-1)(y)}$.
  ],
  demostracion: [
    Como $0 <= F_X(x) <= 1$ para todo $x in RR$, se tiene $P(Y <= y) = 0$ si $y <= 0$ y $P(Y <= y) = 1$ si $y >= 1$. Sea ahora $y in (0, 1)$.

    *Caso 1: $F_X$ es estrictamente creciente.* Entonces $F_X$ tiene inversa puntual única $F_X^(-1)$ en $(0, 1)$ y por continuidad de $F_X$ se cumple $F_X(F_X^(-1)(y)) = y$. Luego:
    $
      F_Y(y) = P(F_X(X) <= y) = P(X <= F_X^(-1)(y)) = F_X(F_X^(-1)(y)) = y.
    $

    *Caso 2: $F_X$ no es estrictamente creciente (admite mesetas).* Definimos la *inversa generalizada* (función cuantil):
    $
      F_X^(-1)(y) = inf {x in RR : F_X(x) >= y}.
    $
    Por continuidad de $F_X$, el ínfimo se alcanza y $F_X(F_X^(-1)(y)) = y$.
    - Si $x <= F_X^(-1)(y)$, por monotonía de $F_X$ resulta $F_X(x) <= F_X(F_X^(-1)(y)) = y$. Luego:
      $
        {x : x <= F_X^(-1)(y)} subset {x : F_X(x) <= y}.
      $
    - Si existe un intervalo plano $[x_1, x_2]$ donde $F_X(x) = y$ para todo $x in [x_1, x_2]$ (con $x_1 = F_X^(-1)(y)$ y $x_2 = sup{x : F_X(x) <= y}$), entonces ${x : F_X(x) <= y} = (-infinity, x_2]$ (o $(-infinity, x_2)$), y por continuidad de $F_X$:
      $
        P(F_X(X) <= y) = P(X <= x_2) = F_X(x_2) = y = F_X(x_1) = F_X(F_X^(-1)(y)).
      $
    En ambos casos, $F_Y(y) = y$ para todo $y in (0, 1)$, lo que prueba que $Y tilde.op Unif(0, 1)$.
  ],
  aplicacion: [
    Es el fundamento teórico de la *simulación de variables aleatorias* (método de la transformada inversa): si $U tilde.op Unif(0, 1)$ y $F$ es una FDA continua, entonces $X = F^(-1)(U)$ tiene distribución $F$. Así, partiendo de un generador pseudoaleatorio uniforme en $(0, 1)$, podemos simular cualquier variable aleatoria continua (como en el Ejemplo 2.1.4 para la exponencial). También sustenta pruebas de bondad de ajuste (los $p$-valores bajo $H_0$ continua siguen una $Unif(0, 1)$).
  ],
)
