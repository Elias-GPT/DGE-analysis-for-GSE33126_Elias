## ---- 1. Paquetes -----------------------------------------------------------
# Instalación (ejecutar una sola vez si hace falta):
#   install.packages("BiocManager")
#   BiocManager::install(c("GEOquery", "limma"))
#   install.packages(c("dplyr","tibble","pheatmap","ggplot2","ggrepel",
#                       "uwot","matrixStats"))

library(GEOquery)     # Descarga desde GEO
library(limma)        # Modelos lineales para microarreglos
library(dplyr)        # Manipulación de tablas
library(tibble)       # rownames_to_column
library(pheatmap)     # Heatmaps
library(ggplot2)      # Volcano, PCA, UMAP
library(ggrepel)      # Etiquetas de genes sin sobreposición
library(matrixStats)  # rowVars / rowMedians eficientes
library(uwot)         # UMAP en R puro