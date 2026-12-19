#import "template.typ": *

#clase-header(
  18,
  "Evaluación, selección de modelos y validación cruzada",
  fuente: "Clases/Class18-validacion cruzada.pdf",
  modalidad: "slides",
  notas: "Clase solo en diapositivas (sin transcripción .txt); se incorporan formalizaciones, la descomposición sesgo-varianza, el atajo LOOCV en OLS y un ejemplo numérico completo.",
)

== 1. Del enfoque inferencial a la evaluación y selección de modelos

Hasta aquí nos enfocamos principalmente en inferir parámetros de una distribución subyacente. En esta clase el objetivo se desplaza hacia dos preguntas prácticas (p. 1):
1. *Selección de modelos:* elegir entre dos o más modelos (o configuraciones) distintos.
2. *Evaluación de modelos:* estimar cómo se va a comportar un modelo frente a *datos que nunca vio* (*error de generalización*).

#definicion-bloque(
  "Modelo, hiperparámetros y parámetros",
  origen: "Diapositivas, p. 2",
  [
    - *Modelo:* elección estructural de cómo representar el proceso o relación subyacente. *Ejemplos:* en regresión, relación lineal vs. cuadrática; en clasificación, árbol de decisión vs. SVM.
    - *Hiperparámetros:* valores que se especifican *antes* de realizar el aprendizaje y que controlan el proceso de ajuste. *Ejemplos:* en regresión, el número de términos (grado del polinomio); en árboles de decisión, el criterio de división (Gini Gain, Information Gain), la cantidad de hijos permitidos (binarios vs. $n$-arios), el criterio de parada (ej. `max_depth`) y la estrategia de poda.
    - *Parámetros:* valores internos del modelo que se *ajustan* automáticamente al ejecutar el algoritmo sobre un conjunto de datos y representan las reglas aprendidas. *Ejemplos:* los coeficientes $est(beta)_j$ en regresión lineal; las preguntas y umbrales en cada nodo de un árbol.
  ],
  intuicion: [
    Los *parámetros* se aprenden con los datos de entrenamiento; los *hiperparámetros* se eligen comparando el desempeño en datos de validación.
  ],
)

=== ¿Dónde medir la performance?

Medir la performance sobre los mismos datos usados para entrenar *no es una buena idea* (p. 3), porque el modelo fue optimizado precisamente para ajustarse a ellos y su error aparente resulta sistemáticamente optimista (sobreajuste). Por eso se separa un porcentaje de los datos para evaluar el modelo durante el desarrollo: los *datos de validación*.

