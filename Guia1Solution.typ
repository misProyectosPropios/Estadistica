#import "template.typ": *

#show: guia.with(
  numero: 1,
  titulo: "Probabilidad",
)

#ejercicio(
  titulo: [[Casella Berger 2024 (1.1)]],
  [
    Para cada uno de los siguientes experimentos, describa el espacio muestral:
    #incisos(numbering: "1.")[
      + Lanzar una moneda cuatro veces.
      + Contar el número de hojas dañadas en una planta.
      + Medir la vida útil (en horas) de una lamparita de una determinada marca.
      + Medir el peso de ratas de 10 días de vida.
      + Registrar la proporción de defectuosos en un cargamento de componentes electrónicos.
      + Lanzar una moneda hasta obtener una cara.
    ]
  ],
  [
    El espacio muestral de cada uno sería:
    #incisos(numbering: "1.")[
      + {H, T}^
      + $NN_{>= 0}$
      + $RR_{>= 0}$
      + $RR_{>= 0}$
      + $[0, 1]$
      + $NN_{>= 1}$
    ]
  ],
)

#ejercicio(
  titulo: [[MEFE 2024 (guía 1, 7)]],
  [
    ¿Cuándo es más probable obtener al menos un as de espadas? Decida el espacio muestral e identifique los eventos mencionados. Considere mazos de truco de 40 cartas.
    #incisos(numbering: "a)")[
      + Al extraer dos cartas de un mismo mazo.
      + Al extraer dos cartas de dos mazos mezclados.
      + Al extraerlas de dos mazos separados, una carta de cada mazo.
    ]
  ],
  [
    El espacio muestral de cada uno sería:
    #incisos(numbering: "a)")[
      + $S = { {c_1, c_2} : c_1, c_2 in M and c_1 != c_2 }$
      + Dado $M_1 = M times {1}$ y $M_2 = M times {2}$, entonces $S = { {c_1, c_2} : c_1, c_2 in (M_1 union M_2) and c_1 != c_2 }$
      + $S = { (c_1, c_2) : c_1 in M_1 and c_2 in M_2 }$
    ]

    Por lo que, cada uno tardaría
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.5)]],
  [
    Suponga que lanzamos una moneda equilibrada hasta obtener exactamente dos caras. Describa con precisión el espacio muestral $S$. ¿Cuál es la probabilidad de que se necesiten exactamente $k$ lanzamientos?
  ],
  [

    (casi como la serie geometríca)
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.13)]],
  [
    Se lanza una moneda equilibrada repetidamente hasta que aparece al menos una cara y una cruz.
    #incisos(numbering: "a)")[
      + Describa el espacio muestral $S$.
      + ¿Cuál es la probabilidad de que se necesiten exactamente tres lanzamientos?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Un servidor debe repartir 10 _queries_ idénticas entre 4 procesos (un proceso puede recibir 0, varias o incluso todas las unidades). Suponga que los repartos del inciso son todos igualmente probables.
    #incisos(numbering: "(a)")[
      + Describa y cuantifique el espacio muestral.
      + ¿Cuál es la probabilidad de que un proceso particular (por ejemplo, el proceso 1) no reciba ninguna unidad?
      + Otro servidor elige asignar 1 query mínimo por proceso. ¿Cuál es la probabilidad de que el proceso 2 reciba 6 queries en total?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [(La paradoja del cumpleaños)],
  [
    En un grupo de $n$ personas queremos calcular la probabilidad de que todas tengan cumpleaños distintos (ignorar años bisiestos, asumir los 365 días del año equiprobables e independientes entre personas).
    #incisos(numbering: "(a)")[
      + Plantee el espacio muestral y describa el evento de interés.
      + Calcule la probabilidad del evento $P("al menos dos personas comparten cumpleaños")$.
      + Encuentre el menor $n$ tal que $P("al menos dos personas comparten cumpleaños")$ supere $0.5$. ¿Le sorprende el resultado?
      + (Computacional) Verifique su resultado exacto simulando $n$ personas con cumpleaños uniformes en ${1, dots, 365}$, repitiendo el experimento muchas veces (mínimo $10.000$ repeticiones) y calculando la frecuencia relativa de coincidencias.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Un laboratorio tiene 5 lenguajes disponibles: Python (P), C, Java (J), Rust (R) y Go (G). Se arma un kit de 3 lenguajes para el programa del curso, elegido *al azar y de forma uniforme* entre todos los kits posibles (sin importar el orden, sin repetir lenguaje dentro del kit).
    #incisos(numbering: "(a)")[
      + Defina el espacio muestral $S$ y calcule $abs(S)$.
      + Sea $A$ el evento “el kit incluye Python”. Calcule $P(A)$.
      + Sea $B$ el evento “el kit no incluye ni Rust ni Go”. Calcule $P(B)$.
      + Calcule $P(A inter B)$ y decida si $A$ y $B$ son independientes.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [(inspirado en #link("https://www.youtube.com/watch?v=ZyDktXm6v-s&t=2205s")[`https://www.youtube.com/watch?v=ZyDktXm6v-s&t=2205s`])],
  [
    Suponga que tira un dado. Considere el evento $A$, que consiste en obtener un número menor que 5, y el evento $B$, que consiste en obtener un número par.
    #incisos(numbering: "a)")[
      + ¿Son independientes estos eventos? (¿Cómo podrían serlo si dependen del mismo lanzamiento de un dado?). Demuestre su conclusión utilizando la definición de independencia.
      + ¿Cambiaría su respuesta si $A$ consistiera en obtener un número menor que 6?
    ]
  ],
  [
    Consideramos un dado equilibrado, con espacio muestral equiprobable $S = {1, 2, 3, 4, 5, 6}$.

    #incisos(numbering: "a)")[
      + Definimos los eventos:
        $
          A = {1, 2, 3, 4}, quad B = {2, 4, 6}, quad A inter B = {2, 4}.
        $
        Sus probabilidades son:
        $
          P(A) = 4 / 6 = 2 / 3, quad P(B) = 3 / 6 = 1 / 2, quad P(A inter B) = 2 / 6 = 1 / 3.
        $
        Por definición, $A$ y $B$ son independientes si y solo si $P(A inter B) = P(A) P(B)$. Verificamos:
        $
          P(A) P(B) = 2 / 3 dot 1 / 2 = 1 / 3 = P(A inter B).
        $
        (De forma equivalente, como $P(B) > 0$, se cumple $P(A given B) = frac(P(A inter B), P(B)) = frac(2/6, 3/6) = 2 / 3 = P(A)$.)

        *Conclusión:* *sí, $A$ y $B$ son independientes.*

        *¿Cómo pueden ser independientes si provienen del mismo lanzamiento?* La independencia estadística no requiere experimentos físicos separados, sino que la ocurrencia de un evento no aporte información sobre la probabilidad del otro. En todo el dado, $4$ de los $6$ resultados ($2/3$) son menores que $5$; si nos restringimos a los números pares ($B = {2, 4, 6}$), exactamente $2$ de los $3$ resultados ($2/3$) también son menores que $5$. Como la proporción no cambia, saber que salió par no modifica la probabilidad de obtener un número menor que $5$.

      + *Sí, cambia la respuesta: dejan de ser independientes.*

        Sea ahora $A' = {1, 2, 3, 4, 5}$. Al agregar el resultado $5$ (que es impar), aumenta $P(A')$ pero la intersección con $B$ no cambia:
        $
          P(A') = 5 / 6, quad A' inter B = {2, 4} imp P(A' inter B) = 2 / 6 = 1 / 3.
        $
        Verificando la definición de independencia:
        $
          P(A') P(B) = 5 / 6 dot 1 / 2 = 5 / 12 != 4 / 12 = 1 / 3 = P(A' inter B).
        $
        (Equivalentemente, $P(A' given B) = 2 / 3 != 5 / 6 = P(A')$.) Por lo tanto, $A'$ y $B$ *no son independientes*: saber que el resultado es par reduce la probabilidad de que sea menor que $6$ (de $5/6$ a $2/3$).
    ]
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.11)]],
  [
    Suponga que $A$ y $B$ son eventos independientes. Demuestre que entonces $A^c$ y $B^c$ también son independientes. (Para orientarse puede ver una demostración similar en Casella & Berger 2024, teorema 1.3.9.)
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.15)]],
  [
    Suponga que la probabilidad de que un niño tenga ojos azules es $1/4$, y que los niños son independientes entre sí. Considere una familia con 3 hijos.
    #incisos(numbering: "a)")[
      + Si se sabe que al menos uno tiene ojos azules, ¿cuál es la probabilidad de que al menos dos tengan ojos azules?
      + Si se sabe que el menor tiene ojos azules, ¿cuál es la probabilidad de que al menos dos tengan ojos azules?
    ]
  ],
  [
    Consideramos el espacio muestral de tuplas ordenadas (de mayor a menor):
    $
      S = {0, 1}^3 = {(x_1, x_2, x_3) : x_i in {0, 1}},
    $
    donde $x_i = 1$ indica que el $i$-ésimo hijo tiene ojos azules (probabilidad $1/4$) y $x_i = 0$ que no los tiene (probabilidad $3/4$). Como los hijos son independientes, cada tupla con $k$ unos y $3 - k$ ceros tiene probabilidad $(1/4)^k (3/4)^(3-k)$.

    #incisos(numbering: "a)")[
      + Definimos los eventos:
        - $B$: «al menos uno de los tres hijos tiene ojos azules» ($S without {(0, 0, 0)}$).
        - $C$: «al menos dos de los tres hijos tienen ojos azules» (${(1, 1, 0), (1, 0, 1), (0, 1, 1), (1, 1, 1)}$).

        Notamos que $C subset.eq B$ (si al menos dos tienen ojos azules, necesariamente al menos uno los tiene), por lo que $C inter B = C$. Así:
        $
          P(C given B) = frac(P(C inter B), P(B)) = frac(P(C), P(B)).
        $
        Calculamos cada probabilidad:
        - Para $B$, usando el complemento $B^c = {(0, 0, 0)}$ («ninguno tiene ojos azules»):
          $
            P(B) = 1 - P(B^c) = 1 - (frac(3, 4))^3 = 1 - frac(27, 64) = frac(37, 64).
          $
        - Para $C$, sumando las 3 tuplas con exactamente dos hijos de ojos azules y la tupla con los tres:
          $
            P(C) = 3 dot (frac(1, 4))^2 (frac(3, 4)) + (frac(1, 4))^3 = frac(9, 64) + frac(1, 64) = frac(10, 64).
          $
        Finalmente:
        $
          P(C given B) = frac(10 / 64, 37 / 64) = frac(10, 37) approx 0.2703.
        $

      + // Completar inciso b) aquí
    ]
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.10)]],
  [
    El problema de Monty Hall. Un premio se coloca al azar detrás de una de tres puertas. Usted elige una de ellas (digamos, para fijar ideas, que siempre elige la puerta 1). Luego, Monty Hall abre una de las otras dos puertas y muestra que está vacía. A continuación le ofrece la posibilidad de quedarse con su elección o cambiar a la otra puerta que quedó cerrada. ¿Conviene cambiar? La intuición suele decir que no importa, pero la respuesta correcta es que sí: conviene cambiar. Demuéstrelo formalmente. Le será útil especificar cuidadosamente el espacio muestral y los eventos involucrados. Por ejemplo:
    $ S = {(omega_P, omega_M) : omega_X in {1, 2, 3}}, $
    donde $omega_P$ representa la puerta donde está el premio y $omega_M$ la puerta que abre Monty#footnote[Hágale caso a Adrián Paenza y dése un tiempo para pensarlo. Luego vaya a disfrutar de su explicación en “Matemática… ¿estás ahí?”, el primer libro de su famosa serie y que puede bajarse gratuitamente desde #link("https://cms.dm.uba.ar/material/paenza/libro1/matematicaEstasAhi.pdf")[`https://cms.dm.uba.ar/material/paenza/libro1/matematicaEstasAhi.pdf`]].
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.12)]],
  [
    Hay tres cartas ocultas. Una es verde de ambos lados, otra es roja de ambos lados, y la tercera es verde de un lado y roja del otro. Se elige una carta al azar y se observa un lado (también elegido al azar).
    #incisos(numbering: "a)")[
      + Si el lado observado es verde, ¿cuál es la probabilidad de que el otro lado también sea verde? Mucha gente responde intuitivamente $1/2$. Demuestre que la respuesta correcta es $2/3$.
      + Si se elige nuevamente un lado al azar de la carta extraída, ¿cuál es la probabilidad de que sea otra vez verde?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (1.35)]],
  [
    Demuestre que si $P(dot)$ es una función de probabilidad y $B$ es un conjunto con $P(B) > 0$ entonces $P(dot given B)$ también satisface los axiomas de la probabilidad.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.17)]],
  [
    Pruebe que $P(A inter B inter C) = P(A given B inter C) dot P(B given C) dot P(C)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.18)]],
  [
    Suponga que $k$ eventos forman una partición del espacio muestral $S$, es decir, son disjuntos entre sí y su unión cubre todo el espacio. Si $P(B) > 0$, demuestre que si $P(A_1 given B) < P(A_1)$ entonces debe existir algún $i = 2, dots, k$ tal que $P(A_i given B) > P(A_i)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[MEFE 2024 (guía 1, 18)]],
  [
    Un análisis de sangre permite detectar una cierta enfermedad. El análisis detecta correctamente la presencia de la enfermedad en el $97\%$ de los casos, pero da un falso positivo en $0.4\%$ de los casos en pacientes sanos. Se sabe que el $0.5\%$ de la población sufre esta enfermedad. ¿Cuál es la probabilidad que una persona esté realmente enferma cuando el test le da positivo?
  ],
  [
    Definimos los eventos para una persona elegida al azar de la población:
    - $E$: la persona padece la enfermedad ($E^c$: la persona está sana).
    - $T$: el análisis de sangre da resultado positivo ($T^c$: da resultado negativo).

    A partir del enunciado tenemos los siguientes datos:
    $
      P(E) = 0.005, quad P(E^c) = 1 - P(E) = 0.995, \
      P(T given E) = 0.97, quad P(T given E^c) = 0.004.
    $

    Queremos hallar $P(E given T)$. Por el Teorema de Bayes y la Ley de Probabilidad Total sobre la partición ${E, E^c}$:
    $
      P(E given T)
      = (P(T given E) P(E)) / P(T)
      = (P(T given E) P(E)) / (P(T given E) P(E) + P(T given E^c) P(E^c)).
    $

    Reemplazando los valores numéricos:
    $
      P(E given T)
      = (0.97 dot 0.005) / (0.97 dot 0.005 + 0.004 dot 0.995)
      = 0.00485 / (0.00485 + 0.00398)
      = 0.00485 / 0.00883
      = 485 / 883
      approx 0.5493.
    $

    #respuesta[
      La probabilidad de que una persona esté realmente enferma dado que el test dio positivo es $485 / 883 approx 0.5493$ ($54.93%$).
    ]
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.19)]],
  [
    El $30\%$ de los usuarios de PC usan Mac, el $50\%$ usan Windows y el $20\%$ usan Linux. Suponga que el $65\%$ de los usuarios de Mac, el $82\%$ de los de Windows y el $5\%$ de los de Linux contrajeron un virus. Se elige una persona al azar y se sabe que su sistema fue infectado. ¿Cuál es la probabilidad de que use Windows?
  ],
  [
    Definimos los eventos:
    - $W$: «el usuario usa Windows», con $P(W) = 0.50$ y $P(I given W) = 0.82$.
    - $M$: «el usuario usa Mac», con $P(M) = 0.30$ y $P(I given M) = 0.65$.
    - $L$: «el usuario usa Linux», con $P(L) = 0.20$ y $P(I given L) = 0.05$.
    - $I$: «el sistema del usuario fue infectado».

    Como ${W, M, L}$ forman una partición del espacio muestral, por el teorema de probabilidad total:
    $
      P(I) & = P(I given W) P(W) + P(I given M) P(M) + P(I given L) P(L) \
           & = 0.82 dot 0.50 + 0.65 dot 0.30 + 0.05 dot 0.20 \
           & = 0.41 + 0.195 + 0.01 = 0.615.
    $

    Aplicando el teorema de Bayes para hallar $P(W given I)$:
    $
      P(W given I) = frac(P(I given W) P(W), P(I)) = frac(0.41, 0.615) = frac(410, 615) = frac(2, 3) approx 0.6667.
    $

    #respuesta[
      La probabilidad de que el usuario infectado use Windows es $2 / 3 approx 0.6667$ ($66.67%$).
    ]
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.20)]],
  [
    Una caja contiene cinco monedas, cada una con distinta probabilidad de salir cara ($p_1 = 0$, $p_2 = 1/4$, $p_3 = 1/2$, $p_4 = 3/4$, $p_5 = 1$). Denotemos por $H$ el evento “sale cara” y por $C_i$ el evento “se elige la moneda $i$”.
    #incisos(numbering: "a)")[
      + Se elige una moneda al azar y se lanza. Sabiendo que salió cara, calcule $P(C_i given H)$ para $i = 1, dots, 5$.
      + Se lanza la misma moneda nuevamente. ¿Cuál es la probabilidad de que vuelva a salir cara? Es decir, calcule $P(H_2 given H_1)$, donde $H_j$ denota “cara en el lanzamiento $j$”.
      + Ahora suponga que el experimento consiste en lanzar la moneda seleccionada hasta que salga cara. Calcule $P(C_i given B_4)$, donde $B_4$ denota “la primera cara ocurre en el lanzamiento 4”.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEstad 2024 (guía 1, 10)]],
  [
    Un estudio sobre la relación entre nivel de ingresos ($A = "alto"$, $M = "medio"$, $B = "bajo"$) y la preferencia por una de las tres grandes marcas de automóviles ($Y, W, Z$) da como resultado la siguiente tabla de probabilidades conjuntas:

    #align(center)[
      #table(
        columns: 5,
        align: center,
        [], [*B*], [*M*], [*A*], [*Total*],
        [*Y*], [0.10], [0.13], [0.02], [0.25],
        [*W*], [0.20], [0.12], [0.08], [0.40],
        [*Z*], [0.10], [0.15], [0.10], [0.35],
        [*Total*], [0.40], [0.40], [0.20], [1.00],
      )
    ]

    Esta tabla muestra por ejemplo que:
    - $P("ingreso bajo y preferencia Y") = P(B inter Y) = 0.10$
    - $P("ingreso bajo") = P(B) = 0.40$
    - $P("preferencia Y") = P(Y) = 0.25$

    #incisos(numbering: "a)")[
      + En base a esta tabla calcular las siguientes probabilidades condicionales: $P(W given A)$, $P(M given Z)$, $P(Y^c given M)$, $P(M given Y^c)$, $P(M given W union Z)$, $P(B union M given Z)$.
      + ¿Cuál es la probabilidad de que una persona elegida al azar prefiera la marca Y o tenga un alto ingreso?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Lock 2005 (11.33)]],
  [
    (Tamaño de los países y nivel de desarrollo) De los 213 países o economías independientes en el mundo reconocidos por el Banco Mundial, el $19\%$ son clasificados por el Banco Mundial como desarrollados. ¿Es más probable que los países con una gran superficie terrestre sean desarrollados? Clasificamos un país como grande si su superficie terrestre es mayor de $500000 "km"^2$, y el $23\%$ de los países son grandes. De todos los países, el $17\%$ son tanto grandes como desarrollados. Use $D$ para denotar el evento de que un país sea clasificado como desarrollado y $L$ para denotar el evento de que un país sea grande (mayor de $500000 "km"^2$ en tamaño).
    #incisos(numbering: "a)")[
      + Escriba expresiones de probabilidad para cada uno de los tres datos descriptos.
      + ¿Cuál es la probabilidad de que un país sea grande o desarrollado?
      + ¿Cuál es la probabilidad de que un país grande sea desarrollado? Compare esto con la probabilidad de que cualquier país sea desarrollado.
      + ¿Cuál es la probabilidad de que un país desarrollado sea grande? Compare esto con la probabilidad de que cualquier país sea grande.
      + ¿Cuál es la probabilidad de que un país seleccionado al azar no sea clasificado como desarrollado?
      + En términos de países, ¿qué significaría decir que $D$ y $L$ son eventos disjuntos? ¿Son eventos disjuntos?
      + En términos de países, ¿qué significaría decir que $D$ y $L$ son eventos independientes? ¿Son eventos independientes?
    ]
  ],
  [
    #incisos(numbering: "a)")[
      + *Expresiones de probabilidad de los datos:*
        $
          P(D) = 0.19, quad P(L) = 0.23, quad P(L inter D) = 0.17.
        $

      + *Probabilidad de que un país sea grande o desarrollado:*
        $
          P(L union D) = P(L) + P(D) - P(L inter D) = 0.23 + 0.19 - 0.17 = 0.25.
        $

      + *Probabilidad de que un país grande sea desarrollado:*
        $
          P(D given L) = frac(P(D inter L), P(L)) = frac(0.17, 0.23) = frac(17, 23) approx 0.7391 quad (73.91%).
        $
        Comparación: es mucho mayor que la probabilidad de que cualquier país sea desarrollado ($P(D) = 0.19$, o $19%$).

      + *Probabilidad de que un país desarrollado sea grande:*
        $
          P(L given D) = frac(P(D inter L), P(D)) = frac(0.17, 0.19) = frac(17, 19) approx 0.8947 quad (89.47%).
        $
        Comparación: es mucho mayor que la probabilidad de que cualquier país sea grande ($P(L) = 0.23$, o $23%$).

      + *Probabilidad de que un país no sea clasificado como desarrollado:*
        $
          P(D^c) = 1 - P(D) = 1 - 0.19 = 0.81 quad (81%).
        $

      + *Eventos disjuntos:* que $D$ y $L$ sean disjuntos significaría que no existen países que sean a la vez grandes y desarrollados ($P(D inter L) = 0$). *No son disjuntos*, ya que $P(D inter L) = 0.17 != 0$.

      + *Eventos independientes:* que $D$ y $L$ sean independientes significaría que el tamaño de un país no influye en la probabilidad de que sea desarrollado ($P(D given L) = P(D)$, o equivalentemente $P(D inter L) = P(D) P(L)$). *No son independientes*, ya que:
        $
          P(D) P(L) = 0.19 dot 0.23 = 0.0437 != 0.17 = P(D inter L).
        $
    ]
  ],
)

