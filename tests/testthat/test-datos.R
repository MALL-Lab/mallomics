test_that("el registro de datos es coherente", {
  r <- .registro_datos()
  expect_false(anyDuplicated(r$nombre) > 0)
  expect_true(all(grepl("^[0-9a-f]{64}$", r$sha256)))
  expect_true(all(r$asignatura %in% c("xdom", "meab")))
  d <- datos_disponibles()
  expect_named(d, c("nombre", "asignatura", "practica", "descripcion", "fichero", "mb", "disponible"))
  expect_true(d$disponible[d$nombre == "xdom_tt_conteos_geo"])
  expect_true(all(datos_disponibles("meab")$asignatura == "meab"))
})

test_that(".sha256_ok compara la huella", {
  f <- tempfile()
  writeLines("mallomics", f)
  h <- unname(tools::sha256sum(f))
  expect_true(.sha256_ok(f, h))
  expect_true(.sha256_ok(f, toupper(h)))
  expect_false(.sha256_ok(f, strrep("0", 64)))
})

test_that("datos da errores claros", {
  expect_error(datos("no_existe"), "No conozco el conjunto")
  expect_error(datos("xdom_p4_tcga_brca"), "todavía no tiene dirección de descarga")
})

test_that("datos descarga, verifica, guarda en caché y descomprime", {
  origen <- tempfile(fileext = ".zip")
  dir_tmp <- tempfile(); dir.create(dir_tmp)
  writeLines("hola", file.path(dir_tmp, "a.txt"))
  viejo <- setwd(dir_tmp); utils::zip(origen, "a.txt", flags = "-q"); setwd(viejo)
  reg <- data.frame(nombre = "prueba", asignatura = "xdom", practica = "P0",
                    descripcion = "zip de prueba", fichero = "prueba.zip", bytes = file.size(origen),
                    sha256 = unname(tools::sha256sum(origen)),
                    url = paste0("file:///", normalizePath(origen, winslash = "/")))
  local_mocked_bindings(.registro_datos = function() reg)
  cache <- tempfile()
  ruta <- suppressMessages(datos("prueba", carpeta = cache))
  expect_true(file.exists(file.path(ruta, "a.txt")))
  expect_identical(readLines(file.path(ruta, "a.txt")), "hola")
  zip_cache <- file.path(cache, "prueba.zip")
  mtime <- file.mtime(zip_cache)
  Sys.sleep(1)
  suppressMessages(datos("prueba", carpeta = cache))
  expect_identical(file.mtime(zip_cache), mtime)
  expect_identical(suppressMessages(datos("prueba", carpeta = cache, descomprimir = FALSE)), zip_cache)
  reg$sha256 <- strrep("0", 64)
  expect_error(suppressMessages(datos("prueba", carpeta = tempfile())), "no coincide con la huella")
})
