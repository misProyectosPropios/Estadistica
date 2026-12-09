#import "template.typ": *
#import "teoremas.typ": *

#show: guia.with(
  numero: 0,
  titulo: "Repaso de análisis y álgebra",
)

= Combinatoria y Conteo

#ejercicio(
  [
    ¿Cuántas cadenas binarias (secuencias de 0s y 1s) de longitud $n$ existen? ¿Cuántas de ellas tienen exactamente $k$ unos?
  ],
  [


    Hay unas $2^n$ cadenas binarias de longitud _n_

    Existen unos $comb(n, k) 2^(n-k)$

  ],
)

#ejercicio(
  [
    Sea $G = (A union B, E)$ un grafo bipartito, donde $A$ y $B$ son los dos conjuntos de vértices (sin aristas dentro de un mismo conjunto). Consideramos únicamente los grafos bipartitos en los que cada vértice de $A$ tiene grado exactamente 1 (es decir, de cada vértice de $A$ sale una única arista hacia algún vértice de $B$).

    Si $abs(A) = 3$ y $abs(B) = 4$:
    #incisos(numbering: "(a)")[
      + ¿Cuántos grafos bipartitos distintos existen con esta propiedad (cada vértice de $A$ con grado exactamente 1)? Decimos que dos grafos $G_1$ y $G_2$ son distintos si existe un vértice $a in A$ que está conectado a un vértice distinto de $B$ en cada uno.
      + ¿Cuántos de ellos son además _emparejamientos (matchings)_, es decir, en los que además cada vértice de $B$ tiene grado a lo sumo 1 (ningún vértice de $B$ recibe dos aristas)?
    ]
  ],
  [

  ],
)

#ejercicio(
  [
    Un equipo de desarrollo tiene 10 programadores y necesita formar un grupo de 4 para un proyecto. ¿De cuántas formas se puede elegir ese grupo si todos los integrantes tienen el mismo rol? ¿Y si uno de ellos es designado _tech lead_?
  ],
  [
    Si se necesita formar un grupo de 4 programadores todos con el mismo rango para un proyecto, habría $comb(10, 4)$ formas de hacerlo.

    Si, en cambio, hay un _tech lead_, habría que asignar:
    $
      underbrace(comb(10, 1), "formas de seleccionar" \ "al tech lead") dot underbrace(comb(9, 3), "formas de elegir" \ "al resto")
    $
  ],
)

#ejercicio(
  [
    Un sistema genera tokens de acceso formados por 3 letras mayúsculas (26 opciones) seguidas de 4 dígitos (0-9), con repetición permitida en ambas partes. ¿Cuántos tokens distintos pueden generarse?
  ],
  [
    Se podrían generar unos $26^3 times 10^4$
  ],
)

