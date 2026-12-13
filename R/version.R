#' Versiones de R y Bioconductor del curso
#'
#' Devuelve las versiones fijadas para el curso. Todas las prácticas se han
#' comprobado con ellas.
#'
#' @return Una lista con los elementos `R` y `bioc`, como cadenas.
#' @export
#' @examples
#' version_curso()
version_curso <- function() {
  list(R = "4.5.2", bioc = "3.22")
}

#' Comprobar la versión de R
#'
#' Compara la versión de R en uso con la del curso. Una versión de parche
#' distinta (por ejemplo 4.5.1) solo produce un aviso. Otra serie (por
#' ejemplo 4.6) no admite Bioconductor 3.22.
#'
#' @param parar Si es `TRUE`, da un error cuando la serie de R no es la del
#'   curso. Si es `FALSE`, solo avisa.
#' @return `TRUE` de forma invisible si la serie coincide, `FALSE` si no.
#' @export
#' @examples
#' comprobar_version(parar = FALSE)
comprobar_version <- function(parar = FALSE) {
  objetivo <- numeric_version(version_curso()$R)
  actual <- getRversion()
  serie_ok <- identical(actual[1, 1:2], objetivo[1, 1:2])
  if (!serie_ok) {
    texto <- sprintf(
      paste0("Est\u00E1s usando R %s y el curso usa R %s con Bioconductor %s. ",
             "Esa combinaci\u00F3n no es compatible. Instala R %s desde ",
             "https://cran.r-project.org/bin/windows/base/old/%s/ (Windows) ",
             "o desde https://cran.r-project.org/src/base/R-4/ (otros sistemas)."),
      actual, objetivo, version_curso()$bioc, objetivo, objetivo)
    if (parar) stop(texto, call. = FALSE)
    warning(texto, call. = FALSE)
  } else if (actual != objetivo) {
    message(sprintf("Est\u00E1s usando R %s. El curso usa R %s, pero la serie es la misma y deber\u00EDa funcionar.",
                    actual, objetivo))
  }
  invisible(serie_ok)
}
