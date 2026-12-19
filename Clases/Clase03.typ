#import "template.typ": *

#clase-header(
  3,
  "Variables aleatorias, distribuciones, esperanza y varianza",
  fuente: "Clases/Class3.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Secciones 1.4, 1.5, 1.6, 2.2 y 2.3. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado).],
)

== Variables aleatorias (Sección 1.4)

#definicion-bloque(
  "Variable aleatoria",
  origen: "Casella & Berger (2024), Def. 1.4.1 — Class3.txt",
  [
    Una *variable aleatoria* es una función $X : S arrow.r RR$ que asocia a cada elemento $s$ del espacio muestral $S$ un número real $X(s)$. *(Técnicamente, se requiere que $X$ sea medible: para todo boreliano $A subset RR$, ${s in S : X(s) in A} in Borel$.)*
  ],
  intuicion: [
    Una variable aleatoria *no* es ni «una variable» ni «aleatoria» en sí misma: es una función determinista que traduce los resultados del experimento (que pueden ser caras, cartas, personas, votantes) a números reales para poder operar con ellos (sumar, promediar, derivar, integrar). La aleatoriedad está en el resultado $s in S$.
  ],
)

#ejemplo-bloque(
  "Experimentos y variables aleatorias",
  origen: "Casella & Berger (2024), Ej. 1.4.2 — Class3.txt",
  [
    Dé ejemplos de cómo un mismo experimento o distintos experimentos generan variables aleatorias $X : S arrow.r cal(X) subset RR$.
  ],
  resolucion: [
    - *Lanzar dos dados:* $X(s) =$ suma de los dos dados ($cal(X) = {2, 3, dots, 12}$), o $Y(s) =$ máximo de los dos dados ($cal(Y) = {1, dots, 6}$).
    - *Encuesta de 50 personas:* $X(s) =$ cantidad de votantes que apoyan al candidato A ($cal(X) = {0, 1, dots, 50}$).
    - *Reacción química:* $X(s) =$ tiempo hasta que finaliza la reacción ($cal(X) = (0, infinity)$).
    - *Lanzar una moneda 3 veces:* $X(s) =$ número de caras observadas ($cal(X) = {0, 1, 2, 3}$).
  ],
)

#ecuacion-bloque(
  "Ecuación 1.4.1: Función de probabilidad inducida",
  origen: "Casella & Berger (2024), Ec. 1.4.1 — Class3.txt",
  [
    Si $X : S arrow.r cal(X) subset RR$ es una variable aleatoria (por ejemplo, con $S$ finito o numerable), $X$ *induce* una función de probabilidad $P_X$ sobre $cal(X)$ definida para cada $x_i in cal(X)$ (y para cualquier $A subset cal(X)$) como:
    $
      P_X (X = x_i) = P({s_j in S : X(s_j) = x_i}),
      quad
      P_X (X in A) = P({s in S : X(s) in A}).
    $
  ],
  comentario: [
    Se comprueba directamente que $P_X$ satisface los tres axiomas de Kolmogorov. Esto permite olvidarnos del espacio muestral original $S$ y trabajar directamente sobre $RR$ con la distribución de $X$.
  ],
)

#ejemplo-bloque(
  "Tres lanzamientos de una moneda",
  origen: "Casella & Berger (2024), Ej. 1.4.3 — Class3.txt",
  [
    Se lanza una moneda equilibrada 3 veces ($abs(S) = 8$, cada resultado con probabilidad $1/8$). Sea $X =$ «número de caras observadas». Calcule la probabilidad inducida $P_X$ para cada valor en $cal(X) = {0, 1, 2, 3}$.
  ],
  resolucion: [
    - $X = 0$ corresponde a ${"TTT"} imp P_X (X = 0) = 1/8$.
    - $X = 1$ corresponde a ${"HTT", "THT", "TTH"} imp P_X (X = 1) = 3/8$.
    - $X = 2$ corresponde a ${"HHT", "HTH", "THH"} imp P_X (X = 2) = 3/8$.
    - $X = 3$ corresponde a ${"HHH"} imp P_X (X = 3) = 1/8$.
    Verificación: $1/8 + 3/8 + 3/8 + 1/8 = 1$.
  ],
)

