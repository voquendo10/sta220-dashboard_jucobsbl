library(tidyverse)
juco24 <- read_csv("data/region_19_23-24_11-16-2026.csv")
juco25 <- read_csv("data/region_19_24-25_11-16-2026.csv")

juco24 <- juco24 |>
  mutate(
    clean_name = str_to_lower(player) |>
      str_squish() |>
      str_remove_all("\\."),
    .before = 1
  )
juco25 <- juco25 |>
  mutate(
    clean_name = str_to_lower(player) |>
      str_squish() |>
      str_remove_all("\\."),
    .before = 1
  )

# bind rows in reverse, distinct keeps only the first appearance of the name, 
# so it keeps only the last year a player played juco
sophs <- bind_rows(juco25, juco24) |> distinct(clean_name, .keep_all = TRUE) |> arrange(year)
                                                                    