
install.packages(c(
  "tidyverse",
  "lubridate",
  "corrplot",
  "janitor"
))

# ==========================================================
# Data Import and Library Initialization
# ==========================================================

library(tidyverse)
library(lubridate)
library(corrplot)
library(janitor)

dir.create("outputs/r_plots", recursive = TRUE, showWarnings = FALSE)
dir.create("outputs/model", recursive = TRUE, showWarnings = FALSE)

base_file <- "C:/Users/diles/Downloads/BA ASSIGNMENT/SQL/CSV FiLES/1. supply_chain_analytical_base.csv"
inventory_file <- "C:/Users/diles/Downloads/BA ASSIGNMENT/SQL/CSV FiLES/2. inventory_analysis.csv"
supplier_file <- "C:/Users/diles/Downloads/BA ASSIGNMENT/SQL/CSV FiLES/3. supplier_performance.csv"

if (!file.exists(base_file)) {
  stop("Missing processed analytical base CSV. Follow SQL/04_export_instructions.sql and export the SQL view first.")
}


# ==========================================================
# Data Import and Reprocessing
# ==========================================================

sc <- read_csv(base_file, show_col_types = FALSE) %>% clean_names()


# ==========================================================
# Data Quality Assessment and Missing Value Analysis
# ==========================================================
write_csv(
  tibble(
    column = names(sc),
    missing_count = map_int(sc, ~sum(is.na(.x))),
    missing_pct = round(map_dbl(sc, ~mean(is.na(.x)) * 100), 2)
  ),
  "outputs/model/data_quality_report.csv"
)


# ==========================================================
# Exploratory Data Analysis (EDA)
# ==========================================================

capture.output(dim(sc), summary(sc), str(sc),
               file = "outputs/model/eda_summary.txt")


# ==========================================================
# Delivered Shipment Data Preparation
# Keep delivered shipments for delivery-time EDA
# ==========================================================

delivered <- sc %>%
  filter(shipment_status == "Delivered",
         !is.na(lead_time_days))


str(delivered$lead_time_days)
class(delivered$lead_time_days)
head(delivered$lead_time_days, 10)

delivered$lead_time_days <- as.numeric(
  as.character(delivered$lead_time_days)
)

class(delivered$lead_time_days)
sum(is.na(delivered$lead_time_days))
summary(delivered$lead_time_days)


# =====================================================================
# 1. Lead-time distribution (Delivery Lead Time Distribution Analysis)
# =====================================================================

p1 <- ggplot(delivered, aes(x = lead_time_days)) +
  geom_histogram(
    bins = 30,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Delivery Lead Time Distribution",
    x = "Lead time (days)",
    y = "Number of delivered shipments"
  ) +
  theme_minimal()

# Display plot
print(p1)

ggsave(
  "outputs/r_plots/01_lead_time_distribution.png",
  p1,
  width = 9,
  height = 5,
  dpi = 300
)


# =====================================================================
# 2. Delay by carrier (7. Average Delivery Delay Analysis by Carrier)
# =====================================================================

delivered$delay_days <- as.numeric(
  as.character(delivered$delay_days)
)

