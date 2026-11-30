# Processed Data – Operations & Supply Chain Analytics

## Overview

This folder contains the processed and analytical datasets generated during the Operations & Supply Chain Analytics project.

The original raw datasets are imported into PostgreSQL, cleaned, transformed, and analysed to create these datasets for further analysis using R and Power BI.

## Processed Dataset Files

The following files are available in this folder:

### 1. Supply Chain Analytical Base

[ 1. supply_chain_analytical_base.csv](./1.%20supply_chain_analytical_base.csv)

**Description:**  
The main analytical dataset containing consolidated order, customer, product, and shipment information. It is used for overall supply chain analysis and predictive modelling.

### 2. Inventory Analysis

[ 2. inventory_analysis.csv](./2.%20inventory_analysis.csv)

**Description:**  
Contains inventory-related information used to analyse stock levels, closing stock, stock availability, stockouts, and reorder requirements.

### 3. Supplier Performance

[ 3. supplier_performance.csv](./3.%20supplier_performance.csv)

**Description:**  
Contains supplier and purchase order performance information. It supports supplier evaluation and analysis of procurement and delivery lead times.

### 4. Monthly Revenue Analysis

[ 4, Monthly Revenue Analysis.csv](./4%2C%20Monthly%20Revenue%20Analysis.csv)

**Description:**  
Contains monthly revenue analysis used to identify revenue trends and evaluate sales performance over time.

## Data Processing Workflow

1. Import the original CSV files into PostgreSQL.
2. Perform data cleaning and validation.
3. Create analytical SQL views and queries.
4. Export processed datasets into CSV format.
5. Use the processed datasets for R analysis and Power BI dashboard development.

## Technologies Used

- **PostgreSQL:** Data cleaning, transformation, SQL queries, and analytical views.
- **R:** Exploratory data analysis and predictive modelling.
- **Power BI:** Interactive dashboards and business intelligence.

## Important Notes

- The original source datasets are maintained separately in the `Raw Data` folder.
- Processed datasets are generated from SQL analysis and transformations.
- Original raw data should remain unchanged.
- These files are intended for academic analysis and reporting.
- Dataset sharing must comply with applicable permissions and privacy requirements.



