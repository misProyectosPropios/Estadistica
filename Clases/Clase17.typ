#import "template.typ": *

#clase-header(
  17,
  "Clasificación y métricas de evaluación",
  fuente: "Clases/Class17-clasificacion.pdf",
  modalidad: "slides",
  notas: "Clase solo en diapositivas (sin transcripción .txt); se incluyen demostraciones y desarrollos complementarios. Nota: no existe archivo de Clase 16 en `Clases/`.",
)

== 1. El problema de clasificación

A diferencia de la regresión —donde la variable respuesta $Y$ es continua—, en *clasificación* buscamos predecir el valor de una variable aleatoria *discreta* $Y$ a partir de un vector de atributos o características $X$ (cuyas componentes pueden ser discretas o continuas).

#definicion-bloque(
  "Regla de clasificación (clasificador)",
  origen: "Diapositivas, p. 1",
  [
    Sea $(X_1, Y_1), dots, (X_n, Y_n)$ una muestra aleatoria donde cada vector de entrada pertenece a un espacio de características
    $ X_i = (X_(i 1), X_(i 2), dots, X_(i d)) in cal(X) subset RR^d $
    y cada etiqueta $Y_i$ toma valores en un conjunto *finito* $cal(Y)$ (por ejemplo, $cal(Y) = {0, 1}$ en clasificación binaria, o $cal(Y) = {0, 1, dots, K - 1}$ en clasificación multiclase).

    Una *regla de clasificación* (o *clasificador*) es una función
    $ h : cal(X) -> cal(Y). $
    Cuando observamos un nuevo vector $X$, predecimos su clase mediante $est(Y) = h(X)$.
  ],
  intuicion: [
    Un clasificador particiona el espacio $cal(X)$ en regiones de decisión, una por cada clase posible. (En la diapositiva 1 aparece escrito $cal(X) subset RR$ por simplicidad tipográfica; en general $cal(X) subset RR^d$.)
  ],
)

#profundizacion(titulo: "Clasificador óptimo de Bayes (conexión con probabilidad condicional)")[
  ¿Cuál es el mejor clasificador posible si conociéramos la distribución conjunta exacta de $(X, Y)$? La pérdida natural más simple es la *pérdida 0–1*, $L(y, est(y)) = ind(y != est(y))$, cuyo valor esperado es la *tasa de error* (riesgo de clasificación):
  $ R(h) = P(h(X) != Y) = Esp[ind(h(X) != Y)]. $

  #teorema-bloque(
    tipo: "Teorema",
    "Optimalidad del clasificador de Bayes",
    origen: "Complemento teórico (teoría de la decisión)",
    hipotesis: [
      - $(X, Y)$ es un par aleatorio con $X in cal(X) subset RR^d$ y $Y in cal(Y)$ finito.
      - Se mide el desempeño mediante el riesgo 0–1: $R(h) = P(h(X) != Y)$.
      - Se conoce la distribución condicional posterior $eta_y (x) = P(Y = y given X = x)$ para todo $y in cal(Y)$.
    ],
    enunciado: [
      La regla de Bayes
      $ h^*(x) = argmax_(y in cal(Y)) P(Y = y given X = x) $
      minimiza el riesgo $R(h)$ entre *todas* las funciones medibles $h : cal(X) -> cal(Y)$, es decir, $R(h^*) <= R(h)$ para cualquier $h$. Además, el riesgo mínimo (*error de Bayes*) es
      $ R^* = R(h^*) = Esp[1 - max_(y in cal(Y)) P(Y = y given X)]. $
      En el caso binario $cal(Y) = {0, 1}$, llamando $eta(x) = P(Y = 1 given X = x)$, se tiene
      $ h^*(x) = cases(1 & "si" eta(x) >= 1 slash 2, 0 & "si" eta(x) < 1 slash 2). $
    ],
    idea: [
      Aplicar la ley de esperanza iterada condicionando en $X = x$ y minimizar la probabilidad de error *punto a punto* en cada $x in cal(X)$.
    ],
    demostracion: [
      Para cualquier clasificador $h : cal(X) -> cal(Y)$ y cualquier $x in cal(X)$, la probabilidad condicional de cometer un error dado $X = x$ es
      $
        P(h(X) != Y given X = x) &= 1 - P(Y = h(x) given X = x) \
        &>= 1 - max_(y in cal(Y)) P(Y = y given X = x) \
        &= 1 - P(Y = h^*(x) given X = x) \
        &= P(h^*(X) != Y given X = x).
      $
      Tomando esperanza respecto de $X$ a ambos lados y usando la ley de esperanza total ($Esp[P(dot given X)] = P(dot)$), resulta
      $ R(h) = Esp[P(h(X) != Y given X)] >= Esp[P(h^*(X) != Y given X)] = R(h^*). $
    ],
    aplicacion: [
      Como en la práctica desconocemos $P(Y = y given X = x)$, el enfoque *discriminativo probabilístico* (como la regresión logística) estima primero $est(eta)(x) approx P(Y = 1 given X = x)$ a partir de la muestra y luego aplica la regla de Bayes sustituyendo $eta$ por $est(eta)$ (clasificador *plug-in*). El error de Bayes $R^*$ también muestra que, si las nubes de datos se solapan, *ningún* clasificador puede alcanzar error cero.
    ],
  )
]

