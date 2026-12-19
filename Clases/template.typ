// =============================================================================
// Template de Apuntes de Clases — Estadística Computacional
// Reutiliza la paleta y operadores matemáticos de ../../Guia/template.typ
// =============================================================================

#import "../../Guia/template.typ": *

// Colores adicionales para los bloques de clase
#let color-pizarron = rgb("#7c2d12")
#let color-pizarron-fondo = rgb("#fff7ed")
#let color-pizarron-borde = rgb("#fdba74")

#let color-slides = rgb("#0f4c81")
#let color-slides-fondo = rgb("#eff6ff")
#let color-slides-borde = rgb("#93c5fd")

#let color-mixto = rgb("#4c1d95")
#let color-mixto-fondo = rgb("#f5f3ff")
#let color-mixto-borde = rgb("#c4b5fd")

#let color-idea = rgb("#92400e")
#let color-idea-fondo = rgb("#fffbeb")

#let color-aplicacion = rgb("#065f46")
#let color-aplicacion-fondo = rgb("#ecfdf5")

#let color-ejemplo = rgb("#334155")
#let color-ejemplo-fondo = rgb("#f8fafc")

// -----------------------------------------------------------------------------
// Configuración general del documento maestro (main.typ)
// -----------------------------------------------------------------------------
#let apuntes-doc(
  titulo: "Apuntes de Clases",
  subtitulo: "Teoremas, definiciones, demostraciones y ejemplos",
  materia: "Estadística Computacional",
  autor: none,
  body,
) = {
  set document(title: titulo + " — " + materia)

  set page(
    paper: "a4",
    margin: (x: 2cm, top: 2.3cm, bottom: 2.2cm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 8.5pt, fill: color-texto-suave)
        grid(
          columns: (1fr, auto),
          align: (left + horizon, right + horizon),
          materia,
          titulo,
        )
        v(-0.45em)
        line(length: 100%, stroke: 0.4pt + luma(195))
      }
    },
    footer: context {
      align(center, text(size: 8.5pt, fill: color-texto-suave, counter(page).display("1 / 1", both: true)))
    },
  )

  set text(
    lang: "es",
    region: "AR",
    size: 10pt,
  )

  set par(
    justify: true,
    leading: 0.62em,
  )

  set heading(numbering: none)

  show heading.where(level: 1): it => {
    v(0.2em, weak: true)
    it
  }

  show heading.where(level: 2): it => {
    v(1.1em, weak: true)
    block(
      width: 100%,
      sticky: true,
      {
        text(size: 12pt, weight: "bold", fill: color-primario, it.body)
        v(-0.35em)
        line(length: 100%, stroke: 0.7pt + color-primario.lighten(55%))
      },
    )
    v(0.35em, weak: true)
  }

  show heading.where(level: 3): it => {
    v(0.8em, weak: true)
    block(sticky: true, text(size: 10.5pt, weight: "bold", fill: color-acento, it.body))
    v(0.25em, weak: true)
  }

  set table(
    stroke: 0.5pt + color-borde-ej,
    inset: (x: 6pt, y: 5pt),
  )

  // Portada compacta
  align(center)[
    #v(2.5cm)
    #text(size: 11pt, fill: color-texto-suave, tracking: 0.1em, upper(materia))
    #v(0.5em)
    #text(size: 26pt, weight: "bold", fill: color-primario)[#titulo]
    #v(0.3em)
    #text(size: 13pt, fill: luma(60))[#subtitulo]
    #if autor != none [
      #v(0.8em)
      #text(size: 10pt, fill: color-texto-suave)[#autor]
    ]
    #v(1em)
    #line(length: 60%, stroke: 1.2pt + color-primario)
    #v(0.8em)
    #text(size: 9pt, fill: color-texto-suave)[
      Compilación ordenada clase por clase a partir de `Clases/` y la bibliografía oficial. \
      Cada resultado incluye origen (pizarrón o diapositivas + referencia bibliográfica), hipótesis, enunciado, idea de demostración, demostración y aplicación.
    ]
    #v(1.8cm)
  ]

  // Índice
  outline(
    title: text(size: 13pt, weight: "bold", fill: color-primario)[Índice de clases],
    depth: 2,
    indent: 1.2em,
  )

  body
}

// -----------------------------------------------------------------------------
// Badge de origen (Pizarrón / Diapositivas / Mixto)
// -----------------------------------------------------------------------------
#let _badge(texto, fg, bg, borde) = box(
  fill: bg,
  stroke: 0.6pt + borde,
  inset: (x: 6pt, y: 2pt),
  radius: 3pt,
  text(size: 7.5pt, weight: "bold", fill: fg, tracking: 0.04em)[#texto],
)