#ejemplo-bloque(
  "Variable aleatoria como medida condensada del espacio muestral",
  origen: "Casella & Berger (2024), Ej. 1.4.4 — Class3.txt",
  [
    En una encuesta a $n = 50$ votantes (donde cada uno responde Sí o No), el espacio muestral original $S$ tiene $2^50 approx 1.13 times 10^15$ resultados posibles. Explique cómo la variable aleatoria $X =$ «número total de respuestas Sí» condensa el espacio muestral.
  ],
  resolucion: [
    El rango de $X$ es simplemente $cal(X) = {0, 1, 2, dots, 50}$ (apenas 51 valores). Cada valor $x in cal(X)$ agrupa todas las $comb(50, x)$ secuencias que tienen exactamente $x$ respuestas Sí. Así, $X$ descarta el orden en que respondieron las personas (irrelevante para la pregunta) y resume $2^50$ resultados en una tabla de $51$ probabilidades.
  ],
)

== Función de distribución acumulada (Sección 1.5)

#definicion-bloque(
  "Función de distribución acumulada (fda / cdf)",
  origen: "Casella & Berger (2024), Def. 1.5.1 — Class3.txt",
  [
    La *función de distribución acumulada* (fda) de una variable aleatoria $X$, denotada $F_X (x)$, se define para todo $x in RR$ como:
    $
      F_X (x) = P_X (X <= x).
    $
  ],
  intuicion: [
    $F_X (x)$ mide cuánta probabilidad se ha *acumulado* desde $-infinity$ hasta $x$ (inclusive). *Existe para toda variable aleatoria*, sea discreta, continua o mixta.
  ],
)

#ejemplo-bloque(
  "Fda de tres lanzamientos de una moneda",
  origen: "Casella & Berger (2024), Ej. 1.5.2 — Class3.txt",
  [
    Para $X =$ «número de caras en 3 lanzamientos» (Ej. 1.4.3), escriba su función de distribución acumulada $F_X (x)$ para todo $x in RR$.
  ],
  resolucion: [
    $
      F_X (x) = cases(
        0 & "si " x < 0,
        1/8 & "si " 0 <= x < 1,
        4/8 & "si " 1 <= x < 2,
        7/8 & "si " 2 <= x < 3,
        1 & "si " x >= 3.
      )
    $
    Es una función escalonada, continua por la derecha, con saltos en $0, 1, 2, 3$ iguales a las probabilidades puntuales $1/8, 3/8, 3/8, 1/8$.
  ],
)