== 2. Clasificación con regresión logística y umbral de decisión

En las diapositivas 2–6 se ilustra la clasificación binaria bidimensional ($d = 2$, atributos $X_1, X_2$, clase $Y in {0, 1}$) usando regresión logística (vista en la Clase 14).

#ecuacion-bloque(
  "Modelo logístico y frontera de decisión lineal",
  origen: "Diapositivas, pp. 2–4",
  [
    Sea $pi_i = P(Y_i = 1 given X_(1 i), X_(2 i))$. El modelo de regresión logística vincula la probabilidad de pertenecer a la clase 1 con una combinación lineal de los predictores mediante la función logit:
    $ logit(pi_i) = ln(pi_i / (1 - pi_i)) = alpha + beta_1 X_(1 i) + beta_2 X_(2 i), $
    o equivalentemente, despejando $pi_i$ mediante la función sigmoidea:
    $ pi_i = 1 / (1 + exp(-(alpha + beta_1 X_(1 i) + beta_2 X_(2 i)))). $
    Fijado un *umbral de decisión* $t in (0, 1)$, la regla de clasificación es
    $ h_t (x) = cases(1 & "si" est(pi)(x) >= t, 0 & "si" est(pi)(x) < t). $
    En particular, para $t = 0.5$ se cumple $ln(0.5 / 0.5) = 0$, por lo que la *frontera de decisión* es la recta
    $ est(alpha) + est(beta)_1 X_1 + est(beta)_2 X_2 = 0. $
  ],
  comentario: [
    En las diapositivas se escribe un término $+ epsilon_i$ al final de la ecuación del logit por analogía con la regresión lineal. En el modelo lineal generalizado (GLM) formal, no hay error aditivo en el logit: la aleatoriedad está modelada directamente por $Y_i given X_i tilde.op Bern(pi_i)$.
  ],
)

=== Separabilidad vs. solapamiento de clases

- *Caso separable (pp. 2–4):* con dos nubes de puntos bien separadas en el plano $(X_1, X_2)$, el ajuste logístico arroja $est(alpha) = -4.92$, $est(beta)_1 = 0.59$ y $est(beta)_2 = 0.72$. La superficie 3D de $est(pi)(X_1, X_2)$ forma una sigmoide suave que vale cerca de 0 sobre la clase 0 y cerca de 1 sobre la clase 1; su curva de nivel $t = 0.5$ es la recta
  $ X_2 = (4.92 - 0.59 X_1) / 0.72 approx 6.83 - 0.82 X_1, $
  que separa ambas nubes sin errores.
- *Caso con solapamiento (pp. 5–6):* al aumentar la dispersión, las nubes se superponen. El ajuste resulta muy similar ($est(alpha) = -4.92$, $est(beta)_1 = 0.58$, $est(beta)_2 = 0.72$), pero *clasificar "a ciegas"* con el umbral $t = 0.5$ fuerza etiquetas 0 o 1 incluso en la región ambigua donde $est(pi)(x) approx 0.5$, produciendo inevitablemente errores de ambos tipos.

