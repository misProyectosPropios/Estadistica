#import "template.typ": *

#clase-header(
  11,
  "Otros contrastes comunes y comparaciones múltiples",
  fuente: "Clases/Class11.txt + Clases/Class11-otros contrastes comunes.pdf",
  modalidad: "mixto",
  notas: [
    *Nota sobre errata:* el encabezado interno de `Class11.txt` dice «Clase 10» por error de numeración; corresponde a la Clase 11. \
    *Bibliografía:* *Çetinkaya-Rundel & Hardin (2024)*, Caps. 16, 17, 19, 20 y 21 (según advierte `Class11.txt`, estos capítulos comienzan con una primera sección de *bootstrapping* —tema visto más adelante en el curso—, pero las secciones siguientes de inferencia matemática se entienden de forma independiente), y *Casella & Berger (2024)*, Ej. 11.2.9 (corrección de Bonferroni).
  ],
)

== Comparación de una proporción con un valor de hipótesis nula (Cap. 16, Çetinkaya)

Sea $X_1, dots, X_n iid Bern(p)$ (equivalente a $Bin(1, p)$), donde $X_i = 1$ indica «éxito» y $X_i = 0$ «fracaso». El total de éxitos es $X = sum_(i=1)^n X_i tilde Bin(n, p)$, con $Esp(X) = n p$. La *proporción muestral* coincide con la media muestral:
$
  est(p) = X / n = 1 / n sum_(i=1)^n X_i = prom(X),
$
con $Esp(est(p)) = p$ y $Var(est(p)) = p(1 - p)/n$ (p. 3). Por el Teorema Central del Límite (TLC):
$
  (est(p) - p) / sqrt(p(1 - p) / n) convd Z tilde Normal(0, 1).
$

#teorema-bloque(
  tipo: "Proposición",
  "Test Z para una proporción",
  origen: "Class11.txt (Cap. 16, Çetinkaya) — Class11-otros contrastes comunes.pdf, pp. 3–5",
  hipotesis: [
    - Observaciones independientes $X_1, dots, X_n iid Bern(p)$.
    - Muestra suficientemente grande (*condición de éxito-fracaso* bajo $H_0$): $n p_0 >= 10$ y $n (1 - p_0) >= 10$.
  ],
  enunciado: [
    Para contrastar una proporción poblacional $p$ frente a un valor nulo $p_0 in (0, 1)$, el estadístico del test es:
    $
      Z = (est(p) - p_0) / sqrt(p_0 (1 - p_0) / n).
    $
    Bajo $H_0: p = p_0$, se cumple aproximadamente $Z tilde Normal(0, 1)$. Las regiones de rechazo de nivel aproximado $alpha$ son:
    - *(a)* $H_0: p = p_0$ vs. $H_1: p > p_0$: rechazar si $Z >= z_alpha$.
    - *(b)* $H_0: p = p_0$ vs. $H_1: p < p_0$: rechazar si $Z <= -z_alpha$.
    - *(c)* $H_0: p = p_0$ vs. $H_1: p != p_0$: rechazar si $abs(Z) >= z_(alpha/2)$.
  ],
  idea: [
    Al asumir $H_0: p = p_0$ verdadera, conocemos tanto la media ($p_0$) como la varianza ($p_0(1 - p_0)$) de cada ensayo de Bernoulli, por lo que aplicamos directamente el TLC.
  ],
  demostracion: [
    Bajo $H_0$, $Esp(X_i) = p_0$ y $Var(X_i) = p_0(1 - p_0) > 0$. Por el TLC:
    $
      Z = sqrt(n) (prom(X) - p_0) / sqrt(p_0(1 - p_0)) = (est(p) - p_0) / sqrt(p_0(1 - p_0) / n) convd Normal(0, 1).
    $
    Usando los cuantiles $z_alpha$ (unilaterales) y $z_(alpha/2)$ (bilateral) de la normal estándar, las probabilidades de rechazo bajo $H_0$ convergen a $alpha$ cuando $n -> infinity$. Las condiciones $n p_0 >= 10$ y $n(1 - p_0) >= 10$ aseguran en la práctica que la aproximación normal de la binomial sea adecuada.
  ],
  aplicacion: [
    Nótese que en el denominador se evalúa el error estándar en $p_0$ (no en $est(p)$), porque el test calcula la distribución del estadístico *suponiendo $H_0$ cierta*. (Para construir un IC, en cambio, suele usarse $est(p)(1 - est(p))$.)
  ],
)

