# ==============================================================================
# Strikeouts vs. Walks
# ==============================================================================
totals <- njac_pitching_totals |> select(-c(nickname, gf))

# only need walk and strikeout data
bb_k <- totals |> select(school, Walks = bb, Strikeouts = so)

# allows dodge bar chart
totals <- pivot_longer(
  bb_k,
  cols = c(Walks, Strikeouts),
  names_to = "stat",
  values_to = "value"
)

ggplot(totals, aes(x = value, y = school, fill = stat)) +
  geom_col(position = "dodge") +
  labs(
    title = "Ramapo With the Most Strikeouts, Montclair State With the Best ERA",
    subtitle = "Each school with their total strikeouts and walks in 2026",
    x = "Walks and Strikeouts",
    y = "School",
    fill = "Statistic",
    caption = "Source: The Baseball Cube"
  )
