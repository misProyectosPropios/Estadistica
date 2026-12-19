#import "template.typ": *

#clase-header(
  "15b",
  "Bootstrapping e intervalos de confianza",
  fuente: "Clases/Class15b-bootstrapping.pdf",
  modalidad: "slides",
  notas: [
    Clase solo con diapositivas (PDF). Incluye la comparación entre aproximación normal, intervalo exacto de Clopper–Pearson y bootstrap, la receta completa de remuestreo, el teorema de consistencia de Singh / Bickel–Freedman (Dasgupta cap. 20) y la discusión de cuándo funciona y cuándo falla el bootstrap (e.g., Cauchy). Referencias citadas: Wasserman (2003, cap. 8), Cetinkaya-Rundel y Hardin (2024, cap. 12), Casella y Berger (2024, §10.1.4), Efron y Hastie (2016, cap. 10), Dasgupta (2011, cap. 20).
  ],
)

== 1. Motivación y el problema de los intervalos de confianza

¿Cómo calculamos un intervalo de confianza (o el error estándar) para un estimador $est(theta)$ cuando *no conocemos* su varianza y mucho menos su distribución muestral (por ejemplo, la mediana, una razón de medias, un coeficiente de correlación o un tamaño muestral chico)?

Para motivar el método, las diapositivas comparan *tres estrategias* sobre una misma encuesta: se pregunta a $n = 5$ personas si les gusta el helado de menta granizada ($X_i iid Bern(p)$, $i = 1, dots, 5$) y se quiere estimar la proporción poblacional $p$ con un intervalo de confianza del $95%$ ($alpha = 0.05$).

=== Estrategia 1: Aproximación normal (repaso de Clase 10)

Si $n p$ y $n(1 - p)$ son suficientemente grandes, por el Teorema Central del Límite:
$ Y = sum_(i=1)^n X_i tilde.op Bin(n, p) convd Normal(n p, n p (1 - p)), $
y estandarizando la proporción muestral $est(p) = Y / n$:
$ Z = (est(p) - p) / sqrt(p(1 - p) / n) approx Normal(0, 1). $
El intervalo aproximado de Wald es $est(p) plus.minus z_(alpha / 2) sqrt(est(p)(1 - est(p)) / n)$. Con $n = 5$, la condición de $n$ grande *no se cumple* y el intervalo puede incluso salirse de $[0, 1]$.

=== Estrategia 2: Intervalo exacto de Clopper–Pearson

Definimos la variable suma $Y = sum_(i=1)^n X_i tilde.op Bin(n, p)$, de modo que $Esp(Y) = n p$ y $est(p) = Y / n$ (tenemos una sola realización observada $y_"obs"$ de $Y$).

#profundizacion(titulo: "Aclaración de notación (slides 6–8)")[
  En las diapositivas se escribe $p_"sample" = 1 / 5 Y_"sample" tilde.op Bin(5, p)$ con la aclaración de que no son iguales pero tienen la misma distribución. Estrictamente hablando, $Y_"sample" tilde.op Bin(5, p)$ toma valores en ${0, 1, 2, 3, 4, 5}$, mientras que $p_"sample" = Y_"sample" / 5$ toma valores en ${0, 0.2, 0.4, 0.6, 0.8, 1}$ con *las mismas probabilidades puntuales* que la binomial ($Prob(p_"sample" = k / 5) = Prob(Y_"sample" = k)$), pero su media es $p$ y su varianza es $p(1 - p) / 5$ (no $5 p$ ni $5 p(1 - p)$).

  Además, en la slide 8 la desigualdad del borde derecho está invertida: como $Prob_p(Bin(n, p) <= y_"obs")$ es *decreciente* en $p$, el extremo superior $p_U$ es el *máximo* $p$ tal que $Prob_p(Bin(n, p) <= y_"obs") >= alpha / 2$ (es decir, el $p$ que satisface $Prob_(p_U)(Y <= y_"obs") = alpha / 2$).
]

