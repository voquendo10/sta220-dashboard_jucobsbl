# ==============================================================================
# Whip per School
# ==============================================================================
plot_data <- njac_totals |> select(
  school,
  whip
)

ggplot(plot_data, aes(x = whip, y = fct_reorder(school, whip, .desc = TRUE))) +
  geom_col(fill = "#2878A5", width = 0.7) +
  labs(
    title = "Kean, Montclair State, and Rowan Lead NJAC Pitching Across Key Metrics",
    subtitle = "One bar represents a school and its metric.",
    x = "Walks and Hits per Inning Pitched (WHIP)",
    y = "", # omit the y-axis label, it is self explanatory
    caption = "Source: The Baseball Cube, NJAC Pitching Totals 2026"
  ) +
  theme_minimal()

ggsave("output/whip.png")