#teorema-bloque(
  "Caracterización de una función de distribución acumulada",
  origen: "Casella & Berger (2024), Teo. 1.5.3 — Class3.txt",
  hipotesis: [
    - $F : RR arrow.r RR$ es una función real arbitraria.
  ],
  enunciado: [
    $F(x)$ es la fda de alguna variable aleatoria $X$ *si y solo si* satisface las siguientes tres condiciones:
    + *Límites en los extremos:* $lim_(x arrow.r -infinity) F(x) = 0$ y $lim_(x arrow.r +infinity) F(x) = 1$.
    + *No decreciente:* si $x_1 < x_2$, entonces $F(x_1) <= F(x_2)$.
    + *Continua por la derecha:* para todo $x_0 in RR$, $lim_(x arrow.r x_0^+) F(x) = F(x_0)$.
  ],
  idea: [
    La implicación ($imp$) traduce las propiedades de probabilidad (monotonía y continuidad de la probabilidad) a intervalos de la forma $(-infinity, x]$. La recíproca ($arrow.l.double$) requiere resultados de teoría de la medida (teorema de extensión de Carathéodory) y garantiza que *cualquier* función que cumpla (1)–(3) define legítimamente una distribución de probabilidad.
  ],
  demostracion: [
    Mostramos la dirección ($imp$), asumiendo $F(x) = P(X <= x)$:
    + *Límites:* sea $A_n = {X <= n}$ para $n = 1, 2, dots$. Es una sucesión creciente de eventos con $union.big_(n=1)^infinity A_n = S$, luego por continuidad de la probabilidad desde abajo, $lim_(n arrow.r infinity) F(n) = P(S) = 1$ (y por monotonía vale para todo $x arrow.r +infinity$). Análogamente, $B_n = {X <= -n}$ es decreciente con $inter.big_(n=1)^infinity B_n = emptyset$, luego por continuidad desde arriba, $lim_(n arrow.r infinity) F(-n) = P(emptyset) = 0$.
    + *No decreciente:* si $x_1 < x_2$, entonces ${X <= x_1} subset {X <= x_2}$. Por monotonía de $P$ (Teo. 1.2.9), $F(x_1) = P(X <= x_1) <= P(X <= x_2) = F(x_2)$.
    + *Continua por la derecha:* sea $x_n arrow.r x_0$ con $x_n > x_0$ decreciente (por ejemplo $x_n = x_0 + 1/n$). Los eventos $C_n = {X <= x_n}$ son decrecientes y su intersección es $inter.big_(n=1)^infinity C_n = {X <= x_0}$ (pues un número es $<= x_0 + 1/n$ para todo $n$ si y solo si es $<= x_0$). Por continuidad desde arriba:
      $
        lim_(n arrow.r infinity) F(x_n) = P(inter.big_(n=1)^infinity C_n) = P(X <= x_0) = F(x_0).
      $
    *(La recíproca ($arrow.l.double$) se demuestra en teoría de la medida mediante la construcción de la medida de Lebesgue–Stieltjes asociada a $F$.)*
  ],
  aplicacion: [
    Permite verificar rápidamente si una fórmula dada es una fda válida (como en los Ejemplos 1.5.4 y 1.5.5) y también permite *simular* cualquier distribución a partir de una $Unif(0, 1)$ usando la inversa generalizada $F^(-1)(U)$ (método de la transformada inversa).
  ],
)

#ejemplo-bloque(
  "Fda discreta: distribución geométrica",
  origen: "Casella & Berger (2024), Ej. 1.5.4 — Class3.txt",
  [
    Se lanza repetidamente una moneda con probabilidad $p in (0, 1)$ de cara (de forma independiente) hasta obtener la primera cara. Sea $X$ el número total de lanzamientos. Halle $F_X (x)$ y verifique el Teorema 1.5.3.
  ],
  resolucion: [
    Para $k in {1, 2, 3, dots}$, $P(X = k) = (1 - p)^(k-1) p$ (primero $k - 1$ cecas, luego una cara). Para $x >= 1$, sea $n = floor(x)$:
    $
      F_X (x) = sum_(k=1)^n (1 - p)^(k-1) p = p dot frac(1 - (1 - p)^n, 1 - (1 - p)) = 1 - (1 - p)^floor(x),
    $
    y $F_X (x) = 0$ si $x < 1$.
    Verificación: $F_X (x) = 0$ para $x < 1$ (límite $0$ en $-infinity$); como $0 < 1 - p < 1$, $(1 - p)^floor(x) arrow.r 0$ cuando $x arrow.r +infinity$, luego $F_X (x) arrow.r 1$; $floor(x)$ es no decreciente y continua por la derecha, así que $F_X$ cumple las tres condiciones.
  ],
)

#ejemplo-bloque(
  "Fda continua: distribución logística",
  origen: "Casella & Berger (2024), Ej. 1.5.5 — Class3.txt",
  [
    Verifique que la función $F_X (x) = frac(1, 1 + e^(-x))$ para $x in RR$ es una fda válida.
  ],
  resolucion: [
    + *Límites:* cuando $x arrow.r -infinity$, $e^(-x) arrow.r +infinity imp F_X (x) arrow.r 0$. Cuando $x arrow.r +infinity$, $e^(-x) arrow.r 0 imp F_X (x) arrow.r 1$.
    + *No decreciente:* su derivada es $deriv(F_X, x) = frac(e^(-x), (1 + e^(-x))^2) > 0$ para todo $x in RR$ (es estrictamente creciente).
    + *Continua por la derecha:* al ser derivable en todo $RR$, es continua en todo $RR$, en particular por la derecha.
    *(Esta es la función sigmoide / logística, que reaparecerá en la Clase 14 de regresión logística.)*
  ],
)

