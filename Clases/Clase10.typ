#import "template.typ": *

#clase-header(
  10,
  "Contraste de hipótesis",
  fuente: "Clases/Class10-contraste de hipotesis.pdf",
  modalidad: "slides",
  notas: [Clase solo en diapositivas (no existe archivo `.txt` asociado). Se incluyen bloques de profundización con la resolución del ejercicio propuesto en la p. 25, demostraciones completas, advertencias sobre prácticas incorrectas y un cálculo adicional de potencia y tamaño muestral.],
)

== Error estándar y regla mnemotécnica 68–95–99

Como puente entre los intervalos de confianza y los contrastes de hipótesis, se formaliza el concepto de *error estándar* de un estimador.

#definicion-bloque(
  "Error estándar de un estimador",
  origen: "Class10-contraste de hipotesis.pdf, p. 1",
  [
    El *error estándar* (*standard error*, $SE$) de un estimador $est(theta)$ es la desviación estándar de su distribución muestral:
    $
      SE_(est(theta)) = sqrt(Var(est(theta))).
    $
    Cuantifica la «incerteza» o variabilidad de la estimación al repetir el muestreo.
  ],
  intuicion: [
    Para una muestra de tamaño $n$ de $Normal(mu, sigma^2)$ con $est(mu) = prom(X)$:
    $
      SE_(est(mu)) = sqrt(Var(prom(X))) = sqrt(sigma^2 / n) = sigma / sqrt(n).
    $
    No debe confundirse con $sigma$: mientras $sigma$ mide la dispersión de los *datos individuales* $X_i$, $SE_(prom(X))$ mide la dispersión de los *promedios muestrales* $prom(X)$ (y decrece como $1/sqrt(n)$).
  ],
)

*Relación entre error estándar e intervalo de confianza (p. 2):* para $X_1, dots, X_n iid Normal(mu, sigma^2)$ con $sigma^2$ conocida, el IC del $68\%$ ($alpha = 0.32$, $alpha/2 = 0.16$) es:
$
  IC_mu^((0.68)) = [prom(X) - z_0.16 sigma / sqrt(n) ; quad prom(X) + z_0.16 sigma / sqrt(n)] approx [prom(X) - sigma / sqrt(n) ; quad prom(X) + sigma / sqrt(n)] = [prom(X) - SE_(est(mu)) ; quad prom(X) + SE_(est(mu))],
$
pues $z_0.16 approx 1$ (ya que $P(Z > 1) approx 0.16$). Por eso suele reportarse $est(mu) = prom(X) plus.minus SE_(est(mu))$, que equivale a un intervalo de confianza aproximado del $68\%$.

#ecuacion-bloque(
  "Regla mnemotécnica 68–95–99 y versiones más exactas",
  origen: "Class10-contraste de hipotesis.pdf, p. 3",
  [
    #align(center)[
      #table(
        columns: (auto, auto, auto),
        align: (center, center, center),
        [*Regla aproximada*], [*Fijando el nivel*], [*Fijando el múltiplo de $sigma_(prom(X))$*],
        [$IC_mu^((68%)) approx prom(X) plus.minus 1 sigma_(prom(X))$], [$IC_mu^((68%)) approx prom(X) plus.minus 0.99 sigma_(prom(X))$], [$IC_mu^((68.3%)) approx prom(X) plus.minus 1 sigma_(prom(X))$],
        [$IC_mu^((95%)) approx prom(X) plus.minus 2 sigma_(prom(X))$], [$IC_mu^((95%)) approx prom(X) plus.minus 1.96 sigma_(prom(X))$], [$IC_mu^((95.4%)) approx prom(X) plus.minus 2 sigma_(prom(X))$],
        [$IC_mu^((99%)) approx prom(X) plus.minus 3 sigma_(prom(X))$], [$IC_mu^((99%)) approx prom(X) plus.minus 2.58 sigma_(prom(X))$], [$IC_mu^((99.7%)) approx prom(X) plus.minus 3 sigma_(prom(X))$],
      )
    ]
  ],
  comentario: [
    Las dos versiones difieren por un redondeo: si fijamos exactamente $1 - alpha in {0.68, 0.95, 0.99}$, los cuantiles $z_(alpha/2)$ son $0.9945, 1.9600$ y $2.5758$; en cambio, si fijamos exactamente $k in {1, 2, 3}$, las probabilidades $2 Phi(k) - 1$ son $68.27\%, 95.45\%$ y $99.73\%$. (Por eso muchos textos la llaman regla *68–95–99.7*.)
  ],
)

