# ==============================================================================
# Strikeout Rate per School
# ==============================================================================
plot_data <- njac_totals |> select(
  school,
  so9
)

ggplot(plot_data, aes(x = so9, y = fct_reorder(school, so9))) +
  geom_col(fill = "#2878A5", width = 0.7) +
  labs(
    title = "Kean, Montclair State, and Rowan Lead NJAC Pitching Across Key Metrics",
    subtitle = "One bar represents a school and its metric.",
    x = "Strikeouts per 9 Innings (K/9)",
    y = "", # omit the y-axis label, it is self explanatory
    caption = "Source: The Baseball Cube, NJAC Pitching Totals 2026"
  ) +
  theme_minimal()

ggsave("output/so9.png")
