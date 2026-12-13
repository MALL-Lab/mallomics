#' Instalar los paquetes de una asignatura
#'
#' Instala con BiocManager, fijando la versión de Bioconductor del curso, los
#' paquetes que falten para una asignatura o para algunas de sus prácticas.
#' No actualiza los paquetes que ya tienes, para no cambiar versiones a mitad
#' de curso.
#'
#' @inheritParams paquetes
#' @param reinstalar Si es `TRUE`, vuelve a instalar también los que ya están.
#' @return De forma invisible, los nombres de los paquetes que se han
#'   intentado instalar.
#' @seealso [comprobar()] para saber después si todo carga bien.
#' @export
#' @examples
#' \dontrun{
#' instalar("xdom")
#' instalar("meab", practica = c("B1", "B2"))
#' }
instalar <- function(asignatura = c("xdom", "meab"), practica = NULL, reinstalar = FALSE) {
  asignatura <- match.arg(asignatura)
  comprobar_version(parar = TRUE)
  if (!.instalado("BiocManager")) {
    message("Instalo BiocManager desde CRAN.")
    utils::install.packages("BiocManager")
  }
  p <- paquetes(asignatura, practica)$paquete
  pendientes <- if (reinstalar) p else p[!vapply(p, .instalado, logical(1))]
  if (!length(pendientes)) {
    message("Ya est\u00E1n instalados todos los paquetes que hacen falta.")
    return(invisible(character(0)))
  }
  message(sprintf("Instalo %d paquetes con Bioconductor %s: %s",
                  length(pendientes), version_curso()$bioc, paste(pendientes, collapse = ", ")))
  BiocManager::install(pendientes, version = version_curso()$bioc, update = FALSE, ask = FALSE)
  message("Terminado. Comprueba el resultado con mallomics::comprobar().")
  invisible(pendientes)
}
