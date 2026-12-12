#import "template.typ": *

#show: guia.with(
  numero: 4,
  titulo: "Inferencia puntual e intervalos de confianza",
)

= Estimación puntual: momentos y máxima verosimilitud

#ejercicio(
  titulo: [[Casella Berger 2024 (7.1)]],
  [
    Se toma una observación de una variable aleatoria discreta $X$ con función de probabilidad puntual $f(x given theta)$, donde el parámetro $theta in {1, 2, 3}$. Encuentre el estimador de máxima verosimilitud (EMV) de $theta$. La función de probabilidad puntual está dada por:
    #align(center, table(
      columns: 4,
      align: center,
      stroke: (x, y) => (
        right: if x == 0 { 0.5pt + luma(140) } else { none },
        bottom: if y == 0 { 0.5pt + luma(140) } else { none },
      ),
      [$x$], [$f(x given 1)$], [$f(x given 2)$], [$f(x given 3)$],
      [$0$], [$1\/3$], [$1\/4$], [$0$],
      [$1$], [$1\/3$], [$1\/4$], [$0$],
      [$2$], [$0$], [$1\/4$], [$1\/4$],
      [$3$], [$1\/6$], [$1\/4$], [$1\/2$],
      [$4$], [$1\/6$], [$0$], [$1\/4$],
    ))
  ],
  [
    // Escribir la solución aquí

    Para el caso discreto, el EMV es aquel que mas probabilidad da para caso,  maximizan la función de verosimilitud:

    $argmax L(theta | x_1 , x_n )$

    $ L(theta | x_1 , x_n ) = product f_(\(x_i | theta\)) $

    Es decir, para x = 0, sería
    x = 0 -> 1
    x = 1 -> 1
    x = 2 -> 2 / 3
    x = 3 -> 3
    x = 4 -> 3


  ],
)

#ejercicio(
  [
    Sea $X_1, dots, X_n$ una muestra i.i.d. de una distribución
    $ Bin(1, theta), quad 0 < theta < 1; quad quad Poi(theta), quad theta > 0; quad quad Exp(theta), quad theta > 0. $
    En cada caso, encontrar utilizando el método de los momentos: (a) un estimador de $theta$ basado únicamente en el primer momento; (b) un estimador de $theta$ basado únicamente en el segundo momento. Verificar si los estimadores cumplen las restricciones del parámetro en cada caso. ¿Coincide el del primer momento con el del segundo momento?
  ],
  [
    // Escribir la solución aquí

    Metodo de los momentos es igualar los momentos a la media muestral y tratar de despejar todos los valores posibles.

    $Bin(1, theta) = comb(1, x) theta^x (1 - p)^(1 - x)$

    Ahora, a esto lo que tengo que hacer es:

    $frac(1, n) sum_(n)^(i=1) x_i = theta$

    Ahora, lo que queriamos hacer es despejar theta, pero como ya lo tneeos, no hace falta nada más.



    $Poi(theta) = frac(e^(- lambda) lambda^x, x!)$

    Y para el metodo de los momentos:

    Sería: $overline(x) = lambda$


    Para el de Exponencial

    $exp = lambda e^(lambda x)$

    $overline(x) = frac(1, lambda) \
    = frac(1, overline(x)) = lambda$

  ],
)