== Lógica del contraste de hipótesis y p-valor

#ejemplo-bloque(
  "Motivación: consumo de nafta",
  origen: "Class10-contraste de hipotesis.pdf, pp. 4–6",
  [
    Los autos de una marca consumen en promedio $9$ litros cada $100$ km, con distribución normal y varianza conocida $sigma^2 = 1$. La empresa implementa una mejora para reducir el consumo, fabrica $n = 25$ autos y observa $prom(x) = 8.9$ L/100 km. ¿Estos datos proveen evidencia de que la mejora es real o pueden deberse al azar? Compare con el caso hipotético $prom(x) = 8.6$ L/100 km.
  ],
  resolucion: [
    Bajo el modelo normal, $prom(X) tilde Normal(mu, 1/25)$, por lo que $(prom(X) - mu)/(1/5) tilde Normal(0, 1)$.

    Suponiendo que la mejora *no* tuvo efecto ($mu = 9$):
    - Si $prom(x) = 8.9$:
      $
        P(prom(X) <= 8.9) = P((prom(X) - 9)/(1/5) <= (8.9 - 9)/(1/5)) = Phi(-0.5) = 0.309 approx 0.31.
      $
      Es un evento bastante probable ($31\%$): no hay evidencia sólida contra $mu = 9$.
    - Si $prom(x) = 8.6$:
      $
        P(prom(X) <= 8.6) = P((prom(X) - 9)/(1/5) <= (8.6 - 9)/(1/5)) = Phi(-2) = 0.023.
      $
      Sería muy poco probable ($2.3\%$) observar $8.6$ o menos si la media real siguiera siendo $9$: constituye fuerte evidencia a favor de una disminución.
  ],
)

#definicion-bloque(
  "Elementos de un contraste de hipótesis",
  origen: "Class10-contraste de hipotesis.pdf, pp. 6–7, 9",
  [
    - *Hipótesis nula ($H_0$):* afirmación sobre el parámetro que representa el *statu quo* o ausencia de efecto (en el ejemplo, $H_0: mu = 9$).
    - *Hipótesis alternativa ($H_1$):* afirmación complementaria o de interés que el experimento busca respaldar (en el ejemplo, $H_1: mu < 9$).
    - *Test (o contraste):* regla de decisión basada en un *estadístico* (función de la muestra, p. ej. $prom(X)$ o $Z$) y en una *zona (o región) de rechazo*, es decir, el conjunto de valores del estadístico para los cuales se decide rechazar $H_0$.
    - *p-valor:* probabilidad de observar el valor obtenido del estadístico o uno *aún más extremo* (en la dirección de $H_1$), asumiendo que la hipótesis nula $H_0$ es verdadera.
  ],
  intuicion: [
    Un $p$-valor pequeño significa que los datos serían sorprendentes si $H_0$ fuera cierta. Si fijamos un umbral de significancia $alpha$, la regla equivalente es rechazar $H_0$ cuando $p"-valor" <= alpha$.
  ],
)

*Continuación del ejemplo (pp. 8–9):* bajo $H_0: mu = 9$, el estadístico es $Z = (prom(X) - 9)/(1/5) tilde Normal(0, 1)$.
- Con nivel de significancia $alpha = 0.05$, la zona de rechazo es $Z <= -1.64$ (ya que $Phi(-1.645) = 0.05$). Para $prom(x) = 8.9$, $z = -0.5$ (no se rechaza $H_0$); para $prom(x) = 8.6$, $z = -2$ (se rechaza $H_0$).
- Con $alpha = 0.10$, la zona de rechazo es $Z <= -1.28$. Aquí tampoco se rechaza para $8.9$ y sí se rechaza para $8.6$, aunque la zona de rechazo es más grande (más fácil rechazar $H_0$).