#profundizacion(titulo: "Descomposición sesgo-varianza y optimismo del error de entrenamiento")[
  Conectando con el error cuadrático medio ($ECM$) de clases anteriores, consideremos un problema de regresión $Y = f(X) + epsilon$, con $Esp[epsilon] = 0$, $Var(epsilon) = sigma^2$ y $epsilon indep X$.

  #teorema-bloque(
    tipo: "Teorema",
    "Descomposición sesgo-varianza del error de predicción",
    origen: "Complemento teórico (Hastie, Tibshirani & Friedman / ISLR)",
    hipotesis: [
      - $Y_0 = f(x_0) + epsilon_0$ es una nueva observación independiente del conjunto de entrenamiento $cal(D)$, con $Esp[epsilon_0] = 0$ y $Var(epsilon_0) = sigma^2$.
      - $est(f)(x_0)$ es la predicción en $x_0$ obtenida al ajustar un modelo sobre la muestra aleatoria $cal(D)$, con $Esp[est(f)(x_0)^2] < oo$.
    ],
    enunciado: [
      El error cuadrático medio de predicción esperado en $x_0$ (promediado sobre $cal(D)$ y $epsilon_0$) se descompone como
      $ Esp[(Y_0 - est(f)(x_0))^2] = underbrace(sigma^2, "error irreducible") + underbrace((Esp[est(f)(x_0)] - f(x_0))^2, Sesgo(est(f)(x_0))^2) + underbrace(Var(est(f)(x_0)), "varianza"). $
    ],
    idea: [
      Sumar y restar $f(x_0)$ y $Esp[est(f)(x_0)]$ dentro del cuadrado y usar que $epsilon_0$ es independiente de $est(f)(x_0)$ y tiene media nula.
    ],
    demostracion: [
      Sea $m = Esp[est(f)(x_0)]$. Escribimos $Y_0 - est(f)(x_0) = epsilon_0 + (f(x_0) - m) + (m - est(f)(x_0))$. Al elevar al cuadrado y tomar esperanza:
      $
        Esp[(Y_0 - est(f)(x_0))^2] &= Esp[epsilon_0^2] + (f(x_0) - m)^2 + Esp[(m - est(f)(x_0))^2] \
        &quad + 2 Esp[epsilon_0](f(x_0) - m) + 2 Esp[epsilon_0 (m - est(f)(x_0))] \
        &quad + 2 (f(x_0) - m) Esp[m - est(f)(x_0)].
      $
      Los tres términos cruzados se anulan porque $Esp[epsilon_0] = 0$, $epsilon_0 indep est(f)(x_0)$ y $Esp[m - est(f)(x_0)] = 0$. Como $Esp[epsilon_0^2] = sigma^2$ y $Esp[(m - est(f)(x_0))^2] = Var(est(f)(x_0))$, queda probada la identidad.
    ],
    aplicacion: [
      Un modelo demasiado simple tiene *alto sesgo* (subajuste / *underfitting*); uno demasiado flexible tiene *alta varianza* (sobreajuste / *overfitting*): reduce el error de entrenamiento, pero empeora en datos nuevos. La validación cruzada estima directamente este error fuera de la muestra para hallar el punto de equilibrio.
    ],
  )

  *Optimismo del error de entrenamiento:* si $est(f) = argmin_(f in cal(F)) (1 / n) sum_(i=1)^n L(Y_i, f(X_i))$, para cualquier $f in cal(F)$ fija se cumple $(1 / n) sum_i L(Y_i, est(f)(X_i)) <= (1 / n) sum_i L(Y_i, f(X_i))$. Tomando esperanza en $cal(D)$ y luego tomando el ínfimo sobre $f$, el error de entrenamiento esperado subestima sistemáticamente al riesgo de generalización $Esp[L(Y_0, est(f)(X_0))]$.
]

== 2. Esquemas de validación cruzada

La idea general consiste en entrenar el modelo con *algunos* de los datos y evaluar cómo funciona en los *otros* (pp. 4–6). Las principales alternativas son:

1. *Partición aleatoria única:* entrenar con $P\%$ y validar con $(100 - P)\%$ (p. 4). *Problemas:* la estimación depende mucho de la suerte de esa única partición (alta varianza) y se entrena con menos datos (lo que introduce sesgo optimista/pesimista: suele *sobreestimar* el error del modelo entrenado con el $100\%$).
2. *Partición aleatoria repetida ($times N$):* repetir la división $P\% / (100 - P)\%$ varias veces al azar y promediar las métricas (p. 5, *Monte Carlo CV*). *Problemas:* reduce la varianza, pero algunas observaciones pueden no caer nunca en validación y otras muchas veces; además las repeticiones son dependientes.
3. *$k$-fold cross-validation:* particionar sistemáticamente los datos en $k$ bloques disjuntos de modo que *cada observación* se use exactamente una vez para validar.
4. *Leave-one-out (LOOCV) y otras:* caso límite de $k$-fold con $k = n$ (se entrena con $n - 1$ datos y se valida en el dato restante).