#definicion-bloque(
  "Variable aleatoria discreta vs. continua",
  origen: "Casella & Berger (2024), Def. 1.5.7 — Class3.txt",
  [
    - Una variable aleatoria $X$ es *continua* si su fda $F_X (x)$ es una función *continua* de $x$ (en particular, $P(X = x) = 0$ para todo $x in RR$).
    - Una variable aleatoria $X$ es *discreta* si su fda $F_X (x)$ es una *función escalonada* de $x$ (es decir, toma valores en un conjunto finito o infinito numerable).
  ],
  intuicion: [
    Existen también variables *mixtas* (ni puramente discretas ni puramente continuas), cuya fda tiene partes continuas y saltos (por ejemplo, la cantidad de lluvia caída en un día: masa puntual en $0$ y parte continua en $(0, infinity)$).
  ],
)

#definicion-bloque(
  "Variables idénticamente distribuidas",
  origen: "Casella & Berger (2024), Def. 1.5.8 — Class3.txt",
  [
    Dos variables aleatorias $X$ e $Y$ están *idénticamente distribuidas* si para *todo* conjunto medible $A in Borel^1$ (subconjunto de $RR$) se cumple:
    $
      P(X in A) = P(Y in A).
    $
  ],
  intuicion: [
    ¡Idénticamente distribuidas *no* significa iguales ($X = Y$)! Significa que siguen las mismas probabilidades, aunque tomen valores distintos en cada resultado $s in S$.
  ],
)

#ejemplo-bloque(
  "Variables no iguales pero idénticamente distribuidas",
  origen: "Casella & Berger (2024), Ej. 1.5.9 — Class3.txt",
  [
    En el experimento de lanzar 3 monedas equilibradas (Ej. 1.4.3), sea $X =$ «número de caras» e $Y =$ «número de cecas» $= 3 - X$. Muestre que $X$ e $Y$ están idénticamente distribuidas pero $X != Y$.
  ],
  resolucion: [
    Para todo $s in S$, $X(s) + Y(s) = 3$. Como $3$ es impar, nunca ocurre $X(s) = Y(s)$: en *ningún* resultado son iguales (por ejemplo, si $s = "HHH"$, $X(s) = 3$ e $Y(s) = 0$). Sin embargo, ambos toman valores en ${0, 1, 2, 3}$ con las mismas probabilidades $(1/8, 3/8, 3/8, 1/8)$, por lo que $P(X in A) = P(Y in A)$ para todo $A subset RR$.
  ],
)

