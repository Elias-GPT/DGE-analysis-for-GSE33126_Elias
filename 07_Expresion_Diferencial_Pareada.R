## ---- 7. Expresión diferencial (diseño PAREADO) -----------------------------
# Bloqueo por paciente: el coeficiente 'grupotumoral' es el efecto tumor-vs-normal
# AJUSTADO por paciente. No se necesita makeContrasts en esta parametrización.
dmat <- model.matrix(~ paciente + grupo, data = sampleInfo)
colnames(dmat) <- make.names(colnames(dmat))

ajuste <- lmFit(exdat_g, dmat)
ajuste <- eBayes(ajuste)   # encoge varianzas: estable con pocas réplicas

# Anotación CORRECTA (no se toca $coefficients).
anot <- fData(gsedat) %>% select(Symbol, Entrez_Gene_ID, Chromosome, Cytoband)
ajuste$genes <- anot[rownames(exdat_g), ]

coef_interes <- "grupotumoral"
# Convención: logFC > 0 => mayor en TUMOR; logFC < 0 => mayor en NORMAL.
resultados <- topTable(ajuste, coef = coef_interes, number = Inf, sort.by = "P")
head(resultados, 10)

## ---- 7b. Comparación didáctica: modelo NO pareado --------------------------
dmat_np <- model.matrix(~ 0 + grupo, data = sampleInfo)
colnames(dmat_np) <- c("normal", "tumoral")
ajuste_np <- lmFit(exdat_g, dmat_np)
contr     <- makeContrasts(tumoral - normal, levels = dmat_np)
ajuste_np <- eBayes(contrasts.fit(ajuste_np, contr))
res_np    <- topTable(ajuste_np, number = Inf, sort.by = "P")

cat("Genes FDR<0.05 (PAREADO):    ", sum(resultados$adj.P.Val < 0.05), "\n")
cat("Genes FDR<0.05 (NO pareado): ", sum(res_np$adj.P.Val < 0.05), "\n")