#definicion-bloque(
  "Algoritmo de k-fold cross-validation",
  origen: "Diapositivas, pp. 7–8",
  [
    1. Desordenar aleatoriamente los datos (o no, según su estructura temporal/de grupos).
    2. Particionar el conjunto de desarrollo $cal(D)$ de tamaño $n$ en $k$ subconjuntos (*folds*) disjuntos $F_1, dots, F_k$ aproximadamente del mismo tamaño ($m approx n slash k$).
    3. Para $j = 1, dots, k$:
       - Entrenar el modelo usando todos los folds excepto $F_j$, obteniendo $est(f)^(-j)$.
       - Predecir en el fold restante $F_j$ y calcular la métrica de error o desempeño $M_j$.
    4. Promediar las $k$ métricas:
       $ est("CV")_k = 1 / k sum_(j=1)^k M_j. $
    Cuando $k = n$, cada fold tiene un único punto y se obtiene *Leave-One-Out CV*:
    $ est("LOOCV") = 1 / n sum_(i=1)^n L(Y_i, est(f)^(-i)(X_i)). $
  ],
  intuicion: [
    En $k$-fold CV estamos entrenando $k$ veces el *mismo* modelo con los *mismos* hiperparámetros sobre conjuntos ligeramente distintos (lo que produce $k$ conjuntos distintos de parámetros). El promedio estima el desempeño de la elección *modelo + hiperparámetros* (p. 9).
  ],
)

=== Selección de modelos, conjunto *hold-out* y búsqueda de hiperparámetros

- *Misma partición para comparar (p. 9):* al comparar distintas configuraciones de hiperparámetros (o distintos modelos), debemos evaluar *todas* sobre exactamente la misma partición de folds, evitando que una configuración gane solo por haber recibido un fold de validación más fácil.
- *Conjunto Hold-out / Control / Test (pp. 10–11):* si después de elegir la mejor configuración queremos *reportar* una estimación honesta de su performance final, no debemos reportar el mismo número de CV usado para seleccionarla (porque al quedarnos con el mínimo sobre muchos candidatos aparece un sesgo optimista de selección). El protocolo correcto es:
  1. Al comenzar, separar un conjunto *Hold-out* (ej. $20\%$) y *no tocarlo* hasta el final.
  2. Realizar todas las pruebas, ajustes y validaciones cruzadas sobre el conjunto de *Desarrollo* (ej. $80\%$).
  3. Reentrenar la combinación ganadora con todo el conjunto de desarrollo y evaluarla *una sola vez* en el conjunto Hold-out.
- *Estrategias de búsqueda de hiperparámetros (p. 12):*
  - *Grid search:* definir valores candidatos para cada hiperparámetro y evaluar *todas* las combinaciones del producto cartesiano mediante $k$-fold CV.
  - *Random search:* explorar combinaciones al azar (mucho más eficiente cuando solo algunos hiperparámetros influyen realmente en el desempeño, ya que no desperdicia evaluaciones repitiendo valores de hiperparámetros irrelevantes).
  - *Otras opciones:* Latin Square, Latin Hypercube y muestreo ortogonal.
  - Al finalizar, nos quedamos con la combinación ganadora y entrenamos un único modelo usando todos los datos disponibles (p. 12).

== 3. Variantes según la estructura de los datos

Antes de mezclar y dividir los datos, conviene preguntarse (p. 13): *¿es necesario mezclar al azar? ¿Es bueno hacerlo? ¿Cómo están ordenados los datos? ¿Cómo están balanceadas las clases?*

- *Stratified $k$-fold CV (p. 14):* en problemas de clasificación (especialmente con clases desbalanceadas), los folds se construyen respetando en cada uno la *misma proporción de clases* que en el conjunto original. Evita que un fold quede sin representantes de la clase minoritaria.
- *Temporal series $k$-fold CV (p. 15, ventana expansiva):* en series temporales *no* se debe mezclar al azar porque se filtrarían datos "del futuro" al entrenamiento (*data leakage* temporal). En cada iteración se entrena con el pasado $[1, t_j]$ y se valida con el bloque futuro inmediato $(t_j, t_(j+1)]$, quitando el futuro.
- *Blocked time series CV (p. 16, ventana deslizante / por bloques):* cada split entrena con una ventana de pasado *reciente* de tamaño fijo y valida en el bloque siguiente. Es preferible cuando la relación evoluciona en el tiempo y agregar todo el pasado lejano metería ruido.

