#import "template.typ": *
#import "teoremas.typ": *

#show: guia.with(
  numero: 2,
  titulo: "Variables aleatorias",
)

#ejercicio(
  titulo: [[Wasserman 2003 (2.14) (2)]],
  [
    Sea $X$ tal que $Prob(X = 2) = Prob(X = 3) = 1 / 10$ y $Prob(X = 5) = 8 / 10$. Dibuje la _fda_ $F_X(x)$. Use $F$ para encontrar $Prob(2 < X <= 4.8)$ y $Prob(2 <= X <= 4.8)$.
  ],
  [
    La función de distribución acumulada (fda) es:
    $
      F_X (x) = cases(
        0 & "si " x < 2,
        0.1 & "si " 2 <= x < 3,
        0.2 & "si " 3 <= x < 5,
        1 & "si " x >= 5
      )
    $

    #grafico-fda(
      ((2, 0.1), (3, 0.1), (5, 0.8)),
      escala-x: "lineal",
      ticks-x: (1, 2, 3, 4, 5, 6),
    )

    // Calcular aquí Prob(2 < X <= 4.8) y Prob(2 <= X <= 4.8)
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 2 (2)]],
  [
    Sea $X$ una variable aleatoria discreta con función de distribución
    $
      F_X (x) = cases(
        0 & "si " x < 1,
        0.3 & "si " 1 <= x < 3,
        0.4 & "si " 3 <= x < 6,
        0.6 & "si " 6 <= x < 12,
        1 & "si " 12 <= x
      )
    $
    #incisos(numbering: "1.")[
      + Hallar la función de probabilidad puntual de $X$.
      + Calcular de dos maneras: utilizando la función de distribución y utilizando la función de probabilidad puntual, las siguientes probabilidades:
        $ Prob(3 < X <= 6), quad Prob(3 <= X <= 6), quad Prob(X >= 4), quad Prob(X >= 6) $
    ]
  ],
  [
    #incisos(numbering: "1.")[
      + Gráficos de la función de probabilidad puntual ($p_X (x)$) y de la función de distribución acumulada ($F_X (x)$):

        #let datos-ej2 = ((1, 0.3), (3, 0.4), (6, 0.6), (12, 1.0))

        #grid(
          columns: (1fr, 1fr),
          column-gutter: 0.4cm,
          grafico-fpp(datos-ej2, acumulado: true, ancho: 5.4cm, alto: 4.3cm),
          grafico-fda(datos-ej2, acumulado: true, ancho: 5.4cm, alto: 4.3cm),
        )
      + // Calcular aquí las probabilidades de dos maneras
    ]
  ],
)

