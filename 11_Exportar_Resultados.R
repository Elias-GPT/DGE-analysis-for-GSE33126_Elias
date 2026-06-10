## ---- 11. Exportar resultados -----------------------------------------------
out <- resultados %>% rownames_to_column("ProbeID")
write.csv(out, "GSE33126_DE_tumor_vs_normal.csv", row.names = FALSE)

sessionInfo()  # versiones exactas para reproducibilidad
