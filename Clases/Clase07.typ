#import "template.typ": *

#clase-header(
  7,
  "Covarianza, correlación y distribuciones muestrales",
  fuente: "Clases/Class7.txt",
  modalidad: "pizarron",
  notas: [Referencias a *Casella & Berger (2024)*, Secciones 4.5, 5.1 y 5.2. Clase dictada íntegramente en pizarrón (sin archivo PDF asociado; el archivo `Class7.txt` no incluye título explícito).],
)

== Covarianza y correlación (Sección 4.5)

#definicion-bloque(
  "Covarianza y correlación",
  origen: "Casella & Berger (2024), Defs. 4.5.1 y 4.5.2 — Class7.txt",
  [
    Sean $X$ e $Y$ dos variables aleatorias con medias $mu_X = Esp[X]$ y $mu_Y = Esp[Y]$ y varianzas finitas $sigma_X^2 = Var(X)$ y $sigma_Y^2 = Var(Y)$.

    + *Covarianza (Def. 4.5.1):* la covarianza entre $X$ e $Y$ se define como:
      $
        Cov(X, Y) = Esp[(X - mu_X)(Y - mu_Y)].
      $
      (Suele denotarse también $sigma_(X Y)$.)

    + *Correlación (Def. 4.5.2):* si además $sigma_X > 0$ y $sigma_Y > 0$, el *coeficiente de correlación (de Pearson)* entre $X$ e $Y$ se define como:
      $
        rho_(X Y) = Corr(X, Y) = frac(Cov(X, Y), sigma_X sigma_Y).
      $
  ],
  intuicion: [
    La covarianza mide la dirección de la asociación *lineal* entre $X$ e $Y$: es positiva si valores altos de $X$ tienden a acompañarse de valores altos de $Y$ (ambos factores tienen el mismo signo), y negativa si valores altos de $X$ tienden a acompañarse de valores bajos de $Y$. Sin embargo, $Cov(X, Y)$ depende de las unidades de medida (por ejemplo, pasar metros a centímetros la multiplica por $100$). La correlación divide por $sigma_X sigma_Y$ —es decir, es la covarianza de las variables estandarizadas $Z_X = (X - mu_X)/sigma_X$ y $Z_Y = (Y - mu_Y)/sigma_Y$—, resultando una medida *adimensional* e invariante ante cambios de escala positivos y traslaciones. Notar que $Cov(X, X) = Var(X)$ y $Corr(X, X) = 1$.
  ],
)

#teorema-bloque(
  "Descomposición (fórmula de cálculo) de la covarianza",
  origen: "Casella & Berger (2024), Teo. 4.5.3 — Class7.txt",
  hipotesis: [
    - $X$ e $Y$ son dos variables aleatorias con $Esp[X] = mu_X$, $Esp[Y] = mu_Y$ y $Esp[abs(X Y)] < infinity$.
  ],
  enunciado: [
    Para cualesquiera variables aleatorias $X$ e $Y$ que cumplan las hipótesis:
    $
      Cov(X, Y) = Esp[X Y] - mu_X mu_Y = Esp[X Y] - Esp[X] Esp[Y].
    $
  ],
  idea: [
    Se desarrolla el producto $(X - mu_X)(Y - mu_Y)$ y se aplica la linealidad de la esperanza, aprovechando que $mu_X$ y $mu_Y$ son constantes.
  ],
  demostracion: [
    Partiendo de la Definición 4.5.1:
    $
      Cov(X, Y)
      &= Esp[(X - mu_X)(Y - mu_Y)] \
      &= Esp[X Y - mu_X Y - mu_Y X + mu_X mu_Y] \
      &= Esp[X Y] - mu_X Esp[Y] - mu_Y Esp[X] + mu_X mu_Y \
      &= Esp[X Y] - mu_X mu_Y - mu_Y mu_X + mu_X mu_Y \
      &= Esp[X Y] - mu_X mu_Y.
    $
  ],
  aplicacion: [
    Es la fórmula práctica estándar para calcular covarianzas (generaliza $Var(X) = Esp[X^2] - (Esp[X])^2$). También hace evidente la simetría $Cov(X, Y) = Cov(Y, X)$ y la bilinealidad de la covarianza.
  ],
)

