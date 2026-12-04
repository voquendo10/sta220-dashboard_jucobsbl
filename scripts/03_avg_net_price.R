# ==============================================================================
# Net Price per Income Quantile
# ==============================================================================
# assume user just wants net price income q3
net_price <- col_scorecard_njac |> select(
  institution_name,
  avg_net_price
)

ggplot(net_price, aes(x = avg_net_price, y = fct_reorder(institution_name, avg_net_price))) +
  geom_col(fill = "#2878A5", width = 0.7) + 
  geom_vline(xintercept = median(net_price$avg_net_price), linetype = "dashed", color = "#E69B45") +
  scale_x_continuous(labels = scales::label_dollar()) +  
  labs(
    title = "Average Net Price for Each Institution",
    x = "Average Net Price",
    y = "",
    caption = "Source: U.S. Department of Education, College Scorecard, 2025-26"
  ) +
  theme_minimal()

ggsave("output/avg_net_price.png")