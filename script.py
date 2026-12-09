Markdown
setwd("C:/Users/Sistem-PC/Desktop/şanslı/ACACAR")
library(dplyr)

vst <- as.matrix(read.csv("Normalized_VST_Matrix_12Samples.csv", row.names = 1, check.names = FALSE))
vst_active <- vst[apply(vst, 1, sd) > 0.1, ]

comparisons <- list(
  list(treat = "H-S-BETA",  ctrl = "H-DMSO", cell = "Huh7",    fc_cut = 2.0, p_cut = 0.01),
  list(treat = "H-ALPHA",   ctrl = "H-DMSO", cell = "Huh7",    fc_cut = 2.0, p_cut = 0.01),
  list(treat = "H-SOR",     ctrl = "H-DMSO", cell = "Huh7",    fc_cut = 2.0, p_cut = 0.01),
  list(treat = "M-S-BETA",  ctrl = "M-DMSO", cell = "Mahlavu", fc_cut = 1.5, p_cut = 0.01),
  list(treat = "M-S-ALPHA", ctrl = "M-DMSO", cell = "Mahlavu", fc_cut = 1.5, p_cut = 0.01)
)

results_list <- list()

for (comp in comparisons) {
  log2fc <- vst_active[, comp$treat] - vst_active[, comp$ctrl]
  p_emp  <- pmax(2 * pnorm(-abs(as.numeric(scale(log2fc)))), 1e-16)

  df <- data.frame(
    Gene    = rownames(vst_active),
    A       = 0.5 * (vst_active[, comp$treat] + vst_active[, comp$ctrl]),
    log2FC  = log2fc,
    p_emp   = p_emp,
    negLogP = -log10(p_emp),
    stringsAsFactors = FALSE
  ) %>%
    mutate(Status = case_when(
      log2FC >=  comp$fc_cut & p_emp < comp$p_cut ~ "Upregulated",
      log2FC <= -comp$fc_cut & p_emp < comp$p_cut ~ "Downregulated",
      TRUE ~ "Not Significant"
    ))

  results_list[[comp$treat]] <- list(data = df, info = comp)
}
