plot_data <- njac_totals |> select(school, h9, hr9, bb9)

# average benchmarks
h9_avg <- mean(plot_data$h9, na.rm = TRUE)
hr9_avg <- mean(plot_data$hr9, na.rm = TRUE)

ggplot(plot_data, aes(x = h9, y = hr9, size = bb9, label = school)) +
  geom_point(color = "#2878A5", alpha = 0.8) +
  geom_text_repel(
    size = 5,
    box.padding = 0.5,
    point.padding = 0.4,
    min.segment.length = 0,
    segment.color = "grey50",
    force = 2,
    force_pull = 0.5,
    max.overlaps = Inf,
    seed = 42
  ) +
  geom_vline(xintercept = h9_avg, linetype = "dashed", color = "#E69B45") +
  geom_hline(yintercept = hr9_avg, linetype= "dashed", color = "#E69B45") +
  labs(
    title = "Ramapo Dominates Contact Suppression, While Top Staffs Limit Both Hits and Walks",
    subtitle = "2026 H/9 vs. HR/9, sized by walks per 9 innings (BB/9); dashed lines mark conference averages.",
    x = "Hits Allowed per 9 Innings (H/9)",
    y = "Home Runs Allowed per 9 Innings (HR/9)",
    size = "Walks per 9 Innings (BB/9)",
    caption = "Source: The Baseball Cube, NJAC Pitching Totals 2026"
  ) +
  theme_minimal()

ggsave("output/h9_vs_hr9_vs_bb9.png")
