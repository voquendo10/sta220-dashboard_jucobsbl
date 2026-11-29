# ==============================================================================
# Net Price per Income Quantile
# ==============================================================================
# assume user just wants net price income q3
net_price <- col_scorecard_njac |> select(
  institution_name,
  net_price_inc_q3
)

ggplot(net_price, aes(x = net_price_inc_q3, y = fct_reorder(institution_name, net_price_inc_q3))) +
  geom_col() + 
  geom_vline(xintercept = median(net_price$net_price_inc_q3), linetype = "dashed") +
  labs(
    title = "Net Price for Each Income Quantile",
    x = "School",
    y = "Average Net Price",
    caption = "Source: U.S. Department of Education, College Scorecard, 2025-26"
  )+
  theme_minimal()
