## ---- 8. Volcano plot -------------------------------------------------------
lfc_thr <- 1      # |logFC| >= 1  => cambio de 2x
fdr_thr <- 0.05

volc <- resultados %>%
  mutate(estado = case_when(
    adj.P.Val < fdr_thr & logFC >=  lfc_thr ~ "Sobre-expresado en tumor",
    adj.P.Val < fdr_thr & logFC <= -lfc_thr ~ "Sub-expresado en tumor",
    TRUE                                    ~ "No significativo"
  ))

top_lab <- volc %>% filter(estado != "No significativo") %>%
  arrange(adj.P.Val) %>% slice_head(n = 12)

p_volcano <- ggplot(volc, aes(logFC, -log10(adj.P.Val), color = estado)) +
  geom_point(alpha = 0.6, size = 1.4) +
  geom_vline(xintercept = c(-lfc_thr, lfc_thr), linetype = "dashed") +
  geom_hline(yintercept = -log10(fdr_thr), linetype = "dashed") +
  geom_text_repel(data = top_lab, aes(label = Symbol),
                  size = 3, max.overlaps = 20, color = "black") +
  scale_color_manual(values = c("Sobre-expresado en tumor" = "#d73027",
                                "Sub-expresado en tumor"   = "#4575b4",
                                "No significativo"         = "grey70")) +
  labs(x = expression(log[2]~fold-change~(tumor/normal)),
       y = expression(-log[10]~(FDR)), color = NULL,
       title = "Volcano plot: tumor vs. normal") +
  theme_bw() + theme(legend.position = "bottom")
print(p_volcano)