#definicion-bloque(
  "Tipos de hipótesis: unilaterales y bilaterales",
  origen: "Class10-contraste de hipotesis.pdf, p. 18",
  [
    Sea $theta$ un parámetro y $theta_0$ un valor de referencia:
    - *Hipótesis unilaterales (a una cola):*
      $
        H_0: theta = theta_0 " (o " theta <= theta_0 ")" quad "vs." quad H_1: theta > theta_0 quad "(cola derecha)", \
        H_0: theta = theta_0 " (o " theta >= theta_0 ")" quad "vs." quad H_1: theta < theta_0 quad "(cola izquierda)".
      $
    - *Hipótesis bilaterales (a dos colas):*
      $
        H_0: theta = theta_0 quad "vs." quad H_1: theta != theta_0.
      $
  ],
  intuicion: [
    La hipótesis alternativa $H_1$ determina *dónde* se ubica la zona de rechazo: a la derecha ($>$), a la izquierda ($<$) o dividida en ambas colas ($!=$). Debe decidirse *antes* de mirar los datos.
  ],
)

#profundizacion(titulo: "Qué NO es el p-valor y «no rechazar» vs. «aceptar»")[
  - El $p$-valor *no* es la probabilidad de que $H_0$ sea verdadera dados los datos, $P(H_0 given "datos")$. Es una probabilidad calculada sobre los datos *asumiendo* $H_0$: $P("datos tan o más extremos" given H_0)$.
  - Tampoco mide el *tamaño* ni la importancia práctica del efecto: con $n$ suficientemente grande, una mejora diminuta e irrelevante (ej. $0.001$ L/100 km) puede producir un $p$-valor minúsculo.
  - Se dice «*no se rechaza $H_0$*» y no «se acepta/prueba $H_0$», porque ausencia de evidencia contra $H_0$ no equivale a evidencia de que $H_0$ sea exacta (como en un juicio penal: «no culpable» no prueba inocencia).
]

== Errores de tipo I y II, matriz de confusión y potencia

Al tomar una decisión binaria frente a dos estados posibles de la naturaleza, existen cuatro resultados (pp. 10–11, 16–17):

#ecuacion-bloque(
  "Matriz de contingencia (o de confusión) de un test",
  origen: "Class10-contraste de hipotesis.pdf, pp. 10–11, 17",
  [
    #align(center)[
      #table(
        columns: (auto, auto, auto),
        align: (left, center, center),
        [], [*No se rechaza $H_0$*], [*Se rechaza $H_0$*],
        [*$H_0$ es cierta*], [Decisión correcta (TN) \ prob. $1 - alpha$], [*Error tipo I* (FP) \ prob. $alpha$],
        [*$H_0$ es falsa*], [*Error tipo II* (FN) \ prob. $beta$], [Decisión correcta (TP) \ prob. $1 - beta$ (potencia)],
      )
    ]
  ],
  comentario: [
    En el ejemplo de los autos: *Error tipo I* = la mejora NO reduce el consumo, pero el test dice que sí (falso positivo); *Error tipo II* = la mejora SÍ reduce el consumo, pero el test dice que no (falso negativo). En términos estrictos (p. 17), $alpha$ y $beta$ representan las tasas máximas de error, y $1 - alpha$ y $1 - beta$ las tasas mínimas de acierto.
  ],
)

