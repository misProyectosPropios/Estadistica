#import "template.typ": *

#clase-header(
  1,
  "Teoría de conjuntos y axiomas de probabilidad",
  fuente: "Clases/Class1.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Secciones 1.1 y 1.2. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado).],
)

== Teoría de conjuntos y eventos (Sección 1.1)

#definicion-bloque(
  "Espacio muestral",
  origen: "Casella & Berger (2024), Def. 1.1.1 — Class1.txt",
  [
    El *espacio muestral*, denotado $S$, es el conjunto de todos los resultados posibles de un experimento particular.
  ],
  intuicion: [
    Puede ser *finito* (lanzar un dado: $S = {1, 2, 3, 4, 5, 6}$), *infinito numerable* (cantidad de lanzamientos de una moneda hasta obtener la primera cara: $S = {1, 2, 3, dots}$) o *no numerable* (medir la vida útil de una lámpara: $S = (0, infinity)$).
  ],
)

#definicion-bloque(
  "Evento y operaciones básicas",
  origen: "Casella & Berger (2024), Def. 1.1.2 — Class1.txt",
  [
    Un *evento* es cualquier colección de resultados posibles de un experimento; es decir, cualquier subconjunto $A$ de $S$ (incluyendo $S$ y el conjunto vacío $emptyset$).

    Dados dos eventos $A$ y $B$, se definen las relaciones y operaciones:
    - *Inclusión:* $A subset B iff (x in A imp x in B)$. (En algunos textos se escribe $A subset.eq B$.)
    - *Igualdad:* $A = B iff (A subset B " y " B subset A)$.
    - *Unión:* $A union B = {x : x in A " o " x in B}$ (ocurre al menos uno de los dos).
    - *Intersección:* $A inter B = {x : x in A " y " x in B}$ (ocurren ambos).
    - *Complemento:* $A^c = {x in S : x in.not A}$ (no ocurre $A$).

    Si se tiene una colección indexada ${A_alpha : alpha in Gamma}$, la unión e intersección generalizadas son:
    $
      union.big_(alpha in Gamma) A_alpha = {x : exists alpha in Gamma, x in A_alpha},
      quad
      inter.big_(alpha in Gamma) A_alpha = {x : forall alpha in Gamma, x in A_alpha}.
    $
  ],
  intuicion: [
    Las operaciones de conjuntos traducen directamente los conectores lógicos: unión = «o», intersección = «y», complemento = «no», inclusión = «si ocurre $A$, entonces ocurre $B$».
  ],
)

#ejemplo-bloque(
  "Operaciones con eventos (selección de cartas)",
  origen: "Casella & Berger (2024), Ej. 1.1.3 — Class1.txt",
  [
    Considere el experimento de elegir una carta al azar de un mazo estándar de 52 cartas, y defina los eventos:
    - $A$: la carta elegida es un corazón.
    - $B$: la carta elegida es una figura (J, Q o K).
    - $C$: la carta elegida es un as.
    Describa $A inter B$, $A union C$, $B^c$ y $B inter C$.
  ],
  resolucion: [
    - $A inter B = {"J, Q, K de corazones"}$ (3 cartas: corazones que además son figuras).
    - $A union C$: los 13 corazones más los 3 ases de los otros palos (16 cartas en total).
    - $B^c$: todas las cartas que no son figuras ($52 - 12 = 40$ cartas).
    - $B inter C = emptyset$: una carta no puede ser simultáneamente as y figura.
  ],
)