#teorema-bloque(
  "Covarianza y correlación de variables independientes",
  origen: "Casella & Berger (2024), Teo. 4.5.5 — Class7.txt",
  hipotesis: [
    - $X$ e $Y$ son variables aleatorias independientes con medias y varianzas finitas (y $sigma_X, sigma_Y > 0$ para definir $rho_(X Y)$).
  ],
  enunciado: [
    Si $X$ e $Y$ son independientes, entonces:
    $
      Cov(X, Y) = 0
      quad quad "y" quad quad
      rho_(X Y) = 0.
    $
  ],
  idea: [
    Se combinan el Teorema 4.5.3 y el Teorema 4.2.10 (la esperanza del producto de independientes es el producto de las esperanzas).
  ],
  demostracion: [
    Como $X$ e $Y$ son independientes, por el Teorema 4.2.10 (con $g(x) = x$ y $h(y) = y$) se cumple $Esp[X Y] = Esp[X] Esp[Y]$. Sustituyendo en el Teorema 4.5.3:
    $
      Cov(X, Y) = Esp[X Y] - Esp[X] Esp[Y] = 0.
    $
    En consecuencia, si $sigma_X > 0$ y $sigma_Y > 0$, resulta $rho_(X Y) = Cov(X, Y) / (sigma_X sigma_Y) = 0$.
  ],
  aplicacion: [
    *¡Advertencia fundamental! El recíproco es FALSO:* que $Cov(X, Y) = 0$ (no correlacionadas) *no* implica que $X$ e $Y$ sean independientes, porque la covarianza solo detecta asociación *lineal*.

    *Contraejemplo clásico:* sea $X tilde.op Unif(-1, 1)$ y defina $Y = X^2$. Entonces $X$ e $Y$ son fuertemente dependientes ($Y$ está completamente determinada por $X$). Sin embargo, por simetría $Esp[X] = 0$ y $Esp[X Y] = Esp[X^3] = 0$, luego $Cov(X, Y) = 0 - 0 = 0$. (Una excepción notable es la distribución normal bivariada, donde $rho_(X Y) = 0$ sí equivale a independencia.)
  ],
)

#teorema-bloque(
  "Varianza de una suma (combinación lineal) de variables aleatorias",
  origen: "Casella & Berger (2024), Teo. 4.5.6 — Class7.txt",
  hipotesis: [
    - $X$ e $Y$ son dos variables aleatorias con varianzas finitas.
    - $a, b in RR$ son constantes cualesquiera.
  ],
  enunciado: [
    Se verifica:
    $
      Var(a X + b Y) = a^2 Var(X) + b^2 Var(Y) + 2 a b Cov(X, Y).
    $
    En particular, si $X$ e $Y$ son independientes (o meramente no correlacionadas), entonces $Var(a X + b Y) = a^2 Var(X) + b^2 Var(Y)$.
  ],
  idea: [
    Por linealidad, la media de $a X + b Y$ es $a mu_X + b mu_Y$. Se aplica la definición de varianza, se reagrupa como $(a(X - mu_X) + b(Y - mu_Y))^2$, se expande el cuadrado y se toma esperanza.
  ],
  demostracion: [
    Sean $mu_X = Esp[X]$ y $mu_Y = Esp[Y]$. Por linealidad de la esperanza, $Esp[a X + b Y] = a mu_X + b mu_Y$. Luego:
    $
      Var(a X + b Y)
      &= Esp[((a X + b Y) - (a mu_X + b mu_Y))^2] \
      &= Esp[(a (X - mu_X) + b (Y - mu_Y))^2] \
      &= Esp[a^2 (X - mu_X)^2 + b^2 (Y - mu_Y)^2 + 2 a b (X - mu_X)(Y - mu_Y)] \
      &= a^2 Esp[(X - mu_X)^2] + b^2 Esp[(Y - mu_Y)^2] + 2 a b Esp[(X - mu_X)(Y - mu_Y)] \
      &= a^2 Var(X) + b^2 Var(Y) + 2 a b Cov(X, Y).
    $
    Si $X indep Y$, por el Teorema 4.5.5 se tiene $Cov(X, Y) = 0$ y el término cruzado desaparece.
  ],
  aplicacion: [
    Tomando $a = 1, b = -1$ se obtiene $Var(X - Y) = Var(X) + Var(Y) - 2 Cov(X, Y)$; si $X indep Y$, $Var(X - Y) = Var(X) + Var(Y)$ (las varianzas se *suman*, no se restan). El resultado se generaliza directamente a $n$ variables:
    $
      Var(sum_(i=1)^n a_i X_i) = sum_(i=1)^n a_i^2 Var(X_i) + 2 sum_(1 <= i < j <= n) a_i a_j Cov(X_i, X_j).
    $
  ],
)

