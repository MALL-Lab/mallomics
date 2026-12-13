#' Crear un informe con la plantilla del curso
#'
#' Copia la plantilla de informe en R Markdown. La misma plantilla aparece en
#' RStudio en *File > New File > R Markdown > From Template*.
#'
#' @param fichero Ruta del `.Rmd` que se va a crear.
#' @param abrir Si es `TRUE`, lo abre en el editor.
#' @return La ruta del fichero creado, de forma invisible.
#' @export
#' @examples
#' f <- nuevo_informe(file.path(tempdir(), "P0_informe.Rmd"), abrir = FALSE)
#' file.exists(f)
nuevo_informe <- function(fichero = "informe.Rmd", abrir = interactive()) {
  if (!requireNamespace("rmarkdown", quietly = TRUE)) {
    stop("Hace falta el paquete rmarkdown: install.packages(\"rmarkdown\").", call. = FALSE)
  }
  if (file.exists(fichero)) stop(sprintf("Ya existe %s. Elige otro nombre.", fichero), call. = FALSE)
  rmarkdown::draft(fichero, template = "informe-mallomics", package = "mallomics",
                   create_dir = FALSE, edit = abrir)
  invisible(normalizePath(fichero))
}