= Ejercicios resueltos

#ejercicio(
  titulo: [[Casella Berger 2024 (teorema 1.2.11.b)]],
  [
    Sean $A_1, A_2, dots$ eventos y $P$ una función de probabilidad. Pruebe que:
    $ P(union.big_(n=1)^infinity A_n) <= sum_(n=1)^infinity P(A_n). $
    _Alternativa:_ Wasserman 2003 (1.10.7) sugiere definir $B_n = A_n - union.big_(i=1)^(n-1) A_i$ y demostrar que los $B_n$ son disjuntos y que $union.big_(n=1)^infinity A_n = union.big_(n=1)^infinity B_n$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 1.3.8)]],
  [
    Calcule la probabilidad de obtener al menos un 6 en cuatro tiradas de un dado equilibrado. Sugerencia: considere el complemento del evento descripto.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 1.3.6)]],
  [
    En la transmisión de mensajes pueden ocurrir errores. Considere un mensaje enviado en código Morse, donde la proporción de puntos y rayas es de aproximadamente 3:4. La probabilidad de que un punto se transmita erróneamente como una raya es $1/8$ (y viceversa). Calcule la probabilidad de que haya sido enviado un punto dado que se recibió un punto.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 1.3.11)]],
  [
    Considere el espacio muestral $S$ que consiste en todas las permutaciones de las letras _abc_ y los tripletes de cada una. Asigne una probabilidad de $1/9$ a cada elemento de $S$ y defina el evento $A_i$ como el elemento de $S$ tal que el lugar $i$-ésimo tiene una _a_. Muestre que los $A_i$ son independientes de a pares pero no son mutuamente independientes.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 1.3.13)]],
  [
    Considere el experimento de arrojar tres veces una moneda equilibrada. Sea $H_i$ ($i = 1, 2, 3$) el evento de que el lanzamiento $i$ sea cara. Muestre que los eventos $H_1, H_2$ y $H_3$ son mutuamente independientes. Interprete en términos de la independencia de lanzamientos individuales.
  ],
  [
    // Escribir la solución aquí
  ],
)