#teorema-bloque(
  "Propiedades de las operaciones con eventos",
  origen: "Casella & Berger (2024), Teo. 1.1.4 — Class1.txt",
  hipotesis: [
    - $S$ es un espacio muestral.
    - $A, B, C$ son tres eventos cualesquiera contenidos en $S$.
  ],
  enunciado: [
    Se verifican las siguientes identidades:
    + *Conmutatividad:* $A union B = B union A$ y $A inter B = B inter A$.
    + *Asociatividad:* $A union (B union C) = (A union B) union C$ y $A inter (B inter C) = (A inter B) inter C$.
    + *Distributividad:* $A inter (B union C) = (A inter B) union (A inter C)$ y $A union (B inter C) = (A union B) inter (A union C)$.
    + *Leyes de De Morgan:* $(A union B)^c = A^c inter B^c$ y $(A inter B)^c = A^c union B^c$.
  ],
  idea: [
    Para probar igualdad de dos conjuntos $X = Y$, se demuestra la doble inclusión ($x in X iff x in Y$) traduciendo cada operación de conjuntos a su conector lógico elemental («y», «o», «no»).
  ],
  demostracion: [
    Mostramos las dos propiedades menos inmediatas (distributividad de la intersección respecto de la unión y primera ley de De Morgan); las restantes son análogas:

    - *Distributividad:* sea $x in S$. Entonces:
      $
        x in A inter (B union C)
        &iff x in A " y " (x in B " o " x in C) \
        &iff (x in A " y " x in B) " o " (x in A " y " x in C) \
        &iff x in (A inter B) union (A inter C).
      $
      Luego $A inter (B union C) = (A inter B) union (A inter C)$.

    - *Primera ley de De Morgan:* sea $x in S$. Entonces:
      $
        x in (A union B)^c
        &iff x in.not (A union B) \
        &iff x in.not A " y " x in.not B \
        &iff x in A^c " y " x in B^c \
        &iff x in A^c inter B^c.
      $
      Luego $(A union B)^c = A^c inter B^c$. (La segunda ley se deduce aplicando la primera a $A^c$ y $B^c$ y tomando complemento.)
  ],
  aplicacion: [
    Las leyes de De Morgan son la herramienta clave para calcular probabilidades de «al menos uno»: por ejemplo, en la desigualdad de Bonferroni (Clase 2) y en ejercicios de sistemas en serie/paralelo, $P(union.big_(i=1)^n A_i) = 1 - P((union.big_(i=1)^n A_i)^c) = 1 - P(inter.big_(i=1)^n A_i^c)$.
  ],
)

#definicion-bloque(
  "Eventos disjuntos",
  origen: "Casella & Berger (2024), Def. 1.1.5 — Class1.txt",
  [
    Dos eventos $A$ y $B$ son *disjuntos* (o *mutuamente excluyentes*) si $A inter B = emptyset$.

    Más generalmente, los eventos $A_1, A_2, dots$ son *disjuntos dos a dos* (o *mutuamente excluyentes*) si $A_i inter A_j = emptyset$ para todo $i != j$.
  ],
  intuicion: [
    Dos eventos disjuntos no pueden ocurrir al mismo tiempo. *Cuidado:* en 3 o más eventos, que $A_1 inter A_2 inter A_3 = emptyset$ *no* alcanza para que sean disjuntos dos a dos (puede haber solapamiento de a pares). Tampoco debe confundirse «disjunto» con «independiente».
  ],
)

#definicion-bloque(
  "Partición del espacio muestral",
  origen: "Casella & Berger (2024), Def. 1.1.6 — Class1.txt",
  [
    Una colección de eventos $A_1, A_2, dots$ (finita o numerable) forma una *partición* de $S$ si:
    + Son disjuntos dos a dos ($A_i inter A_j = emptyset$ para todo $i != j$).
    + Su unión cubre todo el espacio muestral: $union.big_i A_i = S$.
  ],
  intuicion: [
    Todo resultado $omega in S$ pertenece a *exactamente uno* de los conjuntos $A_i$. Por ejemplo, al tirar un dado, $A_1 = {1, 3, 5}$ y $A_2 = {2, 4, 6}$ particionan $S$. Es la base del Teorema de Probabilidad Total y de Bayes (Clase 2).
  ],
)

== Sigma-álgebras y axiomas de probabilidad (Sección 1.2)

