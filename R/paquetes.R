#' Paquetes de R de cada asignatura y práctica
#'
#' @param asignatura `"xdom"` o `"meab"`.
#' @param practica Identificador de la práctica, por ejemplo `"P4"` en XDOM o
#'   `"B3"` en MEAB. Con `NULL` devuelve los de toda la asignatura.
#' @return Un `data.frame` con las columnas `paquete` y `fuente` (`CRAN` o
#'   `Bioconductor`), sin repeticiones.
#' @export
#' @examples
#' paquetes("xdom", "P4")
#' practicas("meab")
paquetes <- function(asignatura = c("xdom", "meab"), practica = NULL) {
  asignatura <- match.arg(asignatura)
  x <- .tabla_paquetes()
  x <- x[x$asignatura == asignatura, ]
  if (!is.null(practica)) {
    desconocidas <- setdiff(practica, x$practica)
    if (length(desconocidas)) {
      stop(sprintf("No conozco la pr\u00E1ctica %s en %s. Las disponibles son: %s.",
                   paste(desconocidas, collapse = ", "), toupper(asignatura),
                   paste(practicas(asignatura), collapse = ", ")), call. = FALSE)
    }
    x <- x[x$practica %in% practica, ]
  }
  x <- unique(x[, c("paquete", "fuente")])
  x <- x[order(x$fuente, tolower(x$paquete)), ]
  rownames(x) <- NULL
  x
}

#' @rdname paquetes
#' @return `practicas()` devuelve los identificadores de práctica disponibles.
#' @export
practicas <- function(asignatura = c("xdom", "meab")) {
  asignatura <- match.arg(asignatura)
  x <- .tabla_paquetes()
  sort(unique(x$practica[x$asignatura == asignatura]))
}

.tabla_paquetes <- function() {
  utils::read.csv(system.file("extdata", "paquetes.csv", package = "mallomics"),
                  stringsAsFactors = FALSE)
}

.instalado <- function(p) nzchar(system.file(package = p))