#let badge-modalidad(modalidad) = {
  if modalidad == "pizarron" {
    _badge("PIZARRÓN", color-pizarron, color-pizarron-fondo, color-pizarron-borde)
  } else if modalidad == "slides" {
    _badge("DIAPOSITIVAS (PDF)", color-slides, color-slides-fondo, color-slides-borde)
  } else {
    _badge("PIZARRÓN + DIAPOSITIVAS", color-mixto, color-mixto-fondo, color-mixto-borde)
  }
}

#let badge-origen(origen) = {
  if origen != none and origen != "" {
    text(size: 8.2pt, fill: color-texto-suave, style: "italic")[Origen: #origen]
  }
}

// -----------------------------------------------------------------------------
// Encabezado de cada clase
// -----------------------------------------------------------------------------
#let clase-header(
  numero,
  titulo,
  fuente: none,
  modalidad: "pizarron",
  notas: none,
  salto-pagina: true,
) = {
  if salto-pagina {
    pagebreak(weak: true)
  }
  heading(level: 1)[Clase #numero — #titulo]
  v(-0.2em)
  block(
    width: 100%,
    breakable: false,
    fill: color-fondo-ej,
    stroke: (
      left: 3.5pt + color-primario,
      top: 0.5pt + color-borde-ej,
      right: 0.5pt + color-borde-ej,
      bottom: 0.5pt + color-borde-ej,
    ),
    radius: (right: 4pt),
    inset: (x: 11pt, y: 8pt),
  )[
    #grid(
      columns: (1fr, auto),
      align: (left + horizon, right + horizon),
      [
        #if fuente != none [
          #text(size: 8.8pt, fill: luma(50))[*Archivo(s) fuente:* `#fuente`]
        ]
      ],
      badge-modalidad(modalidad),
    )
    #if notas != none [
      #v(0.3em)
      #text(size: 8.8pt, fill: luma(70))[#notas]
    ]
  ]
  v(0.5em)
}

// -----------------------------------------------------------------------------
// Bloque de Teorema / Proposición / Lema (estructura fija de 6 partes)
// Orden: Origen -> Hipótesis -> Enunciado -> Idea -> Demostración -> Aplicación
// -----------------------------------------------------------------------------
#let teorema-bloque(
  tipo: "Teorema",
  titulo,
  origen: none,
  hipotesis: none,
  enunciado: none,
  idea: none,
  demostracion: none,
  aplicacion: none,
) = {
  v(0.55em, weak: true)
  block(
    width: 100%,
    breakable: true,
    fill: white,
    stroke: (
      left: 3pt + color-primario,
      top: 0.6pt + color-borde-ej,
      right: 0.6pt + color-borde-ej,
      bottom: 0.6pt + color-borde-ej,
    ),
    radius: (right: 4pt),
    inset: (x: 11pt, y: 9pt),
  )[
    // 1. Título y Origen
    #block(sticky: true, below: 0.45em)[
      #grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        column-gutter: 8pt,
        text(size: 10.3pt, weight: "bold", fill: color-primario)[#tipo: #titulo],
        badge-origen(origen),
      )
    ]

    // 2. Hipótesis (en viñetas)
    #if hipotesis != none [
      #block(
        width: 100%,
        fill: color-fondo-ej,
        radius: 3pt,
        inset: (x: 8pt, y: 5pt),
        below: 0.45em,
      )[
        #text(size: 9pt, weight: "bold", fill: color-primario)[Hipótesis:]
        #v(0.1em)
        #set text(size: 9.5pt)
        #hipotesis
      ]
    ]

    // 3. Enunciado / Teorema
    #block(below: 0.45em)[
      #text(size: 9.2pt, weight: "bold", fill: color-acento)[Enunciado:] #h(0.2em)
      #enunciado
    ]

    // 4. Idea de la demostración
    #if idea != none [
      #block(
        width: 100%,
        fill: color-idea-fondo,
        stroke: (left: 2pt + color-idea.lighten(30%)),
        radius: (right: 3pt),
        inset: (x: 8pt, y: 5pt),
        below: 0.45em,
      )[
        #text(size: 9pt, weight: "bold", fill: color-idea)[Idea de la demostración:] #h(0.2em)
        #set text(size: 9.4pt)
        #idea
      ]
    ]

    // 5. Demostración
    #if demostracion != none [
      #block(
        width: 100%,
        stroke: (left: 1.5pt + luma(175)),
        inset: (left: 9pt, right: 2pt, y: 3pt),
        below: 0.45em,
      )[
        #text(size: 9.2pt, weight: "bold", fill: luma(50))[Demostración.] #h(0.2em)
        #demostracion
        #v(-0.5em)
        #qed
      ]
    ]

    // 6. Aplicación
    #if aplicacion != none [
      #block(
        width: 100%,
        fill: color-aplicacion-fondo,
        stroke: (left: 2pt + color-aplicacion.lighten(25%)),
        radius: (right: 3pt),
        inset: (x: 8pt, y: 5pt),
      )[
        #text(size: 9pt, weight: "bold", fill: color-aplicacion)[Aplicación:] #h(0.2em)
        #set text(size: 9.4pt)
        #aplicacion
      ]
    ]
  ]
  v(0.35em, weak: true)
}