#profundizacion(titulo: "Frontera de decisión para un umbral arbitrario y costos asimétricos")[
  Si el umbral de decisión es un $t in (0, 1)$ cualquiera, la condición $est(pi)(x) >= t$ equivale a
  $ est(alpha) + est(beta)_1 X_1 + est(beta)_2 X_2 >= ln(t / (1 - t)). $
  Cambiar $t$ *traslada* la recta de decisión paralelamente sin cambiar su pendiente: bajar $t$ (por ejemplo, $t = 0.2$) amplía la región predicha como clase 1 (más sensibilidad, más falsos positivos); subir $t$ (por ejemplo, $t = 0.8$) la restringe (más precisión, más falsos negativos).

  Desde la teoría de la decisión, si un falso positivo cuesta $c_"FP"$ y un falso negativo cuesta $c_"FN"$ (con aciertos de costo 0), el umbral que minimiza el *costo esperado* es
  $ t^* = c_"FP" / (c_"FP" + c_"FN"). $
  Cuando $c_"FN" = 9 c_"FP"$ (por ejemplo, no detectar una enfermedad grave cuesta 9 veces más que una falsa alarma), conviene clasificar como positivo a partir de $t^* = 0.1$, no $0.5$.
]

== 3. Matriz de confusión y exactitud (*accuracy*)

Una vez que el clasificador genera predicciones sobre $N$ observaciones, necesitamos cuantificar su desempeño.

#definicion-bloque(
  "Matriz de confusión y exactitud (caso general)",
  origen: "Diapositivas, p. 7",
  [
    Sea $M$ la matriz de confusión de tamaño $K times K$, definida por
    $ M_(i j) = \#{"observaciones de clase real" i "clasificadas como" j}. $
    La *exactitud* (*accuracy*) es la proporción total de observaciones correctamente clasificadas:
    $ "Acc" = (sum_i M_(i i)) / N, quad "donde" N = sum_(i, j) M_(i j). $
  ],
  intuicion: [
    En la diagonal principal están los aciertos y fuera de ella, los errores. En el ejemplo de 3 clases de la p. 7 (clases 0, 1 y 2, con 50 instancias reales de cada una), se obtiene $M_(0 0) = 50$, $M_(1 1) = 29$, $M_(1 2) = 21$ y $M_(2 2) = 50$ (resto cero), de modo que $"Acc" = (50 + 29 + 50) / 150 = 129 / 150 = 0.86$. Además, la matriz revela *qué* confunde el modelo: nunca falla con la clase 0 ni la 2, pero confunde 21 casos de clase 1 con clase 2.
  ],
)

=== Caso binario y convención de ejes

En clasificación binaria las cuatro celdas de la matriz de confusión reciben nombres específicos (p. 9):
- *"TP"* (*true positives*): positivos reales predichos como positivos.
- *"FP"* (*false positives*): negativos reales predichos como positivos (equivalente al *Error de Tipo I* en test de hipótesis, p. 12).
- *"FN"* (*false negatives*): positivos reales predichos como negativos (equivalente al *Error de Tipo II*, p. 12).
- *"TN"* (*true negatives*): negativos reales predichos como negativos.

#align(center)[
  #table(
    columns: 3,
    align: center + horizon,
    [], [*Real: Positivo*], [*Real: Negativo*],
    [*Predicho: Positivo*], [$"TP"$], [$"FP"$],
    [*Predicho: Negativo*], [$"FN"$], [$"TN"$],
  )
]

#text(size: 8.8pt, fill: luma(75))[
  *Nota sobre convenciones:* en las pp. 7 y 19 las *filas* son la clase real y las *columnas* la predicha (convención de `scikit-learn`), mientras que en las pp. 9–11 aparece *traspuesta* (filas = predicha, columnas = real). Siempre conviene revisar las etiquetas de los ejes antes de leer una matriz de confusión.
]