p2 <- delivered %>%
  group_by(carrier) %>%
  summarise(
    avg_delay = mean(delay_days, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  ggplot(aes(
    x = reorder(carrier, avg_delay),
    y = avg_delay
  )) +
  geom_col(fill = "darkorange") +
  coord_flip() +
  labs(
    title = "Average Delivery Delay by Carrier",
    x = "Carrier",
    y = "Average Delay (Days)"
  ) +
  theme_minimal()

print(p2)

ggsave(
  "outputs/r_plots/02_delay_by_carrier.png",
  p2, width = 9, height = 5, dpi = 300
)



# =====================================================================
# 3. Lead time by region (Regional Delivery Lead Time Analysis)
# =====================================================================

p3 <- delivered %>%
  group_by(order_region) %>%
  summarise(
    avg_lead_time = mean(lead_time_days, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  ggplot(aes(
    x = reorder(order_region, avg_lead_time),
    y = avg_lead_time
  )) +
  geom_col(fill = "seagreen") +
  coord_flip() +
  labs(
    title = "Average Lead Time by Region",
    x = "Order Region",
    y = "Average Lead Time (Days)"
  ) +
  theme_minimal()

print(p3)

ggsave(
  "outputs/r_plots/03_lead_time_by_region.png",
  p3, width = 9, height = 5, dpi = 300
)


# =====================================================================
# 4. Monthly revenue trend(Monthly Revenue and Order Trend Analysis)
# =====================================================================

monthly <- sc %>%
  filter(!is.na(order_date), !is.na(order_value_inr)) %>%
  mutate(
    order_month = floor_date(as.Date(order_date), "month")
  ) %>%
  group_by(order_month) %>%
  summarise(
    revenue_inr = sum(order_value_inr, na.rm = TRUE),
    orders = n_distinct(order_id),
    .groups = "drop"
  )

p4 <- ggplot(monthly, aes(
  x = order_month,
  y = revenue_inr
)) +
  geom_line(linewidth = 0.8, color = "steelblue") +
  geom_point() +
  labs(
    title = "Monthly Revenue Trend",
    x = "Order Month",
    y = "Revenue (INR)"
  ) +
  theme_minimal()

print(p4)

ggsave(
  "outputs/r_plots/04_monthly_revenue.png",
  p4, width = 9, height = 5, dpi = 300
)

write_csv(
  monthly,
  "outputs/model/monthly_revenue_analysis.csv"
)


# ============================================================================
# 5. Numeric correlation heatmap (Correlation Analysis of Numerical Variables)
# ============================================================================

numeric_data <- delivered %>%
  select(where(is.numeric)) %>%
  select(where(~ sum(!is.na(.x)) > 1)) %>%
  select(where(~ sd(.x, na.rm = TRUE) > 0))

if (ncol(numeric_data) >= 2) {
  
  corr <- cor(
    numeric_data,
    use = "pairwise.complete.obs"
  )
  
  corrplot(
    corr,
    method = "color",
    type = "upper",
    addCoef.col = "black",
    tl.cex = 0.7,
    number.cex = 0.6,
    title = "Numeric Variables Correlation Heatmap",
    mar = c(0, 0, 2, 0)
  )
  
  png(
    "outputs/r_plots/05_numeric_correlation.png",
    width = 1200,
    height = 1000,
    res = 140
  )
  
  corrplot(
    corr,
    method = "color",
    type = "upper",
    addCoef.col = "black",
    tl.cex = 0.7,
    number.cex = 0.6,
    title = "Numeric Variables Correlation Heatmap",
    mar = c(0, 0, 2, 0)
  )
  
  dev.off()
}

numeric_data <- delivered %>%
  select(where(is.numeric))

print(names(numeric_data))
print(ncol(numeric_data))


# =====================================================================
# 6. Inventory stockout rate by category, if exported
#Inventory Stockout Rate Analysis by Product Category
# =====================================================================

if (file.exists(inventory_file)) {
  
  inv <- read_csv(
    inventory_file,
    show_col_types = FALSE
  ) %>%
    clean_names()
  
  inv_summary <- inv %>%
    group_by(category) %>%
    summarise(
      records = n(),
      stockouts = sum(stockout_flag, na.rm = TRUE),
      stockout_rate_pct = 100 * mean(stockout_flag, na.rm = TRUE),
      .groups = "drop"
    )
  
  p6 <- ggplot(
    inv_summary,
    aes(
      x = reorder(category, stockout_rate_pct),
      y = stockout_rate_pct
    )
  ) +
    geom_col(fill = "firebrick") +
    coord_flip() +
    labs(
      title = "Inventory Stockout Rate by Category",
      x = "Product Category",
      y = "Stockout Rate (%)"
    ) +
    theme_minimal()
  
  print(p6)
  
  ggsave(
    "outputs/r_plots/06_stockout_by_category.png",
    p6, width = 9, height = 5, dpi = 300
  )
  
  write_csv(
    inv_summary,
    "outputs/model/inventory_category_summary.csv"
  )
}


# =====================================================================
# Export delivered shipment dataset
# =====================================================================

output_file <- file.path(
  output_dir,
  "delivered_modeling_data.csv"
)
write_csv(delivered, output_file)


# =====================================================================
# Verify file creation
# =====================================================================

if (file.exists(output_file)) {
  message("SUCCESS: Delivered modeling dataset exported successfully!")
  message("File location: ", output_file)
} else {
  stop("Export failed. Please check folder permissions.")
}

message("EDA complete. Review outputs/r_plots and outputs/model.")

