
# Olist E-Commerce Analysis
# 01 - Data Cleaning

library(tidyverse)
library(lubridate)

# Import dataset
olist <- read.csv(
  file.choose(),
  stringsAsFactors = FALSE
)

# Explore dataset
head(olist)
str(olist)
dim(olist)
colnames(olist)

# Check missing values
colSums(is.na(olist))

# Statistical summary
summary(olist)

# Check duplicate orders
sum(duplicated(olist$order_id))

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

# Create cleaned dataset
olist_clean <- olist

# Remove duplicate order IDs
olist_clean <- olist_clean[
  !duplicated(olist_clean$order_id),
]

# Check final dataset
dim(olist_clean)
str(olist_clean)

# Export cleaned data
write.csv(
  olist_clean,
  "olist_cleaned_data.csv",
  row.names = FALSE
)