#ejercicio(
  [
    Un conjunto de $10$ servidores registró la siguiente cantidad de fallas en un mes:
    $ 2, 0, 1, 3, 1, 0, 2, 1, 4, 1. $
    Asumiendo un modelo $Poi(theta)$, calcule la estimación puntual de $theta$ usando el estimador basado en el primer momento hallado en el ejercicio 2.
  ],
  [

    Estimariamos que:

    #let datos = (2, 0, 1, 3, 1, 0, 2, 1, 4, 1)

    La suma es: #datos.sum(), su

    Como es la de poisson, entonces, su lambda suponemos que será: $datos.sum() / datos.len()$
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 7 (9)]],
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una distribución Rayleigh, cuya densidad está dada por
    $ f(x; theta) = x / theta e^(-x^2 / (2 theta)) I_([0, infinity))(x). $
    #incisos(numbering: "a)")[
      + Hallar el estimador de máxima verosimilitud de $theta$.
      + Decir si el estimador obtenido es insesgado o no. Justificar. \
        _Sugerencia: Hallar la distribución de la v.a._ $X_1^2$.
    ]
  ],
  [
    El estimador de maxima verosimilitud está definido como:

    $argmax L(theta;x_1, dots, x_n) =$ y L se define $L (theta;x_1, dots, x_n) = product_(i = 1)^n f(x_i, theta)$


    Lo que querriamos hacer, lo más probablemnte sea obtener la log verosimilitud

    $product_(i = 1)^n frac(x, theta) e^(-frac(x^2, 2 theta))$

    el log es:

    $sum_(i = 1)^n log(frac(x, theta) e^(-frac(x^2, 2 theta))) \
    = sum_(i = 1)^n log(X_i) - n log(theta)$

  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (7.6)]],
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria con densidad:
    $ f_theta(x) = theta x^(-2), quad 0 < theta <= x < infinity. $
    Encontrar, si existen, el EMV y el EMM de $theta$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (ejemplo 7.10)]],
  [
    Sean $X_1, X_2, dots, X_n$ variables aleatorias independientes e idénticamente distribuidas con función de distribución acumulada
    $
      Prob(X_i <= x given alpha, beta) = cases(
        0"," & "si " x < 0",",
        (x \/ beta)^alpha"," & "si " 0 <= x <= beta",",
        1"," & "si " x > beta",",
      )
    $
    Donde los parámetros $alpha$ y $beta$ son positivos.
    #incisos(numbering: "a)")[
      + Encontrar los estimadores de máxima verosimilitud (EMV) de $alpha$ y $beta$. Para $alpha$, derive la log-verosimilitud e iguale a cero. Para $beta$, ¿alcanza con derivar? Analice la verosimilitud como función de $beta$, prestando atención a qué valores de $beta$ son compatibles con los datos observados.
      + Las longitudes (en milímetros) de los huevos de cuco encontrados en nidos de gorriones pueden modelarse con esta distribución. Para los siguientes datos:
        $ 22.0, 23.9, 20.9, 23.8, 25.0, 24.0, 21.7, 23.8, 22.8, 23.1, 23.1, 23.5, 23.0, 23.0, $
        Encontrar los estimadores de máxima verosimilitud de $alpha$ y $beta$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Teórica (continuación de resultados)]],
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una distribución con media $mu$ y varianza $sigma^2 < infinity$. Considere los siguientes estimadores para $mu$:
    $
      hat(mu)_1 = prom(X) " (media muestral)"; quad hat(mu)_2 = (X_1 + X_2) \/ 2 " (promedio de las primeras dos muestras)"; quad hat(mu)_3 = X_1
    $
    Calcule el sesgo y la varianza de cada uno. ¿Cuál de ellos es mejor? ¿Por qué? Suponga que se propone un cuarto estimador $hat(mu)_4 = n / (n + 1) prom(X)$. Calcule el sesgo y la varianza. ¿Ve condiciones en las cuales este estimador podría ser mejor que los anteriores en términos de la varianza?
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (7.8)]],
  [
    Se toma una observación, $X$, de una población $Normal(0, sigma^2)$. Se pide:
    #incisos(numbering: "a)")[
      + Encontrar un estimador insesgado de $sigma^2$.
      + Encontrar el EMV de $sigma$.
      + Pensar y discutir cómo podría encontrarse el estimador de $sigma$ por el método de los momentos.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

= Intervalos de confianza

#ejercicio(
  titulo: [[Casella Berger 2024 (5.31)]],
  [
    Suponga que $prom(X)$ es la media de $n = 100$ observaciones de una población con valor medio $mu$ desconocido y varianza $sigma^2 = 9$.
    #incisos(numbering: "a)")[
      + Usando la desigualdad de Chebyshev, encuentre un valor $k$ tal que $Prob(abs(prom(X) - mu) < k) >= 0.90$.
      + Usando el Teorema Central del Límite (aproximando $prom(X) approx Normal(mu, sigma^2 \/ n)$), encuentre un valor $k$ tal que $Prob(abs(prom(X) - mu) < k) approx 0.90$.
      + Compare los valores de $k$ obtenidos en (a) y (b). ¿Cuál da una cota más ajustada? ¿Por qué entonces seguimos usando Chebyshev en algunas situaciones, a pesar de dar una cota más floja?
      + Rehaga el ítem (b) para un nivel general $1 - alpha$ (en vez de $0.90$), dejando $k$ expresado en función de $z_(alpha \/ 2)$, $sigma$ y $n$. ¿Qué representa el intervalo $(prom(X) - k, prom(X) + k)$ que obtuvo, y qué es lo aleatorio en él? ¿Por qué fue clave, para poder despejar $mu$, que la distribución de $sqrt(n) (prom(X) - mu) \/ sigma$ no dependa de $mu$?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst, guía 8 (1)]],
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una población normal $Normal(mu, sigma^2)$.
    #incisos(numbering: "a)")[
      + Encontrar un intervalo de confianza exacto de nivel $1 - alpha$ para $mu$ cuando $sigma^2$ es conocida.
      + Con cierto instrumento se realizan 20 mediciones de una magnitud física $mu$. Cada observación es de la forma $X_i = mu + epsilon_i$, donde $epsilon_i$ denota el error aleatorio de la $i$-ésima medición. El promedio de los valores obtenidos es $prom(X) = 25.01$. Supongamos que los errores de medición tienen distribución normal con parámetros $mu = 0$ y $sigma^2 = 0.36$.
        #incisos(numbering: "I)")[
          + Hallar el intervalo de confianza exacto de nivel $0.95$ para el valor de la magnitud física de interés.
          + Si se quisiera que la longitud del intervalo hallado en i) fuera a lo sumo $0.05$, ¿cuántas mediciones deberían realizarse?
          + Suponga ahora que la varianza del error es $0.6$. ¿cuántas mediciones deberían realizarse para construir un intervalo de confianza exacto de nivel $0.95$ para $mu$ cuya longitud fuera a lo sumo $0.05$?
          + Compare los resultados obtenidos en los ítems ii) y iii) e interprete la diferencia.
        ]
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Se sabe que el tiempo de respuesta de un servidor web para una consulta específica sigue una distribución normal con una desviación estándar poblacional $sigma = 15$ milisegundos.
    #incisos(numbering: "a)")[
      + Se toma una muestra aleatoria de 36 consultas y se registra un tiempo medio de respuesta 120 ms. Construya un intervalo de confianza del 95 % para la verdadera latencia media.
      + Si se deseara estimar la latencia media con un margen de error no mayor a 2 ms y manteniendo una confianza del 95 %, ¿cuántas mediciones se deberían tomar como mínimo?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Se quiere estimar el consumo promedio de memoria RAM de una aplicación. Basado en estudios previos, se sabe que la desviación estándar del consumo es de aproximadamente $sigma = 100$ MB. ¿Qué tamaño de muestra ($n$) se necesita como mínimo para asegurar, con un 99 % de confianza, que la media muestral no difiera de la media poblacional en más de 25 MB?
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria $Bern(p)$ y sea $hat(p) = prom(X)$ la proporción muestral.
    #incisos(numbering: "a)")[
      + En Guía 2 vimos que si $Y = sum X_i tilde Bin(n, p)$, entonces para $n$ grande $Y$ se aproxima por $Normal(n p, n p (1 - p))$. ¿Qué distribución aproximada tiene $hat(p)$?
      + Calcule $Esp(hat(p))$ y $Var(hat(p))$ exactos. ¿Coinciden con los de la aproximación de (a)?
      + $Var(hat(p)) = p (1 - p) \/ n$ depende del propio $p$ que queremos estimar. Reemplácelo por $hat(p)$ en el desvío y escriba el intervalo de confianza resultante, de nivel aproximado $1 - alpha$. A este intervalo se lo conoce como _intervalo de Wald_.
      + En una encuesta a $n = 400$ estudiantes, $132$ declararon usar Linux. Calcule el intervalo de confianza del 95 %.
      + ¿Qué tamaño de muestra necesitaría para un margen de error de a lo sumo $0.03$ con 95 % de confianza, usando el $hat(p)$ hallado en (d)? ¿Y en el caso más conservador (sin ninguna estimación previa de $p$)?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Un programador está probando un nuevo algoritmo de pathfinding. Ejecuta el algoritmo 5 veces en el mismo escenario y registra los siguientes tiempos de ejecución en segundos: 32, 38, 31, 35, 34. Suponga que los tiempos siguen una distribución normal cuya varianza _no_ se conoce.
    #incisos(numbering: "a)")[
      + Construya un intervalo de confianza exacto del 95 % para el tiempo medio de ejecución real.
      + Suponga que alguien, por error, construye el intervalo usando el cuantil de la $Normal(0, 1)$ en lugar del de la distribución que corresponde. Compare la longitud de ambos intervalos: con $n = 5$, ¿la diferencia es despreciable?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Para cada una de las siguientes situaciones, indique qué cantidad pivotal usaría para construir un intervalo de confianza para el parámetro de interés, cuál es su distribución (exacta o aproximada) y qué supuestos está asumiendo. *No hace falta calcular los intervalos.*
    #incisos(numbering: "a)")[
      + Se registran los tiempos de compilación de un proyecto en 40 corridas. Por experiencia previa con el mismo servidor se sabe que el desvío poblacional es $sigma = 1.2$ s. Se quiere estimar el tiempo medio de compilación.
      + Se ejecuta 8 veces un algoritmo recién implementado, del que no se tiene ninguna información previa sobre su variabilidad. Se quiere estimar su tiempo medio de ejecución.
      + De 250 usuarios encuestados, 61 activaron una función nueva. Se quiere estimar la proporción de usuarios que la activarían.
      + Un proveedor de cloud afirma que la latencia de su servicio es muy estable. Con 30 mediciones se quiere estimar _la varianza_ de la latencia.
      + Con solo 5 mediciones del tiempo de respuesta de un servicio, alguien propone usar el cuantil de la $Normal(0, 1)$ “porque el Teorema Central del Límite garantiza que la media muestral es normal”. ¿Es correcto el razonamiento? ¿Qué haría usted?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella–Berger 2024 (7.9 – versión unificada)]],
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una distribución uniforme con densidad
    $
      f_theta(x) = cases(
        display(1 / theta)"," & 0 <= x <= theta",",
        0"," & "en otro caso,",
      ) quad quad theta > 0.
    $
    #incisos(numbering: "a)")[
      + Obtenga un estimador de $theta$ por el método de los momentos (EMM).
      + Obtenga un estimador de $theta$ por el método de máxima verosimilitud (EMV).
      + Calcule, para cada estimador, el valor esperado y la varianza. Determine cuál de los dos es sesgado e indique el sentido del sesgo. Proponga una forma de corregir el sesgo del estimador sesgado para volverlo insesgado.
      + Construya un intervalo de confianza de nivel $1 - alpha$ para $theta$ basado en:
        - el estadístico EMV, usando su distribución exacta;
        - el estadístico EMM, usando una aproximación normal (Teorema Central del Límite).
      + Compare ambos intervalos en términos de cobertura teórica y eficiencia asintótica. Explique para qué tamaños muestrales conviene usar cada uno.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Repita el análisis realizado en el ejercicio 16 para el caso $X_i tilde "Uniforme"(-theta, theta)$, donde la densidad es
    $
      f_theta(x) = cases(
        display(1 / (2 theta))"," & -theta <= x <= theta",",
        0"," & "en otro caso.",
      )
    $
    Discuta qué cambia en los estimadores, sesgos y varianzas respecto del caso $Unif(0, theta)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