#teorema-bloque(
  tipo: "Proposición",
  "Intervalo de confianza exacto de Clopper–Pearson",
  origen: "Class15b-bootstrapping.pdf, slides 8–9",
  hipotesis: [
    - $Y tilde.op Bin(n, p)$ con valor observado $y in {1, dots, n - 1}$ y nivel de confianza $1 - alpha$.
    - Identidad Binomial–Beta: si $X tilde.op Bin(n, p)$ y $W tilde.op BetaDist(x, n - x + 1)$ (con $1 <= x <= n$), entonces $Prob_p(X >= x) = Prob(W <= p)$.
  ],
  enunciado: [
    El intervalo de confianza exacto $[p_L, p_U]$ de Clopper–Pearson de nivel al menos $1 - alpha$ viene dado por los cuantiles de la distribución Beta:
    $ p_L = BetaDist(alpha / 2; y, n - y + 1), quad p_U = BetaDist(1 - alpha / 2; y + 1, n - y), $
    donde $BetaDist(q; a, b)$ denota el cuantil de orden $q$ de una $BetaDist(a, b)$. En los casos extremos: si $y = 0$, $p_L = 0$; si $y = n$, $p_U = 1$.
  ],
  idea: [
    Invertir el test binomial exacto bilateral de nivel $alpha$: buscar $p_L$ y $p_U$ tales que las colas $Prob_(p_L)(Y >= y) = alpha / 2$ y $Prob_(p_U)(Y <= y) = alpha / 2$, y convertir esas probabilidades en funciones de distribución acumulada de una Beta (pasando el parámetro $p$ a ser la variable).
  ],
  demostracion: [
    Primero verificamos la identidad Binomial–Beta integrando por partes (o derivando ambos miembros respecto de $p$):
    - Para $g(p) = sum_(k=x)^n comb(n, k) p^k (1 - p)^(n - k)$, al derivar se telescópica la suma:
      $ g'(p) = sum_(k=x)^n comb(n, k) k p^(k - 1) (1 - p)^(n - k) - sum_(k=x)^(n - 1) comb(n, k) (n - k) p^k (1 - p)^(n - k - 1). $
      Como $comb(n, k)(n - k) = comb(n, k + 1)(k + 1)$, todos los términos se cancelan salvo el primero ($k = x$):
      $ g'(p) = x comb(n, x) p^(x - 1) (1 - p)^(n - x) = n! / ((x - 1)! (n - x)!) p^(x - 1) (1 - p)^(n - x), $
      que es exactamente la densidad de $W tilde.op BetaDist(x, n - x + 1)$. Como $g(0) = 0 = Prob(W <= 0)$, resulta $Prob_p(X >= x) = Prob(W <= p)$.

    - *Extremo inferior:* exigimos $Prob_(p_L)(Y >= y) = alpha / 2$. Por la identidad, $Prob(BetaDist(y, n - y + 1) <= p_L) = alpha / 2$, luego $p_L = BetaDist(alpha / 2; y, n - y + 1)$.
    - *Extremo superior:* exigimos $Prob_(p_U)(Y <= y) = alpha / 2$, equivalente a $Prob_(p_U)(Y >= y + 1) = 1 - alpha / 2$. Por la identidad, $Prob(BetaDist(y + 1, n - y) <= p_U) = 1 - alpha / 2$, luego $p_U = BetaDist(1 - alpha / 2; y + 1, n - y)$.
  ],
  aplicacion: [
    Por la discreción de la Binomial, el intervalo de Clopper–Pearson es *conservador*: su cobertura real es siempre $>= 1 - alpha$ para todo $p in [0, 1]$, a veces bastante mayor cuando $n$ es chico.
  ],
)

== 2. Bootstrapping: remuestreo con reposición

¿Qué hacemos si no queremos (o no podemos) usar la aproximación normal, pero *tampoco* conocemos la distribución exacta del estimador o calcularla es intratable? Usamos *bootstrapping* (introducido por Bradley Efron en 1979).

