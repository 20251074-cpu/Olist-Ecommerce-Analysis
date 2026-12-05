# Olist E-Commerce Data Analysis
# Exploratory Data Analysis and Preprocessing

# Load libraries
library(tidyverse)
library(ggplot2)

# Load dataset
orders <- read.csv("olist_orders_dataset.csv")

# View dataset
head(orders)

# Dataset structure
str(orders)

# Summary statistics
summary(orders)

# Check missing values
colSums(is.na(orders))

# Order status analysis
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