#definicion-bloque(
  "Sigma-álgebra (campo de Borel)",
  origen: "Casella & Berger (2024), Def. 1.2.1 — Class1.txt",
  [
    Una colección $Borel$ de subconjuntos de $S$ se denomina *sigma-álgebra* (o *campo de Borel*) si satisface tres condiciones:
    + $emptyset in Borel$ (el conjunto vacío está en $Borel$).
    + Si $A in Borel$, entonces $A^c in Borel$ (cerrada bajo complementos).
    + Si $A_1, A_2, dots in Borel$, entonces $union.big_(i=1)^infinity A_i in Borel$ (cerrada bajo uniones numerables).
  ],
  intuicion: [
    $Borel$ es la colección de eventos a los que *podemos asignarles una probabilidad* de manera consistente. De las tres propiedades se deduce de inmediato que $S = emptyset^c in Borel$, que $Borel$ es cerrada bajo uniones finitas (rellenando con $emptyset$) y bajo intersecciones numerables (por De Morgan). En espacios no numerables como $RR$ no se puede asignar probabilidad coherente a *todos* los subconjuntos (conjuntos no medibles), por lo que se trabaja con la sigma-álgebra de Borel.
  ],
)

#ejemplo-bloque(
  "Sigma-álgebra para espacios finitos o numerables",
  origen: "Casella & Berger (2024), Ej. 1.2.2 — Class1.txt",
  [
    Si $S$ es finito o infinito numerable, defina la colección $Borel = part(S)$ (el conjunto de partes de $S$, formado por *todos* los subconjuntos de $S$, incluidos $emptyset$ y $S$). Verifique que $Borel$ es una sigma-álgebra. Si $abs(S) = n$, ¿cuántos elementos tiene $Borel$?
  ],
  resolucion: [
    + $emptyset subset S imp emptyset in part(S)$.
    + Si $A subset S$, su complemento $A^c = S without A$ también es subconjunto de $S$, luego $A^c in part(S)$.
    + La unión numerable de subconjuntos de $S$ sigue siendo un subconjunto de $S$, luego pertenece a $part(S)$.

    Por lo tanto, $part(S)$ es la sigma-álgebra natural (y la más grande posible) cuando $S$ es finito o numerable. Si $abs(S) = n$, cada elemento puede estar o no en un subconjunto, así que $abs(part(S)) = 2^n$.
  ],
)

#definicion-bloque(
  "Función de probabilidad (Axiomas de Kolmogorov)",
  origen: "Casella & Berger (2024), Def. 1.2.4 — Class1.txt",
  [
    Dado un espacio muestral $S$ y una sigma-álgebra asociada $Borel$, una *función de probabilidad* es una función $P : Borel arrow.r RR$ que satisface:
    + *No negatividad:* $P(A) >= 0$ para todo $A in Borel$.
    + *Normalización:* $P(S) = 1$.
    + *Aditividad numerable ($sigma$-aditividad):* si $A_1, A_2, dots in Borel$ son disjuntos dos a dos, entonces
      $
        P(union.big_(i=1)^infinity A_i) = sum_(i=1)^infinity P(A_i).
      $
    La terna $(S, Borel, P)$ se denomina *espacio de probabilidad*.
  ],
  intuicion: [
    Estos tres axiomas capturan las propiedades mínimas de una «masa total igual a 1» repartida sobre $S$. Todas las demás fórmulas de probabilidad (como $P(A^c) = 1 - P(A)$ o $P(A) <= 1$) se demuestran a partir de estos tres axiomas.
  ],
)