#definicion-bloque(
  "Distribución empírica y muestra bootstrap",
  origen: "Class15b-bootstrapping.pdf, slides 2–3",
  [
    Dada una muestra aleatoria observada $bold(X) = (X_1, dots, X_n) iid F$, su *función de distribución empírica* es:
    $ est(F)_n(x) = 1 / n sum_(i=1)^n ind(X_i <= x), $
    que asigna probabilidad $1 / n$ a cada dato observado.

    Una *muestra bootstrap* $bold(X)^* = (X_1^*, dots, X_n^*)$ se obtiene extrayendo $n$ observaciones i.i.d. de $est(F)_n$: equivalentemente, tomando $n$ valores al azar *con reposición* de la muestra original ${X_1, dots, X_n}$.
  ],
  intuicion: [
    Usamos la propia muestra como un "modelo en miniatura" de la población desconocida $F$ (*principio plug-in*). Como $est(F)_n$ aproxima bien a $F$ (incluso para muestras moderadas, como se ve en la slide 2 con $GammaDist(5, 1)$), la variabilidad de un estadístico al remuestrear de $est(F)_n$ imita su variabilidad al muestrear de $F$.
  ],
)

#profundizacion(titulo: "El principio plug-in y por qué las muestras tienen el mismo tamaño n")[
  En el mundo real, un estimador $est(theta) = T(X_1, dots, X_n)$ tiene distribución muestral desconocida bajo $F$: queremos saber cuánto fluctúa $est(theta) - theta$. Como no podemos volver a muestrear de $F$, reemplazamos $F$ por $est(F)_n$ (*plug-in*) y simulamos la fluctuación de $est(theta)^* - est(theta)$, donde $est(theta)^* = T(X_1^*, dots, X_n^*)$.

  - *¿Por qué tamaño $n$ y no más grande?* Porque el error estándar de un estimador escala típicamente como $1 / sqrt(n)$. Si remuestreáramos tamaño $m > n$, subestimaríamos artificialmente la variabilidad.
  - *¿Por qué con reposición?* Sin reposición, toda muestra de tamaño $n$ sería simplemente una permutación de la original y daría exactamente el mismo $est(theta)^*$ (varianza $0$). Con reposición, aparecen valores repetidos y otros quedan afuera: la probabilidad de que un dato dado *no* aparezca en una muestra bootstrap es $(1 - 1 / n)^n -> exp(-1) approx 0.368$ (cada muestra bootstrap contiene en promedio cerca del $63.2%$ de las observaciones distintas).
  - *Distinguir dos errores:* al usar $B$ réplicas bootstrap (e.g., $B = 1000$ o $10000$), aumentar $B$ solo reduce el *error de Monte Carlo* de aproximar la distribución bajo $est(F)_n$, pero *no* agrega nueva información a los $n$ datos originales.
]

#ecuacion-bloque(
  "Receta para el intervalo de confianza bootstrap (método de percentiles)",
  origen: "Class15b-bootstrapping.pdf, slide 13",
  [
    + *Muestra original:* partimos de $X_1, dots, X_n$.
    + *Estadístico:* definimos el estimador de interés $est(theta) = T(X_1, dots, X_n)$ (media, proporción, mediana, etc.).
    + *Generar la distribución bootstrap:* para $b = 1, dots, B$ (con $B$ grande, e.g., $B = 1000$ a $10000$):
      - Remuestrear *con reposición* $n$ valores: $X_1^*, dots, X_n^*$.
      - Calcular el estadístico en la réplica: $est(theta)^*_b = T(X_1^*, dots, X_n^*)$.
    + *Percentiles:* dado un nivel de significancia $alpha$ (confianza $1 - alpha$), hallar los percentiles $alpha / 2$ y $1 - alpha / 2$ de ${est(theta)^*_1, dots, est(theta)^*_B}$, denotados $est(theta)^*_(alpha / 2)$ y $est(theta)^*_(1 - alpha / 2)$.
    + *Intervalo de confianza:*
      $ IC_(1 - alpha) = lr([est(theta)^*_(alpha / 2); med est(theta)^*_(1 - alpha / 2)]). $
  ],
  comentario: [
    Una gran ventaja del método de percentiles es que la distribución bootstrap puede ser *asimétrica*, por lo que el intervalo tampoco está forzado a ser simétrico alrededor de $est(theta)$ (además, nunca se sale del rango de valores posibles del estimador, e.g. $[0, 1]$ para proporciones). En la slide 12 (complicaciones quirúrgicas, $B = 10000$), el percentil $2.5%$ es $0%$ y el $97.5%$ es $11.3%$, dando $IC_(95%) = [0%; 11.3%]$.
  ],
)

