# ==============================================================================
# Graduation Rate of Transfers (Pooled) vs. Median Earn After 5 Years
# ==============================================================================

scorecard <- col_scorecard_njac |> select(
  institution_name,
  grad_rate_8yr,
  median_earn_5yr
)
scorecard$median_earn_5yr = as.numeric(scorecard$median_earn_5yr)

grad_median = median(scorecard$grad_rate_8yr)
median_earn_median = median(scorecard$median_earn_5yr)


ggplot(scorecard, aes(x = grad_rate_8yr, y = median_earn_5yr, label = institution_name)) + 
  geom_point(color = "#2878A5", size = 3.5, alpha = 0.85) +
  geom_vline(xintercept = grad_median, linetype = "dashed", color = "#E69B45") + 
  geom_hline(yintercept = median_earn_median, linetype = "dashed", color = "#E69B45") +
  geom_text_repel(
    nudge_y = ifelse(scorecard$institution_name == "Rowan University", 700,
                     ifelse(scorecard$institution_name == "Montclair State University", -700, 0)),
    nudge_x = ifelse(scorecard$institution_name == "Montclair State University", 0.008,
                     ifelse(scorecard$institution_name == "Rutgers University-Newark", -0.006, 0)),
    size = 3.5,
    box.padding = 0.5,
    point.padding = 0.4,
    min.segment.length = 0,
    segment.color = "grey50",
    force = 2,
    force_pull = 0.5,
    max.overlaps = Inf,
    seed = 42
  ) +
  scale_y_continuous(labels = scales::label_dollar()) +
  labs(
    title = "Rutgers and TCNJ Lead NJ Public Universities in Both Graduation Odds and Graduate Pay",
    subtitle = "Each point represents a New Jersey public university; dashed lines mark the dataset medians for transfer graduation rate and graduate earnings.",
    x = "Graduation Rate 8 Years After Entry",
    y = "Median Earnings 5 Years After Graduation ($)",
    caption = "Source: U.S. Department of Education, College Scorecard, 2025-26"
  ) +
  theme_minimal()

ggsave("output/grad_rate_vs_earn_5yr.png")
