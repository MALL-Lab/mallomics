test_that("version_curso fija R 4.6.2 y Bioconductor 3.24", {
  v <- version_curso()
  expect_identical(v$R, "4.6.2")
  expect_identical(v$bioc, "3.24")
})

test_that("comprobar_version no avisa en la serie del curso", {
  if (identical(getRversion()[1, 1:2], numeric_version(version_curso()$R)[1, 1:2])) {
    expect_true(suppressMessages(comprobar_version()))
  } else {
    expect_warning(comprobar_version(), "no es compatible")
    expect_error(comprobar_version(parar = TRUE), "no es compatible")
  }
})

test_that("paquetes devuelve una lista limpia para cada asignatura", {
  for (a in c("xdom", "meab")) {
    x <- paquetes(a)
    expect_s3_class(x, "data.frame")
    expect_named(x, c("paquete", "fuente"))
    expect_gt(nrow(x), 20)
    expect_false(anyDuplicated(x$paquete) > 0)
    expect_true(all(x$fuente %in% c("CRAN", "Bioconductor")))
  }
})

test_that("las prácticas tienen los paquetes esperados", {
  expect_true(all(c("DESeq2", "clusterProfiler", "TCGAbiolinks") %in% paquetes("xdom", "P4")$paquete))
  expect_true(all(c("msigdbr", "enrichplot") %in% paquetes("xdom", "TT")$paquete))
  expect_false("P5" %in% practicas("xdom"))
  expect_true(all(c("limma", "PCAtools") %in% paquetes("meab", "B3")$paquete))
  expect_true(all(c("P0", "P4", "TT") %in% practicas("xdom")))
  expect_true(all(c("B1", "B4") %in% practicas("meab")))
})

test_that("una práctica desconocida da un error claro", {
  expect_error(paquetes("xdom", "P9"), "No conozco la práctica P9")
  expect_error(paquetes("otra"))
})

test_that(".estado_paquete distingue instalado y ausente", {
  expect_identical(.estado_paquete("stats")$estado, "OK")
  expect_identical(.estado_paquete("paqueteQueNoExiste123")$estado, "FALTA")
})
