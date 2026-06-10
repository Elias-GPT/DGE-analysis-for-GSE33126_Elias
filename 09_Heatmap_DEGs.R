## ---- 9. Heatmap de genes diferenciales -------------------------------------
N_top   <- 40
top_ids <- rownames(resultados)[seq_len(min(N_top, nrow(resultados)))]
mat_top <- exdat_g[top_ids, ]

gene_lab <- ajuste$genes[top_ids, "Symbol"]
faltan   <- is.na(gene_lab) | gene_lab == ""
gene_lab[faltan] <- top_ids[faltan]
rownames(mat_top) <- make.unique(gene_lab)

pheatmap(mat_top,
         scale = "row",                        # z-score por gen
         annotation_col = sampleInfo["grupo"],
         show_colnames = FALSE,
         clustering_distance_rows = "correlation",
         main = paste("Top", N_top, "genes diferenciales"))