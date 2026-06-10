## ---- 3. QC y normalización -------------------------------------------------
ex_raw <- exprs(gsedat)

# ¿Escala lineal o log? Máximo grande (decenas de miles) => lineal => log2.
summary(as.vector(ex_raw))[c("Min.", "Median", "Max.")]

boxplot(ex_raw, outline = FALSE, las = 2, col = "grey85",
        main = "Sin transformar", ylab = "Intensidad")

# log2 estabiliza la varianza (que crece con la intensidad en microarreglos).
exdat <- log2(ex_raw)

# Tras log2 las medianas deben quedar alineadas. Si no, normalizar entre arreglos:
#   exdat <- limma::normalizeBetweenArrays(exdat, method = "quantile")
boxplot(exdat, outline = FALSE, las = 2, col = "grey85",
        main = "log2", ylab = "log2(intensidad)")