#import "template.typ": *

#clase-header(
  2,
  "Desigualdades, conteo, probabilidad condicional e independencia",
  fuente: "Clases/Class2.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Secciones 1.2 y 1.3. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado).],
)

== Desigualdades y probabilidad total (Sección 1.2)

#ejemplo-bloque(
  "Desigualdad de Bonferroni (validez vs. utilidad)",
  origen: "Casella & Berger (2024), Ej. 1.2.10 — Class2.txt",
  [
    A partir del Teorema 1.2.9, deduzca una cota inferior para $P(A inter B)$ que valga para *cualesquiera* dos eventos $A$ y $B$. Compare su utilidad en dos casos:
    + $P(A) = P(B) = 0.1$,
    + $P(A) = P(B) = 0.95$.
  ],
  resolucion: [
    Por el Teorema 1.2.9 sabemos que $P(A union B) = P(A) + P(B) - P(A inter B)$, y por el Teorema 1.2.8, $P(A union B) <= 1$. Reordenando:
    $
      P(A inter B) = P(A) + P(B) - P(A union B) >= P(A) + P(B) - 1.
    $
    Esta es la *desigualdad de Bonferroni*. *Observación clave:* es un resultado muy fuerte porque *no pide ninguna hipótesis* sobre $A$ y $B$ (no tienen que ser independientes ni disjuntos). En términos de conjuntos, si dos subconjuntos son tan grandes que sus «masas» suman más que $1$, están obligados a superponerse al menos en el exceso $P(A) + P(B) - 1$.

    *Validez vs. utilidad:*
    + Si $P(A) = P(B) = 0.1$: la cota da $P(A inter B) >= 0.1 + 0.1 - 1 = -0.8$. Es *válida* (verdadera), pero *inútil*, porque ya sabíamos que $P(A inter B) >= 0$.
    + Si $P(A) = P(B) = 0.95$: la cota da $P(A inter B) >= 0.95 + 0.95 - 1 = 0.90$. Ahora es *muy útil*: garantiza que ambos eventos ocurren simultáneamente con al menos $90%$ de probabilidad, incluso sin conocer su dependencia.
  ],
)

#teorema-bloque(
  "Probabilidad total y desigualdad de Boole",
  origen: "Casella & Berger (2024), Teo. 1.2.11 — Class2.txt",
  hipotesis: [
    - $(S, Borel, P)$ es un espacio de probabilidad.
    - Para (a): $C_1, C_2, dots$ es una partición de $S$ (disjuntos dos a dos y $union.big_(i=1)^infinity C_i = S$), y $A in Borel$ es cualquier evento.
    - Para (b): $A_1, A_2, dots in Borel$ es cualquier sucesión de eventos (no necesariamente disjuntos).
  ],
  enunciado: [
    + *Ley de probabilidad total:*
      $
        P(A) = sum_(i=1)^infinity P(A inter C_i).
      $
    + *Desigualdad de Boole (subaditividad numerable):*
      $
        P(union.big_(i=1)^infinity A_i) <= sum_(i=1)^infinity P(A_i).
      $
  ],
  idea: [
    En ambos incisos el truco es transformar una expresión en una unión de conjuntos *disjuntos dos a dos* para poder aplicar el tercer axioma de Kolmogorov (sigma-aditividad). En (a), la partición ${C_i}$ ya «corta» a $A$ en rebanadas disjuntas. En (b), construimos una versión «disjuntizada» $A_i^* subset A_i$ quitando a cada $A_i$ todo lo que ya apareció en los conjuntos anteriores.
  ],
  demostracion: [
    + *(Probabilidad total):* como $union.big_(i=1)^infinity C_i = S$, por distributividad:
      $
        A = A inter S = A inter (union.big_(i=1)^infinity C_i) = union.big_(i=1)^infinity (A inter C_i).
      $
      Además, si $i != j$, entonces $(A inter C_i) inter (A inter C_j) = A inter (C_i inter C_j) = A inter emptyset = emptyset$, así que los conjuntos $A inter C_i$ son disjuntos dos a dos. Aplicando sigma-aditividad:
      $
        P(A) = sum_(i=1)^infinity P(A inter C_i).
      $

    + *(Desigualdad de Boole):* definimos recursivamente los eventos $A_1^*, A_2^*, dots$ como:
      $
        A_1^* = A_1, quad A_i^* = A_i inter (union.big_(k=1)^(i-1) A_k)^c quad "para " i >= 2.
      $
      Verificamos tres propiedades:
      - *Inclusión:* $A_i^* subset A_i$, por lo que $P(A_i^*) <= P(A_i)$ (monotonía, Teo. 1.2.9).
      - *Disjuntos dos a dos:* si $j < i$, entonces $A_j subset union.big_(k=1)^(i-1) A_k$, y como $A_i^* subset (union.big_(k=1)^(i-1) A_k)^c$, resulta $A_j^* inter A_i^* subset A_j inter A_i^* = emptyset$.
      - *Misma unión:* $union.big_(i=1)^infinity A_i^* = union.big_(i=1)^infinity A_i$ (todo elemento $x$ que está en algún $A_m$ pertenece al $A_i^*$ correspondiente al *primer* índice $i$ tal que $x in A_i$).

      Finalmente, aplicamos sigma-aditividad y monotonía:
      $
        P(union.big_(i=1)^infinity A_i)
        = P(union.big_(i=1)^infinity A_i^*)
        = sum_(i=1)^infinity P(A_i^*)
        <= sum_(i=1)^infinity P(A_i).
      $
  ],
  aplicacion: [
    La parte (a) permite descomponer un problema complejo en casos más simples (por ejemplo, según el tipo de usuario, moneda elegida o condición médica). La parte (b) acota la probabilidad de que ocurra *al menos un* evento (sin conocer las intersecciones) y es la base de la desigualdad de Bonferroni generalizada para comparaciones múltiples.
  ],
)