#ejemplo-bloque(
  "Encuesta sobre el artículo A",
  origen: "Class11-otros contrastes comunes.pdf, p. 2",
  [
    El portavoz del gobierno afirma que más de la mitad de la población está de acuerdo con la aplicación del artículo A. Un medio independiente encuesta a $n = 288$ personas: $155$ están a favor y $133$ en contra. ¿Ponen en duda estos resultados los dichos del gobierno?
  ],
  resolucion: [
    Calculamos la proporción muestral: $est(p) = 155 / 288 approx 0.5382$ (ya está por encima de $0.5$, por lo que *no* contradice la afirmación de que $p > 0.5$). Si en cambio queremos testear si existe evidencia estadística *a favor* de que supere el $50\%$, planteamos:
    $
      H_0: p = 0.5 quad "vs." quad H_1: p > 0.5.
    $
    Verificamos condiciones: $n p_0 = n(1 - p_0) = 144 >= 10$ (se cumple). El estadístico es:
    $
      z_"obs" = (0.5382 - 0.5) / sqrt(0.5 dot 0.5 / 288) approx 0.0382 / 0.02946 approx 1.296.
    $
    El $p$-valor unilateral es $P(Z >= 1.296) = 1 - Phi(1.296) approx 0.0974$. A nivel $alpha = 0.05$ ($z_0.05 approx 1.645$), no se rechaza $H_0$: tampoco hay evidencia concluyente (al 5%) de que la proporción poblacional supere estrictamente el $50\%$.
  ],
)

== Comparación de dos proporciones (Cap. 17, Çetinkaya)

Queremos comparar dos proporciones poblacionales $p_1$ y $p_2$ a partir de dos muestras independientes de tamaños $n_1$ y $n_2$, con proporciones muestrales $est(p)_1$ y $est(p)_2$.

#definicion-bloque(
  "Proporción combinada (pooled proportion)",
  origen: "Class11-otros contrastes comunes.pdf, p. 8",
  [
    Cuando la hipótesis nula establece igualdad de proporciones ($H_0: p_1 = p_2 = p$), la *proporción combinada* estima ese parámetro común agrupando ambas muestras:
    $
      est(p)_"pool" = "número total de éxitos" / "número total de casos" = (est(p)_1 n_1 + est(p)_2 n_2) / (n_1 + n_2).
    $
  ],
  intuicion: [
    Si $H_0$ es cierta, ambas muestras provienen de poblaciones con la misma probabilidad de éxito $p$; juntarlas aprovecha los $n_1 + n_2$ datos para estimar mejor el error estándar.
  ],
)