#ejemplo-bloque(
  "Definir y calcular probabilidades (juego de dardos)",
  origen: "Casella & Berger (2024), Ej. 1.2.5 — Class1.txt",
  [
    Considere el experimento de lanzar un dardo sobre un blanco circular de radio $r$ formado por una diana central y anillos concéntricos. Suponiendo que el dardo cae en cualquier punto del disco con igual probabilidad (sin salir del tablero), defina una función de probabilidad natural y verifique que cumple los axiomas de Kolmogorov.
  ],
  resolucion: [
    El espacio muestral es $S = {(x, y) in RR^2 : x^2 + y^2 <= r^2}$, de área total $pi r^2$. Para cualquier región medible $A subset S$, definimos:
    $
      P(A) = frac("área"(A), pi r^2).
    $
    Verificamos los tres axiomas:
    + El área es no negativa y $pi r^2 > 0$, luego $P(A) >= 0$.
    + $P(S) = (pi r^2) / (pi r^2) = 1$.
    + Si $A_1, A_2, dots$ son regiones disjuntas dos a dos, el área de su unión numerable es la suma de sus áreas, por lo que $P(union.big_(i=1)^infinity A_i) = sum_(i=1)^infinity P(A_i)$.

    Por ejemplo, si la diana central es un disco de radio $r_0 < r$, la probabilidad de acertarle es $r_0^2 / r^2$.
  ],
)

#teorema-bloque(
  "Probabilidad en espacios finitos o numerables",
  origen: "Casella & Berger (2024), Teo. 1.2.6 — Class1.txt",
  hipotesis: [
    - $S = {s_1, s_2, dots}$ es un espacio muestral finito o infinito numerable.
    - $Borel = part(S)$ es el conjunto de partes de $S$.
    - Se asignan números no negativos $p_1, p_2, dots$ tales que $p_i >= 0$ para todo $i$ y $sum_i p_i = 1$.
  ],
  enunciado: [
    La función $P$ definida para cualquier $A in Borel$ mediante
    $
      P(A) = sum_(s_i in A) p_i
    $
    (con la convención de que la suma vacía es $0$, es decir $P(emptyset) = 0$) es una función de probabilidad válida sobre $(S, Borel)$.
  ],
  idea: [
    Basta comprobar directamente los tres axiomas de Kolmogorov. Cada resultado individual ${s_i}$ funciona como un átomo de masa $p_i$, y al ser $S$ numerable, sumar sobre una unión disjunta de conjuntos equivale a reordenar una serie de términos no negativos (lo cual preserva la suma).
  ],
  demostracion: [
    + *No negatividad:* como $p_i >= 0$ para todo $i$, cualquier suma (finita o infinita) de los $p_i$ satisface $P(A) >= 0$.
    + *Normalización:* $P(S) = sum_(s_i in S) p_i = 1$ por hipótesis.
    + *Aditividad numerable:* sean $A_1, A_2, dots in Borel$ disjuntos dos a dos. Cada elemento $s_k in union.big_(j=1)^infinity A_j$ pertenece a un único $A_j$. Como todos los $p_k >= 0$, podemos reagrupar la serie absolutamente convergente sin alterar su valor:
      $
        P(union.big_(j=1)^infinity A_j)
        = sum_(s_k in union.big_j A_j) p_k
        = sum_(j=1)^infinity sum_(s_k in A_j) p_k
        = sum_(j=1)^infinity P(A_j).
      $
    Por lo tanto, $P$ cumple los tres axiomas de la Definición 1.2.4.
  ],
  aplicacion: [
    Justifica que en todo espacio discreto (como una moneda, un dado, o la distribución binomial/Poisson) alcanza con especificar las probabilidades individuales $p_i = P({s_i})$ (es decir, la función de probabilidad puntual). En el caso particular finito equiprobable ($p_i = 1 / abs(S)$), se recupera la regla de Laplace: $P(A) = abs(A) / abs(S)$.
  ],
)

