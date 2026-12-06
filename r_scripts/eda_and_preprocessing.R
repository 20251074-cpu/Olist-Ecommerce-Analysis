
# Olist E-Commerce Data Analytics
# Exploratory Data Analysis and Preprocessing

# Load libraries
library(tidyverse)
library(ggplot2)

# Load dataset
orders <- read.csv("olist_orders_dataset.csv")

# View first six rows
head(orders)

# Check dataset structure
str(orders)

# Summary statistics
summary(orders)

# Check missing values
colSums(is.na(orders))

# Order status distribution
table(orders$order_status)

# Visualize order status
ggplot(orders, aes(x = order_status)) +
  geom_bar() +
  labs(
    title = "Order Status Distribution",
    x = "Order Status",
    y = "Number of Orders"
  ) +
  theme_minimal()