#teorema-bloque(
  tipo: "Proposición",
  "Test Z para la diferencia de dos proporciones",
  origen: "Class11.txt (Cap. 17, Çetinkaya) — Class11-otros contrastes comunes.pdf, pp. 7–8",
  hipotesis: [
    - Observaciones independientes dentro de cada grupo y entre ambos grupos.
    - Condición de éxito-fracaso verificada con $est(p)_"pool"$:
      $
        n_1 est(p)_"pool" >= 10, quad n_1 (1 - est(p)_"pool") >= 10, quad n_2 est(p)_"pool" >= 10, quad n_2 (1 - est(p)_"pool") >= 10.
      $
  ],
  enunciado: [
    Para contrastar $H_0: p_1 - p_2 = 0$ (frente a $p_1 > p_2$, $p_1 < p_2$ o $p_1 != p_2$), el estadístico del test es:
    $
      Z = ((est(p)_1 - est(p)_2) - 0) / sqrt(est(p)_"pool" (1 - est(p)_"pool") (1 / n_1 + 1 / n_2)).
    $
    Bajo $H_0$ y cumplidas las condiciones, $Z tilde Normal(0, 1)$ aproximadamente. Las regiones de rechazo son las mismas que en el test $Z$ usual ($z_alpha$, $-z_alpha$ o $plus.minus z_(alpha/2)$).
  ],
  idea: [
    Combinar la normalidad asintótica e independencia de $est(p)_1$ y $est(p)_2$ con la consistencia de $est(p)_"pool"$ bajo $H_0$.
  ],
  demostracion: [
    Por independencia, $Esp(est(p)_1 - est(p)_2) = p_1 - p_2$ y:
    $
      Var(est(p)_1 - est(p)_2) = Var(est(p)_1) + Var(est(p)_2) = (p_1(1 - p_1)) / n_1 + (p_2(1 - p_2)) / n_2.
    $
    Bajo $H_0: p_1 = p_2 = p$, esto se simplifica a $p(1 - p)(1/n_1 + 1/n_2)$. Como $est(p)_1$ y $est(p)_2$ son asintóticamente normales e independientes, su diferencia estandarizada converge a $Normal(0, 1)$. Además, por la LDGN, $est(p)_"pool" convp p$; aplicando Slutsky al reemplazar $p$ por $est(p)_"pool"$ en el denominador, resulta $Z convd Normal(0, 1)$.
  ],
  aplicacion: [
    Ensayos clínicos (p. ej. tratamiento vs. placebo), pruebas A/B en ingeniería de software y encuestas comparativas.
  ],
)

#ejemplo-bloque(
  "Anticoagulante vs. placebo en ataques cardíacos",
  origen: "Class11-otros contrastes comunes.pdf, p. 6",
  [
    A $90$ pacientes ingresados por ataque cardíaco se les asigna al azar un anticoagulante ($n_1 = 40$) o un placebo ($n_2 = 50$). Sobreviven al menos $24$ horas $14$ pacientes del grupo anticoagulante y $11$ del grupo placebo. ¿Es estadísticamente mayor la proporción de supervivencia con el anticoagulante (a nivel $alpha = 0.05$)?
  ],
  resolucion: [
    Hipótesis: $H_0: p_1 - p_2 = 0$ vs. $H_1: p_1 - p_2 > 0$. \
    Proporciones muestrales: $est(p)_1 = 14/40 = 0.35$, $est(p)_2 = 11/50 = 0.22$. \
    Proporción combinada: $est(p)_"pool" = (14 + 11) / (40 + 50) = 25 / 90 approx 0.2778$.

    Verificación de condiciones:
    - $n_1 est(p)_"pool" = 40 dot 25/90 approx 11.11 >= 10$, $quad n_1(1 - est(p)_"pool") approx 28.89 >= 10$.
    - $n_2 est(p)_"pool" = 50 dot 25/90 approx 13.89 >= 10$, $quad n_2(1 - est(p)_"pool") approx 36.11 >= 10$.

    Estadístico observado:
    $
      z_"obs" = (0.35 - 0.22) / sqrt((25/90)(65/90)(1/40 + 1/50)) approx 0.13 / 0.09502 approx 1.368.
    $
    Como $z_"obs" approx 1.368 < z_0.05 approx 1.645$ (con $p$-valor $P(Z >= 1.368) approx 0.0856 > 0.05$), *no se rechaza $H_0$* al $5\%$: aunque la supervivencia muestral fue mayor ($35\%$ vs. $22\%$), la diferencia no alcanza significancia estadística a ese nivel con esta muestra.
  ],
)

== Comparación de la media de una muestra (Cap. 19, Çetinkaya)

Este contraste coincide con el *Caso 2* visto en las Clases 9 y 10 (la diapositiva p. 9 se refiere a ellas como «clases 8 y 9» por un desfasaje de numeración de un cuatrimestre anterior): inferencia sobre $mu$ con $sigma^2$ desconocida.