= Ejercicios resueltos

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 7.3.3 y Teorema 5.2.6)]],
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una distribución desconocida con valor medio $mu$ y varianza $sigma^2 < infinity$.
    #incisos(numbering: "a)")[
      + Muestre que la media muestral $prom(X) = 1 / n sum X_i$ es un estimador insesgado de la media poblacional $mu$ cualquiera sea la distribución.
      + Muestre que la varianza muestral $S^2 = 1 / (n - 1) sum (X_i - prom(X))^2$ es un estimador insesgado de la varianza poblacional $sigma^2$ cualquiera sea la distribución.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (ejemplo 7.3.4)]],
  [
    Sea $X_1, dots, X_n$ una muestra aleatoria de una distribución $Normal(mu, sigma^2)$. Muestre que el estimador de máxima verosimilitud $hat(sigma)^2 = 1 / n sum (X_i - prom(X))^2$ tiene menor error cuadrático medio que el estimador corregido $S^2 = 1 / (n - 1) sum (X_i - prom(X))^2$ (varianza muestral), pero que sin embargo podría ser mejor elegir el segundo. ¿Qué sesgo tiene cada uno? ¿Importa la diferencia entre estimadores de posición y estimadores de dispersión? (ver discusión en el ejemplo)
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Teórica (grado de incerteza)]],
  [
    Considere la estimación del parámetro $mu$ de una distribución subyacente $Normal(mu, sigma^2)$ en base a una muestra aleatoria $X_1, dots, X_n$. Calcule los intervalos de confianza de nivel 95 % para $mu$ en dos casos: $sigma^2$ conocida vs $sigma^2$ desconocida. ¿Cuál intervalo es más grande?
  ],
  [
    // Escribir la solución aquí
  ],
)

