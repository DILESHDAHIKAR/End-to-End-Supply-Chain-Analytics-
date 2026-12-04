# End-to-End Operations & Supply Chain Analytics

An end-to-end data analytics project focused on analysing business operations, sales performance, inventory management, supplier performance, and delivery efficiency using PostgreSQL, R, and Microsoft Power BI.

The project follows a structured analytics workflow, starting from raw dataset preparation and SQL-based data cleaning to exploratory data analysis, predictive modelling, and interactive business intelligence dashboards.

---

## 1. Project Overview

Supply chain management involves coordinating multiple business activities, including purchasing, inventory management, order processing, supplier coordination, and product delivery.

Organisations need accurate and timely information to monitor these activities, identify operational problems, and improve business performance.

This project analyses a supply chain dataset to understand business performance and identify operational patterns using data analytics techniques.

The project combines SQL-based data management, statistical analysis, predictive modelling, and interactive visualisation to transform raw operational data into meaningful business insights.

## 2. Project Objectives

The major objectives of this project are:

- Analyse overall sales and revenue performance.
- Understand customer orders and purchasing patterns.
- Evaluate inventory availability and stock management.
- Identify products with stock shortages and below-reorder levels.
- Analyse supplier performance and purchase order activities.
- Evaluate delivery lead times and delivery delays.
- Compare delivery performance across different carriers and regions.
- Perform exploratory data analysis to identify distributions, outliers, and correlations.
- Develop a predictive model to estimate delivery lead time.
- Build an interactive Power BI dashboard for business performance monitoring.
- Generate actionable insights to support data-driven decision-making.

## 3. Project Workflow

The project follows an end-to-end data analytics workflow.

1. **Data Collection:** Understand and organise the original supply chain datasets.
2. **Database Preparation:** Create PostgreSQL database tables and establish relationships.
3. **Data Cleaning:** Handle missing values, data types, date formats, and inconsistent records.
4. **SQL Analysis:** Develop analytical queries and create reporting views.
5. **Data Processing:** Export cleaned and analytical datasets for further analysis.
6. **Exploratory Data Analysis:** Analyse distributions, outliers, trends, and correlations using R.
7. **Predictive Modelling:** Develop a multiple linear regression model to predict delivery lead time.
8. **Data Visualisation:** Generate analytical plots and model evaluation outputs.
9. **Power BI Development:** Create an interactive dashboard containing four analytical pages.
10. **Business Insights:** Interpret the results to understand operational performance and improvement opportunities.

## 4. Repository Structure

The repository is organised into the following folders:

```text
End-to-End-Supply-Chain-Analytics/
│
├── Assets/
│   ├── PowerBI_dashboard_previews/
│   ├── r_model_plots/
│   ├── sql_output/
│   └── README.md
│
├── Data/
│   ├── Raw Data/
│   │   ├── suppliers.csv
│   │   ├── customers.csv
│   │   ├── warehouses.csv
│   │   ├── products.csv
│   │   ├── orders.csv
│   │   ├── order_items.csv
│   │   ├── shipments.csv
│   │   ├── inventory.csv
│   │   ├── purchase_orders.csv
│   │   ├── Data_dictionary.md
│   │   └── README.md
│   │
│   ├── processed/
│   │   ├── supply_chain_analytical_base.csv
│   │   ├── inventory_analysis.csv
│   │   ├── supplier_performance.csv
│   │   ├── Monthly Revenue Analysis.csv
│   │   └── README.md
│   │
│   └── README.md
│
├── R_Scripts/
│   ├── data_processed/
│   ├── outputs/
│   ├── r_plots/
│   └── README.md
│
├── SQL/
│   ├── 01. Database_schema_setup.sql
│   ├── 02. Data_Cleaning_views.sql
│   ├── 03. Analytical_Queries.sql
│   ├── 04. Files.sql
│   └── README.md
│
├── power_bi/
│   ├── supply_chain_analytic.pbix
│   ├── Supply_Chain_Analytics.pdf
│   └── README.md
│
└── README.md
```

*Note: The structure above presents the main project organisation. Refer to the individual folders for their complete file listings.*

## 5. Dataset Description

The project uses nine CSV datasets representing different areas of supply chain operations.

| Dataset | Description |
|---|---|
| suppliers.csv | Supplier information and related details |
| customers.csv | Customer information |
| warehouses.csv | Warehouse information |
| products.csv | Product details and supplier relationships |
| orders.csv | Customer order transactions |
| order_items.csv | Individual products and quantities within orders |
| shipments.csv | Shipment and delivery information |
| inventory.csv | Product inventory and stock information |
| purchase_orders.csv | Purchase order and supplier procurement information |

The dataset contains approximately 253,275 records across the nine source tables.

The data is organised into related tables to support integrated sales, inventory, supplier, and delivery analysis.

## 6. SQL – Database Management and Analysis

