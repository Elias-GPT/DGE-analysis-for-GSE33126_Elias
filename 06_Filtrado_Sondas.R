## ---- 6. Filtrado de sondas no expresadas -----------------------------------
# Conservamos sondas cuya mediana supera la mediana global (regla simple).
cutoff <- median(exdat)
keep   <- rowMedians(exdat) > cutoff
cat("Sondas antes del filtrado:", nrow(exdat), "\n")
cat("Sondas conservadas:       ", sum(keep), "\n")
exdat_f <- exdat[keep, ]

## ---- 6.5 Colapso de sondas a una por gen -----------------------------------
# Varias sondas mapean al mismo símbolo. Conservamos la de MAYOR VARIANZA
# (criterio maxVar). Alternativa que promedia réplicas:
#   exdat_g <- limma::avereps(exdat_f,
#                             ID = fData(gsedat)[rownames(exdat_f), "Symbol"])
sym <- fData(gsedat)[rownames(exdat_f), "Symbol"]

tiene_sym <- !is.na(sym) & sym != ""   # descartar sondas sin símbolo
exdat_g <- exdat_f[tiene_sym, ]
sym     <- sym[tiene_sym]

ord     <- order(rowVars(exdat_g), decreasing = TRUE)  # más variable primero
exdat_g <- exdat_g[ord, ]
sym     <- sym[ord]
exdat_g <- exdat_g[!duplicated(sym), ]                 # 1 sonda/gen
# (rownames siguen siendo IDs de sonda => la anotación por rownames es válida)

cat("Sondas tras filtrado:       ", nrow(exdat_f), "\n")
cat("Sondas con símbolo asignado:", sum(tiene_sym), "\n")
cat("Genes únicos (1 sonda/gen): ", nrow(exdat_g), "\n")