= Ejercicios con implementación computacional

#ejercicio(
  titulo: [[Teórica (estimadores insesgados de mínima varianza; relacionado al ejercicio 7)]],
  [
    Elija una distribución de su preferencia con valor medio $mu$ y varianza $sigma^2$. Genere $N$ muestras $M_j = {X_1, dots, X_n}$ ($1 < j < N$, con $N$ grande pero $n$ no tanto, por ejemplo $N = 1000$ y $n = 5$).
    #incisos(numbering: "a)")[
      + Considere los siguientes estimadores para el valor medio: $hat(mu)_1 = prom(X)$ (media muestral); $hat(mu)_2 = (X_1 + X_2) \/ 2$; $hat(mu)_3 = X_1$. Calcule el histograma de los $N$ valores de cada estimador y grafíquelos superpuestos. ¿Cuál es el estimador menos variable?
      + Suponga que tiene una sola muestra, es decir un solo valor de cada estimador (como ocurre normalmente). ¿Qué estimador elegiría?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Teórica (compromiso sesgo-varianza; relacionado al ejercicio 19)]],
  [
    Elija una distribución de su preferencia con valor medio $mu$ y varianza $sigma^2$. Genere $N$ muestras $M_j = {X_1, dots, X_n}$ ($1 < j < N$, con $N$ grande pero $n$ no tanto, por ejemplo $N = 1000$ y $n = 5$).
    #incisos(numbering: "a)")[
      + Considere los siguientes estimadores para la varianza: $hat(sigma)^2 = 1 / n sum (X_i - prom(X))^2$ (EMV); $S^2 = 1 / (n - 1) sum (X_i - prom(X))^2$ (varianza muestral). Para cada estimador calcule el histograma de sus $N$ valores y grafíquelos superpuestos. ¿Cuál es el estimador menos sesgado? ¿Cuál es el menos variable?
      + Suponga que tiene una sola muestra, es decir un solo valor de cada estimador (como ocurre normalmente). ¿Qué estimador elegiría?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Teórica (nivel de confianza, intervalo de confianza y cobertura)]],
  [
    Supongamos que un cierto fenómeno natural o social produce valores aleatorios con una distribución subyacente $Normal(mu, sigma^2)$. El resultado de una medición (por ejemplo, una pequeña encuesta) es una muestra de 5 dichos valores. En lo siguiente, elija valores para $mu$ y $sigma^2$ y repita el procedimiento para niveles de confianza $0.68, 0.95, 0.99$ ($alpha = 0.32, 0.05, 0.01$, respectivamente).
    #incisos(numbering: "a)")[
      + Genere 1000 muestras diferentes; con cada muestra estime el valor medio subyacente $mu$ calculando el valor medio muestral y suponiendo conocido $sigma^2$; calcule el correspondiente intervalo de confianza para un nivel de confianza $1 - alpha$.
      + En una recta numérica grafique el valor medio subyacente $mu$ y todas las medias muestrales con sus intervalos de confianza (no superpuestos en la recta sino desplegados hacia arriba para que puedan apreciarse, como un sámbuche de 98 capas). ¿Hay intervalos de confianza claramente lejos del valor subyacente?
      + Calcule la fracción de intervalos que incluyen al valor “real” $mu$ subyacente. ¿Coincide aproximadamente con el valor de $1 - alpha$? ¿Coincide con el valor esperado proveniente de una distribución binomial?
      + Suponga que desconoce la distribución subyacente y cuenta con una sola de las muestras (algo similar a la realidad). ¿Cuál de las muestras sería su caso?
      + ¿Dependen sus respuestas de que la distribución subyacente haya sido normal? Repita con una distribución de su preferencia. (¿Pero qué ocurre con la distribución de Cauchy?)
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Teórica (intervalos de confianza)]],
  [
    Use un generador de números pseudoaleatorios gaussianos $Normal(mu, sigma^2)$ como distribución subyacente con $mu = 10$ y $sigma = 2$, para generar 1000 muestras ${X_1, X_2, X_3}$ de tamaño 3.
    #incisos(numbering: "a)")[
      + Para cada terna calcule los valores de
        #incisos(numbering: "I)")[
          + $Z = sqrt(n) (prom(X) - mu) \/ sigma$;
          + $T = sqrt(n) (prom(X) - mu) \/ S$;
          + $C_2 = n s^2 \/ sigma^2$;
          + $C_3 = (n - 1) S^2 \/ sigma^2$
        ]
        donde $S^2 = 1 / (n - 1) sum (X_i - prom(X))^2$ es la varianza muestral (y $S = sqrt(S^2)$ el desvío muestral), y $s^2 = 1 / n sum (X_i - mu)^2$ es el EMV de la varianza cuando $mu$ es conocido. Confeccione un histograma normalizado para cada una de las cuatro variables, y superponga la correspondiente distribución teórica ($Normal(0, 1)$, $t_(n - 1)$, $chi_n^2$ y $chi_(n - 1)^2$, respectivamente; es decir, con $n = 3$: $t_2$, $chi_3^2$ y $chi_2^2$).
      + Para cada terna calcule los intervalos de confianza de nivel 95 % para:
        #incisos(numbering: "I)")[
          + $mu$ suponiendo que $sigma^2$ es conocido;
          + $mu$ suponiendo que $sigma^2$ es desconocido;
          + $sigma^2$ suponiendo que $mu$ es conocido;
          + $sigma^2$ suponiendo que $mu$ es desconocido.
        ]
        En cada caso calcule la cantidad de intervalos que incluyen el valor verdadero.
      + Los valores calculados en el ítem anterior corresponden aproximadamente al 95 % de los intervalos, pero no exactamente. Analice si las fluctuaciones son compatibles con una distribución binomial.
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