#definicion-bloque(
  "Error tipo I, error tipo II y potencia",
  origen: "Class10-contraste de hipotesis.pdf, pp. 11, 16–17",
  [
    - *Error tipo I:* rechazar $H_0$ siendo verdadera. Su probabilidad (máxima convenida sobre $H_0$) es el *nivel de significancia* $alpha$ (tasa de falsos positivos).
    - *Error tipo II:* no rechazar $H_0$ siendo falsa. Su probabilidad (para un valor concreto bajo $H_1$) se denota $beta$ (tasa de falsos negativos).
    - *Potencia del test:* probabilidad $1 - beta$ de rechazar $H_0$ cuando efectivamente es falsa (capacidad de detectar un efecto real).
  ],
)

#ejemplo-bloque(
  "Cálculo de la probabilidad de error tipo II",
  origen: "Class10-contraste de hipotesis.pdf, pp. 12–14",
  [
    En el ejemplo del consumo de nafta ($n = 25$, $sigma^2 = 1$, $H_0: mu = 9$, $H_1: mu < 9$, nivel $alpha = 0.05$, región de rechazo $(prom(X) - 9)/(1/5) <= -1.64$), supongamos hipotéticamente que la mejora reduce el consumo real a $mu = 8.5$ L/100 km. Calcule $beta$ y la potencia.
  ],
  resolucion: [
    No rechazamos $H_0$ cuando $(prom(X) - 9)/(1/5) > -1.64$. Despejando $prom(X)$ y re-estandarizando bajo el verdadero valor $mu = 8.5$:
    $
      beta &= P_(mu = 8.5)((prom(X) - 9) / (1/5) > -1.64) = P_(mu = 8.5)(prom(X) > -1.64 dot 1/5 + 9) \
      &= P_(mu = 8.5)((prom(X) - 8.5) / (1/5) > (-1.64 dot 1/5 + 9 - 8.5) / (1/5)) \
      &= P_(mu = 8.5)(Z > 0.86) = 1 - Phi(0.86) = 1 - 0.805 = 0.195 approx 0.20.
    $
    La probabilidad de error tipo II para $mu = 8.5$ es aproximadamente $0.20$, y la potencia es $1 - beta approx 0.80$.

    *Factores de los que depende $beta$ (p. 14):*
    + El verdadero valor del parámetro poblacional $mu$ (desconocido; cuanto más cerca de $mu_0$, mayor $beta$).
    + La varianza poblacional $sigma^2$ (a mayor dispersión, mayor $beta$).
    + El tamaño de la muestra $n$ (a mayor $n$, menor $beta$).
    + El nivel de significancia $alpha$ (a menor $alpha$, se achica la zona de rechazo y *aumenta* $beta$).
  ],
)

#profundizacion(titulo: "Función potencia y compromiso entre α y β")[
  En general, la *función potencia* de un test con región de rechazo $R$ es $pi(theta) = P_theta(T in R)$.
  - Si $theta in Theta_0$, $pi(theta)$ es la probabilidad de error tipo I; el test tiene *nivel* $alpha$ si $sup_(theta in Theta_0) pi(theta) <= alpha$.
  - Si $theta in Theta_1$, $pi(theta) = 1 - beta(theta)$ es la potencia en $theta$.
  Dado un tamaño muestral fijo $n$, no es posible reducir $alpha$ y $beta$ simultáneamente: desplazar el punto crítico para hacer más rara una falsa alarma ($alpha$ menor) inevitablemente deja escapar más efectos reales ($beta$ mayor). (En la p. 15 las diapositivas advierten que a partir de la p. 16 los gráficos invierten la orientación a cola derecha, p. ej. aumentar el rendimiento de un cultivo.)
]

== Tests de nivel α para parámetros de una distribución normal

Sea $X_1, dots, X_n iid Normal(mu, sigma^2)$. A continuación se resumen los cuatro casos exactos.