#teorema-bloque(
  "La fda determina completamente la distribución",
  origen: "Casella & Berger (2024), Teo. 1.5.10 — Class3.txt",
  hipotesis: [
    - $X$ e $Y$ son dos variables aleatorias reales (no necesariamente definidas sobre el mismo espacio muestral).
  ],
  enunciado: [
    $X$ e $Y$ están idénticamente distribuidas *si y solo si*
    $
      F_X (x) = F_Y (x) quad "para todo " x in RR.
    $
  ],
  idea: [
    Para verificar $P(X in A) = P(Y in A)$ no hace falta chequear *todos* los infinitos subconjuntos $A$ de $RR$: basta comprobarlo en las semirrectas $(-infinity, x]$, porque todos los intervalos $(a, b]$ y, por extensión, toda la sigma-álgebra de Borel se generan a partir de ellas.
  ],
  demostracion: [
    - ($imp$) Si $X$ e $Y$ están idénticamente distribuidas, eligiendo $A = (-infinity, x]$ para cualquier $x in RR$ se obtiene directamente $F_X (x) = P(X in (-infinity, x]) = P(Y in (-infinity, x]) = F_Y (x)$.
    - ($arrow.l.double$) Supongamos $F_X (x) = F_Y (x)$ para todo $x in RR$. Entonces, para cualquier intervalo $(a, b]$ con $a < b$, como $(-infinity, b] = (-infinity, a] union (a, b]$ (disjuntos):
      $
        P(a < X <= b) = F_X (b) - F_X (a) = F_Y (b) - F_Y (a) = P(a < Y <= b).
      $
      *(Por el teorema de unicidad de medidas / lema $pi$-$lambda$, como la colección de intervalos $(-infinity, x]$ es cerrada bajo intersecciones finitas y genera toda la sigma-álgebra de Borel $Borel^1$, dos medidas de probabilidad que coinciden en ella coinciden en todo $A in Borel^1$.)*
  ],
  aplicacion: [
    Nos da un criterio práctico de una sola línea para demostrar que dos variables tienen la misma distribución (por ejemplo, al probar convergencia en distribución o al verificar transformaciones de variables aleatorias).
  ],
)

== Función de probabilidad puntual y función de densidad (Sección 1.6)

#definicion-bloque(
  "Función de probabilidad puntual (fpp / pmf)",
  origen: "Casella & Berger (2024), Def. 1.6.1 — Class3.txt",
  [
    La *función de probabilidad puntual* (o función de masa de probabilidad, fpp) de una variable aleatoria *discreta* $X$ se define para todo $x in RR$ como:
    $
      f_X (x) = P(X = x).
    $
  ],
  intuicion: [
    Solo es distinta de cero en el conjunto finito o numerable de valores que toma $X$. Cada valor $f_X (x)$ es literalmente una probabilidad (el tamaño del salto de $F_X$ en $x$).
  ],
)

#ejemplo-bloque(
  "Fpp de la distribución geométrica",
  origen: "Casella & Berger (2024), Ej. 1.6.2 — Class3.txt",
  [
    Para $X tilde Geom(p)$ (Ej. 1.5.4), escriba su función de probabilidad puntual $f_X (x)$.
  ],
  resolucion: [
    $
      f_X (x) = cases(
        p (1 - p)^(x - 1) & "si " x in {1, 2, 3, dots},
        0 & "en otro caso."
      )
    $
    Se verifica $f_X (x) >= 0$ y $sum_(x=1)^infinity p (1 - p)^(x - 1) = p dot frac(1, 1 - (1 - p)) = 1$.
  ],
)

#definicion-bloque(
  "Función de densidad de probabilidad (fdp / pdf)",
  origen: "Casella & Berger (2024), Def. 1.6.3 — Class3.txt",
  [
    La *función de densidad de probabilidad* (fdp) de una variable aleatoria *continua* $X$ es una función $f_X : RR arrow.r RR$ tal que para todo $x in RR$:
    $
      F_X (x) = integral_(-infinity)^x f_X (t) dd(t).
    $
  ],
  intuicion: [
    *Cuidado:* $f_X (x)$ *no* es una probabilidad (puede ser mayor que $1$, por ejemplo en $Unif(0, 0.5)$ donde $f_X (x) = 2$). Es una *densidad* (probabilidad por unidad de longitud): la probabilidad se obtiene *integrando* $f_X$ sobre un intervalo.
  ],
)

#ecuacion-bloque(
  "Ecuaciones 1.6.1 y 1.6.2: Relación entre fpp/fdp y fda",
  origen: "Casella & Berger (2024), Ecs. 1.6.1–1.6.2 — Class3.txt",
  [
    - *Caso discreto (Ec. 1.6.1):* para cualesquiera $a <= b$,
      $
        P(a <= X <= b) = sum_(a <= x <= b) f_X (x), quad F_X (x) = sum_(t <= x) f_X (t).
      $
    - *Caso continuo (Ec. 1.6.2):* por el Teorema Fundamental del Cálculo, en todo punto $x$ donde $f_X$ sea continua:
      $
        deriv(F_X (x), x) = f_X (x),
      $
      y para cualesquiera $a <= b$:
      $
        P(a <= X <= b) = P(a < X < b) = F_X (b) - F_X (a) = integral_a^b f_X (x) dd(x).
      $
  ],
)

