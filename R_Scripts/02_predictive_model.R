

# ==========================================================
# 1. INSTALL REQUIRED PACKAGES
# ==========================================================

packages <- c(
  "tidyverse",
  "lubridate",
  "broom"
)

missing_packages <- packages[
  !packages %in% installed.packages()[, "Package"]
]

if (length(missing_packages) > 0) {
  install.packages(missing_packages)
}


# ==========================================================
# 2. LOAD LIBRARIES
# ==========================================================

library(tidyverse)
library(lubridate)
library(broom)


# ==========================================================
# 3. DEFINE DATASET FILE LOCATION
# ==========================================================

input_file <- "C:/Users/diles/Downloads/BA ASSIGNMENT/SQL/CSV FiLES/1. supply_chain_analytical_base.csv"

if (!file.exists(input_file)) {
  stop("CSV file not found. Please check your file location.")
}


# ==========================================================
# 4. CREATE OUTPUT DIRECTORIES
# ==========================================================

dir.create(
  "outputs/model",
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  "outputs/r_plots",
  recursive = TRUE,
  showWarnings = FALSE
)

dir.create(
  "data/processed",
  recursive = TRUE,
  showWarnings = FALSE
)


# ==========================================================
# 5. IMPORT DATASET
# ==========================================================

sc <- read_csv(
  input_file,
  show_col_types = FALSE
) %>%
  clean_names()

cat("\nDataset imported successfully.\n")

cat("\nDataset dimensions:\n")
print(dim(sc))

cat("\nDataset structure:\n")
glimpse(sc)


# ==========================================================
# 6. CHECK REQUIRED COLUMNS
# ==========================================================

required_columns <- c(
  "shipment_status",
  "lead_time_days",
  "order_date",
  "carrier",
  "order_region",
  "order_priority",
  "order_channel",
  "order_value_inr",
  "total_units"
)

missing_columns <- setdiff(required_columns, names(sc))

if (length(missing_columns) > 0) {
  cat("STATUS: FAILED\n")
  cat("Missing columns:\n")
  print(missing_columns)
  
  stop("Please correct the missing columns before continuing.")
} else {
  cat("STATUS: SUCCESS\n")
  cat("All required columns are available.\n")
}

cat("\nAvailable columns:\n")
print(names(sc))


# ==========================================================
# 7. DATA CLEANING AND PREPARATION
# ==========================================================

model_data <- sc %>%
  
  filter(
    shipment_status == "Delivered",
    !is.na(lead_time_days)
  ) %>%
  
  mutate(
    lead_time_days = as.numeric(lead_time_days),
    
    order_value_inr = as.numeric(order_value_inr),
    
    total_units = as.numeric(total_units),
    
    order_date = as.Date(order_date),
    
    order_month = month(order_date),
    
    carrier = as.factor(carrier),
    
    order_region = as.factor(order_region),
    
    order_priority = as.factor(order_priority),
    
    order_channel = as.factor(order_channel)
  ) %>%
  
  select(
    lead_time_days,
    carrier,
    order_region,
    order_priority,
    order_channel,
    order_value_inr,
    total_units,
    order_month
  ) %>%
  
  filter(
    is.finite(lead_time_days),
    is.finite(order_value_inr),
    is.finite(total_units)
  ) %>%
  
  drop_na() %>%
  
  mutate(
    across(
      where(is.factor),
      droplevels
    )
  )


# ==========================================================
# 8. VALIDATE MODEL DATA
# ==========================================================

cat("\nMODEL DATA SUMMARY:\n")

print(dim(model_data))

print(summary(model_data))

if (nrow(model_data) < 30) {
  stop("Not enough complete records for model training.")
}

if (length(unique(model_data$lead_time_days)) < 2) {
  stop("Lead time must contain at least two different values.")
}

if (any(!is.finite(as.matrix(
  model_data %>%
  select(
    lead_time_days,
    order_value_inr,
    total_units,
    order_month
  )
)))) {
  stop("Invalid numeric values detected.")
}


# ==========================================================
# 9. SPLIT DATA - 80% TRAINING AND 20% TESTING
# BASE R - NO CARET REQUIRED
# ==========================================================

set.seed(4301)

train_index <- sample(
  seq_len(nrow(model_data)),
  size = floor(0.80 * nrow(model_data))
)

train_data <- model_data[
  train_index,
]

test_data <- model_data[
  -train_index,
]

cat("\nTRAINING RECORDS:\n")
print(nrow(train_data))

cat("\nTESTING RECORDS:\n")
print(nrow(test_data))


# ==========================================================
# 10. BUILD MULTIPLE LINEAR REGRESSION MODEL
# ==========================================================

model <- lm(
  lead_time_days ~
    carrier +
    order_region +
    order_priority +
    order_channel +
    order_value_inr +
    total_units +
    order_month,
  data = train_data
)


# ==========================================================
# 11. DISPLAY REGRESSION MODEL SUMMARY
# ==========================================================

cat("\nREGRESSION MODEL SUMMARY:\n")