#teorema-bloque(
  tipo: "Proposición",
  "Caso 1: Test para μ con σ² conocida",
  origen: "Class10-contraste de hipotesis.pdf, pp. 19–20",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu, sigma_0^2)$ con $sigma_0^2$ conocida.
    - Estadístico del test: $T = sqrt(n) (prom(X) - mu_0) / sigma_0$.
  ],
  enunciado: [
    Bajo $H_0: mu = mu_0$, se cumple $T tilde Normal(0, 1)$. Las regiones de rechazo de nivel $alpha$ según las hipótesis son:
    - *(a)* $H_0: mu = mu_0$ (o $mu <= mu_0$) vs. $H_1: mu > mu_0$: rechazar si $T >= z_alpha$.
    - *(b)* $H_0: mu = mu_0$ (o $mu >= mu_0$) vs. $H_1: mu < mu_0$: rechazar si $T <= -z_alpha$.
    - *(c)* $H_0: mu = mu_0$ vs. $H_1: mu != mu_0$: rechazar si $abs(T) >= z_(alpha/2)$.
  ],
  idea: [
    Determinar el valor crítico $K$ imponiendo que la probabilidad de caer en la región de rechazo bajo $mu = mu_0$ sea exactamente $alpha$.
  ],
  demostracion: [
    Para el caso bilateral *(c)* (p. 20), la región tiene forma $abs(T) >= K$:
    $
      alpha &= P_(mu_0)(abs(sqrt(n) (prom(X) - mu_0) / sigma_0) >= K) = 1 - P_(mu_0)(-K < T < K) \
      &= 1 - (Phi(K) - Phi(-K)) = 2(1 - Phi(K)),
    $
    usando que $Phi(-K) = 1 - Phi(K)$. Despejando: $Phi(K) = 1 - alpha/2 iff K = z_(alpha/2)$.

    Para *(a)*, $P_(mu_0)(T >= K) = 1 - Phi(K) = alpha iff K = z_alpha$. Además, si $mu <= mu_0$, entonces $P_mu(T >= z_alpha) <= P_(mu_0)(T >= z_alpha) = alpha$ por monotonía. El caso *(b)* es análogo por simetría.
  ],
  aplicacion: [
    Contraste exacto de una media con varianza calibrada (como el ejemplo del consumo de nafta).
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Caso 2: Test para μ con σ² desconocida (test t)",
  origen: "Class10-contraste de hipotesis.pdf, pp. 21–22",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu, sigma^2)$ con $sigma^2$ desconocida, $n >= 2$.
    - Estadístico del test: $T = sqrt(n) (prom(X) - mu_0) / S$.
  ],
  enunciado: [
    Bajo $H_0: mu = mu_0$, se cumple $T tilde t_(n-1)$. Las regiones de rechazo de nivel $alpha$ son:
    - *(a)* $H_1: mu > mu_0$: $T >= t_(n-1, alpha)$.
    - *(b)* $H_1: mu < mu_0$: $T <= -t_(n-1, alpha)$.
    - *(c)* $H_1: mu != mu_0$: $abs(T) >= t_(n-1, alpha/2)$.
  ],
  idea: [
    Por la proposición de la Clase 9, bajo $mu = mu_0$ el estadístico $T$ sigue $t_(n-1)$, cuya función de distribución acumulada es $F_T$.
  ],
  demostracion: [
    Para el caso *(a)* (p. 22), buscamos $K$ tal que:
    $
      P_(mu_0)(sqrt(n) (prom(X) - mu_0) / S >= K) = alpha iff 1 - F_T(K) = alpha iff F_T(K) = 1 - alpha iff K = t_(n-1, alpha).
    $
    Los casos *(b)* y *(c)* se siguen de manera análoga por la simetría de $t_(n-1)$ respecto de $0$.
  ],
  aplicacion: [
    Es el clásico *test $t$ de Student de una muestra*.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Caso 3: Test para σ² con μ conocida (ejercicio propuesto)",
  origen: "Class10-contraste de hipotesis.pdf, p. 25",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu_0, sigma^2)$ con $mu = mu_0$ conocida.
    - Estadístico del test: $U_0 = 1/sigma_0^2 sum_(i=1)^n (X_i - mu_0)^2$.
  ],
  enunciado: [
    Bajo $H_0: sigma^2 = sigma_0^2$, se cumple $U_0 tilde chi_n^2$. Las regiones de rechazo de nivel $alpha$ son:
    - *(a)* $H_0: sigma^2 = sigma_0^2$ (o $sigma^2 <= sigma_0^2$) vs. $H_1: sigma^2 > sigma_0^2$: $U_0 >= chi_(n, alpha)^2$.
    - *(b)* $H_0: sigma^2 = sigma_0^2$ (o $sigma^2 >= sigma_0^2$) vs. $H_1: sigma^2 < sigma_0^2$: $U_0 <= chi_(n, 1 - alpha)^2$.
    - *(c)* $H_0: sigma^2 = sigma_0^2$ vs. $H_1: sigma^2 != sigma_0^2$: $U_0 >= chi_(n, alpha/2)^2$ o $U_0 <= chi_(n, 1 - alpha/2)^2$.
  ],
  idea: [
    Bajo $sigma^2 = sigma_0^2$, $U_0$ es suma de $n$ cuadrados de normales estándar independientes, por lo que sigue $chi_n^2$. Se ajustan los cuantiles con la convención de cola superior.
  ],
  demostracion: [
    Bajo $sigma^2 = sigma_0^2$, $(X_i - mu_0)/sigma_0 iid Normal(0, 1)$, luego $U_0 tilde chi_n^2$.
    - *(a)* $P_(sigma_0^2)(U_0 >= K) = alpha iff K = chi_(n, alpha)^2$.
    - *(b)* $P_(sigma_0^2)(U_0 <= K) = alpha iff P_(sigma_0^2)(U_0 > K) = 1 - alpha iff K = chi_(n, 1 - alpha)^2$.
    - *(c)* Repartiendo $alpha/2$ en cada cola: $P_(sigma_0^2)(U_0 <= chi_(n, 1 - alpha/2)^2) + P_(sigma_0^2)(U_0 >= chi_(n, alpha/2)^2) = alpha/2 + alpha/2 = alpha$.
  ],
  aplicacion: [
    Resuelve el caso marcado como ejercicio en la p. 25. Notar que tiene $n$ grados de libertad (no $n - 1$) porque no se estima $mu$.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Caso 4: Test para σ² con μ desconocida",
  origen: "Class10-contraste de hipotesis.pdf, pp. 23–24",
  hipotesis: [
    - $X_1, dots, X_n iid Normal(mu, sigma^2)$ con $mu$ desconocida, $n >= 2$.
    - Estadístico del test: $U = (n - 1) S^2 / sigma_0^2$.
  ],
  enunciado: [
    Bajo $H_0: sigma^2 = sigma_0^2$, se cumple $U tilde chi_(n-1)^2$. Las regiones de rechazo de nivel $alpha$ son:
    - *(a)* $H_1: sigma^2 > sigma_0^2$: $U >= chi_(n-1, alpha)^2$.
    - *(b)* $H_1: sigma^2 < sigma_0^2$: $U <= chi_(n-1, 1 - alpha)^2$.
    - *(c)* $H_1: sigma^2 != sigma_0^2$: $U >= chi_(n-1, alpha/2)^2$ o $U <= chi_(n-1, 1 - alpha/2)^2$.
  ],
  idea: [
    Igual que el Caso 3, con el estadístico $(n-1)S^2/sigma_0^2 tilde chi_(n-1)^2$.
  ],
  demostracion: [
    Bajo $sigma^2 = sigma_0^2$, $U tilde chi_(n-1)^2$. Para *(b)*:
    $
      P_(sigma_0^2)(U <= K) = alpha iff P_(sigma_0^2)(U >= K) = 1 - alpha iff K = chi_(n-1, 1 - alpha)^2.
    $
    *(Errata en p. 24:* la diapositiva escribe $K = chi_(n-1, alpha)^2$ al final de la línea; bajo la convención de cola superior usada en la p. 23, el cuantil correcto es $chi_(n-1, 1 - alpha)^2$.) Los casos *(a)* y *(c)* son inmediatos.
  ],
  aplicacion: [
    Evalúa si la variabilidad de un proceso excede o está por debajo de una tolerancia especificada sin conocer su media.
  ],
)