#ejemplo-bloque(
  "Probabilidad como área bajo la curva (distribución logística)",
  origen: "Casella & Berger (2024), Ej. 1.6.4 — Class3.txt",
  [
    Para la distribución logística $F_X (x) = 1 / (1 + e^(-x))$ (Ej. 1.5.5), halle su fdp $f_X (x)$ y calcule $P(0 <= X <= 1)$.
  ],
  resolucion: [
    Derivando $F_X (x)$:
    $
      f_X (x) = deriv(, x) (1 + e^(-x))^(-1) = frac(e^(-x), (1 + e^(-x))^2), quad x in RR.
    $
    El área bajo $f_X$ entre $0$ y $1$ es:
    $
      P(0 <= X <= 1) = integral_0^1 frac(e^(-x), (1 + e^(-x))^2) dd(x) = F_X (1) - F_X (0) = frac(1, 1 + e^(-1)) - frac(1, 2) approx 0.7311 - 0.5 = 0.2311.
    $
  ],
)

#teorema-bloque(
  "Condiciones para una fpp o fdp",
  origen: "Casella & Berger (2024), Teo. 1.6.5 — Class3.txt",
  hipotesis: [
    - $f_X : RR arrow.r RR$ es una función real arbitraria.
  ],
  enunciado: [
    Una función $f_X (x)$ es una fpp (o fdp) de alguna variable aleatoria $X$ *si y solo si* satisface:
    + $f_X (x) >= 0$ para todo $x in RR$.
    + $sum_x f_X (x) = 1$ (en el caso discreto, sobre un conjunto a lo sumo numerable) o $integral_(-infinity)^(+infinity) f_X (x) dd(x) = 1$ (en el caso continuo).
  ],
  idea: [
    Se conecta directamente con el Teorema 1.5.3: la no negatividad de $f_X$ equivale a que su suma/integral acumulada $F_X$ sea no decreciente, y que la suma/integral total valga $1$ equivale a que $lim_(x arrow.r +infinity) F_X (x) = 1$.
  ],
  demostracion: [
    - *(Caso discreto):* si $f_X$ es fpp, $f_X (x) = P(X = x) >= 0$ y $sum_x f_X (x) = P(S) = 1$. Recíprocamente, si cumple (1) y (2), el Teorema 1.2.6 garantiza que define una función de probabilidad válida.
    - *(Caso continuo):* si $f_X$ es fdp, $F_X$ es no decreciente (luego $f_X >= 0$ c.t.p.) y $integral_(-infinity)^(+infinity) f_X (x) dd(x) = lim_(x arrow.r +infinity) F_X (x) = 1$. Recíprocamente, si $f_X >= 0$ e integra $1$, definimos $F_X (x) = integral_(-infinity)^x f_X (t) dd(t)$. Como $f_X >= 0$, para $x_1 < x_2$ tenemos $F_X (x_2) - F_X (x_1) = integral_(x_1)^(x_2) f_X (t) dd(t) >= 0$ (no decreciente); por propiedades de la integral, $F_X$ es continua en todo $RR$ (en particular por la derecha), y cumple $lim_(x arrow.r -infinity) F_X (x) = 0$ y $lim_(x arrow.r +infinity) F_X (x) = 1$. Por el Teorema 1.5.3, $F_X$ es una fda válida cuya fdp es $f_X$.
  ],
  aplicacion: [
    Sirve para hallar la *constante de normalización* $c$ de cualquier función no negativa $h(x)$ con integral/suma finita: basta tomar $c = 1 / integral_(-infinity)^infinity h(x) dd(x)$ para convertirla en densidad (muy usado en inferencia bayesiana y en las familias Gamma/Beta de la Clase 4).
  ],
)