#profundizacion(titulo: "Fuga de datos (data leakage) y regla de oro")[
  Un error muy frecuente es aplicar transformaciones supervisadas o estadísticas —como estandarizar variables (media y desvío), imputar faltantes o seleccionar atributos— sobre *todo* el conjunto de desarrollo *antes* de dividir en folds. Eso filtra información del fold de validación hacia el entrenamiento y produce métricas artificialmente optimistas. *Regla de oro:* todo paso de preprocesamiento debe ajustarse exclusivamente dentro de los $k - 1$ folds de entrenamiento y luego aplicarse al fold de validación.
]

== 4. Tradeoff sesgo-varianza y ejemplo numérico de LOOCV

#ecuacion-bloque(
  "Atajo algebraico para LOOCV en regresión lineal (OLS)",
  origen: "Complemento teórico (ISLR, ec. 5.2)",
  [
    En un modelo lineal ajustado por mínimos cuadrados ordinarios (OLS), no hace falta reajustar el modelo $n$ veces para calcular LOOCV con pérdida cuadrática. Si $est(y)_i$ son los valores ajustados con *todos* los datos y $h_(i i) = (X (X^T X)^(-1) X^T)_(i i)$ es el $i$-ésimo elemento de la diagonal de la matriz *hat* (*leverage*), entonces:
    $ est("LOOCV") = 1 / n sum_(i=1)^n ((y_i - est(y)_i) / (1 - h_(i i)))^2. $
    En regresión lineal simple, $h_(i i) = 1 / n + (x_i - prom(x))^2 / (sum_(l=1)^n (x_l - prom(x))^2)$.
  ],
  comentario: [
    El factor $(1 - h_(i i))^(-2)$ penaliza más los residuos de puntos con alto *leverage* (alejados del centro $prom(x)$), ya que quitar esos puntos mueve mucho más la recta ajustada.
  ],
)

#ejemplo-bloque(
  "Selección del grado polinomial mediante LOOCV",
  origen: "Ejemplo numérico complementario",
  [
    Consideremos $n = 4$ observaciones: $(0, 0), (1, 2), (2, 2), (3, 4)$. Comparar el error cuadrático medio de entrenamiento ($MSE_"train"$) y el error $est("LOOCV")$ para modelos polinomiales de grado $d = 0$ (constante), $d = 1$ (lineal) y $d = 2$ (cuadrático).
  ],
  resolucion: [
    - *Grado $d = 0$ (constante $est(y) = prom(y)$):*
      Con todos los datos, $prom(y) = 8 / 4 = 2$, residuos $(-2, 0, 0, 2)$, luego $MSE_"train" = (4 + 0 + 0 + 4) / 4 = 2.000$.
      Dejando una observación afuera:
      - Sin $(0, 0)$: $prom(y)^(-1) = 8 / 3 imp e_1 = -8 / 3$.
      - Sin $(1, 2)$ o $(2, 2)$: $prom(y)^(-i) = 6 / 3 = 2 imp e_2 = e_3 = 0$.
      - Sin $(3, 4)$: $prom(y)^(-4) = 4 / 3 imp e_4 = 8 / 3$.
      Así, $est("LOOCV")_0 = (1 / 4)(64 / 9 + 0 + 0 + 64 / 9) = 32 / 9 approx 3.556$.

    - *Grado $d = 1$ (lineal):*
      Tenemos $prom(x) = 1.5$, $prom(y) = 2$, $S_(x x) = 5$, $S_(x y) = 6$, luego $est(beta)_1 = 6 / 5 = 1.2$ y $est(beta)_0 = 2 - 1.2(1.5) = 0.2$.
      Predicciones: $(0.2, 1.4, 2.6, 3.8)$; residuos: $(-0.2, 0.6, -0.6, 0.2)$.
      $ MSE_"train" = (0.04 + 0.36 + 0.36 + 0.04) / 4 = 0.200. $
      Calculamos los *leverages*: $h_(1 1) = h_(4 4) = 0.25 + 2.25 / 5 = 0.70$ y $h_(2 2) = h_(3 3) = 0.25 + 0.25 / 5 = 0.30$ (suman $2$, el número de parámetros). Usando el atajo de LOOCV:
      $ est("LOOCV")_1 = 1 / 4 ( (-0.2 / 0.3)^2 + (0.6 / 0.7)^2 + (-0.6 / 0.7)^2 + (0.2 / 0.3)^2 ) = 1 / 4 (8 / 9 + 72 / 49) = 260 / 441 approx 0.590. $

    - *Grado $d = 2$ (cuadrático):*
      Por simetría de los datos alrededor de $(1.5, 2)$, el ajuste global tiene $est(beta)_2 = 0$, dando $MSE_"train" = 0.200$. Sin embargo, al quitar 1 punto, la parábola interpola exactamente los 3 restantes:
      - Sin $(0, 0)$: pasa por $(1, 2), (2, 2), (3, 4)$, que es $est(f)^(-1)(x) = (x - 1)(x - 2) + 2$. En $x = 0$ predice $4$, luego $e_1 = -4$.
      - Sin $(1, 2)$: pasa por $(0, 0), (2, 2), (3, 4)$, que es $est(f)^(-2)(x) = x + (1 / 3) x (x - 2)$. En $x = 1$ predice $2 / 3$, luego $e_2 = 4 / 3$.
      - Por simetría, $e_3 = -4 / 3$ y $e_4 = 4$.
      Entonces $est("LOOCV")_2 = (1 / 4)(16 + 16 / 9 + 16 / 9 + 16) = 80 / 9 approx 8.889$.

    *Conclusión:* el error de entrenamiento no distingue $d = 1$ de $d = 2$ (y con $d = 3$ caería a $0$), mientras que LOOCV identifica claramente el sobreajuste de $d = 2$ y selecciona $d = 1$ ($0.590$ frente a $3.556$ y $8.889$).
  ],
)