En el caso binario, la exactitud se escribe:
$ "Acc" = ("TP" + "TN") / ("TP" + "TN" + "FP" + "FN"). $

=== Por qué la exactitud no alcanza

Como destacan las pp. 8–9, la exactitud presenta dos limitaciones graves:
1. *No distingue tipos de error:* en autenticación por voz, un $"FP"$ deja entrar a un impostor (brecha de seguridad), mientras que un $"FN"$ rechaza a un usuario legítimo (molestia).
2. *Engaña con clases desbalanceadas:* si una enfermedad afecta al $1\%$ de la población (p. 8), un test con $90\%$ de exactitud *no es necesariamente bueno*; de hecho, un clasificador trivial que dice siempre "sano" alcanza $99\%$ de exactitud sin detectar un solo enfermo.

#ejemplo-bloque(
  "Paradoja de la prevalencia: test de cáncer de mama",
  origen: "Diapositivas, pp. 10–11",
  [
    El $1\%$ de las mujeres tiene cáncer de mama ($C$). Un test diagnóstico tiene la siguiente performance:
    - $P("Pos" given C) = 0.80$ (de los casos positivos, el $80\%$ da positivo; $20\%$ da negativo).
    - $P("Pos" given not C) = 0.096$ (de los negativos, el $9.6\%$ da positivo; $90.4\%$ da negativo).

    1. Construir la matriz de confusión de probabilidades conjuntas y verificar que suma $1$.
    2. Calcular la exactitud del test.
    3. Si el test da positivo, ¿cuál es la probabilidad de que la paciente realmente tenga cáncer?
  ],
  resolucion: [
    1. *Matriz conjunta* (multiplicando por las prevalencias $P(C) = 0.01$ y $P(not C) = 0.99$):
       - $"TP" = 0.01 times 0.80 = 0.008$
       - $"FP" = 0.99 times 0.096 = 0.09504$
       - $"FN" = 0.01 times 0.20 = 0.002$
       - $"TN" = 0.99 times 0.904 = 0.89496$

       Suma total: $0.008 + 0.09504 + 0.002 + 0.89496 = 1.00000$ ($100\%$).

    2. *Exactitud:*
       $ "Acc" = ("TP" + "TN") / 1 = 0.008 + 0.89496 = 0.90296 quad (90.30\%). $

    3. *Probabilidad de cáncer dado test positivo* (*Precisión* o *PPV*):
       $ P(C given "Pos") = "TP" / ("TP" + "FP") = 0.008 / (0.008 + 0.09504) = 0.008 / 0.10304 approx 0.07764 quad (7.76\%). $
       *(Nota: en la p. 11 hay una pequeña errata impresa en el denominador, `0.09594`, pero el cociente reportado `0.07764` corresponde al valor correcto `0.09504`.)*

       A pesar de tener más de $90\%$ de exactitud, más del $92\%$ de los resultados positivos son *falsos positivos* debido a la baja prevalencia ($1\%$).
  ],
)

== 4. Métricas de desempeño más allá de la exactitud