== Valor esperado y varianza (Secciones 2.2 y 2.3)

#definicion-bloque(
  "Valor esperado de $g(X)$ (ley del estadístico inconsciente)",
  origen: "Casella & Berger (2024), Def. 2.2.1 — Class3.txt",
  [
    Sea $g(X)$ una función a valores reales de una variable aleatoria $X$. El *valor esperado* (o *esperanza matemática*) de $g(X)$, denotado $Esp(g(X))$, se define como:
    $
      Esp(g(X)) = cases(
        integral_(-infinity)^(+infinity) g(x) f_X (x) dd(x) & "si " X " es continua,",
        sum_(x in cal(X)) g(x) f_X (x) & "si " X " es discreta,"
      )
    $
    siempre que la integral o suma *converja absolutamente*, es decir, $Esp(abs(g(X))) < infinity$. Si $Esp(abs(g(X))) = infinity$, se dice que $Esp(g(X))$ *no existe*.
  ],
  intuicion: [
    Es el «promedio ponderado» de los valores de $g(x)$, donde cada valor pesa según su probabilidad $f_X (x)$. La gran ventaja de esta definición es que *no* hace falta calcular primero la distribución de $Y = g(X)$ para hallar $Esp(g(X))$. (Ver ejemplo de Cauchy en Clase 4 donde la esperanza no existe.)
  ],
)

#definicion-bloque(
  "Media y varianza de una variable aleatoria",
  origen: "Casella & Berger (2024), Secs. 2.2 y 2.3 (Def. 2.3.2) — Class3.txt",
  [
    - *Valor medio (esperanza):* tomando $g(X) = X$, es $mu = Esp(X)$ (si $Esp(abs(X)) < infinity$).
    - *Varianza:* tomando $g(X) = (X - mu)^2$ (esperanza de las distancias cuadráticas al valor medio), es:
      $
        Var(X) = sigma^2 = Esp((X - Esp(X))^2).
      $
    - *Desvío estándar:* $Desv(X) = sigma = sqrt(Var(X))$ (tiene las mismas unidades que $X$).
  ],
  intuicion: [
    La media $mu$ es el «centro de masa» de la distribución; la varianza $sigma^2$ mide la dispersión (el «momento de inercia») alrededor de $mu$.
  ],
)

#teorema-bloque(
  "Propiedades del valor esperado (linealidad)",
  origen: "Casella & Berger (2024), Teo. 2.2.5 — Class3.txt",
  hipotesis: [
    - $X$ es una variable aleatoria.
    - $a, b, c in RR$ son constantes reales.
    - $g_1 (X)$ y $g_2 (X)$ son funciones cuyas esperanzas existen (son finitas).
  ],
  enunciado: [
    + *Linealidad:* $Esp(a g_1 (X) + b g_2 (X) + c) = a Esp(g_1 (X)) + b Esp(g_2 (X)) + c$. *(En particular, $Esp(c) = c$ y $Esp(a X + b) = a Esp(X) + b$.)*
    + *Positividad:* si $g_1 (x) >= 0$ para todo $x$, entonces $Esp(g_1 (X)) >= 0$.
    + *Monotonía:* si $g_1 (x) >= g_2 (x)$ para todo $x$, entonces $Esp(g_1 (X)) >= Esp(g_2 (X))$.
    + *Acotación:* si $a <= g_1 (x) <= b$ para todo $x$, entonces $a <= Esp(g_1 (X)) <= b$.
  ],
  idea: [
    La esperanza hereda directamente la linealidad y monotonía de la integral (en el caso continuo) y de la suma (en el caso discreto).
  ],
  demostracion: [
    Mostramos el caso continuo (el caso discreto es idéntico reemplazando $integral$ por $sum$):
    + Por linealidad de la integral y usando que $integral_(-infinity)^(+infinity) f_X (x) dd(x) = 1$:
      $
        Esp(a g_1 (X) + b g_2 (X) + c)
        &= integral_(-infinity)^(+infinity) (a g_1 (x) + b g_2 (x) + c) f_X (x) dd(x) \
        &= a integral_(-infinity)^(+infinity) g_1 (x) f_X (x) dd(x) + b integral_(-infinity)^(+infinity) g_2 (x) f_X (x) dd(x) + c integral_(-infinity)^(+infinity) f_X (x) dd(x) \
        &= a Esp(g_1 (X)) + b Esp(g_2 (X)) + c.
      $
    + Como $g_1 (x) >= 0$ y $f_X (x) >= 0$, el integrando es no negativo, luego su integral es $>= 0$.
    + Aplicamos (2) a $h(x) = g_1 (x) - g_2 (x) >= 0$ y usamos linealidad: $Esp(g_1 (X)) - Esp(g_2 (X)) >= 0$.
    + Aplicamos (3) a las desigualdades $a <= g_1 (x)$ y $g_1 (x) <= b$ (recordando que $Esp(a) = a$ y $Esp(b) = b$).
  ],
  aplicacion: [
    La linealidad es la propiedad más útil de la esperanza (y se extiende a sumas de varias variables $Esp(sum X_i) = sum Esp(X_i)$ *incluso sin independencia*). Permite estandarizar variables, probar insesgamiento de estimadores y demostrar el Teorema 2.3.4.
  ],
)