#ecuacion-bloque(
  "Ecuación 1.2.10: Desigualdad de Bonferroni generalizada",
  origen: "Casella & Berger (2024), Ec. 1.2.10 — Class2.txt",
  [
    Aplicando la desigualdad de Boole a los complementos $A_1^c, dots, A_n^c$ y usando las leyes de De Morgan:
    $
      P(inter.big_(i=1)^n A_i)
      = 1 - P((inter.big_(i=1)^n A_i)^c)
      = 1 - P(union.big_(i=1)^n A_i^c)
      >= 1 - sum_(i=1)^n P(A_i^c).
    $
  ],
  comentario: [
    Equivalentemente, $P(inter.big_(i=1)^n A_i) >= sum_(i=1)^n P(A_i) - (n - 1)$. Si hacemos $n$ tests de hipótesis simultáneos (o construimos $n$ intervalos de confianza) cada uno con nivel de error $alpha / n$, la probabilidad de cometer *al menos un* error tipo I queda acotada por $n dot (alpha / n) = alpha$ (corrección de Bonferroni, Clase 11).
  ],
)

== Técnicas de conteo (Sección 1.2)

#teorema-bloque(
  "Teorema Fundamental del Conteo",
  origen: "Casella & Berger (2024), Teo. 1.2.14 — Class2.txt",
  hipotesis: [
    - Una tarea se realiza en $k$ etapas (o partes) sucesivas.
    - La primera etapa puede efectuarse de $n_1$ maneras distintas.
    - Para cada elección de la primera etapa, la segunda puede efectuarse de $n_2$ maneras distintas; y así sucesivamente, la etapa $k$-ésima puede efectuarse de $n_k$ maneras distintas (independientemente de las elecciones previas).
  ],
  enunciado: [
    El número total de maneras de completar la tarea entera es el producto
    $
      n_1 dot n_2 dots.c n_k = product_(i=1)^k n_i.
    $
  ],
  idea: [
    Es el principio multiplicativo: si dibujamos un árbol de decisión, el nivel 1 tiene $n_1$ ramas, de cada una salen $n_2$ ramas (total $n_1 n_2$ hojas), y al cabo de $k$ niveles el número total de hojas es $n_1 n_2 dots.c n_k$.
  ],
  demostracion: [
    Por inducción sobre $k$:
    - *Caso base ($k = 2$):* las elecciones forman pares ordenados $(a_1, a_2)$ con $n_1$ opciones para $a_1$ y, para cada una, $n_2$ opciones para $a_2$. El cardinal del conjunto de pares es $sum_(i=1)^(n_1) n_2 = n_1 n_2$.
    - *Paso inductivo:* suponemos válido para $k - 1$ etapas (hay $N = n_1 dots.c n_(k-1)$ formas de completar las primeras $k - 1$ etapas). Cada una de esas $N$ formas puede combinarse con $n_k$ opciones para la etapa $k$. Por el caso base ($2$ bloques), el total es $N dot n_k = n_1 dots.c n_k$.
  ],
  aplicacion: [
    Es la piedra angular para contar el tamaño de espacios muestrales y eventos en experimentos finitos (patentes, contraseñas, secuencias de ADN, lanzamientos múltiples de monedas/dados y los cuatro casos básicos de conteo).
  ],
)