print(summary(model))


# ==========================================================
# 12. GENERATE DELIVERY LEAD TIME PREDICTIONS
# ==========================================================

pred <- predict(
  model,
  newdata = test_data
)

actual <- test_data$lead_time_days

if (any(!is.finite(pred))) {
  stop("Invalid prediction values detected.")
}


# ==========================================================
# 13. MODEL PERFORMANCE EVALUATION
# ==========================================================

rmse <- sqrt(
  mean((actual - pred)^2)
)

mae <- mean(
  abs(actual - pred)
)

r_squared_test <- if (
  sum((actual - mean(actual))^2) > 0
) {
  
  1 -
    sum((actual - pred)^2) /
    sum((actual - mean(actual))^2)
  
} else {
  
  NA_real_
  
}

metrics <- tibble(
  metric = c(
    "Test R-squared",
    "RMSE (days)",
    "MAE (days)"
  ),
  
  value = c(
    r_squared_test,
    rmse,
    mae
  )
)

cat("\nMODEL PERFORMANCE RESULTS:\n")

print(metrics)


# ==========================================================
# 14. EXPORT MODEL EVALUATION METRICS
# ==========================================================

write_csv(
  metrics,
  "outputs/model/regression_metrics.csv"
)


# ==========================================================
# 15. EXPORT REGRESSION COEFFICIENTS
# ==========================================================

coefficients <- tidy(model)

write_csv(
  coefficients,
  "outputs/model/regression_coefficients.csv"
)


# ==========================================================
# 16. EXPORT MODEL SUMMARY
# ==========================================================

capture.output(
  summary(model),
  file = "outputs/model/regression_model_summary.txt"
)


# ==========================================================
# 17. CREATE DELIVERY PREDICTION RESULTS
# ==========================================================

scored <- test_data %>%
  
  mutate(
    actual_lead_time_days = actual,
    
    predicted_lead_time_days = as.numeric(pred),
    
    prediction_error_days =
      actual - as.numeric(pred),
    
    absolute_error_days =
      abs(actual - as.numeric(pred))
  )


# ==========================================================
# 18. EXPORT DELIVERY PREDICTIONS
# ==========================================================

write_csv(
  scored,
  "data/processed/delivery_predictions.csv"
)


# ==========================================================
# 19. ACTUAL VS PREDICTED VISUALIZATION
# ==========================================================

p1 <- ggplot(
  scored,
  aes(
    x = actual_lead_time_days,
    y = predicted_lead_time_days
  )
) +
  
  geom_point(
    alpha = 0.45
  ) +
  
  geom_abline(
    slope = 1,
    intercept = 0,
    linetype = "dashed",
    color = "red"
  ) +
  
  labs(
    title = "Actual vs Predicted Delivery Lead Time",
    x = "Actual Lead Time (Days)",
    y = "Predicted Lead Time (Days)"
  ) +
  
  theme_minimal()

print(p1)

ggsave(
  "outputs/r_plots/07_actual_vs_predicted.png",
  plot = p1,
  width = 8,
  height = 6,
  dpi = 300
)


# ==========================================================
# 20. PREDICTION ERROR DISTRIBUTION
# ==========================================================

p2 <- ggplot(
  scored,
  aes(
    x = prediction_error_days
  )
) +
  
  geom_histogram(
    bins = 30,
    fill = "slateblue",
    color = "white"
  ) +
  
  labs(
    title = "Prediction Error Distribution",
    x = "Actual - Predicted (Days)",
    y = "Number of Shipments"
  ) +
  
  theme_minimal()

print(p2)

ggsave(
  "outputs/r_plots/08_prediction_error.png",
  plot = p2,
  width = 8,
  height = 5,
  dpi = 300
)


# ==========================================================
# 21. SAVE TRAINED REGRESSION MODEL
# ==========================================================

saveRDS(
  model,
  "outputs/model/delivery_lead_time_model.rds"
)


# ==========================================================
# 22. FINAL MODEL EXECUTION SUMMARY
# ==========================================================

cat("\n")
cat("============================================\n")
cat("MULTIPLE LINEAR REGRESSION COMPLETED")
cat("\n============================================\n")

cat("\nTotal Model Records:",
    nrow(model_data))

cat("\nTraining Records:",
    nrow(train_data))

cat("\nTesting Records:",
    nrow(test_data))

cat("\n\nMODEL EVALUATION RESULTS:\n")

print(metrics)

cat("\nOUTPUT FILES:\n")

cat("\noutputs/model/regression_metrics.csv")

cat("\noutputs/model/regression_coefficients.csv")

cat("\noutputs/model/regression_model_summary.txt")

cat("\noutputs/model/delivery_lead_time_model.rds")

cat("\ndata/processed/delivery_predictions.csv")

cat("\noutputs/r_plots/07_actual_vs_predicted.png")

cat("\noutputs/r_plots/08_prediction_error.png")

cat("\n\nALL MODEL 1 STEPS COMPLETED SUCCESSFULLY.\n")
