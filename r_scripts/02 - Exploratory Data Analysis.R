
# Olist E-Commerce Analysis
# 02 - Exploratory Data Analysis

library(dplyr)
library(ggplot2)
library(lubridate)

# Import cleaned dataset
olist_clean <- read.csv(
  "olist_cleaned_data.csv",
  stringsAsFactors = FALSE
)

# Convert purchase date
olist_clean$order_purchase_timestamp <-
  as.POSIXct(
    olist_clean$order_purchase_timestamp,
    tz = "UTC"
  )

# Monthly revenue analysis
monthly_sales <- olist_clean %>%
  filter(order_status == "delivered") %>%
  mutate(
    month = floor_date(
      as.Date(order_purchase_timestamp),
      "month"
    )
  ) %>%
  group_by(month) %>%
  summarise(
    total_revenue = sum(total_payment, na.rm = TRUE),
    total_orders = n_distinct(order_id),
    .groups = "drop"
  )

print(monthly_sales)

# Monthly revenue chart
p1 <- ggplot(
  monthly_sales,
  aes(x = month, y = total_revenue)
) +
  geom_line() +
  geom_point() +
  labs(
    title = "Monthly Revenue Analysis",
    x = "Month",
    y = "Total Revenue"
  ) +
  theme_minimal()

print(p1)

ggsave(
  "monthly_revenue.png",
  plot = p1,
  width = 10,
  height = 6
)

# Customer satisfaction analysis
p2 <- ggplot(
  olist_clean,
  aes(x = average_review_score)
) +
  geom_histogram(
    binwidth = 0.5,
    fill = "steelblue",
    color = "white",
    na.rm = TRUE
  ) +
  labs(
    title = "Customer Satisfaction Analysis",
    x = "Average Review Score",
    y = "Number of Orders"
  ) +
  theme_minimal()

print(p2)

ggsave(
  "customer_satisfaction.png",
  plot = p2,
  width = 10,
  height = 6
)

# Delivery performance
delivery_summary <- olist_clean %>%
  filter(delivery_status %in% c("Late", "On Time")) %>%
  count(delivery_status)

print(delivery_summary)

p3 <- ggplot(
  delivery_summary,
  aes(x = delivery_status, y = n)
) +
  geom_col(fill = "darkgreen") +
  labs(
    title = "Delivery Performance Analysis",
    x = "Delivery Status",
    y = "Number of Orders"
  ) +
  theme_minimal()

print(p3)

ggsave(
  "delivery_performance.png",
  plot = p3,
  width = 10,
  height = 6
)

# Order status analysis
status_summary <- olist_clean %>%
  count(order_status)

print(status_summary)

p4 <- ggplot(
  status_summary,
  aes(x = reorder(order_status, n), y = n)
) +
  geom_col(fill = "orange") +
  coord_flip() +
  labs(
    title = "Order Status Analysis",
    x = "Order Status",
    y = "Total Orders"
  ) +
  theme_minimal()

print(p4)

ggsave(
  "order_status.png",
  plot = p4,
  width = 10,
  height = 6
)