*Ejemplo motivador (p. 9):* tiempos de $n = 100$ atletas en una carrera de $16$ km en 2017, comparados contra el promedio histórico de $93$ minutos ($H_0: mu = 93$ vs. $H_1: mu < 93$ para evaluar si son más rápidos).

#ecuacion-bloque(
  "Test t de una muestra y margen de error",
  origen: "Class11.txt (Cap. 19, Çetinkaya) — Class11-otros contrastes comunes.pdf, p. 10",
  [
    $
      T = (prom(x) - mu_0) / (s / sqrt(n)), quad "grados de libertad: " "df" = n - 1.
    $
    *Condiciones prácticas:* observaciones independientes; muestras grandes y ausencia de valores atípicos (*outliers*) extremos (para muestras chicas, se requiere normalidad aproximada).

    *Margen de error para el IC de $mu$:*
    $
      "ME" = t_"df"^* dot s / sqrt(n),
    $
    donde $t_"df"^* = t_(n-1, alpha/2)$ es el cuantil apropiado de $t_(n-1)$.
  ],
)

== Comparación de medias de dos muestras independientes (Cap. 20, Çetinkaya)

*Ejemplo motivador (p. 11):* un docente reparte al azar dos versiones de un mismo examen (A y B) y desea evaluar si la versión B resultó en promedio más difícil que la A ($H_0: mu_A - mu_B = 0$ vs. $H_1: mu_A - mu_B > 0$).

#teorema-bloque(
  tipo: "Proposición",
  "Test t para dos muestras independientes",
  origen: "Class11.txt (Cap. 20, Çetinkaya) — Class11-otros contrastes comunes.pdf, pp. 11–12",
  hipotesis: [
    - Observaciones independientes *dentro* de cada grupo y *entre* los dos grupos.
    - Muestras suficientemente grandes y sin *outliers* extremos (o normalidad en cada grupo).
    - *No* se asume igualdad de varianzas poblacionales ($sigma_1^2$ y $sigma_2^2$ pueden diferir).
  ],
  enunciado: [
    Para contrastar $H_0: mu_1 - mu_2 = 0$, el estadístico del test es:
    $
      T = ((prom(x)_1 - prom(x)_2) - 0) / sqrt(s_1^2 / n_1 + s_2^2 / n_2).
    $
    Bajo $H_0$, $T$ sigue aproximadamente una distribución $t$ de Student con la regla conservadora de grados de libertad:
    $
      "df" = min(n_1 - 1, n_2 - 1).
    $
    El *margen de error* del intervalo de confianza para $mu_1 - mu_2$ es $t_"df"^* dot sqrt(s_1^2 / n_1 + s_2^2 / n_2)$.
  ],
  idea: [
    Por independencia, $Var(prom(X)_1 - prom(X)_2) = sigma_1^2/n_1 + sigma_2^2/n_2$. Al reemplazar $sigma_1^2$ y $sigma_2^2$ por $s_1^2$ y $s_2^2$, la distribución exacta depende de $sigma_1^2/sigma_2^2$ (problema de Behrens–Fisher), por lo que se aproxima mediante una $t$ de Student.
  ],
  demostracion: [
    *(Esbozo)* Por independencia, $Esp(prom(X)_1 - prom(X)_2) = mu_1 - mu_2$ y $SE(prom(X)_1 - prom(X)_2) = sqrt(sigma_1^2/n_1 + sigma_2^2/n_2)$. Al sustituir por las varianzas muestrales, el cociente $T$ se aproxima mediante la *aproximación de Welch–Satterthwaite* (que ajusta los grados de libertad igualando los primeros dos momentos de $s_1^2/n_1 + s_2^2/n_2$ a los de una $chi_"df"^2$ escalada). Como esos grados de libertad siempre satisfacen $min(n_1 - 1, n_2 - 1) <= "df"_"Welch" <= n_1 + n_2 - 2$, elegir $"df" = min(n_1 - 1, n_2 - 1)$ resulta conservador (produce colas más pesadas y evita inflar el error tipo I).
  ],
  aplicacion: [
    En software estadístico (como R o Python/SciPy), `t.test` usa por defecto los grados de libertad de Welch–Satterthwaite; en cálculos manuales se emplea $"df" = min(n_1 - 1, n_2 - 1)$.
  ],
)