#ejemplo-bloque(
  "Temperatura en un reactor",
  origen: "Class10-contraste de hipotesis.pdf, pp. 26–28",
  [
    Se toman $n = 25$ determinaciones normales de la temperatura en cierto sector de un reactor, obteniéndose $prom(x) = 243 degree "C"$ y $s = 2.8 degree "C"$. A nivel $alpha = 0.05$, determine si existe evidencia para concluir que:
    + La temperatura media es menor que $250 degree "C"$.
    + La varianza de la temperatura es mayor que $(2 degree "C")^2$.
  ],
  resolucion: [
    + *Test para $mu$ con $sigma^2$ desconocida:* \
      Hipótesis: $H_0: mu = 250$ (o $mu >= 250$) vs. $H_1: mu < 250$. \
      Estadístico: $T = sqrt(n)(prom(X) - 250)/S$. Región de rechazo: $T <= -t_(24, 0.05) = -1.71$. \
      Valor observado:
      $
        t_"obs" = sqrt(25) (243 - 250) / 2.8 = 5 dot (-7) / 2.8 = -12.5.
      $
      Como $-12.5 <= -1.71$, *se rechaza $H_0$*: hay evidencia significativa de que la temperatura media es menor que $250 degree "C"$.

    + *Test para $sigma^2$ con $mu$ desconocida:* \
      Hipótesis: $H_0: sigma^2 = 4$ (o $sigma^2 <= 4$) vs. $H_1: sigma^2 > 4$. \
      Estadístico: $U = (n - 1) S^2 / 4$. Región de rechazo: $U >= chi_(24, 0.05)^2 = 36.42$. \
      Valor observado:
      $
        u_"obs" = (24 dot 2.8^2) / 4 = 6 dot 7.84 = 47.04.
      $
      Como $47.04 >= 36.42$, *se rechaza $H_0$*: hay evidencia significativa de que la varianza supera $(2 degree "C")^2$.
  ],
)