== 5. La estadística de los promedios en $k$-fold CV

Cuando obtenemos las $k$ performances $M_1, dots, M_k$ (p. 17), es tentador calcular un intervalo de confianza ingenuo $prom(M) plus.minus z_(alpha slash 2) s_M / sqrt(k)$. *¿Son variables independientes?* **No:** los conjuntos de entrenamiento se solapan fuertemente (en 5-fold CV, dos folds comparten el $75\%$ de sus datos de entrenamiento) y además *cada dato* actúa tanto de entrenamiento en $k - 1$ rondas como de validación en $1$ ronda.

#teorema-bloque(
  tipo: "Teorema",
  "Inexistencia de estimador insesgado universal de la varianza de k-fold CV",
  origen: "Diapositivas, p. 18 — Bengio & Grandvalet (2004), JMLR 5, 1089–1105",
  hipotesis: [
    - Sea $est("CV")_k = (1 / n) sum_(i=1)^n e_i$ el estimador de $k$-fold CV del error de generalización, donde $e_i$ es el error sobre la observación $i$ cuando cae en su fold de validación (de tamaño $m = n slash k$).
    - No se restringe la familia de distribuciones generadoras de los datos ni el algoritmo de aprendizaje.
  ],
  enunciado: [
    *No existe ningún estimador universal insesgado* (válido bajo todas las distribuciones) de $Var(est("CV")_k)$.
  ],
  idea: [
    Por simetría de permutaciones, la matriz de covarianza $n times n$ de los errores $(e_1, dots, e_n)$ tiene solo tres entradas distintas: la varianza $sigma_e^2 = Var(e_i)$, la covarianza *dentro* de un mismo fold $omega = Cov(e_i, e_j)$ y la covarianza *entre* folds distintos $gamma = Cov(e_i, e_j)$.
  ],
  demostracion: [
    *(Esquema resumido del artículo).* Sumando todas las entradas de la matriz de covarianza:
    $ Var(est("CV")_k) = 1 / n^2 (n sigma_e^2 + n (m - 1) omega + n (n - m) gamma) = 1 / n sigma_e^2 + (m - 1) / n omega + (n - m) / n gamma. $
    Esta matriz posee únicamente tres autovalores distintos (correspondientes a tres grados de libertad: $sigma_e^2, omega, gamma$). En contraste, con una sola realización de la muestra solo es posible construir dos estadísticos cuadráticos independientes (varianza intra-fold y entre-folds), por lo que no se puede identificar $gamma$ por separado sin supuestos adicionales. (La prueba rigurosa completa se encuentra en Bengio & Grandvalet, 2004.)
  ],
  aplicacion: [
    El estimador ingenuo ignora las covarianzas positivas $omega$ y $gamma$, y por lo tanto *subestima groseramente* la varianza real de $est("CV")_k$. En consecuencia, los intervalos de confianza estándar y los tests $t$ ingenuos basados en $k$-fold CV tienen falsos positivos excesivos.
  ],
)