#profundizacion(titulo: "Otras variantes del error estándar e IC bootstrap")[
  - *Error estándar bootstrap:* $est(SE)_"boot" = sqrt(1 / (B - 1) sum_(b=1)^B (est(theta)^*_b - prom(est(theta))^*)^2)$, donde $prom(est(theta))^* = 1 / B sum_(b=1)^B est(theta)^*_b$.
  - *Intervalo bootstrap normal:* $est(theta) plus.minus z_(alpha / 2) est(SE)_"boot"$ (asume simetría y normalidad aproximada de $est(theta)$).
  - *Intervalo bootstrap pivote (básico):* $[2 est(theta) - est(theta)^*_(1 - alpha / 2); med 2 est(theta) - est(theta)^*_(alpha / 2)]$, que refleja la distribución alrededor de $est(theta)$ para corregir sesgo/asimetría.
  - *Estimación del sesgo:* $est(Sesgo)_"boot" = prom(est(theta))^* - est(theta)$.
]

== 3. Consistencia del estimador bootstrap y cuándo falla

Para justificar teóricamente el bootstrap necesitamos que la distribución bootstrap $H_"boot"$ de un funcional pivote converja a su verdadera distribución muestral $H_n$ cuando $n -> infinity$.

#definicion-bloque(
  "Métricas entre distribuciones: Kolmogorov y Mallows–Wasserstein",
  origen: "Class15b-bootstrapping.pdf, slide 15; Dasgupta (2011) cap. 20",
  [
    Sean $F$ y $G$ dos funciones de distribución acumulada en $RR$:
    + *Métrica de Kolmogorov:*
      $ K(F, G) = sup_(-infinity < x < infinity) abs(F(x) - G(x)). $
    + *Métrica de Mallows–Wasserstein $ell_2$:*
      $ ell_2(F, G) = inf_(Gamma_(2, F, G)) (Esp abs(Y - X)^2)^(1 / 2), $
      donde el ínfimo se toma sobre todas las distribuciones conjuntas (acoplamientos) de $(X, Y)$ con marginales $X tilde.op F$, $Y tilde.op G$ y segundos momentos finitos.
  ],
  intuicion: [
    La métrica $K$ mide la máxima distancia vertical entre las dos curvas acumuladas. La métrica $ell_2$ mide el costo mínimo de "transportar" la masa de probabilidad de $F$ hasta transformarla en $G$.
  ],
)