#ejercicio(
  [
    Sea $X$ una variable aleatoria con función de distribución
    $
      F_X (x) = cases(
        0 & "si " x < 0,
        x / 4 & "si " 0 <= x < 1,
        1 / 2 & "si " 1 <= x < 2,
        x / 4 & "si " 2 <= x < 3,
        1 & "si " 3 <= x
      )
    $
    #incisos(numbering: "a)")[
      + Verificar que $F_X$ cumple las cuatro condiciones para ser una fda. Graficarla.
      + Calcular $Prob(X = 1)$ y $Prob(X = 3)$. ¿Hay algún otro valor con probabilidad positiva? Justificar mirando el gráfico de $F_X$.
      + Calcular
        $
          Prob(X <= 1), quad Prob(X < 1), quad Prob(1 < X < 2), quad Prob(1 <= X <= 2), quad Prob(X > 2), quad Prob(0.5 < X <= 2.5).
        $
      + Notar que $Prob(1 < X < 2) = 0$, a pesar de que tanto a la izquierda como a la derecha de ese intervalo hay probabilidad positiva. ¿Qué dice esto sobre los valores que $X$ puede tomar? Comparar con $Prob(1 <= X <= 2)$.
      + ¿Es $X$ una variable discreta? ¿Es continua? Justificar identificando qué condición falla en cada caso. ¿Se puede describir a $X$ mediante una función de probabilidad puntual? ¿Y mediante una densidad?
    ]
  ],
  [

    #incisos(numbering: "a)")[
      + Las condiciones que tiene que cumplir una FDA: rango acotado, Monotonía no decreciente, limites a los infinitos, continuidad a derecha.
        + Entre 0 y 1
        + No disminuye
        + lim -> inf = 1 lim -> -inf = 0
        + lim h->0+ F(x + h) = F(x)
      + Para caluclaro, debería de
    ]
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (1.47)]],
  [
    Demuestre que las siguientes funciones son fdas.
    #incisos(numbering: "a)")[
      + $F_X(x) = frac(1, 2) + frac(1, pi) arctan(x)$, con $x in (-infinity, infinity)$.
      + $F_X(x) = (1 + e^(-x))^(-1)$, con $x in (-infinity, infinity)$.
      + $F_X(x) = e^(-e^(-x))$, con $x in (-infinity, infinity)$.
      + $F_X(x) = 1 - e^(-x)$, con $x in (0, infinity)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (1)]],
  [
    Sea $X$ una variable aleatoria con fdp $f_X(x) = 0.75 (1 - x^2)$ si $-1 <= x <= 1$ y cero en otro caso.
    #incisos(numbering: "a)")[
      + Verificar que $f_X(x)$ es realmente una función de densidad.
      + Calcular: $Prob(X > 0)$; $Prob(-0.5 < X < 0.5)$; $Prob(abs(X) > 0.25)$.
      + Hallar la fda $F_X(x)$. Graficar $f_X(x)$ y $F_X(x)$.
      + Calcular si es posible $Esp(X)$ y $Var(X)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 2 (8)]],
  [
    Sea $X$ una v.a. con distribución Bernoulli de parámetro $p$.
    #incisos(numbering: "a)")[
      + Calcular $Esp(X^k)$ para $k in NN$
      + Mostrar que $Var(X) = p (1 - p)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 2 (11)]],
  [
    Para verificar si se cumplen las normas establecidas para arrojar residuos al río Reconquista, un inspector visita al azar 10 de las 50 industrias establecidas a orillas del río.
    #incisos(numbering: "1.")[
      + Si en realidad 35 industrias no cumplen con alguna de las normas, ¿cuál es la distribución del número de industrias visitadas que están en infracción? Calcular la probabilidad de que 6 de las industrias visitadas estén en infracción.
      + Si hay 500 industrias de las cuales 350 están en infracción, aproximar la distribución de (a) por una más simple. Calcular nuevamente la probabilidad de que 6 de las industrias visitadas estén en infracción.
      + Sea $X$ el número de fábricas que están en infracción entre las 10 visitadas. Calcular $Esp(X)$ y $Var(X)$ para las distribuciones exacta (a) y aproximada (b).
    ]
  ],
  [
    Es un modelo hipergeometrico, n=10, N=50, k=35

    Usamos $frac(comb(35, 6) comb(15, 4), comb(50, 10))$

    Denominador todos los casos, numerador: casos favorables (agarramos de las 35 en infracción, 6 y lo mismo para las que no están en infracción) y las multiplicacmos


  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 2 (20)]],
  [
    El número de veces que una red de computadoras se bloquea sigue un proceso de Poisson de parámetro igual a 2 bloqueos por semana. Hallar la probabilidad de que
    #incisos(numbering: "a)")[
      + en 2 semanas no se bloquee.
      + en un período de 4 semanas haya exactamente 1 semana en la que no se bloquea (sugerencia: notar que se está preguntando por cantidad de semanas, no de bloqueos).
    ]
  ],
  [
    Tenemos que ver P(>=2), por lo que es lo mismo que 1 - P(<= 2) que es más facil de calcular
  ],
)