#definicion-bloque(
  "Operador factorial",
  origen: "Casella & Berger (2024), Def. 1.2.16 — Class2.txt",
  [
    Para un entero positivo $n$, el *factorial* de $n$, denotado $n!$, se define como:
    $
      n! = n (n - 1) (n - 2) dots.c 2 dot 1.
    $
    Por convención, se define $0! = 1$.
  ],
  intuicion: [
    $n!$ cuenta la cantidad de formas de ordenar (permutar) $n$ objetos distintos en una fila. La convención $0! = 1$ garantiza que la recurrencia $n! = n (n - 1)!$ valga en $n = 1$ y que las fórmulas combinatorias funcionen en los bordes.
  ],
)

#definicion-bloque(
  "Número combinatorio (coeficiente binomial)",
  origen: "Casella & Berger (2024), Def. 1.2.17 — Class2.txt",
  [
    Para enteros no negativos $n$ y $r$ tales que $0 <= r <= n$, el *número combinatorio* $comb(n, r)$ (leído «$n$ tomado de a $r$» o *«$n$ choose $r$»*) se define como:
    $
      comb(n, r) = frac(n!, r! (n - r)!).
    $
  ],
  intuicion: [
    Cuenta la cantidad de *subconjuntos* (sin importar el orden y sin repetición) de tamaño $r$ elegidos de un conjunto de $n$ elementos distintos. Se divide $n! / (n - r)!$ (selecciones ordenadas) por $r!$ (todas las permutaciones de los mismos $r$ elementos).
  ],
)

#ejemplo-bloque(
  "Los cuatro casos básicos de conteo (versiones del Loto)",
  origen: "Casella & Berger (2024), Sec. 1.2.2 — Class2.txt",
  [
    Un juego de Loto consiste en elegir $r = 6$ números de un conjunto de $n = 41$ números (${1, 2, dots, 41}$). Calcule cuántas jugadas posibles hay bajo las cuatro combinaciones de *con/sin orden* y *con/sin reposición*.
  ],
  resolucion: [
    + *Con orden y con reposición:* en cada una de las $6$ extracciones hay $41$ opciones. Total: $41^6 = 4 thin 750 thin 104 thin 241$.
    + *Con orden y sin reposición:* hay $41$ opciones para el primero, $40$ para el segundo, ..., $36$ para el sexto. Total:
      $
        frac(41!, (41 - 6)!) = 41 dot 40 dot 39 dot 38 dot 37 dot 36 = 3 thin 237 thin 399 thin 360.
      $
    + *Sin orden y sin reposición (Loto real):* dividimos el caso anterior por las $6! = 720$ formas de ordenar los $6$ números elegidos. Total:
      $
        comb(41, 6) = frac(41!, 6! 35!) = 4 thin 496 thin 388.
      $
    + *Sin orden y con reposición (multisets / «estrellas y barras»):* equivale a ubicar $r = 6$ marcas idénticas en $n = 41$ casillas, lo que se codifica con $6$ estrellas y $41 - 1 = 40$ barras separadoras. Total:
      $
        comb(41 + 6 - 1, 6) = comb(46, 6) = 9 thin 366 thin 819.
      $
  ],
)

