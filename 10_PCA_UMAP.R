## ---- 10. Reducción de dimensión: PCA y UMAP --------------------------------
n_var <- 500
vars  <- rowVars(exdat_g)
top_var_ids <- order(vars, decreasing = TRUE)[seq_len(min(n_var, length(vars)))]
mat_var <- t(exdat_g[top_var_ids, ])   # filas = muestras

# PCA: lineal, determinista, apropiado para n pequeño.
pca <- prcomp(mat_var, scale. = TRUE)
var_exp <- round(100 * pca$sdev^2 / sum(pca$sdev^2), 1)
pca_df <- as.data.frame(pca$x[, 1:2]) %>%
  rownames_to_column("muestra") %>%
  bind_cols(sampleInfo[, c("grupo", "paciente")])

p_pca <- ggplot(pca_df, aes(PC1, PC2, color = grupo, label = paciente)) +
  geom_point(size = 3) +
  geom_text_repel(size = 3, show.legend = FALSE) +
  labs(x = paste0("PC1 (", var_exp[1], "%)"),
       y = paste0("PC2 (", var_exp[2], "%)"), title = "PCA de muestras") +
  theme_bw()
print(p_pca)

# UMAP: ADVERTENCIA — con n = 18 es inestable; n_neighbors DEBE ser < n.
n_neigh <- min(5, nrow(mat_var) - 1)
um <- umap(mat_var, n_neighbors = n_neigh, min_dist = 0.3, metric = "euclidean")
umap_df <- as.data.frame(um) %>%
  setNames(c("UMAP1", "UMAP2")) %>%
  bind_cols(sampleInfo[, c("grupo", "paciente")])

p_umap <- ggplot(umap_df, aes(UMAP1, UMAP2, color = grupo, label = paciente)) +
  geom_point(size = 3) +
  geom_text_repel(size = 3, show.legend = FALSE) +
  labs(title = paste0("UMAP (n_neighbors = ", n_neigh,
                      ") — interpretar con cautela")) +
  theme_bw()
print(p_umap)