== Comparación de medias de dos muestras pareadas (Cap. 21, Çetinkaya)

#definicion-bloque(
  "Datos pareados (paired data)",
  origen: "Class11-otros contrastes comunes.pdf, p. 13",
  [
    Dos conjuntos de observaciones están *pareados* si cada observación de un conjunto tiene una correspondencia o conexión especial con exactamente una observación del otro conjunto.
  ],
  intuicion: [
    Ejemplos: temperatura corporal del *mismo* grupo de personas antes y después de un tratamiento; precio del *mismo* conjunto de libros en dos negocios distintos; dos marcas de neumáticos instaladas en el *mismo* auto.
  ],
)

*Ejemplo motivador (p. 14):* se miden $25$ pares de neumáticos (*Smooth Turn* y *Quick Spin*) instalados en $25$ autos (uno de cada marca por auto). La profundidad media restante del dibujo fue $prom(x)_"QS" = 0.308$ cm y $prom(x)_"ST" = 0.310$ cm. Como ambos neumáticos comparten auto, conductor y ruta, las muestras *no* son independientes: se contrasta $H_0: mu_"diff" = 0$ vs. $H_A: mu_"diff" != 0$.

#teorema-bloque(
  tipo: "Proposición",
  "Test t para muestras pareadas",
  origen: "Class11.txt (Cap. 21, Çetinkaya) — Class11-otros contrastes comunes.pdf, pp. 13–15",
  hipotesis: [
    - Pares $(X_(1,i), X_(2,i))$ muestreados de forma independiente ($i = 1, dots, n_"diff"$).
    - Se definen las diferencias $D_i = X_(1,i) - X_(2,i)$, con muestra grande y sin *outliers* extremos (o normalidad de $D_i$).
  ],
  enunciado: [
    Para contrastar $H_0: mu_"diff" = 0$, el estadístico del test es:
    $
      T = (prom(x)_"diff" - 0) / (s_"diff" / sqrt(n_"diff")),
    $
    donde $prom(x)_"diff"$ y $s_"diff"$ son la media y desviación estándar muestrales de las diferencias $D_i$. Bajo $H_0$, $T tilde t_"df"$ con $"df" = n_"diff" - 1$. El margen de error del IC para $mu_"diff"$ es $t_"df"^* dot s_"diff" / sqrt(n_"diff")$.
  ],
  idea: [
    Al restar par por par, el problema bivariado se reduce exactamente a un test $t$ de *una muestra* sobre la variable $D_i$, eliminando la variabilidad entre individuos/autos.
  ],
  demostracion: [
    Por linealidad de la esperanza, $Esp(D_i) = Esp(X_(1,i)) - Esp(X_(2,i)) = mu_"diff"$. Como los pares son independientes entre sí, $D_1, dots, D_(n_"diff")$ forman una muestra i.i.d. de tamaño $n_"diff"$. Aplicando directamente el test $t$ de una muestra (Clase 10, Caso 2) a las diferencias $D_i$ con valor nulo $0$, se obtiene el estadístico $T$ con $n_"diff" - 1$ grados de libertad.
  ],
  aplicacion: [
    Cuando existe correlación positiva dentro de cada par, el diseño pareado reduce drásticamente la varianza ($Var(D) = Var(X_1) + Var(X_2) - 2 Cov(X_1, X_2)$) y tiene mucha mayor potencia que un test de dos muestras independientes.
  ],
)