= Ejercicios con implementación computacional

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.21)]],
  [
    Una moneda tiene probabilidad $p$ de salir cara. Si se lanza muchas veces, esperamos que la proporción de caras se acerque a $p$. Considere $p = 0.3$ y simule $n$ lanzamientos, con $n = 1, dots, 1000$. Grafique la proporción de caras en función del número de lanzamientos. Repita con $p = 0.03$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.22)]],
  [
    Suponga que lanzamos una moneda $n$ veces, con probabilidad $p$ de salir cara. Sea $X$ el número de caras. La intuición sugiere que, si $n$ es grande, $X$ debería estar cerca de $n p$. Simule este experimento muchas veces (pruebe con $p = 0.3$ y $n = 10, 100$ y $1000$) y promedie los valores obtenidos de $X$ en cada caso. Compare dichos promedios con $n p$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (1.10.23)]],
  [
    Suponga que lanzamos un dado justo. Sean $A = {2, 4, 6}$ y $B = {1, 2, 3, 4}$. Entonces $P(A) = 1/2$, $P(B) = 2/3$, $P(A inter B) = 1/3$, y se verifica que $P(A inter B) = P(A) P(B)$, por lo tanto $A$ y $B$ son independientes. Simule lanzadas y calcule frecuencias relativas $hat(P)(A)$, $hat(P)(B)$ y $hat(P)(A inter B)$ para verificar esta relación. Luego, busque dos eventos que no sean independientes, calcule nuevamente esas frecuencias y compare con los valores teóricos. Interprete los resultados.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[De paseo por el casino de Monte Carlo en 1913 (.)]],
  [
    El encanto de las secuencias “especiales”. Simule $n = 10^6$ lanzamientos de una moneda equilibrada. Considere los lanzamientos agrupados de a 5 sin superposición, en el orden de salida.
    #incisos(numbering: "a)")[
      + Cuente la cantidad de veces que ocurrieron 5 caras consecutivas. Compare con la cantidad de veces que ocurrió la siguiente secuencia específica: CXCCX (o casi cualquier otra). ¿Son similares?
      + Cuente la cantidad de veces que una secuencia de 5 caras consecutivas fue seguida por una ceca. Idem pero seguida por otra cara. ¿Son similares?
      + “La probabilidad de 6 caras consecutivas es mucho menor que la de 5 caras consecutivas. Por eso si veo 5 caras seguidas en la siguiente tirada apuesto a cruz”. Explique cuál es la lógica en esta falla. Defina claramente el experimento, el espacio muestral y el evento por el cual está apostando.
      + ¿Qué pasa con el análisis si permite superposición al agrupar de a 5 tiradas?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[(Equilibrando una moneda desequilibrada#footnote[Basado en #link("https://en.wikipedia.org/wiki/Fair_coin#Fair_results_from_a_biased_coin")[`https://en.wikipedia.org/wiki/Fair_coin#Fair_results_from_a_biased_coin`]]) (.)]],
  [
    Una moneda desequilibrada tiene probabilidad $p < 0.5$ de salir cara.
    #incisos(numbering: "a)")[
      + Elija un valor de $p$ y simule $n = 100000$ lanzamientos. Grafique la cantidad de caras y cruces, compare con los valores esperados $n p$ y $n (1 - p)$.
      + Tome la secuencia de lanzamientos de recién y agrupe los lanzamientos consecutivos de a pares, como si el experimento en realidad hubiera sido “arroje dos veces una moneda”. ¿Cuáles son los eventos posibles? Grafique la cantidad de cada tipo y note que dos de ellos son prácticamente equiprobables. ¿A qué se debe? ¿Depende del valor de $p$? Defina un algoritmo apropiado para obtener resultados equiprobables utilizando este fenómeno.
      + Calcule el número promedio de lanzamientos entre ocurrencias consecutivas de cualquiera de los eventos equiprobables. Repita para muchos valores de $0 < p < 0.5$ y grafique en función de $p$. Discuta la eficiencia del algoritmo.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#seccion-extra()

#ejercicio-extra(
  titulo: [],
  fuente: [Libro - All of statistics],
  [
    Show that if P(A) = 0 or P(A) = 1 then A is independent of every other event.

    Show that if A is independent of itself then P(A) is either 0 or 1.
  ],
  [

    $0 <= P(A inter B) <= P(A)$

    Supongamos que P(A) = 0 o P(A) = 1, entonces tenemos que demostrar que, dado un evento B cualquiera, $P(A inter B) = P(A) P(B)$

    Si, P(A) = 1, entonces, $A inter B = B union C$ (donde C tiene probablidad 0), por lo que $P(A inter B) = P(B) * 1 = P(A) P(B)$

    Si P(A) = 0, entonces A es vacio, es decir $A inter B = emptyset$, por lo que $P(A inter B) = 0 = P(A)P(B)$


    Para probar que si A es independiente de sigo mismo, entonces P(A) es 0 o 1 sería:

    Supongamos que no sea 1, entonces
    $P(A inter A) = P(A) P(A) = P(A)^2$, que solo puede ocurrir cuando es 0 o 1 porque todo el resto, la multiplicaicón cambia el resultado por propiedades de los grupos y que $P(A) = P(A^2)$
  ],
)

#ejercicio-extra(
  fuente: [Casella & Berger - Statistical Inference (2nd Ed.), Cap. 1, Ej. 1.27],
  [
    Verify the following identities for $n >= 2$.
    #incisos(numbering: "(a)")[
      + $display(sum_(k=0)^n (-1)^k comb(n, k) = 0)$
      + $display(sum_(k=1)^n k comb(n, k) = n 2^(n - 1))$
      + $display(sum_(k=1)^n (-1)^(k + 1) k comb(n, k) = 0)$
    ]
  ],
  [
    Ejericicos por medio de inducción

    #incisos(numbering: "(a)")[
      + Caso $n = 2$:
        $ sum_(k=0)^2 (-1)^k comb(n, k) = 1 comb(2, 0) + (-1) comb(2, 1) + 1 comb(2, 2) = 0 $

        Ahora, suponemos por hipótesis inductiva:
        $ sum_(k=0)^n (-1)^k comb(n, k) = 0 $

        Ahora, qvq:
        $
          sum_(k=0)^(n + 1) (-1)^k comb(n + 1, k)
          &= sum_(k=0)^n (-1)^k comb(n + 1, k) + (-1)^(n + 1) comb(n + 1, n + 1) \
          &= sum_(k=0)^n (-1)^k (comb(n, k) + comb(n, k - 1)) + (-1)^(n + 1) (underbrace(comb(n, n + 1), "= 0") + comb(n, n)) \
          &= underbrace(sum_(k=0)^n (-1)^k comb(n, k), "= 0 (por H.I.)") + sum_(k=0)^n (-1)^k comb(n, k - 1) + (-1)^(n + 1) comb(n, n) \
          &= underbrace((-1)^0 comb(n, -1), "= 0") + sum_(k=1)^n (-1)^k comb(n, k - 1) + (-1)^(n + 1) comb(n, n)
        $
        Haciendo el cambio de índice $j = k - 1$ (de modo que $k = j + 1$, y cuando $k$ va de $1$ a $n$, $j$ va de $0$ a $n - 1$):
        $
          sum_(k=1)^n (-1)^k comb(n, k - 1) + (-1)^(n + 1) comb(n, n)
          &= sum_(j=0)^(n - 1) (-1)^(j + 1) comb(n, j) + (-1)^(n + 1) comb(n, n) \
          &= sum_(j=0)^n (-1)^(j + 1) comb(n, j) \
          &= - underbrace(sum_(j=0)^n (-1)^j comb(n, j), "= 0 (por H.I.)") = 0.
        $
    ]
  ],
)