#ecuacion-bloque(
  "Tabla 1.2.1: Resumen de los cuatro casos básicos de conteo",
  origen: "Casella & Berger (2024), Tabla 1.2.1 — Class2.txt",
  [
    Cantidad de formas de elegir $r$ objetos a partir de $n$ objetos distintos:
    #v(0.25em)
    #align(center)[
      #table(
        columns: (auto, auto, auto),
        align: (left, center, center),
        fill: (_, y) => if y == 0 { color-fondo-ej },
        [], [*Sin reposición*], [*Con reposición*],
        [*Con orden*], [$frac(n!, (n - r)!)$], [$n^r$],
        [*Sin orden*], [$comb(n, r)$], [$comb(n + r - 1, r)$],
      )
    ]
  ],
)

== Probabilidad condicional y regla de Bayes (Sección 1.3)

#ejemplo-bloque(
  "Intuición de la probabilidad condicional (cuatro ases)",
  origen: "Casella & Berger (2024), Ej. 1.3.1 — Class2.txt",
  [
    Se reparten 4 cartas de la parte superior de un mazo estándar bien mezclado de 52 cartas. ¿Cómo cambia la probabilidad de que la carta siguiente sea un as a medida que vamos viendo que las cartas anteriores fueron ases?
  ],
  resolucion: [
    Al principio, la probabilidad de que la primera carta sea un as es $4/52$. Si nos informan que efectivamente salió un as, el espacio muestral se *actualiza* a las $51$ cartas restantes, de las cuales quedan $3$ ases; por lo tanto, la probabilidad de que la segunda también sea un as pasa a $3/51$. De manera análoga, si las dos primeras fueron ases, la tercera es as con probabilidad $2/50$, y la cuarta con $1/49$.

    Intuitivamente, saber que ocurrió un evento $B$ *descarta* los resultados fuera de $B$ y reescala las probabilidades sobre el nuevo universo $B$ para que vuelvan a sumar $1$.
  ],
)

#definicion-bloque(
  "Probabilidad condicional",
  origen: "Casella & Berger (2024), Def. 1.3.2 — Class2.txt",
  [
    Si $A$ y $B$ son eventos de un espacio muestral $S$ y $P(B) > 0$, entonces la *probabilidad condicional de $A$ dado $B$*, denotada $P(A given B)$, se define como:
    $
      P(A given B) = frac(P(A inter B), P(B)).
    $
  ],
  intuicion: [
    Fijado $B$ con $P(B) > 0$, la función $A arrow.r.bar P(A given B)$ satisface los tres axiomas de Kolmogorov (es una nueva función de probabilidad con $P(B given B) = 1$). El denominador $P(B)$ renormaliza la masa de probabilidad al universo restringido $B$.
  ],
)

#ejemplo-bloque(
  "Cálculo formal de probabilidad condicional (continuación del Ej. 1.3.1)",
  origen: "Casella & Berger (2024), Ej. 1.3.3 — Class2.txt",
  [
    Formalice mediante la Definición 1.3.2 la diferencia entre saber una condición general y una específica al recibir una mano de cartas (por ejemplo, compare la probabilidad de que una mano de 2 cartas tenga *dos ases* dado que «tiene al menos un as» frente a dado que «tiene el as de picas», y note cómo esto se conecta con definir con precisión el evento condicionante).
  ],
  resolucion: [
    Definimos los eventos sobre el espacio de $comb(52, 2) = 1326$ manos equiprobables:
    - $A$: «la mano tiene 2 ases», con $abs(A) = comb(4, 2) = 6$.
    - $B_1$: «la mano tiene al menos un as», con $abs(B_1) = 1326 - comb(48, 2) = 1326 - 1128 = 198$.
    - $B_2$: «la mano tiene el as de picas», con $abs(B_2) = comb(51, 1) = 51$.

    Calculamos ambas condicionales con $P(A given B) = P(A inter B) / P(B)$:
    - Como $A subset B_1$, $P(A inter B_1) = 6 / 1326$, luego:
      $
        P(A given B_1) = frac(6 / 1326, 198 / 1326) = frac(6, 198) = frac(1, 33) approx 0.0303.
      $
    - Como $A inter B_2$ consiste en el as de picas más uno de los otros $3$ ases ($abs(A inter B_2) = 3$):
      $
        P(A given B_2) = frac(3 / 1326, 51 / 1326) = frac(3, 51) = frac(1, 17) approx 0.0588.
      $
    Saber que la mano contiene el *as de picas* casi duplica la probabilidad respecto de saber solo que tiene *al menos un as*. Definir correctamente el evento condicionante evita confundir ambos casos.
  ],
)