#ejercicio(
  [
    Un motor de búsqueda explora sitios en orden aleatorio; el 10% contiene la palabra clave, independientemente entre sitios.
    #incisos(numbering: "a)")[
      + Probabilidad de que deban explorarse más de 5 sitios hasta el primer hallazgo.
      + Probabilidad de que deban explorarse exactamente 10 hasta el segundo hallazgo.
      + Calcular el número esperado de sitios hasta el primer hallazgo.
    ]
  ],
  [
    + Sería: $0.9^5 = #calc.round(calc.pow(0.9, 5), digits: 5)$

    + Sería $0.9^8 0.1 comb(9, 1) 0.1$

    + Llevamos una distribución geometrica
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 2 (17)]],
  [
    En un concurso de pesca cada pescador paga \$100 por participar. La cantidad de peces obtenida por cada pescador durante el desarrollo del concurso es una v.a. con distribución de Poisson de parámetro $lambda = 4$. Hay un premio de \$50 por pieza. Cada pescador tiene permitido cobrar a lo sumo 6 piezas (es decir, aunque pesque más de 6 piezas, sólo cobra el premio correspondiente a 6).
    #incisos(numbering: "a)")[
      + Calcular la función de probabilidad puntual de la ganancia neta de un pescador.
      + ¿Cuánto dinero espera ganar cada participante?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (16)]],
  [
    La vida útil $V$ (en meses) de un componente electrónico es una v.a. con distribución $Exp(lambda)$, tal que $Prob(V > 20) = 0.449$.
    #incisos(numbering: "a)")[
      + Hallar la probabilidad de que la vida útil de uno de estos componentes sea mayor que 10 meses.
      + Si se sabe que uno de estos componentes dura más de 20 meses, ¿cuál es la probabilidad de que dure más de 30 meses? Comparar con (a).
      + Si se sabe que uno de estos componentes dura más de $t$ meses, ¿cuál es la probabilidad de que dure más de $t + s$ meses? ($t > 0, s > 0$)
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea $V$ la vida útil del componente electrónico del Ejercicio 11, con distribución $Exp(lambda)$.
    #incisos(numbering: "a)")[
      + Hallar una expresión general para el cuantil $x_p$, es decir el valor que satisface $Prob(V <= x_p) = p$, con $0 < p < 1$. Verificar que $F_V$ es continua y estrictamente creciente en $(0, infinity)$, de modo que $x_p = F_V^(-1)(p)$ queda unívocamente determinado.
      + Calcular la mediana (cuantil $0.5$) de $V$ y compararla con $Esp(V) = 1 / lambda$. ¿Por qué la mediana resulta menor que la media? Interpretar con el gráfico.
      + El fabricante quiere ofrecer una garantía de $g$ meses, de modo que a lo sumo el 10% de los componentes falle dentro del período cubierto. ¿Cuánto debe valer $g$?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (9)]],
  [
    El rango intercuartil (IQR) de una v.a. se define como la diferencia entre el tercer cuartil y el primer cuartil. Hallar el IQR de $Z$, una v.a. con distribución $Normal(0, 1)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (12)]],
  [
    El diámetro $D$ (expresado en dm) del tronco de cierta especie de árboles es una variable aleatoria con función de densidad de probabilidad $f_D(x) = k x I_([0, 10])(x)$ (donde $I$ es la función indicadora).
    #incisos(numbering: "a)")[
      + ¿Cuál es la probabilidad de que el diámetro de un árbol de esa especie elegido al azar mida entre 4 y 6 dm?
      + Hallar la distribución de probabilidad de tamaños de árboles: pequeños ($x <= 3$), medianos ($3 < x <= 7$) y grandes ($x > 7$).
      + La sección transversal del tronco viene dada por otra variable aleatoria $A = pi D^2 / 4$. Calcular y comparar $Esp(D)$ y $Esp(A)$, ¿coincide $Esp(D)$ con $pi Esp(A)^2 / 4$? ¿Cuál de los dos ($D$ o $A$) representa la sección media de los árboles de la especie?
      + En un área del bosque hay 3 árboles de esa especie. Calcular la probabilidad de que exactamente 2 de ellos tengan el diámetro entre 4 y 6 dm.
      + ¿Cuántos árboles habría que muestrear en el bosque para que la probabilidad de encontrar al menos uno cuyo diámetro mida entre 4 y 6 dm sea mayor o igual que 0.95?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 2 (14)]],
  [
    Con el fin de encontrar una palabra clave, un motor de búsqueda de internet explora una secuencia de sitios de la web en orden aleatorio. Al iniciar la búsqueda, el motor elige, al azar y con igual probabilidad, una entre dos secuencias posibles de sitios. Se sabe que el 10% de los sitios de la primera secuencia contienen esta palabra clave, mientras que sólo el 5% de los sitios de la segunda contienen dicha palabra.
    #incisos(numbering: "a)")[
      + Si la búsqueda termina ni bien se encuentra un sitio que contenga la palabra clave, ¿cuál es la probabilidad de que más de 5 sitios deban ser explorados?
      + Si se sabe que el motor de búsqueda encontró la palabra clave en la sexta visita, ¿cuál es la probabilidad de que la haya encontrado en la segunda secuencia?
      + Si la búsqueda termina cuando se encuentran 2 sitios que contenga la palabra clave ¿cuál es la probabilidad de que deban explorarse exactamente 10 sitios?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (13)]],
  [
    Una muestra de tabaco puede provenir de dos variedades distintas, I y II, con probabilidades 0.35 y 0.65 respectivamente. El contenido de nicotina es una v.a., cuya distribución es $Normal(1.9, 0.16)$ en la variedad I y $Normal(2.2, 0.09)$ en la variedad II.
    #incisos(numbering: "a)")[
      + Hallar la probabilidad de que en una muestra elegida al azar el contenido de nicotina sea mayor o igual que 2.1.
      + Hallar la probabilidad de que dado que el contenido de nicotina es mayor que 2.1, la muestra provenga de la variedad I.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (22)]],
  [
    Sea $X$ una v.a. con distribución $Unif(0, 1)$. Hallar las fda y fdp de las siguientes variables aleatorias.
    #incisos(numbering: "a)")[
      + $c X + d$
      + $X^alpha$, para $alpha = 2$ y $alpha = 3$
      + $ln X$
      + $-frac(1, lambda) ln(1 - X)$, siendo $lambda > 0$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (2.14) (4)]],
  [
    Sea $X$ una variable aleatoria con fdp:
    $
      f_X(x) = cases(
        1 / 4 & "si " 0 < x < 1,
        3 / 8 & "si " 3 < x < 5,
        0 & "en otro caso"
      )
    $
    #incisos(numbering: "(a)")[
      + Encuentre la fda de $X$.
      + Sea $Y = 1 / X$. Encuentre la fdp $f_Y(y)$ para $Y$. Sugerencia: Considere tres casos: $1/5 <= y <= 1/3$, $1/3 <= y <= 1$, y $y >= 1$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (10)]],
  [
    La mediana de las desviaciones absolutas (MAD) de una v.a. se define como la mediana del valor absoluto de la diferencia entre la variable aleatoria y su mediana. Hallar la MAD de $Z$, una v.a. con distribución $Normal(0, 1)$. Sugerencia: Hallar la fda de $abs(Z)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (18)]],
  [
    Un sistema consta de 5 componentes electrónicos conectados en serie. Al fallar uno cualquiera de éstos se desconecta el sistema automáticamente. Se supone que los tiempos de vida de los componentes son independientes. Es decir, si se definen los eventos $A_i =$ {el $i$-ésimo componente dura por lo menos hasta el instante $t$}, con $i = 1, dots, 5$, estos eventos son independientes. Sea $X$ el momento en el cual el sistema se desconecta. Asuma que los componentes electrónicos son como los del ejercicio 11
    #incisos(numbering: "a)")[
      + Escribir el evento $X >= t$ en función de los $A_i$.
      + Usar la independencia de los $A_i$ para calcular $Prob(X >= t)$.
      + Hallar las funciones de distribución y de densidad de $X$. ¿A qué familia pertenece esta distribución?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    El monto de la pérdida ocasionada por un siniestro (en millones de pesos) es una variable aleatoria $X tilde Unif(0, 10)$. Una póliza de seguro cubre la pérdida hasta un tope de $6$, de modo que el pago que realiza la aseguradora es $Y = op("mín")(X, 6)$.
    #incisos(numbering: "a)")[
      + Hallar $F_Y$ y graficarla. Identificar los valores con probabilidad positiva.
      + Calcular $Esp(Y)$ y compararla con $Esp(X) = 5$. Interpretar la diferencia desde el punto de vista de la aseguradora.
      + Sea $Z = X - Y$ el excedente que queda a cargo del asegurado. Hallar $F_Z$ y $Esp(Z)$, y verificar que $Esp(Y) + Esp(Z) = Esp(X)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

= Ejercicios resueltos

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 1.5.2)]],
  [
    Considere el experimento de lanzar tres monedas equilibradas. Sea $X$ el número de caras obtenidas. Calcule y grafique la fda $F_X(x)$ asegurándose de que cumpla con las condiciones necesarias.
  ],
  [

    #let prob-caras(monedas, caras) = calc.binom(monedas, caras) / calc.pow(2, monedas)
    #let datos-monedas = {
      let n = 3
      let datos = ()
      for k in range(n + 1) {
        datos.push((k, prob-caras(n, k)))
      }
      datos
    }

    #grafico-fda(
      datos-monedas,
      x-min: -1,
    )

    #teorema-fda()
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (teorema 1.5.10)]],
  [
    Muestre que si las variables aleatorias $X$ e $Y$ están idénticamente distribuidas entonces $F_X(x) = F_Y(x)$ para todo $x$.
  ],
  [

    Definición de identicamente distribuidas
    for every set A ∈ B1, P(X ∈ A) = P(Y ∈ A).


    F_X(x) = P_X(X in (-inf, x\]) = P_Y(Y in (-inf, x\]) = F_Y(x)
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 2.1.4)]],
  [
    Relación Uniforme-Exponencial. Suponga que $X$ tiene una fdp uniforme: $f_X(x) = 1$ si $x in (0, 1)$ ($0$ en otro caso). Muestre que la fdp de la variable $Y = -log X$ es la función exponencial: $f_Y(y) = e^(-y)$ si $y in (0, infinity)$ ().
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 2.1.9)]],
  [
    Relación Normal-Chi#super[2]. Suponga que $X$ tiene una fdp normal estándar: $f_X(x) = frac(1, sqrt(2 pi)) e^(-x^2 / 2)$ con $x in (-infinity, infinity)$. Muestre que la fdp de la variable $Y = X^2$ es la función $chi^2$ de 1 grado de libertad: $f_Y(y) = frac(1, sqrt(2 pi)) frac(1, sqrt(y)) e^(-y / 2)$ con $y in (0, infinity)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Teorema 2.1.10)]],
  [
    (Un generador universal de números aleatorios.)
    #incisos(numbering: "a)")[
      + Sea $X$ una v.a. con fda $F$ continua y estrictamente creciente. Sea $Y = F(X)$. Muestre que $Y tilde Unif(0, 1)$ (transformación integral de probabilidad).
      + Ahora sea $U tilde Unif(0, 1)$ y sea $X = F^(-1)(U)$. Demuestre que $X tilde F$. Interprete y describa cómo utilizaría esto para generar números aleatorios con distribución arbitraria basado en la distribución uniforme.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Casella Berger 2024 (Ejemplo 3.2.5)]],
  [
    Una mecanógrafa comete en promedio un error cada 500 palabras. Una página típica contiene 300 palabras.
    #incisos(numbering: "1.")[
      + Exprese la probabilidad exacta de que no haya más de dos errores en 5 páginas (el resultado es $0.4230$).
      + Calcule la probabilidad aproximada utilizando $Poi(lambda = 3)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

= Ejercicios con implementación computacional

#ejercicio(
  titulo: [[ProbEst 2024, guía 2 (4,6)]],
  [
    Definir una función que, dados dos vectores $x = (x_1, dots, x_n)$ y $p = (p_1, dots, p_n)$, estime la esperanza y la varianza de la variable aleatoria discreta que toma valores $x_1, dots, x_n$ con probabilidades $p_1, dots, p_n$ respectivamente.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[algunas demostraciones en Casella Berger 2024 (secciones 3.2 y 3.3)]],
  [
    Realice histogramas de muestras grandes y verifique gráficamente la similitud de la siguientes distribuciones#footnote[Para otras relaciones aproximadas puede ver las líneas discontinuas en la Figura 1 de #link("https://en.wikipedia.org/wiki/Relationships_among_probability_distributions")[`https://en.wikipedia.org/wiki/Relationships_among_probability_distributions`]. Aunque no se pierda la (todavía más completa (e increíblemente diagramada (digo por la claridad (a pesar de la densidad de información)))) Figura 1 de Leemis & McQueston 2012 (#link("https://doi.org/10.1198/000313008X270448")[`https://doi.org/10.1198/000313008X270448`]).]:
    #incisos(numbering: "1.")[
      + $X tilde Bin(n, p)$ versus $X tilde Poi(n p)$ en el caso $n$ grande y $p$ chico.
      + $X tilde Bin(n, p)$ versus $X tilde Normal(n p, n p (1 - p))$ en el caso $n$ grande y $p$ no cercano a 0 o 1.
      + $X tilde GammaDist(alpha, beta)$ versus $X tilde Normal(alpha, beta)$ versus $X tilde Normal(alpha / beta, alpha / beta^2)$ en el caso $alpha >> beta$.
      + $X tilde op("Student")(n)$ versus $X tilde Normal(0, 1)$ en el caso $n$ grande.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[ProbEst 2024, guía 3 (25)]],
  [
    Transformación de variables. Grafique el resultado como histograma y compare con la distribución teórica.
    #incisos(numbering: "a)")[
      + Usando el Ejercicio 17 parte a), generar una variable aleatoria con distribución $Unif(3, 8)$ a partir de una $Unif(0, 1)$.
      + Usando el Ejercicio 17 parte d), generar una variable aleatoria con distribución $Exp(10)$ a partir de una $Unif(0, 1)$.
      + Generar una variable aleatoria con la siguiente distribución uniforme discreta: $p_X(k) = frac(1, 100)$ con $k = 0, 1, dots, 99$ a partir de una $Unif(0, 1)$.
      + Generar una variable aleatoria con distribución $Bin(1, 1/3)$ a partir de una $Unif(0, 1)$.
      + Generar una variable aleatoria con distribución $Poi(5)$ a partir de una $Unif(0, 1)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  titulo: [[Wasserman 2003 (2.14) (18)]],
  [
    Sea $X tilde Normal(3, 16)$. Resuelva lo siguiente utilizando un integrador numérico.
    #incisos(numbering: "a)")[
      + Calcule $Prob(X < 7)$; $Prob(X > -2)$; $Prob(0 <= X < 4)$.
      + Encuentre $x$ tal que $Prob(X > x) = 0.05$. Encuentre $x$ tal que $Prob(abs(X) > abs(x)) = 0.05$.
    ]
    Alternativamente, ¿cómo lo resolvería si tuviera una muestra de $n = 10000$ datos?
  ],
  [
    // Escribir la solución aquí
  ],
)