#teorema-bloque(
  "Correlación y relación lineal",
  origen: "Casella & Berger (2024), Teo. 4.5.7 — Class7.txt",
  hipotesis: [
    - $X$ e $Y$ son variables aleatorias con medias $mu_X, mu_Y$ y varianzas finitas positivas $sigma_X^2 > 0$, $sigma_Y^2 > 0$.
  ],
  enunciado: [
    + $-1 <= rho_(X Y) <= 1$.
    + $abs(rho_(X Y)) = 1$ *si y solo si* existen constantes $a != 0$ y $b in RR$ tales que $P(Y = a X + b) = 1$. Más precisamente, si $rho_(X Y) = 1$ entonces $a > 0$, y si $rho_(X Y) = -1$ entonces $a < 0$.
  ],
  idea: [
    Se considera la función cuadrática $h(t) = Esp[((X - mu_X) t + (Y - mu_Y))^2] >= 0$ para todo $t in RR$ (equivalente a la desigualdad de Cauchy-Schwarz). Una parábola que nunca es negativa tiene discriminante menor o igual a cero, lo que da $rho_(X Y)^2 <= 1$. La igualdad se da si y solo si existe una raíz real $t_0$ tal que $h(t_0) = 0$, lo cual obliga a que la variable dentro del cuadrado sea cero con probabilidad $1$.
  ],
  demostracion: [
    + Definamos para todo $t in RR$:
      $
        h(t) = Esp[((X - mu_X) t + (Y - mu_Y))^2].
      $
      Como el integrando es siempre no negativo, $h(t) >= 0$ para todo $t in RR$. Desarrollando el cuadrado:
      $
        h(t) = sigma_X^2 t^2 + 2 Cov(X, Y) t + sigma_Y^2 >= 0, quad forall t in RR.
      $
      Como $sigma_X^2 > 0$, $h(t)$ es una función cuadrática convexa que nunca toma valores negativos; por lo tanto, su discriminante debe ser no positivo:
      $
        (2 Cov(X, Y))^2 - 4 sigma_X^2 sigma_Y^2 <= 0
        imp (Cov(X, Y))^2 <= sigma_X^2 sigma_Y^2.
      $
      Dividiendo por $sigma_X^2 sigma_Y^2 > 0$ resulta $rho_(X Y)^2 <= 1$, es decir, $-1 <= rho_(X Y) <= 1$.

    + *($imp$)* Si $abs(rho_(X Y)) = 1$, entonces el discriminante es exactamente $0$, por lo que existe una única raíz real $t_0 = -Cov(X, Y) / sigma_X^2 != 0$ tal que $h(t_0) = 0$:
      $
        Esp[((X - mu_X) t_0 + (Y - mu_Y))^2] = 0.
      $
      Una variable aleatoria no negativa con esperanza cero es igual a cero con probabilidad $1$. Por ende:
      $
        P(Y - mu_Y = -t_0 (X - mu_X)) = 1
        imp P(Y = a X + b) = 1,
      $
      donde $a = -t_0 = Cov(X, Y) / sigma_X^2 = rho_(X Y) (sigma_Y / sigma_X) != 0$ y $b = mu_Y - a mu_X$. Como $sigma_Y / sigma_X > 0$, el signo de $a$ coincide exactamente con el de $rho_(X Y)$.

      *($arrow.l.double$)* Recíprocamente, si $P(Y = a X + b) = 1$ con $a != 0$, entonces $mu_Y = a mu_X + b$, $sigma_Y = abs(a) sigma_X$ y $Cov(X, Y) = Cov(X, a X + b) = a sigma_X^2$. Por lo tanto:
      $
        rho_(X Y) = frac(a sigma_X^2, sigma_X (abs(a) sigma_X)) = frac(a, abs(a)) = plus.minus 1,
      $
      siendo $+1$ si $a > 0$ y $-1$ si $a < 0$.
  ],
  aplicacion: [
    Justifica interpretar $rho_(X Y)$ como la *intensidad de la relación lineal*: valores cercanos a $1$ o $-1$ indican que los pares $(X, Y)$ se concentran cerca de una recta de pendiente positiva o negativa, respectivamente. Además, la pendiente obtenida $a = rho_(X Y) (sigma_Y / sigma_X)$ es exactamente la pendiente de la recta de regresión lineal óptima (mínimos cuadrados poblacionales).
  ],
)

== Muestras aleatorias y estadísticos (Secciones 5.1 y 5.2)

