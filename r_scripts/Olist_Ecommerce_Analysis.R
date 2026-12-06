
# Install required packages

install.packages("tidyverse")
install.packages("lubridate")
install.packages("ggplot2")
install.packages("corrplot")
install.packages("caret")
install.packages("randomForest")

library(tidyverse)
library(lubridate)
library(ggplot2)
library(corrplot)
library(caret)
library(randomForest)



# Import dataset

olist <- read.csv(
  "C:/Users/shrut/Downloads/olist_analytical_base.csv",
  stringsAsFactors = FALSE
)

# Display first six rows
head(olist)

# Display dataset structure
str(olist)

# Check number of rows and columns
dim(olist)


# Count missing values in each column

colSums(is.na(olist))


# Statistical summary

summary(olist)


olist$order_purchase_timestamp <-
  as.POSIXct(
    olist$order_purchase_timestamp,
    format = "%Y-%m-%d %H:%M:%S"
  )

monthly_sales <- olist %>%
  filter(order_status == "delivered") %>%
  mutate(month = format(
    order_purchase_timestamp, "%Y-%m"
  )) %>%
  group_by(month) %>%
  summarise(
    total_revenue = sum(total_payment, na.rm = TRUE),
    total_orders = n_distinct(order_id)
  )

print(monthly_sales)



ggplot(monthly_sales,
       aes(x = month, y = total_revenue,
           group = 1)) +
  geom_line() +
  geom_point() +
  labs(
    title = "Monthly Revenue Analysis",
    x = "Month",
    y = "Total Revenue"
  ) +
  theme_minimal() +
  theme(axis.text.x =
          element_text(angle = 45, hjust = 1))


review_analysis <- olist %>%
  group_by(average_review_score) %>%
  summarise(total_orders = n())

ggplot(review_analysis,
       aes(x = factor(average_review_score),
           y = total_orders)) +
  geom_col() +
  labs(
    title = "Customer Satisfaction Analysis",
    x = "Review Score",
    y = "Number of Orders"
  ) +
  theme_minimal()




olist <- read.csv(
  file.choose(),
  stringsAsFactors = FALSE
)

# Display first 6 records
head(olist)



# Check dataset dimensions
dim(olist)

# Display first 6 records
head(olist)

# Display all column names
colnames(olist)

# Count missing values in each column
colSums(is.na(olist))

summary(olist)

# Check duplicate order IDs

sum(duplicated(olist$order_id))

# Missing values in each column

missing_values <- colSums(is.na(olist))

print(missing_values)

# Convert date columns

date_columns <- c(
  "order_purchase_timestamp",
  "order_approved_at",
  "order_delivered_carrier_date",
  "order_delivered_customer_date",
  "order_estimated_delivery_date"
)

olist[date_columns] <- lapply(
  olist[date_columns],
  as.POSIXct,
  format = "%Y-%m-%d %H:%M:%S",
  tz = "UTC"
)

# Check structure after conversion

str(olist)


# Create cleaned dataset

olist_clean <- olist

# Remove duplicate order IDs if any
olist_clean <- olist_clean[
  !duplicated(olist_clean$order_id),
]

# Check final dimensions
dim(olist_clean)



write.csv(
  olist_clean,
  "olist_cleaned_data.csv",
  row.names = FALSE
)



library(dplyr)
library(ggplot2)
library(lubridate)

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

ggplot(monthly_sales,
       aes(x = month, y = total_revenue)) +
  geom_line() +
  geom_point() +
  labs(
    title = "Monthly Revenue Analysis",
    x = "Month",
    y = "Total Revenue"
  ) +
  theme_minimal()


library(ggplot2)

ggplot(olist_clean, aes(x = average_review_score)) +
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


library(dplyr)

delivery_summary <- olist_clean %>%
  filter(delivery_status %in% c("Late", "On Time")) %>%
  count(delivery_status)

print(delivery_summary)

ggplot(delivery_summary,
       aes(x = delivery_status, y = n)) +
  geom_col(fill = "darkgreen") +
  labs(
    title = "Delivery Performance Analysis",
    x = "Delivery Status",
    y = "Number of Orders"
  ) +
  theme_minimal()


status_summary <- olist_clean %>%
  count(order_status)

print(status_summary)

ggplot(status_summary,
       aes(x = reorder(order_status, n), y = n)) +
  geom_col(fill = "orange") +
  coord_flip() +
  labs(
    title = "Order Status Analysis",
    x = "Order Status",
    y = "Total Orders"
  ) +
  theme_minimal()


ggsave("customer_satisfaction.png", width = 10, height = 6)

ggsave("delivery_performance.png", width = 10, height = 6)

ggsave("order_status.png", width = 10, height = 6)






save.image("Olist_Analytics_Workspace.RData")