#ejemplo-bloque(
  "Los tres prisioneros",
  origen: "Casella & Berger (2024), Ej. 1.3.4 — Class2.txt",
  [
    Tres prisioneros $A$, $B$ y $C$ están condenados; el gobernador indultará a *uno* elegido al azar (probabilidad $1/3$ cada uno). El prisionero $A$ le pide al guardia que le diga el nombre de *uno* de los otros dos que *será ejecutado* (si $A$ es el indultado, el guardia elige entre $B$ y $C$ tirando una moneda equilibrada). El guardia responde: «$B$ será ejecutado». $A$ se alegra pensando que su probabilidad de salvarse subió de $1/3$ a $1/2$. ¿Tiene razón?
  ],
  resolucion: [
    *No tiene razón.* Definimos cuidadosamente los eventos:
    - $A$: «$A$ es indultado», $B$: «$B$ es indultado», $C$: «$C$ es indultado», cada uno con probabilidad $1/3$.
    - $G_B$: «el guardia responde que $B$ será ejecutado».

    Las probabilidades condicionales de la respuesta del guardia son:
    - $P(G_B given A) = 1/2$ (el guardia elige al azar entre $B$ y $C$).
    - $P(G_B given B) = 0$ (no puede decir que $B$ será ejecutado si $B$ es indultado).
    - $P(G_B given C) = 1$ (el único otro que será ejecutado es $B$).

    Por probabilidad total:
    $
      P(G_B) = frac(1, 2) dot frac(1, 3) + 0 dot frac(1, 3) + 1 dot frac(1, 3) = frac(1, 6) + frac(1, 3) = frac(1, 2).
    $
    Por definición de probabilidad condicional (Bayes):
    $
      P(A given G_B) = frac(P(G_B given A) P(A), P(G_B)) = frac((1/2)(1/3), 1/2) = frac(1, 3).
    $
    En cambio, $P(C given G_B) = 2/3$. La confusión de $A$ fue condicionar al evento «$B$ no es indultado» ($B^c$, donde sí da $1/2$) en lugar de al evento real $G_B$ («el guardia *eligió* nombrar a $B$»).
  ],
)

#ecuacion-bloque(
  "Ecuaciones 1.3.3 y 1.3.4: Regla del producto y probabilidad total condicional",
  origen: "Casella & Berger (2024), Ecs. 1.3.3–1.3.4 — Class2.txt",
  [
    - *Ec. 1.3.3 (regla del producto):* si $P(B) > 0$, entonces $P(A inter B) = P(A given B) P(B)$.
    - *Ec. 1.3.4 (simetría):* si $P(A) > 0$ y $P(B) > 0$, entonces
      $
        P(A inter B) = P(A given B) P(B) = P(B given A) P(A).
      $
    - *Probabilidad total en forma condicional:* si ${C_i}$ es una partición de $S$ con $P(C_i) > 0$, sustituyendo en el Teo. 1.2.11(a):
      $
        P(A) = sum_(i=1)^infinity P(A given C_i) P(C_i).
      $
  ],
)

#ecuacion-bloque(
  "Ecuación 1.3.5: Regla de Bayes (dos eventos)",
  origen: "Casella & Berger (2024), Ec. 1.3.5 — Class2.txt",
  [
    Si $P(A) > 0$ y $P(B) > 0$, despejando de la Ec. 1.3.4:
    $
      P(A given B) = frac(P(B given A) P(A), P(B)).
    $
  ],
  comentario: [
    Permite «invertir» el condicionamiento: pasar de $P(B given A)$ (por ejemplo, probabilidad de test positivo dado enfermo) a $P(A given B)$ (probabilidad de estar enfermo dado test positivo).
  ],
)