#definicion-bloque(
  "Muestra aleatoria (variables iid)",
  origen: "Casella & Berger (2024), Def. 5.1.1 — Class7.txt",
  [
    Las variables aleatorias $X_1, X_2, dots, X_n$ forman una *muestra aleatoria* de tamaño $n$ proveniente de una población con fdp o fmp $f(x)$ si:
    + Son mutuamente independientes.
    + Cada $X_i$ tiene la misma distribución marginal $f(x)$.

    En tal caso se dice que $X_1, dots, X_n$ son *independientes e idénticamente distribuidas* (*iid*), y su fdp o fmp conjunta es:
    $
      f(x_1, x_2, dots, x_n) = f(x_1) f(x_2) dots.c f(x_n) = product_(i=1)^n f(x_i).
    $
    Si la población depende de un parámetro desconocido $theta$ (es decir, $f(x given theta)$), la densidad conjunta es $f(bold(x) given theta) = product_(i=1)^n f(x_i given theta)$.
  ],
  intuicion: [
    Modela el muestreo *con reposición* de una población finita, o bien el muestreo de una población infinita (como repeticiones independientes de un mismo experimento físico bajo idénticas condiciones). La suposición iid es el punto de partida estándar de la inferencia estadística clásica.
  ],
)

#definicion-bloque(
  "Estadístico, media muestral y varianza muestral",
  origen: "Casella & Berger (2024), Defs. 5.2.1, 5.2.2 y 5.2.3 — Class7.txt",
  [
    Sea $X_1, X_2, dots, X_n$ una muestra aleatoria de tamaño $n$ de una población, y sea $T(x_1, x_2, dots, x_n)$ una función real (o vectorial) cuyo dominio incluye el espacio muestral de $(X_1, dots, X_n)$.

    + *Estadístico (Def. 5.2.1):* la variable aleatoria (o vector aleatorio) $Y = T(X_1, X_2, dots, X_n)$ se denomina *estadístico*, con la condición esencial de que $T$ *no depende de ningún parámetro desconocido*. La distribución de probabilidad de un estadístico se llama *distribución muestral*.

    + *Media muestral (Def. 5.2.2):* es el promedio aritmético de las observaciones:
      $
        prom(X) = frac(X_1 + X_2 + dots + X_n, n) = frac(1, n) sum_(i=1)^n X_i.
      $

    + *Varianza muestral (Def. 5.2.3):* para $n >= 2$, es la suma de desvíos cuadráticos respecto de la media muestral dividida por $n - 1$:
      $
        S^2 = frac(1, n - 1) sum_(i=1)^n (X_i - prom(X))^2.
      $
      El *desvío estándar muestral* es $S = sqrt(S^2)$.
  ],
  intuicion: [
    Un estadístico es cualquier resumen *calculable a partir de los datos*: $prom(X)$, $S^2$, $max_i X_i$ y la mediana son estadísticos; en cambio, $sum (X_i - mu)^2 / n$ *no* es un estadístico si $mu$ es desconocida. Como cada $X_i$ es aleatoria, un estadístico también es una *variable aleatoria* (cambia de muestra en muestra) y por eso tiene esperanza, varianza y distribución propia. En el Teorema 5.2.6 veremos por qué $S^2$ divide por $n - 1$ y no por $n$.
  ],
)