#ejercicio(
  [
    ¿Cuántos _anagramas_ de las letras de la palabra #smallcaps[computación] pueden formarse? ¿Cuántas tienen las dos letras _c_ juntas? ¿Cuántas tienen siempre la letra _t_ a la izquierda de la letra _p_?
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Un grafo no dirigido con $n$ nodos puede tener o no una arista entre cada par de nodos.
    #incisos(numbering: "(a)")[
      + ¿Cuántos pares de nodos distintos existen en un grafo de $n$ nodos?
      + ¿Cuántos grafos no dirigidos distintos se pueden formar con $n$ nodos?
      + Para $n = 4$, ¿cuántos de esos grafos tienen exactamente 3 aristas?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Una cafetería de especialidad en Palermo vende laminados de 3 tipos distintos (croissant, roll, medialuna). Un cliente quiere comprar 5 laminados, sin importar en qué orden se las entreguen y pudiendo repetir tipo.
    #incisos(numbering: "(a)")[
      + ¿Cuántos pedidos distintos puede hacer el cliente?
      + Generalice: si compra $k$ facturas habiendo $n$ tipos disponibles, dé una fórmula en función de $k$ y $n$.
      + Si el cliente decide llevarse al menos un laminado de cada tipo, ¿cuántos pedidos distintos son posibles ahora?
    ]
  ],
  [
    #teorema-conteo()

    #incisos(numbering: "(a)")[
      + Como no importa el orden y se puede repetir el tipo ($n = 3$ tipos y $k = 5$ laminados), se trata de combinaciones con repetición. La cantidad de pedidos distintos que puede hacer el cliente es:
        $ comb(3 + 5 - 1, 5) = comb(7, 5) = 21 $

      + La generalización para $k$ facturas y $n$ tipos disponibles es, como se observa en el teorema:
        $ comb(n + k - 1, k) $

      + Si el cliente decide llevarse al menos un laminado de cada tipo, primero quedan fijos $3$ laminados (uno de cada tipo, de una única manera) y solo resta elegir libremente los $k' = 5 - 3 = 2$ laminados restantes entre los $n = 3$ tipos disponibles:
        $ comb(3 + 2 - 1, 2) = comb(4, 2) = 6 $
        (En general, para $n$ tipos y $k >= n$, restan elegirse $k' = k - n$ facturas, lo que da $comb(n + (k - n) - 1, k - n) = comb(k - 1, k - n) = comb(k - 1, n - 1)$ pedidos posibles.)
    ]
  ],
)

= Derivación en una Variable

#ejercicio(
  [
    Dada la función $ell(theta) = k ln theta + (n - k) ln(1 - theta)$, con $0 < theta < 1$ y $k, n$ enteros fijos con $0 < k < n$:
    #incisos(numbering: "(a)")[
      + Definir el dominio de $ell(theta)$ y calcular $ell'(theta)$ y $ell''(theta)$.
      + Encontrar los puntos críticos $hat(theta) in (0, 1)$.
      + Verificar que $ell''(hat(theta)) < 0$ y concluir que es un máximo global en $(0, 1)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Consideremos la función _sigmoidea_ $sigma(x) = display(1 / (1 + e^(-x)))$
    #incisos(numbering: "(a)")[
      + Calcular $sigma'(x)$.
      + Mostrar que $sigma'(x) = sigma(x) (1 - sigma(x))$.
      + Calcular $sigma'(0)$ y determinar en qué punto $x$ la función crece más rápido.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

= Integración en una Variable

#ejercicio(
  [
    Calcular las siguientes integrales impropias. En cada caso, escribí primero la integral como límite de una integral ordinaria.
    #incisos(numbering: "(a)")[
      + $display(integral_0^infinity e^(-lambda x) dd(x))$, con $lambda > 0$.
      + $display(integral_0^infinity x e^(-x) dd(x))$.
      + $display(integral_0^infinity x^2 e^(-x) dd(x))$.
    ]
    Encontrar la relación de recurrencia entre estas integrales y responder: ¿cuánto vale $display(integral_0^infinity x^n e^(-x) dd(x))$?
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Considerar la función $f(x) = c (1 - x)$ para $x in [0, 1]$ y $f(x) = 0$ en otro caso.
    #incisos(numbering: "(a)")[
      + Encontrar el valor de $c > 0$ tal que $display(integral_(-infinity)^infinity f(x) dd(x) = 1)$.
      + Calcular $display(integral_0^1 x f(x) dd(x))$.
      + Calcular $display(integral_0^1 x^2 f(x) dd(x))$ y luego $display(integral_0^1 x^2 f(x) dd(x) - (integral_0^1 x f(x) dd(x))^2)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea la función gamma: $Gamma(alpha) = display(integral_0^infinity x^(alpha - 1) e^(-x) dd(x))$ para $alpha > 0$.
    #incisos(numbering: "(a)")[
      + Calcular a mano $Gamma(1)$, $Gamma(2)$ y $Gamma(3)$ directamente.
      + Utilizar integración por partes y demostrar que $Gamma(alpha + 1) = alpha Gamma(alpha)$.
      + Concluir que $Gamma(n) = (n - 1)!$ para todo entero $n >= 1$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea $G(x) = display(integral_0^x e^(-t^2) dd(t))$.
    #incisos(numbering: "(a)")[
      + Usando el Teorema Fundamental del Cálculo, calcular $G'(x)$.
      + Sea ahora $H(x) = display(integral_0^(x^3) e^(-t^2) dd(t))$. Calcular $H'(x)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea $f$ una función continua con $display(integral_(-infinity)^infinity f(x) dd(x) = 1)$. Demostrá que para cualquier constante real $mu$, la función $g(x) = f(x - mu)$ también satisface $display(integral_(-infinity)^infinity g(x) dd(x) = 1)$.

    Luego, Calcular $display(integral_(-infinity)^infinity x f(-x) dd(x))$ asumiendo que $display(integral_(-infinity)^infinity x f(x) dd(x) = m)$.
  ],
  [
    // Escribir la solución aquí
  ],
)