#ecuacion-bloque(
  "Resumen comparativo de los cinco contrastes",
  origen: "Class11.txt — Class11-otros contrastes comunes.pdf, pp. 2–15",
  [
    #align(center)[
      #table(
        columns: (auto, auto, auto, auto),
        align: (left, center, center, center),
        [*Contraste*], [*$H_0$*], [*Estadístico*], [*Distribución / df*],
        [Una proporción], [$p = p_0$], [$(est(p) - p_0) / sqrt(p_0(1 - p_0)/n)$], [$Normal(0, 1)$],
        [Dos proporciones], [$p_1 = p_2$], [$(est(p)_1 - est(p)_2) / sqrt(est(p)_"pool"(1 - est(p)_"pool")(1/n_1 + 1/n_2))$], [$Normal(0, 1)$],
        [Una media], [$mu = mu_0$], [$(prom(x) - mu_0) / (s / sqrt(n))$], [$t_(n-1)$],
        [Dos medias indep.], [$mu_1 = mu_2$], [$(prom(x)_1 - prom(x)_2) / sqrt(s_1^2/n_1 + s_2^2/n_2)$], [$t_"df"$, $"df" = min(n_1-1, n_2-1)$],
        [Dos medias pareadas], [$mu_"diff" = 0$], [$prom(x)_"diff" / (s_"diff" / sqrt(n_"diff"))$], [$t_(n_"diff" - 1)$],
      )
    ]
  ],
)

== Comparaciones múltiples y corrección de Bonferroni (Ej. 11.2.9, Casella & Berger)

Tras repasar la noción de $p$-valor (p. 16), las diapositivas plantean el *ejemplo de las escuelas* (pp. 17–21):
- En *1 escuela* se mide la proporción de alumnos aprobados para ver si aumentó respecto del promedio histórico: $p$-valor $= 0.7538$ ($> 0.05$, no se rechaza $H_0$; la ilustración muestra $p = 0.7539$ por redondeo).
- En *2 escuelas* independientes: ninguna es significativa ($p = 0.7539$, $p = 0.1094$).
- En *6 escuelas*: ninguna es significativa (todos los $p > 0.05$).
- En *30 escuelas*: aparece una escuela con $p = 0.0215 < 0.05$.

¿Significa que esa escuela es genuinamente distinta? *No necesariamente:* incluso si $H_0$ fuera verdadera en *todas* las escuelas, al repetir muchos tests independientes, por puro azar alguna muestra caerá en la cola extrema.

#ejemplo-bloque(
  "Inflación del error tipo I en 100 contrastes independientes",
  origen: "Class11-otros contrastes comunes.pdf, p. 22",
  [
    Si realizamos $m = 100$ contrastes independientes, cada uno con nivel $alpha = 0.05$, y todas las hipótesis nulas son verdaderas, ¿cuál es la probabilidad de obtener *al menos un* falso positivo?
  ],
  resolucion: [
    La cantidad de falsos positivos sigue $K tilde Bin(100, 0.05)$. Por complemento:
    $
      P(K >= 1) = 1 - P(K = 0) = 1 - (1 - 0.05)^100 = 1 - 0.95^100 approx 0.9941 = 99.4%.
    $
    ¡Es casi seguro cometer al menos un error tipo I! (Con $m = 30$ escuelas, sería $1 - 0.95^30 approx 0.7854$, es decir $78.5\%$.)
  ],
)

#definicion-bloque(
  "Tasa de error por familia (FWER)",
  origen: "Class11-otros contrastes comunes.pdf, p. 22",
  [
    La *tasa de error por familia* (*family-wise error rate*, FWER) es la probabilidad de cometer *al menos un* falso positivo (error tipo I) al realizar un conjunto (familia) de $m$ contrastes de hipótesis simultáneos.
  ],
)