The SQL folder contains PostgreSQL scripts used to create the database structure, clean the source data, and perform analytical queries.

### SQL Script 1: Database Schema Setup

**File:** `01. Database_schema_setup.sql`

This script prepares the PostgreSQL database and creates the required tables for the supply chain datasets.

Key activities:

- Create database tables.
- Define primary keys and foreign keys.
- Establish relationships between tables.
- Define appropriate data types.
- Prepare the database for CSV data import.

### SQL Script 2: Data Cleaning Views

**File:** `02. Data_Cleaning_views.sql`

This script prepares cleaned datasets for analytical use.

Key activities:

- Handle missing and inconsistent values.
- Convert date and numeric fields into appropriate formats.
- Standardise selected text values.
- Calculate delivery lead time.
- Calculate delivery delay.
- Prepare clean analytical views.

### SQL Script 3: Analytical Queries

**File:** `03. Analytical_Queries.sql`

This script contains SQL queries designed to examine supply chain performance.

Key analytical areas:

- Sales and revenue analysis.
- Order analysis.
- Inventory analysis.
- Supplier performance.
- Purchase order analysis.
- Shipment and delivery analysis.
- Operational performance metrics.

### SQL Script 4: File and Export Operations

**File:** `04. Files.sql`

Contains supporting SQL file and export-related operations included in the project.

### Main Analytical Views

The SQL workflow prepares the following analytical datasets:

| Analytical View | Purpose |
|---|---|
| supply_chain_analytical_base | Integrated order, sales, and shipment analysis |
| inventory_analysis | Product and warehouse inventory analysis |
| supplier_performance | Supplier and purchase order performance analysis |

## 7. R – Exploratory Data Analysis and Predictive Modelling

The R_Scripts folder contains the RStudio analysis files, processed modelling datasets, graphical outputs, and analytical results.

### A. Exploratory Data Analysis (EDA)

Exploratory Data Analysis is performed to understand the structure, quality, and characteristics of the supply chain data.

Key analytical activities:

- Dataset structure and summary statistics.
- Missing-value analysis.
- Data distribution analysis.
- Identification of potential outliers.
- Numerical feature correlation analysis.
- Revenue trend analysis.
- Delivery lead-time analysis.
- Inventory and stockout analysis.

### B. Data Visualisation

R-generated plots are used to communicate important findings.

The visualisations include:

1. Delivery lead-time distribution.
2. Delivery delay by carrier.
3. Lead time by region.
4. Monthly revenue trends.
5. Numeric feature correlation.
6. Stockout by product category.
7. Actual vs. predicted delivery lead time.
8. Prediction error analysis.

### C. Predictive Modelling – Multiple Linear Regression

A multiple linear regression model is developed to predict delivery lead time.

**Model objective:** Predict the expected number of days required to deliver an order.

**Target variable:**

- `lead_time_days`

**Predictor variables:**

- Carrier
- Order region
- Order priority
- Order channel
- Order value
- Total units
- Order month

**Model development process:**

1. Prepare the modelling dataset.
2. Select relevant predictor variables.
3. Handle missing values and prepare categorical variables.
4. Divide the dataset into training and testing sets using an 80:20 split.
5. Train the multiple linear regression model.
6. Generate delivery lead-time predictions.
7. Evaluate model performance.

**Model evaluation metrics:**

- R-squared (R²)
- Root Mean Squared Error (RMSE)
- Mean Absolute Error (MAE)

The evaluation metrics help measure how effectively the model estimates delivery lead time.

### D. R Analysis Outputs

The R workflow generates processed modelling datasets and analytical outputs, including:

- `delivered_modeling_data.csv`
- `delivery_predictions.csv`
- `data_quality_report.csv`
- `eda_summary.txt`
- `inventory_category_summary.csv`
- `monthly_revenue_analysis.csv`
- `regression_coefficients.csv`
- `regression_metrics.csv`
- `regression_model_summary.txt`

These files support the interpretation and evaluation of the R analysis.

## 8. Power BI – Interactive Dashboard

The Power BI dashboard presents the results of the SQL and R analysis through interactive visualisations, key performance indicators, charts, and analytical summaries.

The dashboard contains four main pages.

### Page 1: Executive Overview

**Objective:** Provide management with a consolidated view of overall business and supply chain performance.

Key performance indicators and analysis:

- Total Revenue
- Total Orders
- Total Units Sold
- Average Order Value
- On-Time Delivery Performance
- Late Delivery Performance
- Overall business performance trends

**Business Insights:**

This page helps management monitor overall performance, understand important business indicators, and identify areas requiring further investigation.

### Page 2: Sales & Order Analysis

**Objective:** Understand sales performance, revenue generation, and customer order patterns.

Key analysis:

- Monthly revenue trends.
- Sales performance across regions.
- Order volume analysis.
- Order priority analysis.
- Order channel analysis.
- Customer purchasing patterns.
- Product and sales performance.

**Business Insights:**

