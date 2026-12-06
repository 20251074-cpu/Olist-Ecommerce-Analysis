# Olist E-Commerce Predictive Modeling

# Load libraries
library(tidyverse)
library(caret)

# Load dataset
orders <- read.csv("olist_orders_dataset.csv")

# Create delivery target
orders$delivered <- ifelse(
  orders$order_status == "delivered", 1, 0
)

# Check delivery status
table(orders$delivered)

# Prepare data
model_data <- orders %>%
  select(delivered)

# Split data
set.seed(123)

train_index <- createDataPartition(
  model_data$delivered,
  p = 0.8,
  list = FALSE
)

train_data <- model_data[train_index, ]
test_data <- model_data[-train_index, ]

# Build baseline model
model <- glm(
  delivered ~ 1,
  data = train_data,
  family = binomial
)

# Predict
predictions <- predict(
  model,
  newdata = test_data,
  type = "response"
)

# Display predictions
head(predictions)