#teorema-bloque(
  tipo: "Teorema",
  "Consistencia fuerte del bootstrap para la media (Singh 1981; Bickel y Freedman 1981)",
  origen: "Class15b-bootstrapping.pdf, slide 15; Dasgupta (2011) Teorema 20.1",
  hipotesis: [
    - $X_1, X_2, dots, X_n iid F$ con media $mu$ y segundo momento finito: $Esp_F(X_1^2) < infinity$.
    - $T(X_1, dots, X_n, F) = sqrt(n)(prom(X) - mu)$, con distribución exacta $H_n$ y distribución bootstrap $H_"boot"$ (la de $sqrt(n)(prom(X)^* - prom(X))$ condicionada a $X_1, dots, X_n$).
  ],
  enunciado: [
    El estimador bootstrap es fuertemente consistente en las métricas de Kolmogorov y Mallows–Wasserstein:
    $ K(H_n, H_"boot") convas 0 quad "y" quad ell_2(H_n, H_"boot") convas 0 quad "cuando " n -> infinity. $
  ],
  idea: [
    La misma condición $Esp_F(X_1^2) < infinity$ que garantiza el Teorema Central del Límite para $H_n$ (hacia $Normal(0, sigma^2)$) asegura que $H_"boot"$ también converge casi seguramente a $Normal(0, sigma^2)$. Por desigualdad triangular, $K(H_n, H_"boot") <= K(H_n, Phi_sigma) + K(H_"boot", Phi_sigma) -> 0$.
  ],
  demostracion: [
    _Esquema (Dasgupta, cap. 20):_
    + Por el TCL, $H_n(x) -> Phi(x / sigma)$ puntualmente. Como $Phi(x / sigma)$ es continua, por el teorema de Pólya la convergencia es uniforme: $K(H_n, Phi_sigma) -> 0$.
    + Condicionado a la muestra, $X_1^*, dots, X_n^*$ son i.i.d. con media $prom(X)$ y varianza $est(sigma)_n^2 = 1 / n sum_(i=1)^n (X_i - prom(X))^2$. Por la desigualdad de Berry–Esseen (y técnicas de truncamiento junto con la ley fuerte de Zygmund–Marcinkiewicz para controlar el tercer momento), $K(H_"boot", Phi_(est(sigma)_n)) convas 0$.
    + Por la Ley Fuerte de los Grandes Números, $est(sigma)_n^2 convas sigma^2$, de modo que $K(Phi_(est(sigma)_n), Phi_sigma) convas 0$.
    + Combinando los tres términos con la desigualdad triangular se concluye $K(H_n, H_"boot") convas 0$. La demostración en $ell_2$ (Bickel y Freedman) usa el acoplamiento vía la transformada inversa $est(F)_n^(-1)(U)$ y $F^(-1)(U)$.
  ],
  aplicacion: [
    *Regla práctica:* siempre que un funcional $T(X_1, dots, X_n, F)$ admita un Teorema Central del Límite (asintóticamente normal), el bootstrap es al menos débilmente consistente.
  ],
)

#profundizacion(titulo: "¿Cuándo falla el bootstrap?")[
  + *Varianza infinita (slides 16–17):* si $X_i iid Cauchy(0, 1)$, no se cumple $Esp(X_1^2) < infinity$ (ni siquiera existe la esperanza). Al repetir el experimento $4$ veces con $n = 10$ y $B = 2000$:
    - Para una *Gamma* (varianza finita, slide 16), las $4$ distribuciones bootstrap son suaves, unimodales y se concentran coherentemente alrededor de la media verdadera ($2.00$).
    - Para una *Cauchy* (varianza infinita, slide 17), aparecen *valores extremos (outliers)* gigantes en algunas muestras; como esos outliers se repiten $0, 1, 2, dots$ veces al remuestrear, la distribución bootstrap se vuelve *errática y multimodal* (picos separados), fallando completamente en aproximar la verdadera distribución de $prom(X)$.
  + *Parámetros en el borde / extremos:* si $X_i iid Unif(0, theta)$ y estimamos $est(theta) = max_i X_i$, la distribución bootstrap asigna probabilidad $1 - (1 - 1 / n)^n approx 0.632$ exactamente a $est(theta)^* = est(theta)$ (nunca supera el máximo observado), por lo que el bootstrap no paramétrico es *inconsistente*.
  + *Muestras muy pequeñas ($n$ chico):* $est(F)_n$ es muy discreta y puede subestimar severamente la incertidumbre si la muestra original no capturó las colas (por ejemplo, si en $n = 5$ ensayos salen todos $0$, toda muestra bootstrap dará $est(p)^* = 0$ y el IC será $[0, 0]$).
  + *Datos dependientes:* si hay autocorrelación (series de tiempo) o clusters, remuestrear observaciones individuales rompe la estructura de dependencia (se requiere *block bootstrap* o *cluster bootstrap*).
]

== 4. Ejemplo resuelto: menta granizada ($n = 5$) por los tres métodos