This page helps identify sales trends, understand regional performance, and evaluate order patterns to support business planning.

### Page 3: Inventory Analysis

**Objective:** Monitor inventory availability and identify stock management issues.

Key analysis:

- Opening Stock.
- Stock Received.
- Demand Units.
- Closing Stock.
- Stockout Records.
- Below Reorder Level Records.
- Inventory status.
- Product category analysis.
- Warehouse inventory analysis.

**Business Insights:**

This page helps identify stock shortages, monitor inventory levels, and understand where replenishment may be required.

### Page 4: Supplier & Delivery Performance

**Objective:** Evaluate supplier reliability and delivery efficiency.

Key analysis:

- Total Purchase Orders.
- Supplier Performance.
- Average Actual Lead Time.
- Average Promised Lead Time.
- Delivery Lead Time Analysis.
- Delivery Delay Analysis.
- Carrier Performance.
- On-Time and Late Delivery Performance.

**Business Insights:**

This page helps assess supplier performance, understand delivery delays, and identify opportunities to improve supply chain efficiency.

### Live Power BI Dashboard

[**Open Interactive Power BI Dashboard**](https://app.powerbi.com/groups/me/reports/f454313b-0917-4e11-8793-2e82d6d60916?ctid=83dbbf31-3b45-4adb-92a4-72454b87b208&pbi_source=linkShare)

**Dashboard files:**

- [Power BI Project File (.pbix)](power_bi/supply_chain_analytic.pbix)
- [Dashboard PDF Preview](power_bi/Supply_Chain_Analytics.pdf)
- [Power BI Documentation](power_bi/README.md)

*The live dashboard requires appropriate Power BI access. The PBIX file can be opened using Power BI Desktop.*

## 9. Project Assets and Visual Outputs

The Assets folder contains supporting visual resources generated throughout the project.

| Folder | Contents |
|---|---|
| PowerBI_dashboard_previews | Screenshots and previews of the four Power BI pages |
| r_model_plots | EDA charts and predictive modelling visualisations |
| sql_output | SQL analytical outputs and supporting results |

These resources provide visual evidence of the analysis and make the project easier to review and understand.

[View Project Assets](Assets/)

## 10. Key Analytical Areas

The project covers the following major analytical areas:

| Analytical Area | Main Focus |
|---|---|
| Sales Analytics | Revenue, orders, and regional sales |
| Customer Analytics | Customer orders and purchasing patterns |
| Inventory Analytics | Stock levels, stockouts, and reorder requirements |
| Supplier Analytics | Purchase orders and supplier performance |
| Delivery Analytics | Lead times, delivery delays, and carrier performance |
| Predictive Analytics | Delivery lead-time prediction |
| Business Intelligence | Interactive KPI monitoring and reporting |

## 11. How to Explore the Project

Follow these steps to review the complete project:

1. Start with the `Data/` folder to understand the original and processed datasets.
2. Explore the `SQL/` folder to review database creation, data cleaning, and analytical queries.
3. Review the `R_Scripts/` folder to examine the exploratory analysis and predictive modelling workflow.
4. Explore the `Assets/` folder to view the generated charts, dashboard previews, and supporting outputs.
5. Open the `power_bi/` folder to access the interactive Power BI project file and PDF preview.
6. Review the live Power BI dashboard using the link provided above.

## 12. Project Outcomes

This project demonstrates an integrated approach to supply chain data analytics.

The completed workflow provides:

- A structured PostgreSQL database for supply chain data.
- Cleaned and integrated analytical datasets.
- SQL-based operational and business analysis.
- Exploratory Data Analysis using R.
- A multiple linear regression model for delivery lead-time prediction.
- Model evaluation using R², RMSE, and MAE.
- Analytical visualisations and supporting outputs.
- An interactive four-page Power BI dashboard.

The project demonstrates how data analytics can support the monitoring and evaluation of business operations, inventory management, supplier performance, and delivery efficiency.

## 13. Repository Navigation

Explore the project folders:

- [Assets – Dashboard Previews and Analytical Visuals](Assets/)
- [Data – Raw and Processed Datasets](Data/)
- [R Scripts – EDA and Predictive Modelling](R_Scripts/)
- [SQL – Database Setup, Cleaning and Analysis](SQL/)
- [Power BI – Interactive Dashboard and PDF](power_bi/)

---

**Project Title:** End-to-End Operations & Supply Chain Analytics

**Project Repository:** End-to-End-Supply-Chain-Analytics

**Project Focus:** Data Cleaning, Exploratory Data Analysis, Predictive Modelling, and Business IntelligenceEnd-to-end Operations and Supply Chain Analytics project using PostgreSQL, R, and Power BI. Includes data cleaning, exploratory analysis, predictive modelling, and interactive dashboards.


**Project By:** Dilesh Dahikar
**Programme:** MBA
**Specialisation:** Business Analytics
**Project Type:** Academic Data Analytics Project