#ecuacion-bloque(
  "Resumen de métricas binarias",
  origen: "Diapositivas, pp. 13–16",
  [
    #table(
      columns: (auto, auto, 1fr),
      align: (left + horizon, center + horizon, left + horizon),
      [*Métrica*], [*Fórmula*], [*Interpretación y sinónimos*],
      [Precisión (*PPV*)], [$"TP" / ("TP" + "FP")$], [De los predichos positivos, cuántos lo son realmente (*valor predictivo positivo*; "cuán útiles son los resultados").],
      [Recall (*TPR*)], [$"TP" / ("TP" + "FN")$], [De los realmente positivos, cuántos fueron detectados (*sensibilidad*, *exhaustividad*, *true positive rate*; "cuán completos son los resultados").],
      [Especificidad (*TNR*)], [$"TN" / ("TN" + "FP")$], [De los realmente negativos, cuántos fueron correctamente clasificados (*true negative rate*).],
      [Tasa de falsos positivos (*FPR*)], [$"FP" / ("FP" + "TN") = 1 - "TNR"$], [Proporción de negativos reales aceptados erróneamente (ej. impostores autenticados).],
      [$F_1$-score], [$2 dot ("Prec" dot "Rec") / ("Prec" + "Rec")$], [Media armónica de precisión y recall (*F-measure*).],
      [$F_beta$-score], [$(1 + beta^2) dot ("Prec" dot "Rec") / (beta^2 dot "Prec" + "Rec")$], [Media armónica ponderada: $beta > 1$ (ej. $F_2$) prioriza recall; $beta < 1$ (ej. $F_(0.5)$) prioriza precisión.],
    )
  ],
  comentario: [
    *Ejemplos de las diapositivas:*
    - *Gatos vs. perros (p. 14):* de 5 animales (3 gatos y 2 perros), se clasifican 4 como gatos (el primero y los últimos tres). Resulta $"TP" = 3$, $"FP" = 1$, $"FN" = 0$, $"TN" = 1$, luego $"Prec" = 3 / 4 = 0.75$ y $"Rec" = 3 / 3 = 1$.
    - *Priorización (p. 15):* para una *enfermedad contagiosa* conviene priorizar *recall* (evitar falsos negativos que sigan contagiando); para un *test de embarazo* puede priorizarse *precisión* (evitar falsos positivos).
    - *¿Qué hacer ante un resultado médico positivo con bajo PPV? (p. 16):* repetir la prueba o aplicar un estudio confirmatorio más específico antes de diagnosticar o iniciar un tratamiento invasivo.
  ],
)

#profundizacion(titulo: "Por qué media armónica en F1, y actualización del PPV con Bayes")[
  1. *Media armónica vs. aritmética:* la media armónica penaliza fuertemente el desbalance entre dos cantidades. Para el test de cáncer de mama ($"Prec" = 0.07764$, $"Rec" = 0.80$), el promedio aritmético sería $0.439$, ocultando el problema de falsos positivos, mientras que
     $ F_1 = 2 dot (0.07764 times 0.80) / (0.07764 + 0.80) approx 0.1415. $
     Si un clasificador trivial tiene $"Rec" = 1$ y $"Prec" = 0.01$, su media aritmética es $0.505$, pero su $F_1 approx 0.02$.

  2. *PPV mediante la regla de Bayes (conexión con Clase 2 y Clase 19):* llamando $p = P(Y = 1)$ a la prevalencia,
     $ "PPV" = (p dot "TPR") / (p dot "TPR" + (1 - p) dot "FPR"). $
     Esto explica por qué *TPR* y *FPR* son propiedades intrínsecas del test (no dependen de $p$), mientras que el *PPV* sí depende fuertemente de la prevalencia $p$. Si en el ejemplo de cáncer de mama se realiza un *segundo test independiente* sobre quien ya dio positivo, la nueva probabilidad previa pasa a ser $p_1 = 0.07764$, y el nuevo PPV salta a
     $ "PPV"_2 = (0.07764 times 0.80) / (0.07764 times 0.80 + 0.92236 times 0.096) approx 0.4123 quad (41.2\%). $
     Con un estudio confirmatorio de especificidad aún mayor (menor FPR), el PPV se acerca rápidamente a $1$.
]

== 5. Curva ROC y área bajo la curva (AUC)

Las métricas anteriores requieren fijar un umbral $t$ concreto. Para evaluar un clasificador probabilístico (o cualquier modelo que emita un puntaje continuo $S(x)$) *en todos los umbrales posibles*, se utiliza la curva ROC.

