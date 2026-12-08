library(readr)
library(ggplot2)
library(ggpubr)
library(ggdist)
library(dplyr)
library(tidyr)

setwd("~/ISCOL")

df <- read_csv("Data/projections_df_n400.csv")

df$label <- factor(df$label, levels = c("exp", "no", "sur", "add"),
                   labels = c("Expected", "Unexpected", "mirative", "neutral"))

df$projection <- df$projection * (-1)


df_a <- df %>% subset(label %in% c("Expected", "Unexpected"))

# Compute mean and sd per label
df_summary <- df_a %>%
  group_by(label) %>%
  summarise(
    mean = mean(projection),
    sd = sd(projection) / sqrt(n())
  )

df_diff <- df %>% subset(label != "Expected") %>%
  pivot_wider(
    id_cols = idx,
    names_from = label,
    values_from = projection
  ) %>%
  mutate(
    mirative_diff = mirative - unexpected,
    neutral_diff = neutral - unexpected
  )

df_b <- df_diff %>%
  select(idx, mirative_diff, neutral_diff) %>%
  pivot_longer(
    cols = c(mirative_diff, neutral_diff),
    names_to = "label",
    values_to = "projection_diff"
  )
df_b$label <- factor(df_b$label, labels = c("+ mirative", "+ neutral"))

# ACL style (Times New Roman, etc.)
base_theme <- theme_pubr(base_size = 28) +
  theme(
    legend.position = "right",
    legend.title = element_text(size = 24),
    axis.line.y = element_blank(),
    axis.text.y = element_blank(),
    axis.ticks.y = element_blank(),
    axis.text = element_text(size = 24),
    axis.title = element_text(size = 24)
  )

# Raincloud plot
p <- ggplot(df_a, aes(x = projection, fill = label, color = label)) +
  geom_density(aes(y = ..scaled..), alpha = 0.6, size = 0) +
  geom_jitter(aes(y = 0),
              height = 0.05, width = 0, alpha = 0.2, size = 2, shape = 16,
  ) +
  scale_fill_manual(values = c("#009E73", "#D55E00")) +
  scale_color_manual(values = c("#009E73", "#D55E00")) +
  labs(x = "projection value [AU]", y = NULL) +
  base_theme + 
  theme(plot.margin = margin(t = 5, r = 5, b = 10, l = 5))

p

p_2 <- ggplot(df_b, aes(x = projection_diff, fill = label, color = label)) +
  geom_vline(xintercept = 0) + 
  geom_density(aes(y = ..scaled..), alpha = 0.6, size = 0) +
  geom_jitter(aes(y = 0),
              height = 0.05, width = 0, alpha = 0.2, size = 2, shape = 16,
  ) +
  scale_fill_manual(values = c("#D73027", "#999999")) +
  scale_color_manual(values = c("#D73027", "#999999")) +
  labs(x = expression("shift from unexpected ["* Delta * " AU]"), y = NULL) +
  coord_cartesian(xlim = c(-0.5, 0.5)) + 
  base_theme + 
  theme(plot.margin = margin(t = 10, r = 5, b = 5, l = 5))

p_2

p_all <- ggarrange(p, p_2, ncol = 1, nrow = 2, align = "v")
p_all

# --- Save with ACL-compliant dimensions ---
# 32.361 × 200 bp  →  1 bp = 1/72 inch → width = 32.361/72, height = 200/72
ggsave("n400_plot.pdf", plot = p_all,
       width = 3.5, height = 2.2, units = "in", device = cairo_pdf)

ggsave("n400_plot_new.png", plot = p_all,
       width = 24, height = 19, units = "cm")


