#import "template.typ": *
#import "regresionLineal.typ": *

#show: guia.with(
  numero: 6,
  titulo: "Regresión lineal, regresión logística y ANOVA",
)

= Regresión lineal simple

#ejercicio(
  titulo: [[Regresión lineal (distribución de los estimadores y diseño)]],
  [
    Considere el modelo condicional normal $Y_i = alpha + beta x_i + epsilon_i$, $epsilon_i iid Normal(0, sigma^2)$, con $x_1, dots, x_n$ fijos, y los estimadores de cuadrados mínimos $hat(beta) = S_(x y) / S_(x x)$ y $hat(alpha) = overline(Y) - hat(beta) overline(x)$ (Casella & Berger, teorema 11.3.3 y ejercicios 11.28 y 11.37).
    #incisos(numbering: "a)")[
      + Muestre que $hat(beta) = sum_(i=1)^n c_i Y_i$ con $c_i = (x_i - overline(x)) / S_(x x)$, y que $sum c_i = 0$, $sum c_i x_i = 1$ y $sum c_i^2 = 1 / S_(x x)$. Deduzca que $hat(beta) tilde Normal(beta, sigma^2 / S_(x x))$.
      + Muestre que $Cov(overline(Y), hat(beta)) = 0$ y deduzca que
        $
          hat(alpha) tilde Normal(alpha, sigma^2 / (n S_(x x)) sum_(i=1)^n x_i^2), quad Cov(hat(alpha), hat(beta)) = -(sigma^2 overline(x)) / S_(x x).
        $
        ¿Por qué la varianza de $hat(alpha)$ crece cuando $overline(x)$ se aleja de 0?
      + Muestre que el estimador de máxima verosimilitud de $sigma^2$ es $hat(sigma)^2 = 1 / n sum_(i=1)^n (Y_i - hat(alpha) - hat(beta) x_i)^2$. Usando que $RSS / sigma^2 tilde chi_(n-2)^2$, independiente de $(hat(alpha), hat(beta))$, calcule su sesgo, justifique el divisor $n - 2$ de $S^2 = RSS / (n - 2)$ y muestre que $(hat(beta) - beta) / (S / sqrt(S_(x x))) tilde t_(n-2)$.
      + Suponga que puede elegir dónde medir: los $n$ valores $x_i$ ($n$ par) tienen que estar en un intervalo $[A, B]$. ¿Dónde los ubicaría para que $Var(hat(beta))$ sea mínima? ¿Qué no podría detectar con ese diseño?
    ]
  ],
  [
    #incisos(numbering: "a)")[
      + Recordemos las definiciones $S_(x x) = sum_(i=1)^n (x_i - overline(x))^2$, $S_(x y) = sum_(i=1)^n (x_i - overline(x))(Y_i - overline(Y))$ y $c_i = frac(x_i - overline(x), S_(x x))$.

        *1. Propiedades de los pesos $c_i$:*
        - Suma de pesos igual a $0$:
          $
            sum_(i=1)^n c_i
            = sum_(i=1)^n frac(x_i - overline(x), S_(x x))
            = frac(1, S_(x x)) sum_(i=1)^n (x_i - overline(x))
            = frac(1, S_(x x)) (sum_(i=1)^n x_i - sum_(i=1)^n overline(x))
            = frac(1, S_(x x)) (n overline(x) - n overline(x))
            = 0.
          $
        - Producto con $x_i$ igual a $1$ (restando $overline(x) sum_(i=1)^n (x_i - overline(x)) = 0$):
          $
            sum_(i=1)^n c_i x_i
            = frac(1, S_(x x)) sum_(i=1)^n (x_i - overline(x)) x_i
            = frac(1, S_(x x)) (sum_(i=1)^n (x_i - overline(x)) x_i - overline(x) underbrace(sum_(i=1)^n (x_i - overline(x)), = 0))
            = frac(1, S_(x x)) sum_(i=1)^n (x_i - overline(x))^2
            = frac(S_(x x), S_(x x)) = 1.
          $
        - Suma de cuadrados igual a $1 / S_(x x)$:
          $
            sum_(i=1)^n c_i^2
            = sum_(i=1)^n (frac(x_i - overline(x), S_(x x)))^2
            = frac(1, S_(x x)^2) sum_(i=1)^n (x_i - overline(x))^2
            = frac(S_(x x), S_(x x)^2)
            = frac(1, S_(x x)).
          $

        *2. Expresión lineal de $hat(beta)$:*
        $
          hat(beta) = frac(S_(x y), S_(x x))
          = frac(1, S_(x x)) sum_(i=1)^n (x_i - overline(x)) (Y_i - overline(Y))
          = frac(1, S_(x x)) (sum_(i=1)^n (x_i - overline(x)) Y_i - overline(Y) underbrace(sum_(i=1)^n (x_i - overline(x)), = 0))
          = sum_(i=1)^n frac(x_i - overline(x), S_(x x)) Y_i
          = sum_(i=1)^n c_i Y_i.
        $

        *3. Distribución de $hat(beta)$:*
        Reemplazando el modelo $Y_i = alpha + beta x_i + epsilon_i$:
        $
          hat(beta) & = frac(1, S_(x x)) sum_(i=1)^n (x_i - overline(x)) (alpha + beta x_i + epsilon_i) \
                    & = alpha underbrace(frac(1, S_(x x)) sum_(i=1)^n (x_i - overline(x)), sum c_i = 0)
                      + beta underbrace(frac(1, S_(x x)) sum_(i=1)^n (x_i - overline(x)) x_i, sum c_i x_i = 1)
                      + sum_(i=1)^n frac(x_i - overline(x), S_(x x)) epsilon_i \
                    & = beta + sum_(i=1)^n c_i epsilon_i.
        $
        Como $epsilon_1, dots, epsilon_n iid Normal(0, sigma^2)$ y tanto $beta$ como los $c_i$ son constantes, $hat(beta)$ es una combinación lineal de normales independientes, por lo que tiene distribución Normal con:
        $
          Esp(hat(beta)) = beta + sum_(i=1)^n c_i underbrace(Esp(epsilon_i), = 0) = beta,
          quad
          Var(hat(beta)) = Var(sum_(i=1)^n c_i epsilon_i) = sum_(i=1)^n c_i^2 Var(epsilon_i) = sigma^2 sum_(i=1)^n c_i^2 = frac(sigma^2, S_(x x)).
        $
        Por lo tanto, $hat(beta) tilde Normal(beta, sigma^2 / S_(x x))$.


      + *1. Covarianza entre $overline(Y)$ y $hat(beta)$:*
        Partimos de la definición de covarianza:
        $
          Cov(overline(Y), hat(beta))
          = Esp((overline(Y) - Esp(overline(Y))) (hat(beta) - Esp(hat(beta)))).
        $
        Usando $Y_i = alpha + beta x_i + epsilon_i$ y la linealidad de la esperanza:
        $
          overline(Y) = frac(1, n) sum_(i=1)^n Y_i = frac(1, n) sum_(i=1)^n (alpha + beta x_i + epsilon_i) = alpha + beta overline(x) + overline(epsilon),
          quad
          Esp(overline(Y)) = alpha + beta overline(x) + underbrace(Esp(overline(epsilon)), = 0) = alpha + beta overline(x),
        $
        por lo que $overline(Y) - Esp(overline(Y)) = overline(epsilon) = frac(1, n) sum_(i=1)^n epsilon_i$. Además, por el inciso anterior, $hat(beta) - Esp(hat(beta)) = sum_(j=1)^n c_j epsilon_j$. Reemplazando en la covarianza:
        $
          Cov(overline(Y), hat(beta)) & = Esp((frac(1, n) sum_(i=1)^n epsilon_i) (sum_(j=1)^n c_j epsilon_j)) \
                                      & = frac(1, n) sum_(i=1)^n sum_(j=1)^n c_j Esp(epsilon_i epsilon_j).
        $
        Como $epsilon_1, dots, epsilon_n iid Normal(0, sigma^2)$, para $i != j$ se cumple $Esp(epsilon_i epsilon_j) = Esp(epsilon_i) Esp(epsilon_j) = 0$, mientras que para $i = j$ es $Esp(epsilon_i^2) = Var(epsilon_i) = sigma^2$. Así, solo sobreviven los términos con $i = j$:
        $
          Cov(overline(Y), hat(beta))
          = frac(1, n) sum_(i=1)^n c_i sigma^2
          = frac(sigma^2, n) underbrace(sum_(i=1)^n c_i, = 0)
          = 0.
        $
    ]
  ],
)