== Dualidad entre tests bilaterales e intervalos de confianza

#teorema-bloque(
  tipo: "Proposición",
  "Relación entre tests bilaterales e intervalos de confianza",
  origen: "Class10-contraste de hipotesis.pdf, pp. 29–30",
  hipotesis: [
    - $X_1, dots, X_n$ es una muestra aleatoria de una distribución con parámetro $theta$.
    - $IC(X_1, dots, X_n)$ es un intervalo de confianza de nivel $1 - alpha$ para $theta$.
  ],
  enunciado: [
    Para contrastar las hipótesis bilaterales
    $
      H_0: theta = theta_0 quad "vs." quad H_1: theta != theta_0,
    $
    el test que rechaza $H_0$ cuando $theta_0 in.not IC(X_1, dots, X_n)$ tiene nivel $alpha$.
  ],
  idea: [
    El evento «rechazar $H_0$ cuando $theta_0$ es verdadero» es exactamente el complemento del evento «el IC cubre a $theta_0$».
  ],
  demostracion: [
    Calculamos la probabilidad de error tipo I bajo $H_0: theta = theta_0$:
    $
      P("Error tipo I") = P_(theta_0)(theta_0 in.not IC(X_1, dots, X_n)) = 1 - P_(theta_0)(theta_0 in IC(X_1, dots, X_n)) = 1 - (1 - alpha) = alpha.
    $
    En particular (p. 29), para $mu$ normal con $sigma^2$ desconocida, $mu_0 in.not [prom(X) plus.minus t_(n-1, alpha/2) S/sqrt(n)] iff abs(sqrt(n)(prom(X) - mu_0)/S) > t_(n-1, alpha/2)$, recuperando exactamente el test $t$ bilateral.
  ],
  aplicacion: [
    Un intervalo de confianza del $95\%$ contiene todos los valores $theta_0$ que *no* serían rechazados por un test bilateral de nivel $alpha = 0.05$. Por ello aporta más información que un solo $p$-valor (muestra además la magnitud y precisión de la estimación).
  ],
)