#definicion-bloque(
  "Curva ROC y AUC",
  origen: "Diapositivas, pp. 17–18 (Alpaydin)",
  [
    La *curva ROC* (*Receiver Operating Characteristic*) grafica $"TPR"$ (recall, eje vertical) en función de $"FPR"$ (eje horizontal) a medida que el umbral de detección $t$ varía continuamente entre $0$ y $1$ (o entre $0\%$ y $100\%$). Cada umbral genera un punto $("FPR"(t), "TPR"(t)) in [0, 1]^2$.

    El *área bajo la curva* (*AUC*) resume la curva ROC en un único número en $[0, 1]$:
    - $"AUC" = 1$: clasificador perfecto (pasa por la esquina superior izquierda $(0, 1)$, con $"TPR" = 1$ y $"FPR" = 0$).
    - $"AUC" = 0.5$: clasificador al azar (diagonal principal $"TPR" = "FPR"$).
    - $"AUC" < 0.5$: peor que el azar (invertir sus predicciones da $"AUC"' = 1 - "AUC" > 0.5$).
  ],
  intuicion: [
    *Analogía de la moneda cargada (p. 18):* un clasificador aleatorio que predice "positivo" si sale cara (con probabilidad $q$, ignorando $X$) acierta una fracción $q$ de los positivos reales ($"TPR" = q$) y se equivoca en una fracción $q$ de los negativos reales ($"FPR" = q$). Al variar cuán cargada está la moneda ($q in [0, 1]$), el punto recorre exactamente la diagonal $"TPR" = "FPR"$.
  ],
)

#profundizacion(titulo: "Interpretación probabilística del AUC y límites de la curva ROC")[
  #teorema-bloque(
    tipo: "Proposición",
    "Interpretación del AUC como probabilidad de ordenamiento",
    origen: "Complemento teórico (estadístico de Mann–Whitney–Wilcoxon)",
    hipotesis: [
      - Sea $S^+ = S(X given Y = 1)$ el puntaje continuo de un individuo positivo elegido al azar, y $S^- = S(X given Y = 0)$ el de un negativo independiente, con funciones de supervivencia $G_+(t) = P(S^+ > t) = "TPR"(t)$ y $G_-(t) = P(S^- > t) = "FPR"(t)$, diferenciables (sin empates).
    ],
    enunciado: [
      El área bajo la curva ROC coincide con la probabilidad de que el clasificador asigne un puntaje mayor a un positivo aleatorio que a un negativo aleatorio:
      $ "AUC" = P(S^+ > S^-). $
    ],
    idea: [
      Escribir la integral del área bajo la curva parametrizada por el umbral $t$ y hacer el cambio de variable $u = G_-(t)$.
    ],
    demostracion: [
      Como $"TPR"(t) = G_+(t)$ y $u = "FPR"(t) = G_-(t)$ cumple $dd(u) = -f_-(t) dd(t)$ (donde $f_-$ es la densidad de $S^-$), con $u = 0$ cuando $t -> +oo$ y $u = 1$ cuando $t -> -oo$:
      $
        "AUC" &= integral_0^1 "TPR"(t(u)) dd(u) = integral_(-oo)^(+oo) G_+(t) f_-(t) dd(t) \
        &= integral_(-oo)^(+oo) P(S^+ > t) f_-(t) dd(t) = P(S^+ > S^-).
      $
    ],
    aplicacion: [
      El AUC mide qué tan bien *ordena* (rankea) el modelo a los positivos por encima de los negativos, con independencia de la calibración de probabilidades y de la prevalencia de clase. Sin embargo, *precaución*: con clases extremadamente desbalanceadas (como $1\%$ o $0.1\%$ de positivos), un $"FPR"$ pequeño puede implicar muchísimos falsos positivos y un $"PPV"$ muy bajo; en esos casos conviene complementar la curva ROC con la *curva Precision–Recall (PR)*.
    ],
  )
]