=== Resultados recientes sobre qué estima CV y la elección de $k$

- *Bates, Hastie & Tibshirani (2024), JASA 119, 1434–1445 (p. 19):* prueban que en regresión lineal por OLS (y fenómenos análogos en *data splitting*, *bootstrap* y $C_p$ de Mallows), CV *no* estima el error de predicción condicional del modelo concreto $est(f)_cal(D)$ ajustado a nuestros datos, sino el *error de predicción promedio* de modelos ajustados sobre otros conjuntos de entrenamiento no vistos de la misma población ($Esp["Err"(est(f))]$). Confirman que los IC estándar de CV tienen cobertura muy inferior a la nominal y proponen *nested cross-validation* para estimar la varianza con mayor precisión.
- *Abedin, Xu & Uddin (2026), Scientific Reports 16, 6084 (p. 20):* evalúan empíricamente $k in {3, dots, 20}$ en 4 clasificadores (SVM, árboles de decisión, regresión logística y KNN) sobre 12 datasets. En todos los casos la *varianza entre folds aumentó al crecer $k$* (estimaciones fold a fold menos estables), mientras que el sesgo dependió del algoritmo y del dataset (KNN y SVM tendieron a mostrar sesgo creciente con $k$; árboles fueron más estables; regresión logística mostró patrones mixtos). Concluyen que los valores por defecto $k = 5$ o $10$ no son universalmente óptimos.

#profundizacion(titulo: "Tradeoff sesgo-varianza al elegir k (LOOCV vs. k-fold)")[
  - *Sesgo:* al crecer $k$, cada conjunto de entrenamiento tiene tamaño $n (k - 1) / k$, más cercano a $n$. Por eso LOOCV ($k = n$) tiene *muy bajo sesgo* para estimar el error esperado a tamaño muestral $n$, mientras que $k = 2$ (o hold-out 50/50) suele *sobreestimar* el error si la curva de aprendizaje todavía mejora con más datos.
  - *Varianza:* en LOOCV se promedian $n$ errores provenientes de modelos casi idénticos (comparten $n - 2$ de $n - 1$ datos), por lo que están fuertemente correlacionados positivamente. Si $M_1, dots, M_k$ tienen varianza $v$ y correlación común $rho > 0$, entonces
    $ Var(prom(M)) = v / k (1 + (k - 1) rho) ->_(k -> oo) rho v > 0. $
    Cuando $rho$ es alto (típico en LOOCV con algoritmos inestables), aumentar $k$ no reduce la varianza a cero y puede incluso aumentarla.
  - *Regla práctica:* $k = 5$ o $k = 10$ suelen ofrecer un buen compromiso entre sesgo, varianza y costo computacional, recordando que (como advierte Abedin et al., 2026) no son óptimos en todos los escenarios. Al seleccionar complejidad (ej. grado o regularización), suele aplicarse la *regla de un error estándar*: elegir el modelo más parsimonioso cuyo error CV esté dentro de un error estándar del mínimo.
]