#teorema-bloque(
  "Propiedades de la varianza",
  origen: "Casella & Berger (2024), Teo. 2.3.4 — Class3.txt",
  hipotesis: [
    - $X$ es una variable aleatoria con varianza finita ($Var(X) < infinity$).
    - $a, b in RR$ son constantes reales.
  ],
  enunciado: [
    + *Fórmula de cálculo (Steiner / König):* $Var(X) = Esp(X^2) - (Esp(X))^2$.
    + *No negatividad:* $Var(X) >= 0$, y $Var(c) = 0$ para toda constante $c$.
    + *Transformación afín:* $Var(a X + b) = a^2 Var(X)$ (y en consecuencia $Desv(a X + b) = abs(a) Desv(X)$).
  ],
  idea: [
    Desarrollar el cuadrado dentro de la definición $Esp((X - mu)^2)$ y aplicar la linealidad de la esperanza (Teo. 2.2.5). Al trasladar una variable por $+b$, su dispersión no cambia; al escalarla por $a$, las distancias se multiplican por $abs(a)$ y sus cuadrados por $a^2$.
  ],
  demostracion: [
    Sea $mu = Esp(X)$.
    + Desarrollando $(X - mu)^2 = X^2 - 2 mu X + mu^2$ y aplicando linealidad de $Esp$:
      $
        Var(X) = Esp(X^2 - 2 mu X + mu^2) = Esp(X^2) - 2 mu Esp(X) + mu^2 = Esp(X^2) - 2 mu^2 + mu^2 = Esp(X^2) - mu^2.
      $
    + Como $(X - mu)^2 >= 0$, por positividad de $Esp$ (Teo. 2.2.5), $Var(X) >= 0$. Si $X = c$, $Var(c) = Esp((c - c)^2) = 0$.
    + Sea $Y = a X + b$. Por linealidad, $Esp(Y) = a mu + b$. Entonces:
      $
        Var(a X + b)
        = Esp((a X + b - (a mu + b))^2)
        = Esp((a (X - mu))^2)
        = Esp(a^2 (X - mu)^2)
        = a^2 Esp((X - mu)^2)
        = a^2 Var(X).
      $
  ],
  aplicacion: [
    La fórmula $Var(X) = Esp(X^2) - mu^2$ simplifica casi todos los cálculos de varianza (y además prueba gratis que $Esp(X^2) >= (Esp(X))^2$). La regla $Var(a X + b) = a^2 Var(X)$ es clave para estandarizar: $Z = (X - mu) / sigma$ tiene $Esp(Z) = 0$ y $Var(Z) = 1$, y para cambiar unidades (ej. Celsius a Fahrenheit).
  ],
)
