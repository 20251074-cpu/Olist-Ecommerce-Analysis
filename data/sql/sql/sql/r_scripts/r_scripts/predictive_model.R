# Olist E-Commerce Predictive Modeling

# Load libraries
library(tidyverse)
library(caret)

# Load orders dataset
orders <- read.csv("olist_orders_dataset.csv")

# Convert order status into a prediction target
orders$delivered <- ifelse(
  orders$order_status == "delivered", 1, 0
)

# Check target distribution
table(orders$delivered)

# Prepare data
model_data <- orders %>%
  select(delivered) %>%
  na.omit()

# Split data into training and testing sets
set.seed(123)

train_index <- createDataPartition(
  model_data$delivered,
  p = 0.8,
  list = FALSE
)

train_data <- model_data[train_index, ]
test_data <- model_data[-train_index, ]

# Train logistic regression model
model <- glm(
  delivered ~ 1,
  data = train_data,
  family = binomial
)

# Predictions
predictions <- predict(
  model,
  newdata = test_data,
  type = "response"
)

predicted_class <- ifelse(predictions >= 0.5, 1, 0)

# Model evaluation
confusionMatrix(
  factor(predicted_class),
  factor(test_data$delivered)
)
