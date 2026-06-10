###############################################################################
# Script maestro
# Ejecuta automáticamente todo el análisis GSE33126
###############################################################################

cat("Iniciando análisis...\n")

source("01_Paquetes.R")

cat("Paso 1 completado\n")

source("02_Descarga_Inspeccion.R")

cat("Paso 2 completado\n")

source("03_QC_Normalizacion.R")

cat("Paso 3 completado\n")

source("04_Diseno_Experimental.R")

cat("Paso 4 completado\n")

source("05_QC_Correlacion.R")

cat("Paso 5 completado\n")

source("06_Filtrado_Sondas.R")

cat("Paso 6 completado\n")

source("06_5_Colapso_Sondas_Genes.R")

cat("Paso 6.5 completado\n")

source("07_Expresion_Diferencial_Pareada.R")

cat("Paso 7 completado\n")

source("07b_Modelo_No_Pareado.R")

cat("Paso 7b completado\n")

source("08_Volcano_Plot.R")

cat("Paso 8 completado\n")

source("09_Heatmap_DEGs.R")

cat("Paso 9 completado\n")

source("10_PCA_UMAP.R")

cat("Paso 10 completado\n")

source("11_Exportar_Resultados.R")

cat("Paso 11 completado\n")

cat("\n=====================================\n")
cat("ANÁLISIS FINALIZADO CORRECTAMENTE\n")
cat("=====================================\n")