= Cálculo en Varias Variables

#ejercicio(
  [
    Calcular todas las derivadas parciales de primer orden:
    #incisos(numbering: "(a)")[
      + $f(x, y) = x^2 y + 3 x y^3 - 7$
      + $f(x, y) = e^(x + 2 y)$
      + $f(x, y) = ln(x y) + x^2 e^(-y)$
      + $f(x, y) = display(x^2 / (x^2 + y^2))$
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea
    $ F(mu, v) = -n / 2 ln(v) - 1 / (2 v) sum_(i=1)^n (x_i - mu)^2, quad v > 0, $
    donde $x_1, dots, x_n$ y $n$ son constantes fijas.
    #incisos(numbering: "(a)")[
      + Calcular $pderiv(F, mu)$ y hallar el valor crítico de $mu$.
      + Calcular $pderiv(F, v)$ y hallar el valor crítico de $v$.
    ]
    _Sugerencia:_ Expandir el término cuadrático de $sum_(i=1)^n (x_i - mu)^2$.
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Calcular las siguientes integrales dobles:
    #incisos(numbering: "(a)")[
      + $display(integral_0^1 integral_0^1 (x^2 + y^2) dd(y) dd(x))$
      + $display(integral_0^1 integral_0^x 6 x y dd(y) dd(x))$
      + $display(integral_0^1 integral_y^1 e^(x^2) dd(x) dd(y))$
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Considerar la región triangular $T = {(x, y) : x >= 0, y >= 0, x + y <= 1}$.
    #incisos(numbering: "(a)")[
      + Calcular $integral.double_T dd(A)$ (el área de $T$).
      + Encontrar la constante $c$ tal que $integral.double_T c dd(A) = 1$.
      + Con el valor hallado de $c$, calcular $integral.double_T x dot c dd(A)$ y, por simetría, $integral.double_T y dot c dd(A)$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Sea $h(x, y) = e^(-(x + y))$ para $x >= 0$, $y >= 0$.
    #incisos(numbering: "(a)")[
      + Calcular $display(integral_0^infinity integral_0^infinity h(x, y) dd(y) dd(x))$.
      + Calcular $display(integral_0^infinity h(x, y) dd(y))$ (integrando solo sobre $y$, el resultado es una función de $x$).
      + Verificar que el resultado de (b), integrado sobre $x$, da lo mismo que (a).
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

#ejercicio(
  [
    Calcular
    $ I^2 = integral.double_(RR^2) e^(-(x^2 + y^2) / 2) dd(A). $
    Concluí cuánto vale $I = display(integral_(-infinity)^infinity e^(-x^2 / 2) dd(x))$.

    _Sugerencia:_ Recordar el cambio de coordenadas polares ($x = r cos theta$, $y = r sin theta$, $dd(A) = r dd(r) dd(theta)$).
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