// -----------------------------------------------------------------------------
// Bloque de Definición (Origen -> Definición -> Intuición / Ejemplo breve)
// -----------------------------------------------------------------------------
#let definicion-bloque(
  titulo,
  origen: none,
  cuerpo,
  intuicion: none,
) = {
  v(0.45em, weak: true)
  block(
    width: 100%,
    breakable: true,
    fill: color-slides-fondo.lighten(40%),
    stroke: (
      left: 2.8pt + color-acento,
      top: 0.5pt + color-borde-ej,
      right: 0.5pt + color-borde-ej,
      bottom: 0.5pt + color-borde-ej,
    ),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 8pt),
  )[
    #block(sticky: true, below: 0.35em)[
      #grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        column-gutter: 8pt,
        text(size: 10pt, weight: "bold", fill: color-acento)[Definición: #titulo],
        badge-origen(origen),
      )
    ]
    #cuerpo
    #if intuicion != none [
      #v(0.35em)
      #text(size: 9.2pt, fill: luma(55))[*Intuición / ejemplo breve:* #intuicion]
    ]
  ]
  v(0.25em, weak: true)
}

// -----------------------------------------------------------------------------
// Bloque de Ejemplo (Origen -> Enunciado -> Resolución paso a paso)
// -----------------------------------------------------------------------------
#let ejemplo-bloque(
  titulo,
  origen: none,
  enunciado,
  resolucion: none,
) = {
  v(0.45em, weak: true)
  block(
    width: 100%,
    breakable: true,
    fill: color-ejemplo-fondo,
    stroke: (
      left: 2.5pt + color-ejemplo,
      top: 0.5pt + color-borde-ej,
      right: 0.5pt + color-borde-ej,
      bottom: 0.5pt + color-borde-ej,
    ),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 7pt),
  )[
    #block(sticky: true, below: 0.35em)[
      #grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        column-gutter: 8pt,
        text(size: 9.8pt, weight: "bold", fill: color-ejemplo)[Ejemplo: #titulo],
        badge-origen(origen),
      )
    ]
    #enunciado
    #if resolucion != none [
      #v(0.35em)
      #line(length: 100%, stroke: (paint: luma(205), thickness: 0.45pt, dash: "dashed"))
      #v(0.25em)
      #text(size: 9.2pt, weight: "bold", fill: color-solucion)[Resolución:] #h(0.2em)
      #resolucion
    ]
  ]
  v(0.25em, weak: true)
}

// -----------------------------------------------------------------------------
// Bloque de Ecuación / Tabla / Resultado destacado
// -----------------------------------------------------------------------------
#let ecuacion-bloque(
  titulo,
  origen: none,
  cuerpo,
  comentario: none,
) = {
  v(0.4em, weak: true)
  block(
    width: 100%,
    breakable: true,
    fill: white,
    stroke: (
      left: 2.5pt + color-solucion,
      top: 0.5pt + color-borde-ej,
      right: 0.5pt + color-borde-ej,
      bottom: 0.5pt + color-borde-ej,
    ),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 7pt),
  )[
    #block(sticky: true, below: 0.3em)[
      #grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        column-gutter: 8pt,
        text(size: 9.8pt, weight: "bold", fill: color-solucion)[#titulo],
        badge-origen(origen),
      )
    ]
    #cuerpo
    #if comentario != none [
      #v(0.3em)
      #text(size: 9.2pt, fill: luma(60))[*Observación:* #comentario]
    ]
  ]
  v(0.25em, weak: true)
}

// -----------------------------------------------------------------------------
// Bloque de Profundización (especialmente útil para clases solo-PDF)
// -----------------------------------------------------------------------------
#let profundizacion(
  titulo: "Profundización e intuición extra",
  cuerpo,
) = {
  v(0.45em, weak: true)
  block(
    width: 100%,
    breakable: true,
    fill: color-fondo-extra,
    stroke: (
      left: 2.8pt + color-extra,
      top: 0.5pt + color-borde-extra,
      right: 0.5pt + color-borde-extra,
      bottom: 0.5pt + color-borde-extra,
    ),
    radius: (right: 4pt),
    inset: (x: 10pt, y: 8pt),
  )[
    #text(size: 9.6pt, weight: "bold", fill: color-extra)[#titulo]
    #v(0.25em)
    #cuerpo
  ]
  v(0.25em, weak: true)
}
