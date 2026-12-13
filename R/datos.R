#' Conjuntos de datos de las prácticas
#'
#' Lista los ficheros de datos que el paquete sabe descargar. Los que tienen
#' `disponible = FALSE` están registrados con su huella SHA-256 pero aún no
#' tienen dirección de descarga.
#'
#' @param asignatura `"xdom"`, `"meab"` o `NULL` para todos.
#' @return Un `data.frame` con `nombre`, `asignatura`, `practica`,
#'   `descripcion`, `fichero`, `mb` y `disponible`.
#' @export
#' @examples
#' datos_disponibles()
datos_disponibles <- function(asignatura = NULL) {
  x <- .registro_datos()
  if (!is.null(asignatura)) x <- x[x$asignatura %in% asignatura, ]
  x$mb <- round(x$bytes / 1e6)
  x$disponible <- nzchar(x$url)
  rownames(x) <- NULL
  x[, c("nombre", "asignatura", "practica", "descripcion", "fichero", "mb", "disponible")]
}

#' Descargar los datos de una práctica
#'
#' Descarga el fichero una sola vez, comprueba su huella SHA-256 y lo guarda
#' en una carpeta de caché del usuario. Las siguientes llamadas devuelven la
#' copia guardada sin descargar nada. Devuelve la ruta y no el objeto: leerlo
#' (con `readRDS()`, `read.delim()`...) forma parte de la práctica.
#'
#' @param nombre Nombre del conjunto, como aparece en [datos_disponibles()].
#' @param carpeta Carpeta donde guardar los ficheros. Por defecto, la caché
#'   del usuario que da `tools::R_user_dir("mallomics", "cache")`.
#' @param descomprimir Si el fichero es un `.zip`, lo descomprime en una
#'   carpeta con el mismo nombre y devuelve esa carpeta.
#' @param volver_a_descargar Si es `TRUE`, descarga de nuevo aunque ya exista.
#' @return La ruta al fichero (o a la carpeta, si se ha descomprimido).
#' @export
#' @examples
#' \dontrun{
#' ruta <- datos("xdom_tt_conteos_geo")
#' conteos <- read.delim(ruta, row.names = 1)
#' }
datos <- function(nombre, carpeta = tools::R_user_dir("mallomics", "cache"),
                  descomprimir = TRUE, volver_a_descargar = FALSE) {
  reg <- .registro_datos()
  if (length(nombre) != 1 || !nombre %in% reg$nombre) {
    stop(sprintf("No conozco el conjunto '%s'. Consulta los nombres con datos_disponibles().",
                 paste(nombre, collapse = ", ")), call. = FALSE)
  }
  d <- reg[reg$nombre == nombre, ]
  if (!nzchar(d$url)) {
    stop(sprintf("El conjunto '%s' todav\u00EDa no tiene direcci\u00F3n de descarga. Usa el fichero que se da en Moodle (%s).",
                 nombre, d$fichero), call. = FALSE)
  }
  dir.create(carpeta, recursive = TRUE, showWarnings = FALSE)
  destino <- file.path(carpeta, d$fichero)
  if (volver_a_descargar || !file.exists(destino) || !.sha256_ok(destino, d$sha256)) {
    tmp <- paste0(destino, ".parcial")
    on.exit(unlink(tmp), add = TRUE)
    viejo <- options(timeout = max(3600, getOption("timeout")))
    on.exit(options(viejo), add = TRUE)
    message(sprintf("Descargo %s%s.", d$fichero,
                    if (is.na(d$bytes)) "" else sprintf(" (%s MB)", round(d$bytes / 1e6))))
    utils::download.file(d$url, tmp, mode = "wb", quiet = !interactive())
    if (!.sha256_ok(tmp, d$sha256)) {
      stop(sprintf("El fichero descargado de '%s' no coincide con la huella registrada. Puede estar incompleto. Vuelve a intentarlo.",
                   nombre), call. = FALSE)
    }
    file.rename(tmp, destino)
  }
  if (descomprimir && grepl("\\.zip$", destino, ignore.case = TRUE)) {
    dir_zip <- sub("\\.zip$", "", destino, ignore.case = TRUE)
    if (volver_a_descargar || !dir.exists(dir_zip)) utils::unzip(destino, exdir = dir_zip)
    return(dir_zip)
  }
  destino
}

.registro_datos <- function() {
  x <- utils::read.csv(system.file("extdata", "datos.csv", package = "mallomics"),
                       stringsAsFactors = FALSE, colClasses = c(url = "character"))
  x$url[is.na(x$url)] <- ""
  x
}

.sha256_ok <- function(fichero, esperado) {
  identical(unname(tolower(tools::sha256sum(fichero))), tolower(esperado))
}
