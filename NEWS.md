# mallomics 0.2.1

* XDOM deja de tener la P5 (análisis del microbioma): se retiran sus paquetes (`dada2`, `phyloseq`, `microbiome`, `vegan`, `ggfortify`) de la lista.
* Se retira `FastqCleaner` de la P2, que ya no lo usa.
* Se retira del catálogo de `datos()` el conjunto `xdom_p4_tcga_luad`, de la antigua entrega de la P4.

# mallomics 0.2.0

* Los paquetes de anotación `hgu133plus2cdf` y `hgu133acdf`, que `affy` instalaba al vuelo, se añaden a MEAB para que `instalar()` los deje puestos.
* El curso 2026-27 pasa a R 4.6.2 con Bioconductor 3.24, las versiones vigentes al empezar el curso. `version_curso()`, los avisos de `comprobar_version()`, los tests y la documentación se actualizan a esas versiones.

# mallomics 0.1.2

* Diego Fernández Edreira se incorpora como autor.

# mallomics 0.1.1

* Documentación reorganizada: README generado desde `README.Rmd` con las tablas de prácticas y datos, y viñetas nuevas de problemas frecuentes y mantenimiento. Primeros pasos amplía la instalación de R y explica qué se entrega en la P0 y el B0.
* Corregido el badge de r-universe, que apuntaba a una dirección antigua.

# mallomics 0.1.0

* Primera versión, para el curso 2026-27 (R 4.5.2 y Bioconductor 3.22).
* `instalar()`, `comprobar()`, `paquetes()` y `practicas()` para el entorno de XDOM y MEAB.
* `version_curso()` y `comprobar_version()` para detectar una serie de R incompatible.
* `nuevo_informe()` y la plantilla de informe en R Markdown.
* `datos_disponibles()` y `datos()` para descargar los datos con comprobación SHA-256.
