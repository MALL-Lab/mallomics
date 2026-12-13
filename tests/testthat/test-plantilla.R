test_that("la plantilla está instalada y crea el informe", {
  skip_if_not_installed("rmarkdown")
  expect_true(nzchar(system.file("rmarkdown", "templates", "informe-mallomics", "skeleton",
                                 "skeleton.Rmd", package = "mallomics")))
  f <- file.path(tempfile(), "P0.Rmd")
  dir.create(dirname(f))
  ruta <- nuevo_informe(f, abrir = FALSE)
  expect_true(file.exists(ruta))
  txt <- readLines(ruta, encoding = "UTF-8")
  expect_true(any(grepl("sessionInfo()", txt, fixed = TRUE)))
  expect_true(any(grepl("set.seed", txt, fixed = TRUE)))
  expect_error(nuevo_informe(f, abrir = FALSE), "Ya existe")
})

test_that("el informe de la plantilla compila", {
  skip_if_not_installed("rmarkdown")
  skip_if_not(rmarkdown::pandoc_available())
  skip_if_not_installed("ggplot2")
  d <- tempfile(); dir.create(d)
  f <- nuevo_informe(file.path(d, "informe.Rmd"), abrir = FALSE)
  out <- rmarkdown::render(f, output_format = "html_document", quiet = TRUE, envir = new.env())
  expect_true(file.exists(out))
})
