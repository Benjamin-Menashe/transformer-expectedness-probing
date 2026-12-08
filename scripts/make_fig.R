library(readr)
library(ggplot2)
library(ggpubr)
library(ggdist)
library(dplyr)
library(tidyr)

setwd("~/ISCOL")

df <- read_csv("Data/projections_df_n400.csv")

df$label <- factor(df$label, levels = c("exp", "no", "sur", "add"),
                   labels = c("expected", "unexpected", "unexpected + mirative", "unexpected + neutral"))

# ACL style (Times New Roman, etc.)
base_theme <- theme_pubr(base_size = 12, base_family = "Times New Roman") +
  theme(
    legend.title = element_blank(),
    legend.position = "right",
    axis.text.y = element_blank(),   # remove y-axis labels
    axis.ticks.y = element_blank(),  # remove y-axis ticks
    axis.title.y = element_blank(),  # remove y-axis title
    axis.line.y = element_blank(),
    axis.line.x = element_blank(),
    axis.text = element_text(size = 10, family = "Times New Roman"),
    axis.title = element_text(size = 10, family = "Times New Roman"),
    plot.title.position = "plot",
    plot.title = element_text(size = 12, family = "Times New Roman"),
    plot.margin = margin(t = 5, r = 5, b = 5, l = 5)
  )

# plot
p <- ggplot(df, aes(x = 0, y = projection*(-1), color = label, fill = label)) +
  geom_vline(xintercept = 0) + 
  stat_summary(fun = mean, geom = "point", shape = 18, size = 4) +
  stat_summary(fun.data = mean_cl_normal, geom = "errorbar", size=1, width = 0.2) +
  scale_color_manual(values = c("#009E73", "firebrick", "orange","grey60")) +
  scale_x_continuous(limits = c(-0.5, 2.5)) + 
  labs(y = "Projection value [AU]", color = "Label", fill = "Label") +
  coord_flip(xlim = c(-0.5, 0.5), ylim = c(-0.2, 0.2)) + 
  base_theme

p



# --- Save with ACL-compliant dimensions ---
ggsave("n400_plot_a.pdf", plot = p,
       width = 3.5, height = 2, units = "in", device = cairo_pdf)


