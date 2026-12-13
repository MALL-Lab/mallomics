
<!-- README.md se genera desde README.Rmd. Edita este fichero y compílalo con devtools::build_readme() -->

# mallomics

<!-- badges: start -->

[![R-CMD-check](https://github.com/MALL-Lab/mallomics/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MALL-Lab/mallomics/actions/workflows/R-CMD-check.yaml)
[![r-universe](https://mall-lab.r-universe.dev/mallomics/badges/version)](https://mall-lab.r-universe.dev/mallomics)
[![Lifecycle:
experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![License:
MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE.md)
[![R
4.6.2](https://img.shields.io/badge/R-4.6.2-276DC3.svg)](https://cran.r-project.org/bin/windows/base/old/4.6.2/)
[![Bioconductor
3.24](https://img.shields.io/badge/Bioconductor-3.24-1A81C2.svg)](https://bioconductor.org/news/bioc_3_24_release/)
<!-- badges: end -->

Entorno, plantillas y datos para las asignaturas de datos ómicos del
[MALL-Lab](https://github.com/MALL-Lab) en la Universidade da Coruña:
**XDOM** (Gestión de datos ómicos y modelización) y **MEAB** (Métodos
estadísticos avanzados en bioinformática).

El paquete se ocupa de la logística de las prácticas: instalar y
comprobar los paquetes de R, empezar los informes con una plantilla
común y descargar los datos comprobando que llegan completos. **No
contiene funciones de análisis**, porque el análisis es lo que se
aprende y se evalúa.

## Instalación

El curso usa **R 4.6.2** con **Bioconductor 3.24**. Con otra serie de R
(por ejemplo la 4.7, prevista para la primavera de 2027) Bioconductor
3.24 no se puede instalar, así que instala primero esa versión de R. Los
detalles para cada sistema están en [Primeros
pasos](https://mall-lab.r-universe.dev/articles/mallomics/primeros-pasos.html).

``` r
install.packages("mallomics",
                 repos = c("https://mall-lab.r-universe.dev", "https://cloud.r-project.org"))
```

r-universe ofrece binarios para Windows y macOS, así que no hace falta
Rtools.

## Uso

``` r
library(mallomics)

instalar("xdom")                      # instala lo que falte de la asignatura
comprobar("xdom")                     # estado de cada paquete: OK, FALTA o ERROR
nuevo_informe("P0_informe.Rmd")       # informe con la plantilla del curso
ruta <- datos("xdom_tt_conteos_geo")  # descarga con comprobación SHA-256
```

## Prácticas

`instalar()` y `comprobar()` aceptan una asignatura entera o una
práctica concreta, por ejemplo `instalar("meab", practica = "B3")`.

**XDOM**, 38 paquetes distintos:

| Práctica | Paquetes | De Bioconductor |
|:---------|---------:|----------------:|
| P0       |        4 |               1 |
| P1       |        7 |               4 |
| P2       |        5 |               3 |
| P3       |        1 |               0 |
| P4       |       19 |              10 |
| P5       |       17 |               7 |
| TT       |       12 |               5 |

**MEAB**, 36 paquetes distintos:

| Práctica    | Paquetes | De Bioconductor |
|:------------|---------:|----------------:|
| B0          |        5 |               1 |
| B1          |       18 |              12 |
| B2          |        1 |               0 |
| B3          |       15 |               6 |
| B4          |       13 |               4 |
| arrancandos |       18 |               9 |

## Datos

| Nombre | Asignatura | Práctica | Descripción | MB | Estado |
|:---|:---|:---|:---|---:|:---|
| xdom_tt_conteos_geo | xdom | TT | Conteos por gen de GSE62820 (Rsubread), 12 GFP y 5 HER2 en HMEC | 1 | Disponible |
| xdom_p4_tcga_brca | xdom | P4 | TCGA-BRCA: conteos, datos clínicos y anotación de genes (hg38) | 770 | Pendiente de publicar |
| xdom_p4_tcga_luad | xdom | P4 | TCGA-LUAD: conteos, datos clínicos y anotación de genes (hg38) | 376 | Pendiente de publicar |
| meab_b1_datos | meab | B1 | Datos del boletín 1: conteos y metadatos de TCGA-BRCA, GSE21779 y parathyroidGenesSE | 123 | Pendiente de publicar |
| meab_b4_tcga_coad | meab | B4 | TCGA-COAD: conteos y datos clínicos para el boletín 4 | 303 | Pendiente de publicar |
| meab_arrancandos_datos | meab | arrancandos | Datos de los arrancandos: GSE1397 y GSE21779 | 72 | Pendiente de publicar |

Los conjuntos pendientes ya tienen registrada su huella SHA-256.
Mientras no tengan dirección de descarga, se usan los ficheros que se
dan en Moodle.

## Documentación

- [Primeros
  pasos](https://mall-lab.r-universe.dev/articles/mallomics/primeros-pasos.html):
  instalar R, preparar el entorno y entregar la comprobación.
- [Problemas
  frecuentes](https://mall-lab.r-universe.dev/articles/mallomics/problemas-frecuentes.html):
  versiones de R, paquetes que no cargan, descargas y caché.
- [Mantenimiento](https://mall-lab.r-universe.dev/articles/mallomics/mantenimiento.html):
  para el profesorado. Añadir paquetes o datos, publicar versiones y
  preparar un curso nuevo.
- [Manual de
  referencia](https://mall-lab.r-universe.dev/mallomics/doc/manual.html)
  y [novedades](NEWS.md).

## Contacto

Las dudas de las prácticas se resuelven en clase, en tutorías o en el
foro de Moodle. Los errores del paquete se pueden comunicar en las
[incidencias del
repositorio](https://github.com/MALL-Lab/mallomics/issues).