#ejemplo-bloque(
  "Construcción exacta de una curva ROC y cálculo del AUC",
  origen: "Ejemplo numérico complementario",
  [
    Un clasificador binario asigna los siguientes puntajes $est(pi)$ a 6 observaciones (3 positivas y 3 negativas):
    #align(center)[
      #table(
        columns: 7,
        align: center,
        [*Obs.*], [1], [2], [3], [4], [5], [6],
        [*Puntaje $est(pi)$*], [0.9], [0.7], [0.6], [0.4], [0.3], [0.1],
        [*Clase real $Y$*], [1], [1], [0], [1], [0], [0],
      )
    ]
    Calcular los puntos $("FPR", "TPR")$ al barrer el umbral $t$ de mayor a menor y hallar el AUC.
  ],
  resolucion: [
    Usando la regla $est(Y) = 1$ si $est(pi) >= t$ (con $P = 3$ positivos y $N = 3$ negativos reales):
    - $t > 0.9$: $"TP" = 0, "FP" = 0 imp (0, 0)$.
    - $t = 0.9$: $"TP" = 1, "FP" = 0 imp (0, 1 slash 3)$.
    - $t = 0.7$: $"TP" = 2, "FP" = 0 imp (0, 2 slash 3)$.
    - $t = 0.6$: $"TP" = 2, "FP" = 1 imp (1 slash 3, 2 slash 3)$.
    - $t = 0.4$: $"TP" = 3, "FP" = 1 imp (1 slash 3, 1)$.
    - $t = 0.3$: $"TP" = 3, "FP" = 2 imp (2 slash 3, 1)$.
    - $t = 0.1$: $"TP" = 3, "FP" = 3 imp (1, 1)$.

    *Área bajo la curva (suma de rectángulos):*
    - En $[0, 1 slash 3]$ la altura es $2 slash 3$: área $= (1 slash 3)(2 slash 3) = 2 slash 9$.
    - En $[1 slash 3, 1]$ la altura es $1$: área $= (2 slash 3)(1) = 6 slash 9$.
    - Total: $"AUC" = 2 slash 9 + 6 slash 9 = 8 slash 9 approx 0.889$.

    *Verificación por pares:* hay $3 times 3 = 9$ pares $(+, -)$. Todos están bien ordenados ($est(pi)^+ > est(pi)^-$) excepto el par $(0.4^+, 0.6^-)$. Por lo tanto, $"AUC" = 8 / 9 approx 0.889$.
  ],
)

== 6. Clasificación multiclase y casos en la literatura

Cuando hay $K > 2$ clases (p. 19), métricas como precisión y recall se formulan en forma binaria mediante el esquema *cada clase contra el resto* (*One-vs-Rest*, OvR). Para el ejemplo de 4 frutas (Manzana, Naranja, Oliva, Pera), con filas = real y columnas = predicho:

$ "Precisión"("Manzana") = "MM" / ("MM" + "NM" + "OM" + "PM"), quad "Recall"("Manzana") = "MM" / ("MM" + "MN" + "MO" + "MP"). $

#profundizacion(titulo: "Cómo resumir métricas por clase (macro, micro y ponderado)")[
  Para sintetizar las $K$ métricas OvR en un solo número suelen usarse tres promedios:
  - *Macro-average:* promedio simple de las $K$ métricas (trata a todas las clases por igual, aunque sean minoritarias).
  - *Weighted-average:* promedio ponderado por la cantidad real de instancias de cada clase (refleja el desbalance).
  - *Micro-average:* suma globalmente los $"TP"$, $"FP"$ y $"FN"$ de todas las clases antes de dividir; en clasificación multiclase de etiqueta única coincide con la exactitud global $"Acc"$.
]

=== Ejemplos aplicados en la literatura (EJS / SADIO, pp. 20–22)

Las últimas diapositivas muestran cómo la elección de métricas depende del problema y del balance de clases:
1. *Satisfacción de usuarios en chats de atención al cliente (p. 20):* $129.148$ conversaciones, $46.485$ encuestas respondidas ($36.0\%$) en escala 1 a 5, con fuerte desbalance hacia el puntaje 5 ($35.330$ frente a $2.759, 578, 2.136$ y $3.806$). Métricas usadas: Accuracy, Precision, Recall, $F_1$-score, ROC y AUC.
2. *Reconocimiento de dígitos manuscritos con Deep Learning (p. 21):* métricas reportadas *para cada dígito por separado* (Accuracy, Precision, Recall, $F_1$-score).
3. *Clasificación de objetos para un recolector de residuos inteligente (p. 22):* comparación de enfoques con 4 clases (vidrio, metal, papel, plástico) y 6 clases (sumando no reciclable y orgánico). Métricas usadas: *IoU* (*Intersection over Union*, estándar en detección de objetos), Accuracy, Precision, Recall y $F_1$-score.