#teorema-bloque(
  "El promedio minimiza la suma de cuadrados (descomposición de la varianza)",
  origen: "Casella & Berger (2024), Teo. 5.2.4 — Class7.txt",
  hipotesis: [
    - $x_1, x_2, dots, x_n in RR$ son números reales cualesquiera, con promedio $prom(x) = frac(1, n) sum_(i=1)^n x_i$.
    - $a in RR$ es cualquier constante real.
  ],
  enunciado: [
    + *Propiedad de mínimo y descomposición:* para todo $a in RR$,
      $
        sum_(i=1)^n (x_i - a)^2 = sum_(i=1)^n (x_i - prom(x))^2 + n (prom(x) - a)^2,
      $
      y por lo tanto:
      $
        min_(a in RR) sum_(i=1)^n (x_i - a)^2 = sum_(i=1)^n (x_i - prom(x))^2,
      $
      alcanzándose el mínimo de manera única en $a = prom(x)$.

    + *Fórmula alternativa para $s^2$:*
      $
        (n - 1) s^2 = sum_(i=1)^n (x_i - prom(x))^2 = sum_(i=1)^n x_i^2 - n prom(x)^2.
      $
  ],
  idea: [
    Se suma y resta $prom(x)$ dentro del paréntesis $(x_i - a)$, se desarrolla el cuadrado y se observa que el término cruzado se anula idénticamente porque la suma de los desvíos respecto del promedio es siempre cero ($sum (x_i - prom(x)) = 0$).
  ],
  demostracion: [
    + Escribimos $x_i - a = (x_i - prom(x)) + (prom(x) - a)$ y elevamos al cuadrado:
      $
        sum_(i=1)^n (x_i - a)^2
        &= sum_(i=1)^n ((x_i - prom(x)) + (prom(x) - a))^2 \
        &= sum_(i=1)^n (x_i - prom(x))^2 + 2 (prom(x) - a) sum_(i=1)^n (x_i - prom(x)) + sum_(i=1)^n (prom(x) - a)^2.
      $
      Como $sum_(i=1)^n (x_i - prom(x)) = sum_(i=1)^n x_i - n prom(x) = n prom(x) - n prom(x) = 0$, el término central desaparece:
      $
        sum_(i=1)^n (x_i - a)^2 = sum_(i=1)^n (x_i - prom(x))^2 + n (prom(x) - a)^2.
      $
      Dado que $n (prom(x) - a)^2 >= 0$ y vale $0$ si y solo si $a = prom(x)$, el mínimo único respecto de $a$ se alcanza en $a = prom(x)$.

    + Tomando $a = 0$ en la identidad anterior:
      $
        sum_(i=1)^n x_i^2 = sum_(i=1)^n (x_i - prom(x))^2 + n prom(x)^2
        imp sum_(i=1)^n (x_i - prom(x))^2 = sum_(i=1)^n x_i^2 - n prom(x)^2.
      $
  ],
  aplicacion: [
    Muestra que la media muestral es el «centro de masa» que mejor resume los datos en el sentido de *mínimos cuadrados* (en contraste con la mediana, que minimiza $sum abs(x_i - a)$). Además, evaluando la descomposición en $a = mu$ (la media poblacional), se obtiene la identidad fundamental para probar el Teorema 5.2.6 y el Teorema 5.3.1:
    $
      sum_(i=1)^n (X_i - mu)^2 = sum_(i=1)^n (X_i - prom(X))^2 + n (prom(X) - mu)^2.
    $
  ],
)

#teorema-bloque(
  tipo: "Lema",
  "Esperanza y varianza de una suma de funciones de una muestra aleatoria",
  origen: "Casella & Berger (2024), Lema 5.2.5 — Class7.txt",
  hipotesis: [
    - $X_1, X_2, dots, X_n$ es una muestra aleatoria (iid) de tamaño $n$ de una población.
    - $g(x)$ es una función real tal que $Esp[g(X_1)]$ y $Var(g(X_1))$ existen y son finitas.
  ],
  enunciado: [
    Se verifican:
    $
      Esp[sum_(i=1)^n g(X_i)] = n Esp[g(X_1)]
      quad quad "y" quad quad
      Var(sum_(i=1)^n g(X_i)) = n Var(g(X_1)).
    $
  ],
  idea: [
    Como las $X_i$ son idénticamente distribuidas, cada $g(X_i)$ tiene la misma esperanza y la misma varianza que $g(X_1)$. La primera igualdad sale por linealidad de la esperanza; la segunda usa además que las $g(X_i)$ son independientes entre sí (por Teo. 4.2.10), luego sus covarianzas cruzadas son cero.
  ],
  demostracion: [
    + *Esperanza:* por linealidad de la esperanza y distribución idéntica de las $X_i$:
      $
        Esp[sum_(i=1)^n g(X_i)] = sum_(i=1)^n Esp[g(X_i)] = sum_(i=1)^n Esp[g(X_1)] = n Esp[g(X_1)].
      $

    + *Varianza:* sea $mu_g = Esp[g(X_1)]$. Aplicando la definición de varianza:
      $
        Var(sum_(i=1)^n g(X_i))
        &= Esp[(sum_(i=1)^n (g(X_i) - mu_g))^2] \
        &= sum_(i=1)^n Esp[(g(X_i) - mu_g)^2] + 2 sum_(1 <= i < j <= n) Esp[(g(X_i) - mu_g)(g(X_j) - mu_g)].
      $
      Para cada $i != j$, como $X_i indep X_j$, por el Teorema 4.2.10 el término cruzado se factoriza en $Esp[g(X_i) - mu_g] Esp[g(X_j) - mu_g] = 0 dot.op 0 = 0$. Luego:
      $
        Var(sum_(i=1)^n g(X_i)) = sum_(i=1)^n Var(g(X_i)) = n Var(g(X_1)).
      $
  ],
  aplicacion: [
    Notar que la primera identidad *no requiere independencia* (solo idéntica distribución), mientras que la segunda sí la requiere (o al menos no correlación entre $g(X_i)$ y $g(X_j)$). Este lema se aplica inmediatamente con $g(x) = x$ para obtener los momentos de $prom(X)$ y con $g(x) = (x - mu)^2$ para los de $S^2$ (Teo. 5.2.6).
  ],
)