#ejercicio(
  titulo: [[Regresión lineal (rendimiento de viñedos, a mano)]],
  [
    Para predecir en julio la cosecha de uva se cuentan los racimos de las vides. La tabla da, para doce años, la cantidad de racimos $x$ y el rendimiento $Y$ (toneladas por acre) (Casella & Berger, ejemplos 11.3.1 y 11.3.4).

    #align(center)[
      #set text(size: 8.5pt)
      #table(
        columns: 13,
        align: center,
        stroke: (x, y) => (
          right: if x == 0 { 0.6pt + luma(80) } else { none },
          top: none,
          bottom: none,
          left: none,
        ),
        inset: (x: 4pt, y: 3pt),
        [$x$],
        [116.37],
        [82.77],
        [110.68],
        [97.50],
        [115.88],
        [80.19],
        [125.24],
        [116.15],
        [117.36],
        [93.31],
        [107.46],
        [122.30],

        [$y$], [5.6], [3.2], [4.5], [4.2], [5.2], [2.7], [4.8], [4.9], [4.7], [4.1], [4.4], [5.4],
      )
    ]

    Suponga el modelo condicional normal $Y_i = alpha + beta x_i + epsilon_i$, con $epsilon_1, dots, epsilon_n iid Normal(0, sigma^2)$. Puede usar la computadora para las sumas, pero no funciones de regresión.
    #incisos(numbering: "a)")[
      + Calcule $overline(x)$, $overline(y)$, $S_(x x)$, $S_(y y)$, $S_(x y)$ y los estimadores de cuadrados mínimos $hat(alpha)$ y $hat(beta)$. Interprete $hat(beta)$ en las unidades del problema.
      + Calcule las sumas de cuadrados $SST = S_(y y)$, $SSR = sum (hat(y)_i - overline(y))^2$ y $RSS = sum (y_i - hat(y)_i)^2$, verifique que $SST = SSR + RSS$ y calcule $S^2 = RSS / (n - 2)$.
      + Pruebe $H_0 : beta = 0$ contra $H_1 : beta != 0$ con nivel $0.05$, primero con el estadístico $t$ del Ejercicio 1 y después con $F = SSR / S^2$, que bajo $H_0$ tiene distribución $F_(1, n-2)$. Verifique que $F = t^2$ y que los dos tests rechazan en los mismos casos.
      + Construya un intervalo de confianza de nivel $0.95$ para $beta$. ¿Es coherente con el inciso anterior?
      + Calcule el coeficiente de determinación de dos maneras: como $SSR / SST$ y como el cuadrado del coeficiente de correlación muestral entre $x$ e $y$.
      + Construya un intervalo de confianza de nivel $0.95$ para el rendimiento medio $Esp(Y given x)$ en un año con $x = 100$ racimos y en otro con $x = 60$. ¿Por qué el segundo es más ancho? ¿Qué problema adicional tiene usar el modelo en $x = 60$?
    ]
  ],
  [
    #let datos-ej2 = (
      (116.37, 5.6),
      (82.77, 3.2),
      (110.68, 4.5),
      (97.50, 4.2),
      (115.88, 5.2),
      (80.19, 2.7),
      (125.24, 4.8),
      (116.15, 4.9),
      (117.36, 4.7),
      (93.31, 4.1),
      (107.46, 4.4),
      (122.30, 5.4),
    )
    #let mod = regresion-lineal(datos-ej2, alpha: 0.05)
    #let f4(v) = str(calc.round(float(v), digits: 4))
    #let f5(v) = str(calc.round(float(v), digits: 5))
    #let ic100 = ic-media-en(mod, 100)
    #let ic60 = ic-media-en(mod, 60)
    #let f-crit = mod.t-critico * mod.t-critico

    #mostrar-regresion(mod, decimales: 4)
    #grafico-regresion(
      mod,
      mostrar-banda: true,
      titulo: [Rendimiento de viñedos vs. cantidad de racimos],
      etiqueta-x: [Racimos ($x$)],
      etiqueta-y: [Rendimiento ($y$)],
    )

    #incisos(numbering: "a)")[
      + Con $n = #mod.n$ observaciones, calculamos las medias y sumas de cuadrados/productos centrados:
        $
          overline(x) = #f4(mod.x-media), quad
          overline(y) = #f4(mod.y-media), quad
          S_(x x) = #f4(mod.s-xx), quad
          S_(y y) = #f4(mod.s-yy), quad
          S_(x y) = #f4(mod.s-xy).
        $
        Los estimadores de cuadrados mínimos resultan:
        $
          hat(beta) = frac(S_(x y), S_(x x)) = #f5(mod.beta-hat),
          quad
          hat(alpha) = overline(y) - hat(beta) overline(x) = #f4(mod.alpha-hat).
        $
        *Interpretación de $hat(beta)$:* por cada racimo adicional que se cuenta en julio, el rendimiento esperado de la cosecha aumenta en promedio en $#f4(mod.beta-hat)$ toneladas por acre (aproximadamente $0.514$ toneladas por acre cada $10$ racimos adicionales).

      + Las sumas de cuadrados de la descomposición ANOVA son:
        $
          SST = S_(y y) = #f4(mod.sst), quad
          SSR = sum_(i=1)^n (hat(y)_i - overline(y))^2 = #f4(mod.ssr), quad
          RSS = sum_(i=1)^n (y_i - hat(y)_i)^2 = #f4(mod.rss).
        $
        Se verifica la identidad fundamental:
        $
          SSR + RSS = #f4(mod.ssr) + #f4(mod.rss) = #f4(mod.ssr + mod.rss) = SST.
        $
        El estimador insesgado de la varianza del error con $n - 2 = #mod.gl$ grados de libertad es:
        $
          S^2 = frac(RSS, n - 2) = frac(#f4(mod.rss), #str(mod.gl)) = #f5(mod.s2)
          quad imp quad
          S = #f4(mod.s) " ton/acre".
        $

      + Para contrastar $H_0 : beta = 0$ vs $H_1 : beta != 0$ con nivel $alpha = 0.05$ ($"gl" = n - 2 = #mod.gl$):
        - *Test $t$:* con $SE(hat(beta)) = S / sqrt(S_(x x)) = #f5(mod.se-beta)$ y cuantil crítico $t_(10, 0.975) = #f4(mod.t-critico)$:
          $
            t_"obs" = frac(hat(beta), S / sqrt(S_(x x))) = #f4(mod.t-beta).
          $
          Como $abs(t_"obs") = #f4(mod.t-beta) > #f4(mod.t-critico)$ (con $p"-valor" = #f5(mod.p-valor-beta) << 0.05$), se *rechaza $H_0$*.
        - *Test $F$:* bajo $H_0$, $F = SSR / S^2 tilde F_(1, 10)$, con valor crítico $F_(1, 10; 0.95) = t_(10, 0.975)^2 = #f4(f-crit)$:
          $
            F_"obs" = frac(SSR, S^2) = frac(#f4(mod.ssr), #f5(mod.s2)) = #f4(mod.f-stat).
          $
          Como $F_"obs" = #f4(mod.f-stat) > #f4(f-crit)$, también se *rechaza $H_0$*.
        - *Equivalencia:* se verifica exactamente que $t_"obs"^2 = (#f4(mod.t-beta))^2 = #f4(mod.t-beta * mod.t-beta) = F_"obs"$. Además, si $T tilde t_(n-2)$ entonces $T^2 tilde F_(1, n-2)$, y la región de rechazo bilateral $abs(T) > t_(n-2, 1 - alpha / 2)$ es idéntica a $T^2 > t_(n-2, 1 - alpha / 2)^2 = F_(1, n-2; 1 - alpha)$, por lo que ambos tests rechazan exactamente en los mismos casos.

      + El intervalo de confianza de nivel $0.95$ para $beta$ es:
        $
          hat(beta) plus.minus t_(10, 0.975) frac(S, sqrt(S_(x x)))
          = #f5(mod.beta-hat) plus.minus #f4(mod.t-critico) dot #f5(mod.se-beta)
          = [#f4(mod.ic-beta.at(0)), #f4(mod.ic-beta.at(1))].
        $
        *Coherencia:* sí, es totalmente coherente con el inciso anterior. Por la dualidad entre intervalos de confianza y tests bilaterales del mismo nivel ($alpha = 0.05$), como $0 in.not [#f4(mod.ic-beta.at(0)), #f4(mod.ic-beta.at(1))]$, el test bilateral rechaza $H_0 : beta = 0$.

      + Calculando el coeficiente de determinación de ambas maneras:
        $
          R^2 = frac(SSR, SST) = frac(#f4(mod.ssr), #f4(mod.sst)) = #f4(mod.r2),
        $
        y a partir del coeficiente de correlación muestral $r = S_(x y) / sqrt(S_(x x) S_(y y)) = #f4(mod.r)$:
        $
          r^2 = (#f4(mod.r))^2 = #f4(mod.r * mod.r).
        $
        Ambos valores coinciden exactamente: el modelo lineal explica aproximadamente el $83.4%$ de la variabilidad observada en el rendimiento.

      + Usando $hat(y)(x_0) plus.minus t_(10, 0.975) S sqrt(1 / n + (x_0 - overline(x))^2 / S_(x x))$ para $Esp(Y given x = x_0)$ con nivel $0.95$:
        - Para $x_0 = 100$: $hat(y)(100) = #f4(ic100.y-hat)$ y $SE = #f4(ic100.se)$, resultando:
          $
            IC_(0.95)(Esp(Y given x = 100)) = [#f4(ic100.inf), #f4(ic100.sup)] quad ("amplitud" = #f4(ic100.sup - ic100.inf)).
          $
        - Para $x_0 = 60$: $hat(y)(60) = #f4(ic60.y-hat)$ y $SE = #f4(ic60.se)$, resultando:
          $
            IC_(0.95)(Esp(Y given x = 60)) = [#f4(ic60.inf), #f4(ic60.sup)] quad ("amplitud" = #f4(ic60.sup - ic60.inf)).
          $
        - *¿Por qué el segundo es más ancho?* Porque el error estándar crece con la distancia $(x_0 - overline(x))^2$: $x = 100$ está muy cerca de $overline(x) = #f4(mod.x-media)$, mientras que $x = 60$ está mucho más alejado, lo que amplifica el efecto de la incertidumbre en la pendiente estimada $hat(beta)$.
        - *Problema adicional en $x = 60$:* es una *extrapolación* fuera del rango observado ($x in [80.19, 125.24]$). No hay evidencia empírica de que la relación siga siendo lineal (ni homocedástica) para valores tan bajos de racimos; de hecho, la ordenada al origen estimada es negativa ($hat(alpha) = #f4(mod.alpha-hat)$), lo cual carece de sentido físico para un rendimiento.
    ]
  ],
)

== Ejercicios con implementación computacional

#ejercicio(
  titulo: [[Regresión lineal (importancia de visualizar)]],
  [
    Vamos a analizar el cuarteto de Anscombe para mostrar las limitaciones de una regresión lineal “ingenua”. El cuarteto de Anscombe (1973) consta de cuatro conjuntos de datos con propiedades prácticamente iguales en términos de estadística descriptiva y regresión lineal, pero que visualmente revelan patrones completamente diferentes#footnote[#link("https://en.wikipedia.org/wiki/Anscombe's_quartet")[`https://en.wikipedia.org/wiki/Anscombe's_quartet`]. En seaborn: `df = sns.load_dataset('anscombe')`]. Utilizaremos en cada caso un modelo estadístico condicional normal como el que vimos en la teórica (ecuación 11.3.22 del Casella & Berger 2024):
    $ Y_i = alpha_0 + alpha_1 x_i + epsilon_i, quad (1 <= i <= n), quad "donde " epsilon_i tilde Normal(0, sigma^2) $
    Para cada dataset de Anscombe:
    #incisos(numbering: "a)")[
      + Regresión lineal.
        #incisos(numbering: "I)")[
          + Ajuste una recta por regresión lineal simple ordinaria.
          + Calcule el valor de cada estimador y su intervalo de confianza y el coeficiente de determinación $R^2$.
          + Grafique el dataset y la recta ajustada, incluyendo la banda de confianza de la regresión.
          + Grafique los residuos en función de los valores predichos $hat(Y)$ y realice un test de normalidad (por ejemplo, Shapiro–Wilk).
        ]
      + Análisis.
        #incisos(numbering: "I)")[
          + ¿Encuentra diferencias sustanciales en alguna de las métricas numéricas al comparar entre los datasets?
          + ¿Hay alguna hipótesis de la regresión lineal que no se cumpla para algún dataset? ¿Hay algún dataset para el cual se cumplan todas las hipótesis de la regresión lineal?
          + El resultado del test de normalidad para los residuos de los datasets I, II y IV dice que son compatibles con una distribución normal. ¿Qué información le da el gráfico en cada caso que no le da el test de normalidad?
          + ¿Qué información adicional mostraría en un reporte además de las métricas numéricas habituales?
        ]
    ]
  ],
  [
    #let ans-i = (
      (10, 8.04), (8, 6.95), (13, 7.58), (9, 8.81), (11, 8.33),
      (14, 9.96), (6, 7.24), (4, 4.26), (12, 10.84), (7, 4.82), (5, 5.68),
    )
    #let ans-ii = (
      (10, 9.14), (8, 8.14), (13, 8.74), (9, 8.77), (11, 9.26),
      (14, 8.10), (6, 6.13), (4, 3.10), (12, 9.13), (7, 7.26), (5, 4.74),
    )
    #let ans-iii = (
      (10, 7.46), (8, 6.77), (13, 12.74), (9, 7.11), (11, 7.81),
      (14, 8.84), (6, 6.08), (4, 5.39), (12, 8.15), (7, 6.42), (5, 5.73),
    )
    #let ans-iv = (
      (8, 6.58), (8, 5.76), (8, 7.71), (8, 8.84), (8, 8.47),
      (8, 7.04), (8, 5.25), (19, 12.50), (8, 5.56), (8, 7.91), (8, 6.89),
    )

    #let mod-i = regresion-lineal(ans-i, alpha: 0.05)
    #let mod-ii = regresion-lineal(ans-ii, alpha: 0.05)
    #let mod-iii = regresion-lineal(ans-iii, alpha: 0.05)
    #let mod-iv = regresion-lineal(ans-iv, alpha: 0.05)

    #let sw-i = shapiro-wilk(mod-i.residuos, alpha: 0.05)
    #let sw-ii = shapiro-wilk(mod-ii.residuos, alpha: 0.05)
    #let sw-iii = shapiro-wilk(mod-iii.residuos, alpha: 0.05)
    #let sw-iv = shapiro-wilk(mod-iv.residuos, alpha: 0.05)

    #let datasets = (
      (nombre: "I", mod: mod-i, sw: sw-i),
      (nombre: "II", mod: mod-ii, sw: sw-ii),
      (nombre: "III", mod: mod-iii, sw: sw-iii),
      (nombre: "IV", mod: mod-iv, sw: sw-iv),
    )
    #let f4(v) = str(calc.round(float(v), digits: 4))
    #let f3(v) = str(calc.round(float(v), digits: 3))

    #incisos(numbering: "a)")[
      + Regresión lineal ($n = 11$, $"gl" = 9$, $t_(9, 0.975) = #f4(mod-i.t-critico)$ para IC de nivel $95%$).
        #incisos(numbering: "I)")[
          + *Rectas ajustadas por mínimos cuadrados ordinarios:*
            - *Dataset I:* $hat(y) = #f4(mod-i.alpha-hat) + #f4(mod-i.beta-hat) x$
            - *Dataset II:* $hat(y) = #f4(mod-ii.alpha-hat) + #f4(mod-ii.beta-hat) x$
            - *Dataset III:* $hat(y) = #f4(mod-iii.alpha-hat) + #f4(mod-iii.beta-hat) x$
            - *Dataset IV:* $hat(y) = #f4(mod-iv.alpha-hat) + #f4(mod-iv.beta-hat) x$

          + *Estimadores, intervalos de confianza ($95%$) y $R^2$:*
            #v(0.3em)
            #align(center)[
              #set text(size: 8.6pt)
              #table(
                columns: (auto, auto, auto, auto, auto, auto, auto),
                align: (center, right, center, right, center, right, right),
                inset: (x: 5pt, y: 5pt),
                stroke: 0.5pt + color-borde-ej,
                fill: (_, y) => if y == 0 { color-fondo-ej },
                [*Dataset*], [*$hat(alpha)_0$*], [*$"IC"_(0.95)(alpha_0)$*], [*$hat(alpha)_1$*], [*$"IC"_(0.95)(alpha_1)$*], [*$S^2$ ($S$)*], [*$R^2$*],
                ..datasets.map(d => (
                  [*#d.nombre*],
                  [$#f4(d.mod.alpha-hat)$],
                  [$[#f3(d.mod.ic-alpha.at(0)), #f3(d.mod.ic-alpha.at(1))]$],
                  [$#f4(d.mod.beta-hat)$],
                  [$[#f3(d.mod.ic-beta.at(0)), #f3(d.mod.ic-beta.at(1))]$],
                  [$#f3(d.mod.s2)$ ($#f3(d.mod.s)$)],
                  [$#f4(d.mod.r2)$],
                )).flatten(),
              )
            ]

          + *Gráficos de dispersión, recta ajustada y banda de confianza ($95%$):*
            #v(0.3em)
            #grid(
              columns: (1fr, 1fr),
              column-gutter: 0.3cm,
              row-gutter: 0.4cm,
              ..datasets.map(d => grafico-regresion(
                d.mod,
                mostrar-banda: true,
                titulo: [Dataset #d.nombre],
                x-min: 3,
                x-max: 20,
                y-min: 2,
                y-max: 16,
                ancho: 5.8cm,
                alto: 3.8cm,
                decimales-etiqueta: 2,
              )),
            )

          + *Gráficos de residuos ($e_i$ vs $hat(y)_i$) y test de normalidad de Shapiro–Wilk:*
            #v(0.3em)
            #grid(
              columns: (1fr, 1fr),
              column-gutter: 0.3cm,
              row-gutter: 0.4cm,
              ..datasets.map(d => grafico-residuos(
                d.mod,
                titulo: [Residuos — Dataset #d.nombre],
                ancho: 5.8cm,
                alto: 3.6cm,
              )),
            )
            #v(0.4em)
            #align(center)[
              #set text(size: 9pt)
              #table(
                columns: (auto, auto, auto, auto),
                align: (center, right, right, left),
                inset: (x: 8pt, y: 5pt),
                stroke: 0.5pt + color-borde-ej,
                fill: (_, y) => if y == 0 { color-fondo-ej },
                [*Dataset*], [*Estadístico $W$*], [*$p$-valor*], [*Decisión ($alpha = 0.05$)*],
                ..datasets.map(d => (
                  [*#d.nombre*],
                  [$#f4(d.sw.w)$],
                  [$#f4(d.sw.p-valor)$],
                  if d.sw.rechaza [Rechaza normalidad] else [No rechaza normalidad],
                )).flatten(),
              )
            ]
        ]

      + // Análisis pendiente
    ]
  ],
)

#ejercicio(
  titulo: [[Regresión lineal (comparación de escenarios con errores gamma)]],
  [
    Considere un regresor $X$ que toma $n$ valores fijos distintos: $x_1, dots, x_n$. Para cada valor $x_i$ se realizan $m$ mediciones independientes de la variable respuesta $Y$, que no tiene una distribución normal sino tipo Gamma. Los valores medidos son $Y_(i j)$, donde $j = 1, dots, m$.

    Vamos a considerar dos escenarios.
    - *Escenario 1* (modelo de observaciones individuales):
      $ Y_(i j) = alpha_0 + alpha_1 x_i + epsilon_(i j), quad "para " 1 <= i <= n, 1 <= j <= m $
      donde $epsilon_(i j) tilde GammaDist(a, b) - a b$. Esta reparametrización asegura que $Esp(epsilon_(i j)) = 0$ y $Var(epsilon_(i j)) = a b^2$. La distribución Gamma es continua pero asimétrica, y el Teorema Central del Límite sugiere que para $m$ grande los promedios $overline(Y)_i = 1 / m sum_(j=1)^m Y_(i j)$ se distribuirán aproximadamente de forma normal.
    - *Escenario 2* (modelo de valores medios):
      $ overline(Y)_i = beta_0 + beta_1 x_i + delta_i, quad "para " 1 <= i <= n $
      donde $delta_i = 1 / m sum_(j=1)^m epsilon_(i j)$. Por las propiedades de la distribución Gamma y el TCL, $delta_i$ tendrá una distribución aproximadamente normal con media $0$ y varianza $(a b^2) / m$. Notar que el escenario 2 se arma en base a los datos del escenario 1.

    Se pide resolver lo siguiente.
    #incisos(numbering: "a)")[
      + Generación de datos sintéticos.
        #incisos(numbering: "I)")[
          + Defina los tamaños $n = 30$, $m = 50$, los parámetros de la regresión “poblacionales” $alpha_0 = 2$, $alpha_1 = 1.5$, y parámetros poblacionales de la distribución subyacente Gamma $a = 5$ (forma), $b = 1$ (escala). Genere los valores del regresor $x$ como una secuencia equiespaciada entre $0$ y $9$.
          + Genere $Y_(i j)$: para cada $x_i$ simule $m$ valores de $epsilon_(i j)$ a partir de la distribución $GammaDist(a, b) - a b$. Luego calcule $Y_(i j) = alpha_0 + alpha_1 x_i + epsilon_(i j)$. El conjunto de datos “escenario_1” debe tener $n times m$ filas.
          + Calcular valores medios: para cada $x_i$ calcule la media $overline(Y)_i$. El conjunto de datos “escenario_2” debe tener $n$ filas.
        ]
      + Ajuste de modelos.
        #incisos(numbering: "I)")[
          + Modelo 1: ajuste una recta por regresión lineal usando el conjunto de datos “escenario_1” utilizando todas las observaciones individuales.
          + Modelo 2: ajuste una recta por regresión lineal usando el conjunto de datos “escenario_2” utilizando los promedios de observaciones.
        ]
        Para ambos modelos, obtenga el valor de los estimadores $(hat(alpha)_0, hat(alpha)_1)$ y $(hat(beta)_0, hat(beta)_1)$, sus errores estándar y el $R^2$.
      + Comparaciones.
        #incisos(numbering: "I)")[
          + Estimadores. Compare $(hat(alpha)_0, hat(alpha)_1)$ con $(hat(beta)_0, hat(beta)_1)$. ¿Qué observa? Muestre que, como hay la misma cantidad $m$ de mediciones en cada $x_i$, las dos rectas de cuadrados mínimos coinciden. (Sugerencia: verifique que $sum_(i, j) (Y_(i j) - c - d x_i)^2 = sum_(i, j) (Y_(i j) - overline(Y)_i)^2 + m sum_i (overline(Y)_i - c - d x_i)^2$.) ¿Son estimadores sesgados de $(alpha_0, alpha_1)$?
          + Varianza. ¿Cuál es el valor teórico de $Var(hat(alpha)_1)$ en cada uno de los escenarios? Compare con los cuadrados de los errores estándar obtenidos. Si los estimadores son iguales, ¿por qué los errores estándar no lo son? ¿Con cuántos grados de libertad se estima la varianza residual en cada caso?
          + ¿Por qué el $R^2$ del modelo 2 es mucho más alto que el del modelo 1? ¿Quiere decir que el modelo 2 ajusta mejor?
        ]
      + Análisis de residuos. Para cada modelo realice lo siguiente:
        #incisos(numbering: "I)")[
          + Gráfico de residuos. Grafique el valor de los residuos en función de los valores predichos por la recta. ¿Observa algún patrón no lineal o tendencia sistemática a desviarse de la horizontal? ¿La varianza parece aproximadamente constante? (homocedasticidad) ¿Cómo se manifiesta la asimetría de la distribución subyacente Gamma?
          + Gráfico del histograma de residuos. Relacione con las distribuciones subyacentes.
          + Gráfico QQ normal. Grafique el valor del residuo obtenido para cada percentil versus el valor del percentil teórico de acuerdo a una distribución normal. Relacione las diferentes desviaciones de la diagonal con las características de cada conjunto de datos.
        ]
      + Más allá.
        #incisos(numbering: "I)")[
          + ¿Cómo afecta el valor del parámetro de forma $a$ de la distribución Gamma a los resultados y las interpretaciones? ¿Ve una interacción entre el valor de $a$ y la validez de la aproximación por TCL?
          + En caso de tener pocas mediciones por punto (es decir, $m$ relativamente chico), ¿en qué escenario confiaría más para los intervalos de confianza de los parámetros?
          + La distribución Gamma se usa comúnmente para modelar datos positivos asimétricos (tiempos de espera, montos de seguros, etc.). ¿Cómo afecta esto la interpretación de un modelo lineal que puede predecir valores negativos?
          + Un modelo estadístico quizás mejor definido para estos datos podría ser $Y given X tilde GammaDist(mu = alpha_0 + alpha_1 X, b)$ (en el formato del modelo condicional 11.3.22 del Casella & Berger 2024 que vimos en la teórica). En este caso la Gamma está reparametrizada en función de su valor medio $mu$ y el parámetro de escala original $b$, y su varianza pasa a depender de la media ($Var = mu b$). Compare con la forma de generar los datos del escenario 1 en este ejercicio y con las hipótesis del modelo lineal. Busque alguna función/librería que le permita ajustar una recta por regresión considerando que la variable de respuesta tiene distribución Gamma.
        ]
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

= Regresión logística

#ejercicio(
  titulo: [[Regresión logística (interpretación de los parámetros)]],
  [
    En el modelo de regresión logística, $Y_i tilde Bern(pi(x_i))$ independientes, con
    $ pi(x) = e^(alpha + beta x) / (1 + e^(alpha + beta x)) $
    (Casella & Berger, sección 12.3 y ejercicios 12.15 y 12.20).
    #incisos(numbering: "a)")[
      + Muestre que $log(pi(x) / (1 - pi(x))) = alpha + beta x$. Interprete $alpha$ y $beta$, y muestre que aumentar $x$ en una unidad multiplica las chances (_odds_) $pi / (1 - pi)$ por $e^beta$.
      + Muestre que $pi(-alpha / beta) = 1 / 2$ y que $pi(-alpha / beta + c) = 1 - pi(-alpha / beta - c)$ para todo $c$.
      + Muestre que $pi'(x) = beta pi(x) (1 - pi(x))$. ¿Para qué $x$ cambia más rápido la probabilidad?
      + Con $pi_i = pi(x_i)$, escriba la probabilidad de $Y_i = y_i$ como $pi_i^(y_i) (1 - pi_i)^(1 - y_i)$ y muestre que la log-verosimilitud de la muestra es
        $ log L(alpha, beta) = sum_(i=1)^n [y_i (alpha + beta x_i) - log(1 + e^(alpha + beta x_i))]. $
        Deduzca las ecuaciones de verosimilitud $sum (y_i - pi_i) = 0$ y $sum x_i (y_i - pi_i) = 0$ y compárelas con las ecuaciones normales de cuadrados mínimos. ¿Por qué no se pueden despejar $hat(alpha)$ y $hat(beta)$ en forma cerrada? ¿Qué dice la primera ecuación sobre $sum hat(pi)_i$?
      + Suponga $beta = 0$ y $0 < sum y_i < n$. Usando el inciso anterior, muestre que el estimador de máxima verosimilitud de $pi$ es $overline(y)$ y que el de $alpha$ es $hat(alpha)_0 = log((sum y_i) / (n - sum y_i))$.
      + Para los datos del Challenger (ejercicio siguiente) los estimadores de máxima verosimilitud son $hat(alpha) = 15.81$ y $hat(beta) = -0.243$, con $x$ en grados Fahrenheit. Calcule la temperatura en la que $hat(pi) = 1 / 2$, el factor por el que se multiplican las chances de falla cuando la temperatura baja $10 degree "F"$, y $hat(pi)$ a $53 degree "F"$ y a $31 degree "F"$. ¿Qué cuidado hay que tener con el valor en $31 degree "F"$?
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

== Ejercicios con implementación computacional

#ejercicio(
  titulo: [[Regresión logística (los O-rings del Challenger)]],
  [
    El transbordador Challenger explotó al despegar el 28 de enero de 1986 con una temperatura de $31 degree "F"$, por la falla de un O-ring. La tabla da la temperatura de los 23 lanzamientos previos y si hubo falla de algún O-ring (1) o no (0) (Casella & Berger, tabla 12.3.1).

    #align(center)[
      #set text(size: 9pt)
      #table(
        columns: 13,
        align: center,
        stroke: (x, y) => (
          right: if x == 0 { 0.6pt + luma(80) } else { none },
          bottom: if y == 1 { 0.6pt + luma(80) } else { none },
          top: none,
          left: none,
        ),
        inset: (x: 4pt, y: 3pt),
        [Temp.], [53], [57], [58], [63], [66], [67], [67], [68], [69], [70], [70], [70],
        [Falla], [1], [1], [1], [1], [0], [0], [0], [0], [0], [0], [0], [0],
        [Temp.], [70], [70], [72], [73], [75], [75], [76], [76], [78], [79], [81], [],
        [Falla], [1], [1], [0], [0], [0], [1], [0], [0], [0], [0], [0], [],
      )
    ]

    #incisos(numbering: "a)")[
      + Ajuste una recta por regresión lineal a la variable 0/1 en función de la temperatura y grafíquela junto con los datos. ¿Qué predice en $31 degree "F"$? ¿Qué hipótesis del modelo lineal no pueden cumplirse con una respuesta 0/1?
      + Ajuste la regresión logística por máxima verosimilitud (por ejemplo con `statsmodels`) y grafique la curva $hat(pi)(x)$ con los datos. Verifique que $(hat(alpha), hat(beta))$ cumple las dos ecuaciones de verosimilitud del ejercicio anterior.
      + Calcule la matriz de información $I(hat(alpha), hat(beta))$ (ecuación 12.3.10 del Casella & Berger), invierta y compare los errores estándar con los que da la librería. Construya el intervalo de confianza de Wald de nivel $0.95$ para $beta$.
      + Pruebe $H_0 : beta = 0$ con nivel $0.05$ de dos maneras: con el test de Wald y con el test de cociente de verosimilitud, usando que $-2 log lambda$ tiene distribución aproximada $chi_1^2$. Compare los p-valores.
      + Estime la probabilidad de falla a $31 degree "F"$ y dé un intervalo de confianza de nivel $0.95$ construyéndolo primero para $alpha + 31 beta$ y transformando después. Discuta el resultado teniendo en cuenta la temperatura más baja observada.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

= Análisis de la varianza de un factor

#ejercicio(
  titulo: [[ANOVA (toxinas y daño hepático, a mano)]],
  [
    Para comparar el efecto de tres toxinas sobre el hígado de truchas se midió el deterioro hepático (en unidades estándar) de peces expuestos a cada toxina y de un grupo control (Casella & Berger, ejemplo 11.2.1).

    #align(center)[
      #table(
        columns: 4,
        align: center,
        stroke: (x, y) => (
          bottom: if y == 0 { 0.6pt + luma(80) } else { none },
          top: none,
          left: none,
          right: none,
        ),
        inset: (x: 10pt, y: 3pt),
        [Toxina 1], [Toxina 2], [Toxina 3], [Control],
        [28], [33], [18], [11],
        [23], [36], [21], [14],
        [14], [34], [20], [11],
        [27], [29], [22], [16],
        [], [31], [24], [],
        [], [34], [], [],
      )
    ]

    #incisos(numbering: "a)")[
      + Escriba el modelo $Y_(i j) = theta_i + epsilon_(i j)$ con sus supuestos. Estime las medias $theta_i$ y la varianza común $sigma^2$ con la varianza combinada $S_p^2$.
      + Arme la tabla ANOVA y pruebe $H_0 : theta_1 = theta_2 = theta_3 = theta_4$ con nivel $0.05$. Calcule el p-valor.
      + Rechazar $H_0$ no dice qué grupos difieren. Compare los seis pares de grupos con tests $t$ que usen $S_p^2$ (con $N - k$ grados de libertad) y corrija por Bonferroni para que la probabilidad de cometer al menos un error de tipo I sea $0.05$. ¿Qué pares difieren?
      + Quédese solo con las toxinas 1 y 2. Calcule el estadístico $F$ del ANOVA con $k = 2$ y el estadístico $t$ de dos muestras con varianza combinada (Guía 5). Verifique que $F = t^2$.
    ]
  ],
  [
    // Escribir la solución aquí
  ],
)

== Ejercicios con implementación computacional

#ejercicio(
  titulo: [[ANOVA (distribución del estadístico F y supuestos)]],
  [
    Considere $k = 4$ grupos con $n_i = 5$ observaciones cada uno, todas $Normal(10, 2^2)$, de modo que $H_0$ es cierta.
    #incisos(numbering: "a)")[
      + Simule $10 thin 000$ experimentos. En cada uno calcule el estadístico $F$ del ANOVA. Compare el histograma de los $F$ con la densidad $F_(k-1, N-k)$ y estime la proporción de experimentos en los que el test de nivel $0.05$ rechaza $H_0$.
      + En cada experimento haga también los seis tests $t$ de a pares, cada uno con nivel $0.05$ y sin corrección. ¿En qué proporción de experimentos rechaza al menos uno? ¿Y con la corrección de Bonferroni? Compare con el inciso anterior.
      + Repita a) con varianzas distintas: $sigma = (1, 1, 1, 4)$, primero con $n = (10, 10, 10, 3)$ y después con $n = (3, 3, 3, 10)$, manteniendo todas las medias iguales. ¿Cuál es el nivel real del test en cada caso? ¿Qué supuesto del modelo falla y en qué dirección se equivoca el test?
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