#ejemplo-bloque(
  "Comparación de IC del 95% para una proporción con n = 5",
  origen: "Class15b-bootstrapping.pdf, slides 4–10 y 14",
  [
    En la encuesta a $n = 5$ personas sobre menta granizada se observa la muestra:
    $ bold(x) = [1, 0, 1, 1, 0], $
    con $y_"obs" = 3$ respuestas afirmativas y proporción muestral $est(p) = 3 / 5 = 0.6$.

    Calcular y comparar el intervalo de confianza del $95%$ ($alpha = 0.05$) para $p$ mediante:
    + Aproximación normal (Wald).
    + Intervalo exacto de Clopper–Pearson.
    + Bootstrapping (por percentiles, aprovechando que para $n = 5$ podemos calcular la distribución bootstrap *teórica exacta* cuando $B -> infinity$).
  ],
  resolucion: [
    *1. Aproximación normal:*
    El error estándar estimado es $SE = sqrt(0.6 dot 0.4 / 5) = sqrt(0.048) approx 0.2191$. Con $z_(0.025) = 1.96$:
    $ IC_"normal" = 0.6 plus.minus 1.96 (0.2191) = [0.1706; med 1.0294]. $
    Nótese que el límite superior excede $1$ (inadmisible para una probabilidad), evidenciando que $n = 5$ es demasiado chico para esta aproximación.

    *2. Intervalo exacto de Clopper–Pearson:*
    Con $n = 5$, $y = 3$ y $alpha / 2 = 0.025$:
    - $p_L = BetaDist(0.025; 3, 3)$: resuelve $Prob_(p_L)(Bin(5, p_L) >= 3) = 0.025$, dando $p_L approx 0.1466$.
    - $p_U = BetaDist(0.975; 4, 2)$: resuelve $Prob_(p_U)(Bin(5, p_U) <= 3) = 0.025$, dando $p_U approx 0.9473$.
    $ IC_"CP" = [0.1466; med 0.9473]. $
    Respeta $[0, 1]$, es asimétrico y garantiza cobertura real $>= 95%$ para todo $p$.

    *3. Bootstrapping (distribución exacta de $est(p)^*$):*
    La muestra tiene tres $1$s y dos $0$s. Al remuestrear $5$ valores con reposición, cada extracción vale $1$ con probabilidad $est(p) = 0.6$, así que $Y^* = sum_(i=1)^5 X_i^* tilde.op Bin(5, 0.6)$ y $est(p)^* = Y^* / 5$. Calculamos las probabilidades exactas $Prob(Y^* = k) = comb(5, k) 0.6^k 0.4^(5 - k)$:

    #table(
      columns: (auto, auto, auto, auto),
      align: (center, center, right, right),
      [*$k$ (éxitos)*], [*$est(p)^* = k / 5$*], [*$Prob(Y^* = k)$*], [*Acumulada*],
      [$0$], [$0.0$], [$0.01024$], [$0.01024$],
      [$1$], [$0.2$], [$0.07680$], [$0.08704$],
      [$2$], [$0.4$], [$0.23040$], [$0.31744$],
      [$3$], [$0.6$], [$0.34560$], [$0.66304$],
      [$4$], [$0.8$], [$0.25920$], [$0.92224$],
      [$5$], [$1.0$], [$0.07776$], [$1.00000$],
    )

    - El primer valor cuya acumulada supera $0.025$ es $est(p)^* = 0.2$ ($0.01024 < 0.025 <= 0.08704$).
    - El primer valor cuya acumulada supera $0.975$ es $est(p)^* = 1.0$ ($0.92224 < 0.975 <= 1.00000$).
    Por lo tanto, el IC bootstrap por percentiles es:
    $ IC_"boot" = [0.20; med 1.00] $
    (como se observa exactamente en el panel superior izquierdo de la slide 14 para $n = 5$, $est(p) = 0.600$).

    *Conclusión comparativa:*
    - Con $n = 5$, la aproximación normal se sale de $[0, 1]$, Clopper–Pearson da el intervalo exacto y conservador $[0.147; 0.947]$, y el bootstrap $[0.20; 1.00]$ queda dentro de $[0, 1]$ pero sufre de fuerte discreción porque $est(p)^*$ solo puede tomar $6$ valores posibles.
    - A medida que $n$ crece (slide 14: $n = 10, 20, 50$), el intervalo bootstrap se estrecha y los tres métodos concuerdan cada vez más (para $n = 50$, $0.420 plus.minus 0.067$).
  ],
)
