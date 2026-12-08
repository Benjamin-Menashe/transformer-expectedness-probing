library(readr)
library(ggplot2)
library(ggpubr)
library(ggdist)
library(dplyr)

setwd("~/ISCOL")

df <- read_csv("Data/projections_df_n400.csv")

df$label <- factor(df$label, levels = c("exp", "sur", "add", "no"),
                   labels = c("expected", "mirative", "neutral", "unexpected"))

df_n400 <- read_csv("osfstorage-archive/df_n400.csv")
df_n400$idx = df_n400$item_word
df_n400 <- df_n400 %>% select(idx, avg_n400)

df_cor <- df  %>%
  merge(df_n400, by = "idx")

df_cor <- subset(df_cor, label=="unexpected")


# ACL style (Times New Roman, etc.)
base_theme <- theme_pubr(base_size = 12, base_family = "Times New Roman") +
  theme(
    legend.position = "none",
    axis.text = element_text(size = 10, family = "Times New Roman"),
    axis.title = element_text(size = 10, family = "Times New Roman"),
    plot.title.position = "plot",
    plot.title = element_text(size = 12, hjust = 0.5, family = "Times New Roman")
  )

# Raincloud plot
cor_res <- cor.test(df_cor$projection*(-1), df_cor$avg_n400)
r_label <- paste0("r = ", round(cor_res$estimate, 2), 
                  ", p < 0.01")

# Build plot
p <- ggplot(df_cor, aes(x = projection*(-1), y = avg_n400)) +
  geom_point(color = "firebrick", size = 1, alpha = 0.1) +
  geom_smooth(method = "lm", se = TRUE, color = "black", linetype = "solid", size = 0.5) +
  annotate("text", 
           x = Inf, y = -Inf, 
           label = r_label, 
           hjust = 1.1, vjust = -0.8,
           size = 3,
           family = "Times New Roman") +
  labs(
    x = "Projection value [AU]",
    y = "mean N400 amplitude",
    title = "Sentence representation is correlated with N400"
  ) + 
  base_theme

p

# --- Save with ACL-compliant dimensions ---
# 32.361 × 200 bp  →  1 bp = 1/72 inch → width = 32.361/72, height = 200/72
ggsave("n400_cor_a.pdf", plot = p,
       width = 3.5, height = 2.5, units = "in", device = cairo_pdf)