#teorema-bloque(
  "Regla de Bayes generalizada",
  origen: "Casella & Berger (2024), Teo. 1.3.5 — Class2.txt",
  hipotesis: [
    - $(S, Borel, P)$ es un espacio de probabilidad.
    - $A_1, A_2, dots$ es una partición de $S$ (finita o numerable) con $P(A_i) > 0$.
    - $B in Borel$ es un evento cualquiera con $P(B) > 0$.
  ],
  enunciado: [
    Para cada índice $i = 1, 2, dots$:
    $
      P(A_i given B) = frac(P(B given A_i) P(A_i), sum_(j=1)^infinity P(B given A_j) P(A_j)).
    $
  ],
  idea: [
    Se combina la definición de probabilidad condicional, la regla del producto en el numerador y la ley de probabilidad total en el denominador.
  ],
  demostracion: [
    Como $P(B) > 0$, por definición de probabilidad condicional:
    $
      P(A_i given B) = frac(P(A_i inter B), P(B)).
    $
    En el numerador aplicamos la Ec. 1.3.4: $P(A_i inter B) = P(B given A_i) P(A_i)$. En el denominador, como $A_1, A_2, dots$ particionan $S$, aplicamos el Teorema 1.2.11(a) junto con la Ec. 1.3.4:
    $
      P(B) = sum_(j=1)^infinity P(B inter A_j) = sum_(j=1)^infinity P(B given A_j) P(A_j).
    $
    Sustituyendo ambas expresiones se obtiene el resultado.
  ],
  aplicacion: [
    Fundamental en diagnóstico médico, filtros de spam, los tres prisioneros (Ej. 1.3.4) y, en la Clase 19, en toda la *inferencia bayesiana* (donde $P(A_i)$ es el *prior*, $P(B given A_i)$ la verosimilitud y $P(A_i given B)$ el *posterior*).
  ],
)

== Independencia estadística (Sección 1.3)

#definicion-bloque(
  "Eventos estadísticamente independientes",
  origen: "Casella & Berger (2024), Def. 1.3.7 — Class2.txt",
  [
    Dos eventos $A$ y $B$ son *estadísticamente independientes* si:
    $
      P(A inter B) = P(A) P(B).
    $
  ],
  intuicion: [
    La definición es completamente *simétrica* en $A$ y $B$, y vale incluso si $P(A) = 0$ o $P(B) = 0$. Cuando $P(B) > 0$, equivale a $P(A given B) = P(A)$: saber que ocurrió $B$ no altera la probabilidad de $A$.
  ],
)

#teorema-bloque(
  "Independencia y complementos",
  origen: "Casella & Berger (2024), Teo. 1.3.9 — Class2.txt",
  hipotesis: [
    - $(S, Borel, P)$ es un espacio de probabilidad.
    - $A$ y $B$ son eventos estadísticamente independientes, es decir $P(A inter B) = P(A) P(B)$.
  ],
  enunciado: [
    Entonces también son independientes los siguientes pares de eventos:
    + $A$ y $B^c$,
    + $A^c$ y $B$,
    + $A^c$ y $B^c$.
  ],
  idea: [
    Si la ocurrencia de $A$ no da información sobre $B$, tampoco da información sobre la *no ocurrencia* de $B$. Algebraicamente, usamos la identidad $P(A inter B^c) = P(A) - P(A inter B)$ del Teo. 1.2.9 y sacamos factor común $P(A)$.
  ],
  demostracion: [
    + *Independencia de $A$ y $B^c$:* por el Teo. 1.2.9(1), la independencia de $A$ y $B$, y el Teo. 1.2.8(3):
      $
        P(A inter B^c)
        = P(A) - P(A inter B)
        = P(A) - P(A) P(B)
        = P(A) (1 - P(B))
        = P(A) P(B^c).
      $
    + *Independencia de $A^c$ y $B$:* idéntico al ítem 1 intercambiando los roles de $A$ y $B$.
    + *Independencia de $A^c$ y $B^c$:* por el ítem 1, $A$ y $B^c$ son independientes. Aplicando el ítem 2 al par $(A, B^c)$, resulta inmediatamente que $A^c$ y $B^c$ son independientes:
      $
        P(A^c inter B^c) = P(A^c) P(B^c).
      $
  ],
  aplicacion: [
    Justifica que en una sucesión de ensayos independientes (como lanzamientos de moneda o una muestra aleatoria de pacientes), podamos multiplicar tanto las probabilidades de éxito como las de fracaso (esencial para deducir la distribución binomial y la geométrica).
  ],
)