#teorema-bloque(
  "Propiedades de la función de probabilidad (I)",
  origen: "Casella & Berger (2024), Teo. 1.2.8 — Class1.txt",
  hipotesis: [
    - $(S, Borel, P)$ es un espacio de probabilidad.
    - $A in Borel$ es un evento cualquiera.
  ],
  enunciado: [
    Se cumplen las siguientes propiedades:
    + $P(emptyset) = 0$.
    + $P(A) <= 1$.
    + $P(A^c) = 1 - P(A)$.
  ],
  idea: [
    Primero se deduce $P(emptyset) = 0$ escribiendo $emptyset$ como unión infinita de vacíos disjuntos y aplicando $sigma$-aditividad. Luego, con $P(emptyset) = 0$ queda garantizada la *aditividad finita*, y al descomponer $S = A union A^c$ (disjuntos) salen juntas las propiedades 3 y 2.
  ],
  demostracion: [
    + *Aditividad finita y $P(emptyset) = 0$:* considere la sucesión $A_i = emptyset$ para todo $i >= 1$. Son disjuntos dos a dos (pues $emptyset inter emptyset = emptyset$) y su unión es $emptyset$. Por $sigma$-aditividad:
      $
        P(emptyset) = sum_(i=1)^infinity P(emptyset).
      $
      Como $P(emptyset)$ es un número real no negativo, la única solución posible es $P(emptyset) = 0$. (En consecuencia, para dos eventos disjuntos $E_1, E_2$, tomando $E_3 = E_4 = dots = emptyset$ resulta $P(E_1 union E_2) = P(E_1) + P(E_2)$.)

    + *Complemento ($P(A^c) = 1 - P(A)$):* como $A$ y $A^c$ son disjuntos y $S = A union A^c$, por normalización y aditividad finita:
      $
        1 = P(S) = P(A union A^c) = P(A) + P(A^c) imp P(A^c) = 1 - P(A).
      $

    + *Cota superior ($P(A) <= 1$):* por no negatividad, $P(A^c) >= 0$. Reemplazando en $P(A) = 1 - P(A^c)$ se obtiene $P(A) <= 1$.
  ],
  aplicacion: [
    La regla del complemento $P(A^c) = 1 - P(A)$ simplifica drásticamente cálculos de «al menos uno» (por ejemplo, la paradoja del cumpleaños o tener al menos un hijo con ojos azules). También sirve como verificación rápida: si una cuenta da $P(A) > 1$ o $P(A) < 0$, hay un error.
  ],
)

#teorema-bloque(
  "Propiedades de la función de probabilidad (II)",
  origen: "Casella & Berger (2024), Teo. 1.2.9 — Class1.txt",
  hipotesis: [
    - $(S, Borel, P)$ es un espacio de probabilidad.
    - $A, B in Borel$ son dos eventos cualesquiera.
  ],
  enunciado: [
    Se cumplen las siguientes propiedades:
    + $P(B inter A^c) = P(B) - P(A inter B)$.
    + $P(A union B) = P(A) + P(B) - P(A inter B)$.
    + Si $A subset B$, entonces $P(A) <= P(B)$ (monotonía).
  ],
  idea: [
    La técnica estándar es *particionar en piezas disjuntas* usando la distributividad: separar $B$ en la parte que está en $A$ y la que está fuera de $A$, y separar $A union B$ en $A$ y la parte nueva de $B$ ($B inter A^c$).
  ],
  demostracion: [
    + Escribimos $B$ como unión disjunta:
      $
        B = B inter S = B inter (A union A^c) = (B inter A) union (B inter A^c).
      $
      Como $(B inter A) inter (B inter A^c) = emptyset$, por aditividad finita:
      $
        P(B) = P(A inter B) + P(B inter A^c) imp P(B inter A^c) = P(B) - P(A inter B).
      $

    + Escribimos $A union B = A union (B inter A^c)$. Ambos conjuntos son disjuntos pues $A inter (B inter A^c) = emptyset$. Aplicando aditividad finita y el ítem 1:
      $
        P(A union B) = P(A) + P(B inter A^c) = P(A) + P(B) - P(A inter B).
      $

    + Si $A subset B$, entonces $A inter B = A$. Por el ítem 1 y no negatividad de $P(B inter A^c)$:
      $
        0 <= P(B inter A^c) = P(B) - P(A inter B) = P(B) - P(A) imp P(A) <= P(B).
      $
  ],
  aplicacion: [
    El ítem 2 es el principio de inclusión–exclusión para dos eventos (evita contar dos veces la intersección $A inter B$). El ítem 3 (monotonía) se usa constantemente para acotar probabilidades difíciles comparándolas con eventos más grandes o más chicos más fáciles de calcular, y permite deducir la desigualdad de Bonferroni.
  ],
)
