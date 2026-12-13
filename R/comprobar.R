#' Comprobar que el entorno está listo
#'
#' Revisa la versión de R y, paquete por paquete, si está instalado y si se
#' puede cargar. Es la salida que se entrega en la P0 de XDOM y en el B0 de
#' MEAB.
#'
#' @inheritParams paquetes
#' @return De forma invisible, un `data.frame` con las columnas `paquete`,
#'   `fuente`, `version` y `estado` (`OK`, `FALTA` o `ERROR`). En `ERROR`, la
#'   columna `detalle` lleva el mensaje.
#' @export
#' @examples
#' \dontrun{
#' comprobar("xdom")
#' comprobar("meab", practica = "B3")
#' }
comprobar <- function(asignatura = c("xdom", "meab"), practica = NULL) {
  asignatura <- match.arg(asignatura)
  cat(sprintf("R %s (curso: %s)\n", getRversion(), version_curso()$R))
  if (.instalado("BiocManager")) {
    cat(sprintf("Bioconductor %s (curso: %s)\n",
                as.character(BiocManager::version()), version_curso()$bioc))
  } else {
    cat("BiocManager no est\u00E1 instalado\n")
  }
  suppressWarnings(comprobar_version(parar = FALSE))
  x <- paquetes(asignatura, practica)
  est <- lapply(x$paquete, .estado_paquete)
  x$version <- vapply(est, `[[`, character(1), "version")
  x$estado <- vapply(est, `[[`, character(1), "estado")
  x$detalle <- vapply(est, `[[`, character(1), "detalle")
  for (i in seq_len(nrow(x))) {
    cat(sprintf("%-6s %-22s %-12s %s\n", x$estado[i], x$paquete[i], x$version[i], x$fuente[i]))
  }
  n <- table(factor(x$estado, levels = c("OK", "FALTA", "ERROR")))
  cat(sprintf("\nResumen: %d OK, %d sin instalar, %d con error al cargar.\n",
              n[["OK"]], n[["FALTA"]], n[["ERROR"]]))
  if (n[["FALTA"]] > 0) {
    cat(sprintf("Para instalar los que faltan: mallomics::instalar(\"%s\"%s)\n", asignatura,
                if (is.null(practica)) "" else sprintf(", practica = c(%s)",
                  paste0("\"", practica, "\"", collapse = ", "))))
  }
  invisible(x)
}

.estado_paquete <- function(p) {
  if (!.instalado(p)) return(list(version = "", estado = "FALTA", detalle = ""))
  v <- as.character(utils::packageVersion(p))
  carga <- tryCatch({
    suppressPackageStartupMessages(requireNamespace(p, quietly = TRUE))
    ""
  }, error = function(e) conditionMessage(e))
  if (!nzchar(carga) && !isNamespaceLoaded(p)) carga <- "no se pudo cargar el espacio de nombres"
  list(version = v, estado = if (nzchar(carga)) "ERROR" else "OK", detalle = carga)
}
