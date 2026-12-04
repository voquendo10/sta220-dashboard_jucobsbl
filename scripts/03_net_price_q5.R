# ==============================================================================
# Net Price per Income Quantile
# ==============================================================================
# assume user just wants net price income q3
net_price <- col_scorecard_njac |> select(
  institution_name,
  net_price_inc_q5
)

ggplot(net_price, aes(x = net_price_inc_q5, y = fct_reorder(institution_name, net_price_inc_q5))) +
  geom_col(fill = "#2878A5", width = 0.7) + 
  geom_vline(xintercept = median(net_price$net_price_inc_q5), linetype = "dashed", color = "#E69B45") +
  scale_x_continuous(labels = scales::label_dollar()) +
  labs(
    title = "Net Price for Each Income Quantile 5 ($110,000 or more)",
    x = "Average Net Price",
    y = "",
    caption = "Source: U.S. Department of Education, College Scorecard, 2025-26"
  ) +
  theme_minimal()

ggsave("output/net_price_q5.png")

