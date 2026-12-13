# mallomics

<!-- badges: start -->
[![R-CMD-check](https://github.com/MALL-Lab/mallomics/actions/workflows/R-CMD-check.yaml/badge.svg)](https://github.com/MALL-Lab/mallomics/actions/workflows/R-CMD-check.yaml)
[![r-universe](https://mall-lab.r-universe.dev/badges/mallomics)](https://mall-lab.r-universe.dev/mallomics)
[![Lifecycle: experimental](https://img.shields.io/badge/lifecycle-experimental-orange.svg)](https://lifecycle.r-lib.org/articles/stages.html#experimental)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE.md)
[![R 4.5.2](https://img.shields.io/badge/R-4.5.2-276DC3.svg)](https://cran.r-project.org/bin/windows/base/old/4.5.2/)
[![Bioconductor 3.22](https://img.shields.io/badge/Bioconductor-3.22-1A81C2.svg)](https://bioconductor.org/news/bioc_3_22_release/)
<!-- badges: end -->

Entorno, plantillas y datos para la docencia de datos ómicos del MALL-Lab (Universidade da Coruña), en las asignaturas XDOM y MEAB.

- `instalar()` y `comprobar()` instalan y revisan los paquetes de cada asignatura o práctica con R 4.5.2 y Bioconductor 3.22.
- `nuevo_informe()` crea un informe con la plantilla del curso, también disponible en RStudio desde *New R Markdown > From Template*.
- `datos_disponibles()` y `datos()` descargan los datos de las prácticas y comprueban su huella SHA-256.

El paquete no contiene funciones de análisis.

## Instalación

```r
install.packages("mallomics",
                 repos = c("https://mall-lab.r-universe.dev", "https://cloud.r-project.org"))
```

## Uso

```r
library(mallomics)
instalar("xdom")
comprobar("xdom")
nuevo_informe("P0_informe.Rmd")
ruta <- datos("xdom_tt_conteos_geo")
```

Para añadir un paquete a una práctica, se edita `inst/extdata/paquetes.csv`. Para registrar un conjunto de datos, `inst/extdata/datos.csv`, con su huella SHA-256 y la dirección de descarga.