#teorema-bloque(
  "Esperanza y varianza de la media muestral y esperanza de la varianza muestral",
  origen: "Casella & Berger (2024), Teo. 5.2.6 — Class7.txt",
  hipotesis: [
    - $X_1, X_2, dots, X_n$ es una muestra aleatoria (iid) de tamaño $n$ ($n >= 2$ para $S^2$) de una población con media $mu = Esp[X_1]$ y varianza finita $sigma^2 = Var(X_1) < infinity$.
  ],
  enunciado: [
    Para cualquier población con media $mu$ y varianza finita $sigma^2$ (sin importar su forma):
    + $Esp[prom(X)] = mu$.
    + $Var(prom(X)) = frac(sigma^2, n)$ (y por ende el desvío estándar o error estándar de $prom(X)$ es $sigma / sqrt(n)$).
    + $Esp[S^2] = sigma^2$.
  ],
  idea: [
    Las partes (a) y (b) aplican el Lema 5.2.5 con $g(x) = x$ y sacan el factor $1 / n$ (que sale al cuadrado en la varianza). Para la parte (c), se usa la descomposición del Teorema 5.2.4 con $a = mu$: así se relaciona $sum (X_i - prom(X))^2$ con $sum (X_i - mu)^2$ y $(prom(X) - mu)^2$, cuyas esperanzas son conocidas por (b).
  ],
  demostracion: [
    + *Esperanza de $prom(X)$:*
      $
        Esp[prom(X)] = Esp[frac(1, n) sum_(i=1)^n X_i] = frac(1, n) Esp[sum_(i=1)^n X_i] = frac(1, n) (n mu) = mu.
      $

    + *Varianza de $prom(X)$:*
      $
        Var(prom(X)) = Var(frac(1, n) sum_(i=1)^n X_i) = frac(1, n^2) Var(sum_(i=1)^n X_i) = frac(1, n^2) (n sigma^2) = frac(sigma^2, n).
      $

    + *Esperanza de $S^2$:* por el Teorema 5.2.4 con $a = mu$,
      $
        sum_(i=1)^n (X_i - prom(X))^2 = sum_(i=1)^n (X_i - mu)^2 - n (prom(X) - mu)^2.
      $
      Dividiendo por $n - 1$ y tomando esperanza:
      $
        Esp[S^2]
        &= frac(1, n - 1) (sum_(i=1)^n Esp[(X_i - mu)^2] - n Esp[(prom(X) - mu)^2]) \
        &= frac(1, n - 1) (sum_(i=1)^n Var(X_i) - n Var(prom(X))) \
        &= frac(1, n - 1) (n sigma^2 - n dot.op frac(sigma^2, n))
        = frac(1, n - 1) (n - 1) sigma^2 = sigma^2.
      $
  ],
  aplicacion: [
    - *(a) y (c)* prueban que $prom(X)$ y $S^2$ son *estimadores insesgados* de $mu$ y $sigma^2$, respectivamente (ver Clase 8). Además, revelan el motivo de dividir por $n - 1$ en $S^2$ (*corrección de Bessel*): si dividiéramos por $n$, obtendríamos $Esp[est(sigma)^2] = frac(n - 1, n) sigma^2 < sigma^2$ porque los datos siempre están más cerca de su propio promedio $prom(X)$ que de la verdadera media $mu$ (Teo. 5.2.4).
    - *(b)* muestra que la incertidumbre de $prom(X)$ se reduce a ritmo $1 / sqrt(n)$ al aumentar el tamaño muestral (para reducir a la mitad el error estándar hay que *cuadruplicar* $n$).
    - *Cuidado:* aunque $Esp[S^2] = sigma^2$, en general $Esp[S] < sigma$ (por la desigualdad de Jensen, ya que $sqrt(dot.op)$ es estrictamente cóncava).
  ],
)