== ¿Cómo aumentar la potencia de un test?

Dado un nivel de significancia $alpha$ fijo, ¿cómo reducimos $beta$ (es decir, aumentamos la potencia $1 - beta$)? Las diapositivas (pp. 31–37) analizan y critican cinco estrategias frecuentes:

+ *Aumentar el tamaño muestral $n$ (válido):* reduce el error estándar $SE_(est(mu)) = sigma / sqrt(n)$, angostando las distribuciones bajo $H_0$ y $H_1$ y disminuyendo su solapamiento.
+ *Disminuir la desviación estándar del estimador (válido):* elegir *otro* estimador con menor varianza (más eficiente) o mejorar la precisión experimental para reducir el ruido $sigma$.
+ *Aumentar la diferencia entre $mu_0$ y $mu_1$ (válido si corresponde al diseño):* aplicar una manipulación experimental o dosis que produzca un efecto real más grande, separando las dos campanas.
+ *Prácticas INCORRECTAS (p. 35 y p. 36 — nunca deben hacerse para «inflar» potencia):*
  - _Cambiar de test a 2 colas a test a 1 cola después de ver los datos:_ altera las hipótesis originales (constituye *p-hacking*).
  - _Cambiar el estadístico de prueba (p. ej. pasar de $t$ a $z$):_ cambia la distribución bajo $H_0$ asumiendo información que no se tiene ($sigma$ conocida), lo que invalida el nivel $alpha$ nominal.
+ *Aumentar el valor de $alpha$ (compromiso de dominio, p. 37):* incrementa la potencia a costa de aceptar más falsos positivos. Solo es aceptable si, según el problema aplicado y *antes* de analizar los datos, un falso negativo es más costoso que un falso positivo (p. ej. un tamizaje médico inicial).

#profundizacion(titulo: "Cálculo del tamaño muestral para alcanzar una potencia dada")[
  En el diseño de experimentos, además de fijar $alpha$, suele fijarse una potencia mínima $1 - beta$ para detectar un efecto mínimo de interés $Delta = abs(mu_1 - mu_0)$. En un test normal unilateral (p. ej. $H_1: mu < mu_0$, con $sigma$ conocida), la condición $P_(mu_1)(Z <= -z_alpha) = 1 - beta$ equivale a:
  $
    Phi(-z_alpha + sqrt(n) (mu_0 - mu_1) / sigma) = 1 - beta = Phi(z_beta)
    iff sqrt(n) Delta / sigma = z_alpha + z_beta
    iff n >= ((z_alpha + z_beta) sigma / Delta)^2.
  $
  (Para un test bilateral, se reemplaza $z_alpha$ por $z_(alpha/2)$ en la aproximación estándar.)
]

#ejemplo-bloque(
  "Tamaño muestral para potencia del 90% (ejemplo de los autos)",
  origen: "Elaboración propia (profundización)",
  [
    Retomando el ejemplo del consumo de nafta ($mu_0 = 9$, $sigma = 1$, $H_1: mu < 9$, $alpha = 0.05$), vimos que con $n = 25$ la potencia para detectar $mu_1 = 8.5$ era aproximadamente $0.80$. ¿Cuántos autos deberían fabricarse para alcanzar una potencia de al menos $0.90$ ($beta = 0.10$)?
  ],
  resolucion: [
    Aquí $Delta = 9 - 8.5 = 0.5$, $sigma = 1$, $z_0.05 approx 1.645$ y $z_0.10 approx 1.282$. Sustituyendo:
    $
      n >= ((1.645 + 1.282) dot 1 / 0.5)^2 = (2.927 / 0.5)^2 = (5.854)^2 approx 34.27.
    $
    Se necesitan al menos $n = 35$ autos para detectar una reducción real de $0.5$ L/100 km con una potencia del $90\%$ al nivel de significancia $alpha = 0.05$.
  ],
)
