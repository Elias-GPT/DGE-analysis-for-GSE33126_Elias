## ---- 2. Descarga e inspección ---------------------------------------------
id  <- "GSE33126"
gse <- getGEO(id, destdir = tempdir())   # cachea en disco
length(gse)                              # nº de plataformas
gsedat <- gse[[1]]                       # nos quedamos con la primera

head(pData(gsedat))[, 1:4]                                  # metadatos de muestra
head(fData(gsedat))[, c("Symbol", "Entrez_Gene_ID")]        # anotación de sonda
head(exprs(gsedat))[, 1:4]                                  # matriz de expresión

## ---- 3. QC y normalización -------------------------------------------------
ex_raw <- exprs(gsedat)

# ¿Escala lineal o log? Máximo grande (decenas de miles) => lineal => log2.
summary(as.vector(ex_raw))[c("Min.", "Median", "Max.")]

boxplot(ex_raw, outline = FALSE, las = 2, col = "grey85",
        main = "Sin transformar", ylab = "Intensidad")