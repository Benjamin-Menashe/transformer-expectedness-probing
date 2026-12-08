library(readr)
library(dplyr)
library(tidyr)


df_pairs <- read_csv("ISCOL/Data/df_pairs.csv")

df_pairs <- df_pairs %>% select(c("idx", "sentence", "sentence_surprisingly", "sentence_additionally", "label"))

long_data <- pivot_longer(
  df_pairs,
  cols = c("sentence", "sentence_surprisingly", "sentence_additionally"),
  names_to = "type",
  values_to = "sentence"
)

long_data <- long_data %>%
  mutate(
    type = case_when(
      label_2 == 1 & type == "Sentence_full" ~ "exp",
      TRUE ~ type
    )
  )

long_data <- long_data %>%
  mutate(
    type = case_when(
      label_2 == 0 & type == "Sentence_full" ~ "unexp",
      TRUE ~ type
    )
  )

long_data <- long_data %>%
  mutate(
    type = case_when(
      type == "Sentence_surprisingly" ~ "unexp_mir",
      TRUE ~ type
    )
  )

long_data <- long_data %>%
  mutate(
    type = case_when(
      type == "Sentence_additionally" ~ "unexp_neut",
      TRUE ~ type
    )
  )




long_data <- long_data %>%
  select(!label)

long_data$dataset <- "natural"

long_data <- long_data %>%
  select(
    "dataset", "idx", "type", "sentence"
  )

write.csv(long_data, "df_pairs_long.csv", row.names=FALSE)