#teorema-bloque(
  "Desigualdad de Bonferroni",
  origen: "Class11-otros contrastes comunes.pdf, p. 23",
  hipotesis: [
    - $A_1, A_2, dots, A_m$ son $m$ eventos cualesquiera en un espacio de probabilidad (*no* se requiere independencia).
  ],
  enunciado: [
    $
      P(A_1 inter A_2 inter dots inter A_m) >= sum_(i=1)^m P(A_i) - (m - 1).
    $
  ],
  idea: [
    Pasar al complemento usando las leyes de De Morgan y aplicar la subaditividad de la probabilidad (desigualdad de Boole).
  ],
  demostracion: [
    Por las leyes de De Morgan, $(inter.big_(i=1)^m A_i)^c = union.big_(i=1)^m A_i^c$. Aplicando la subaditividad de $P$:
    $
      P(inter.big_(i=1)^m A_i) &= 1 - P(union.big_(i=1)^m A_i^c) >= 1 - sum_(i=1)^m P(A_i^c) \
      &= 1 - sum_(i=1)^m (1 - P(A_i)) = 1 - m + sum_(i=1)^m P(A_i) = sum_(i=1)^m P(A_i) - (m - 1).
    $
  ],
  aplicacion: [
    Al no exigir independencia, permite acotar la probabilidad conjunta de acierto incluso cuando los tests o intervalos de confianza están correlacionados (como al usar el mismo grupo de control o el mismo conjunto de datos).
  ],
)

#teorema-bloque(
  tipo: "Corolario",
  "Corrección de Bonferroni por comparaciones múltiples",
  origen: "Class11.txt (Ej. 11.2.9, Casella & Berger) — Class11-otros contrastes comunes.pdf, pp. 23–25",
  hipotesis: [
    - Se realizan $m$ contrastes de hipótesis (o se construyen $m$ intervalos de confianza) simultáneos.
    - Se desea garantizar una FWER global a lo sumo $alpha$ (cobertura conjunta al menos $1 - alpha$).
  ],
  enunciado: [
    Si a cada comparación individual se le exige una probabilidad de acierto (confianza) $gamma = 1 - alpha / m$ —equivalentemente, un nivel de significancia individual $alpha_"ind" = alpha / m$—, entonces la probabilidad conjunta de no cometer ningún error tipo I es al menos $1 - alpha$ (es decir, $"FWER" <= alpha$).
  ],
  idea: [
    Sustituir $P(A_i) >= gamma$ en la desigualdad de Bonferroni e igualar la cota inferior a $1 - alpha$.
  ],
  demostracion: [
    Sea $A_i$ el evento «no rechazar incorrectamente $H_(0,i)$» (o «el $i$-ésimo IC cubre su parámetro»), con $P(A_i) >= gamma$ para todo $i = 1, dots, m$. Por la desigualdad de Bonferroni:
    $
      P(inter.big_(i=1)^m A_i) >= sum_(i=1)^m gamma - (m - 1) = m gamma - m + 1.
    $
    Igualando a $1 - alpha$:
    $
      m gamma - m + 1 = 1 - alpha iff m gamma = m - alpha iff gamma = 1 - alpha / m.
    $
    Luego $P("al menos un error tipo I") = 1 - P(inter.big_(i=1)^m A_i) <= alpha$.
  ],
  aplicacion: [
    En el ejemplo de las $m = 30$ escuelas con $alpha = 0.05$, cada test individual debe evaluarse al nivel $alpha_"ind" = 0.05 / 30 approx 0.00167$. La escuela con $p = 0.0215$ *ya no* resulta significativa ($0.0215 > 0.00167$).
  ],
)

#profundizacion(titulo: "Conservadurismo de Bonferroni y alternativas")[
  - La corrección de Bonferroni es muy sencilla y válida bajo *cualquier* estructura de dependencia, pero cuando $m$ es grande (p. ej. miles de genes en genómica) resulta *conservadora*: exige $p$-valores extremadamente pequeños, lo que aumenta el error tipo II $beta$ y reduce la potencia para detectar efectos reales.
  - Si los $m$ tests son independientes, la *corrección de Šidák* usa $alpha_"ind" = 1 - (1 - alpha)^(1/m)$, levemente menos conservadora.
  - En análisis exploratorios con miles de hipótesis, suele controlarse en su lugar la *tasa de falsos descubrimientos* (FDR, p. ej. procedimiento de Benjamini–Hochberg), que limita la proporción esperada de falsos positivos entre los rechazos.
]
