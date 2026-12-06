
# Olist E-Commerce Analysis
# 03 - Analytical Summary

library(dplyr)

# Load cleaned dataset
olist_clean <- read.csv(
  "olist_cleaned_data.csv",
  stringsAsFactors = FALSE
)

# Order status summary
order_summary <- olist_clean %>%
  count(order_status)

print(order_summary)

# Revenue summary
revenue_summary <- olist_clean %>%
  filter(order_status == "delivered") %>%
  summarise(
    total_revenue = sum(total_payment, na.rm = TRUE),
    average_payment = mean(total_payment, na.rm = TRUE)
  )

print(revenue_summary)

# Delivery summary
delivery_summary <- olist_clean %>%
  filter(delivery_status %in% c("Late", "On Time")) %>%
  count(delivery_status)

print(delivery_summary)

# Review score summary
review_summary <- olist_clean %>%
  summarise(
    average_review_score =
      mean(average_review_score, na.rm = TRUE)
  )

print(review_summary)