#ejercicio-extra(
  fuente: [Casella & Berger - Statistical Inference (2nd Ed.), Cap. 1, Ej. 1.13],
  [
    If $P(A) = 1 / 3$ and $P(B^c) = 1 / 4$, can $A$ and $B$ be disjoint? Explain.
  ],
  [
    Por la propiedad del complemento, $P(B^c) = 1 - P(B)$, de donde obtenemos:
    $ P(B) = 1 - P(B^c) = 1 - 1 / 4 = 3 / 4. $

    Si $A$ y $B$ fueran disjuntos ($A inter B = emptyset$), entonces $P(A union B) = P(A) + P(B)$. Calculando dicha suma:
    $ P(A) + P(B) = 1 / 3 + 3 / 4 = 4 / 12 + 9 / 12 = 13 / 12 > 1. $

    Como toda probabilidad debe cumplir $P(A union B) <= 1$, llegamos a una contradicción. Por lo tanto, *$A$ y $B$ no pueden ser disjuntos*.
  ],
)

#ejercicio-extra(
  fuente: [Casella & Berger - Statistical Inference (2nd Ed.), Cap. 1, Ej. 1.20],
  [
    My telephone rings 12 times each week, the calls being randomly distributed among the seven days.

    What is the probability that I get at least one call each day?
  ],
  [
    Cada una de las 12 llamadas puede caer en cualquiera de los 7 días de forma equiprobable e independiente, por lo que el tamaño del espacio muestral es $abs(S) = 7^(12) = 13 thin 841 thin 287 thin 201$. Sea $E$ el evento “recibir al menos una llamada cada día”.

    *Método 1: Por el complemento e Inclusión-Exclusión*

    Sea $A_i$ el evento “el día $i$ no recibe llamadas” ($i = 1, dots, 7$). El complemento es $E^c = union.big_(i=1)^7 A_i$ (al menos un día queda sin llamadas). Notar que $comb(7, 1) 6^(12)$ cuenta de más los casos donde *dos o más* días quedan sin llamadas (de hecho $7 dot 6^(12) > 7^(12)$); aplicando el Principio de Inclusión-Exclusión:
    $
      abs(E^c) = abs(union.big_(i=1)^7 A_i) = sum_(j=1)^6 (-1)^(j - 1) comb(7, j) (7 - j)^(12).
    $
    Por lo tanto, la cantidad de casos favorables es:
    $
      abs(E) = 7^(12) - abs(E^c) = sum_(j=0)^6 (-1)^j comb(7, j) (7 - j)^(12) = 3 thin 162 thin 075 thin 840.
    $

    *Método 2: Conteo directo por particiones de 12 en 7 enteros positivos*

    Listamos todas las formas de descomponer 12 llamadas en 7 días con al menos 1 llamada por día. Para cada partición $(n_1, dots, n_7)$, multiplicamos las formas de elegir qué días reciben cada cantidad por las formas de asignar las 12 llamadas a esos días (coeficiente multinomial):

    #align(center)[
      #table(
        columns: 4,
        align: (left, center, center, right),
        [*Reparto por día*], [*Elección de días*], [*Asignación de llamadas*], [*Casos favorables*],
        [$(6, 1, 1, 1, 1, 1, 1)$],
        [$display(7! / (1! thin 6!)) = 7$],
        [$display(12! / (6! thin (1!)^6))$],
        [$4 thin 656 thin 960$],

        [$(5, 2, 1, 1, 1, 1, 1)$],
        [$display(7! / (1! thin 1! thin 5!)) = 42$],
        [$display(12! / (5! thin 2! thin (1!)^5))$],
        [$83 thin 825 thin 280$],

        [$(4, 3, 1, 1, 1, 1, 1)$],
        [$display(7! / (1! thin 1! thin 5!)) = 42$],
        [$display(12! / (4! thin 3! thin (1!)^5))$],
        [$139 thin 708 thin 800$],

        [$(4, 2, 2, 1, 1, 1, 1)$],
        [$display(7! / (1! thin 2! thin 4!)) = 105$],
        [$display(12! / (4! thin (2!)^2 thin (1!)^4))$],
        [$523 thin 908 thin 000$],

        [$(3, 3, 2, 1, 1, 1, 1)$],
        [$display(7! / (2! thin 1! thin 4!)) = 105$],
        [$display(12! / ((3!)^2 thin 2! thin (1!)^4))$],
        [$698 thin 544 thin 000$],

        [$(3, 2, 2, 2, 1, 1, 1)$],
        [$display(7! / (1! thin 3! thin 3!)) = 140$],
        [$display(12! / (3! thin (2!)^3 thin (1!)^3))$],
        [$1 thin 397 thin 088 thin 000$],

        [$(2, 2, 2, 2, 2, 1, 1)$],
        [$display(7! / (5! thin 2!)) = 21$],
        [$display(12! / ((2!)^5 thin (1!)^2))$],
        [$314 thin 344 thin 800$],

        [*Total*], [], [], [*$3 thin 162 thin 075 thin 840$*],
      )
    ]

    #respuesta[
      Ambos métodos coinciden en $abs(E) = 3 thin 162 thin 075 thin 840$, por lo que la probabilidad buscada es:
      $
        P(E) = (3 thin 162 thin 075 thin 840) / 7^(12) = (3 thin 162 thin 075 thin 840) / (13 thin 841 thin 287 thin 201) approx 0.22845.
      $
    ]
  ],
)