#ejemplo-bloque(
  "Triple intersección no implica independencia mutua",
  origen: "Casella & Berger (2024), Ej. 1.3.10 — Class2.txt",
  [
    Muestre que para tres eventos $A, B, C$, *no alcanza* con que $P(A inter B inter C) = P(A) P(B) P(C)$ para garantizar que sean independientes de a pares.
  ],
  resolucion: [
    Sea $S = {1, 2, 3, 4, 5, 6, 7, 8}$ un espacio muestral equiprobable (cada resultado tiene probabilidad $1/8$), y considere los tres eventos:
    $
      A = {1, 2, 3, 4}, quad B = {1, 2, 3, 5}, quad C = {1, 6, 7, 8}.
    $
    - Sus probabilidades individuales son $P(A) = P(B) = P(C) = 4 / 8 = 1 / 2$.
    - La triple intersección es $A inter B inter C = {1}$, por lo que:
      $
        P(A inter B inter C) = frac(1, 8) = frac(1, 2) dot frac(1, 2) dot frac(1, 2) = P(A) P(B) P(C).
      $
    - Sin embargo, $A inter B = {1, 2, 3}$, cuya probabilidad es:
      $
        P(A inter B) = frac(3, 8) != frac(1, 4) = P(A) P(B).
      $
    Así, se cumple la factorización de la triple intersección, pero $A$ y $B$ *no* son independientes (tampoco $A$ con $C$ ni $B$ con $C$).
  ],
)

#ejemplo-bloque(
  "Independencia de a pares no implica independencia mutua",
  origen: "Casella & Berger (2024), Ej. 1.3.11 — Class2.txt",
  [
    Se lanzan dos monedas equilibradas e independientes: $S = {"HH", "HT", "TH", "TT"}$ (cada resultado con probabilidad $1/4$). Defina:
    - $A$: la primera moneda sale cara (${"HH", "HT"}$).
    - $B$: la segunda moneda sale cara (${"HH", "TH"}$).
    - $C$: ambas monedas muestran el mismo resultado (${"HH", "TT"}$).
    Verifique que son independientes de a pares, pero no mutuamente independientes.
  ],
  resolucion: [
    - $P(A) = P(B) = P(C) = 2/4 = 1/2$.
    - Intersecciones de a pares:
      $A inter B = {"HH"}$, $A inter C = {"HH"}$, $B inter C = {"HH"}$, todas con probabilidad $1/4 = (1/2)(1/2)$. Luego $(A, B)$, $(A, C)$ y $(B, C)$ son *independientes de a pares*.
    - Triple intersección: $A inter B inter C = {"HH"}$, cuya probabilidad es
      $
        P(A inter B inter C) = frac(1, 4) != frac(1, 8) = P(A) P(B) P(C).
      $
    Intuitivamente, conocer *solo* $A$ no dice nada sobre $C$, pero conocer $A$ *y* $B$ juntos determina $C$ con certeza.
  ],
)

#definicion-bloque(
  "Independencia mutua (colección arbitraria)",
  origen: "Casella & Berger (2024), Def. 1.3.12 — Class2.txt",
  [
    Una colección de eventos $A_1, dots, A_n$ se dice *mutuamente independiente* si para *toda* subcolección de índices $1 <= i_1 < i_2 < dots.c < i_k <= n$ (con $2 <= k <= n$) se cumple:
    $
      P(inter.big_(j=1)^k A_(i_j)) = product_(j=1)^k P(A_(i_j)).
    $
    *(Para $n$ eventos, esto exige verificar $2^n - n - 1$ ecuaciones.)*
  ],
  intuicion: [
    Los Ejemplos 1.3.10 y 1.3.11 muestran por qué hacen falta *todas* las subcolecciones: ni la intersección total sola ni los pares solos alcanzan. Cuando decimos que los eventos de un modelo son «independientes» sin más aclaración, siempre nos referimos a independencia mutua.
  ],
)
