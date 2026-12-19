#import "../Clases/template.typ": *

#show: apuntes-doc.with(
  titulo: "Apuntes de Clases",
  subtitulo: "Teoremas, definiciones, demostraciones y ejemplos",
  materia: "Estadística Computacional",
)

// =============================================================================
// Clases 1 a 8 (Pizarrón — archivos Class1.txt a Class8.txt)
// =============================================================================
#include "Clase01.typ"
#include "Clase02.typ"
#include "Clase03.typ"
#include "Clase04.typ"
#include "Clase05.typ"
#include "Clase06.typ"
#include "Clase07.typ"
#include "Clase08.typ"

// =============================================================================
// Clases 9 a 12 (Diapositivas PDF y mixtas)
// =============================================================================
#include "Clase09.typ"  // Solo PDF (Class9.txt está vacío)
#include "Clase10.typ"  // Solo PDF
#include "Clase11.typ"  // Class11.txt + Class11 PDF (el .txt dice "Clase 10" por errata)
#include "Clase12.typ"  // Class12.txt + Class12 PDF

// =============================================================================
// Clases 13 a 19 (Diapositivas PDF — no existe Clase 16 en Clases/)
// =============================================================================
#include "Clase13.typ"
#include "Clase14.typ"
#include "Clase15a.typ"
#include "Clase15b.typ"
// Nota: No existe archivo para la Clase 16 en Clases/.
#include "Clase17.typ"
#include "Clase18.typ"
#include "Clase19.typ"