#seccion-extra()

#ejercicio-extra(
  fuente: [Casella & Berger - Statistical Inference (2nd Ed.), Cap. 3, Ej. 3.1],
  [
    Let $X$ be a random variable with the general discrete uniform($N_0, N_1$) distribution that puts equal probability on each of the values $N_0, N_0 + 1, dots, N_1$. Here $N_0 <= N_1$ and both are integers. Find expressions for $Esp X$ and $Var X$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio-extra(
  fuente: [Casella & Berger - Statistical Inference (2nd Ed.), Cap. 3, Ej. 3.2],
  [
    A manufacturer receives a lot of 100 parts from a vendor. The lot will be unacceptable if more than five of the parts are defective. The manufacturer is going to select randomly $K$ parts from the lot for inspection and the lot will be accepted if no defective parts are found in the sample.
    #incisos(numbering: "(a)")[
      + How large does $K$ have to be to ensure that the probability that the manufacturer accepts an unacceptable lot is less than .10?
      + Suppose the manufacturer decides to accept the lot if there is at most one defective in the sample. How large does $K$ have to be to ensure that the probability that the manufacturer accepts an unacceptable lot is less than .10?
    ]
  ],
  [

    Es la distribucion hipergeomtrica

    $frac(comb(M, x) comb(100 - M, K - x), comb(100, K))$

    Y reduciendolo, tendriamos un polinomio de grado 6. Se resuelve por metodos iterativos

    Tomamos M = 6, entonces nos queda la distribcuion < 0.1 y lo calculamos


    Para el B es M = 6 y el X = 1 y se podría resolver numericamente
  ],
)
