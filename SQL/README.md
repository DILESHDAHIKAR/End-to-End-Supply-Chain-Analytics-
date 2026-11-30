# SQL – PostgreSQL Database & Supply Chain Analysis

## Project Overview

This folder contains the SQL scripts developed for the **End-to-End Operations & Supply Chain Analytics** project.

PostgreSQL is used for database creation, data preparation, cleaning, transformation, and analytical queries. The scripts support further analysis using R and Power BI.

## SQL Files

### 1. Database Schema Setup

[01. Database_schema_setup.sql](./01%20.%20Database_schema_setup.sql)

**Purpose:**
- Create the database tables.
- Define primary keys and foreign key relationships.
- Establish the relational database structure.
- Prepare tables for importing the supply chain datasets.

### 2. Data Cleaning & Views

[02. Data_Cleaning_views.sql](./02.%20Data_Cleaning_views.sql)

**Purpose:**
- Prepare data for analysis.
- Perform data cleaning and transformation.
- Create analytical SQL views.
- Prepare datasets for inventory, supplier, and supply chain analysis.

### 3. Analytical SQL Queries

[03. Analytical_Queries.sql](./03.%20Analytical_Queries.sql)

**Purpose:**
- Analyse order and sales performance.
- Evaluate inventory levels and stock availability.
- Examine supplier performance.
- Analyse shipment and delivery performance.
- Generate business insights using SQL queries.

### 4. Additional SQL Script

[04. Files.sql](./04.%20Files.sql)

**Purpose:**

Contains additional SQL code and supporting database operations for the project. Refer to the script contents for its specific functionality.

## Database Tables

The project uses nine source datasets:

1. Suppliers
2. Customers
3. Warehouses
4. Products
5. Orders
6. Order Items
7. Shipments
8. Inventory
9. Purchase Orders

## Analytical Views

The project prepares the following main analytical views:

- `supply_chain_analytical_base`
- `inventory_analysis`
- `supplier_performance`

These views support data analysis and reporting in R and Power BI.

## Recommended Execution Workflow

1. Execute the database schema setup script.
2. Import the nine original CSV datasets using pgAdmin 4.
3. Execute the data cleaning and views script.
4. Execute the analytical SQL queries.
5. Export the required analytical datasets for R and Power BI.

## Technologies Used

- **PostgreSQL** – Database management and SQL analysis.
- **pgAdmin 4** – PostgreSQL database administration.
- **R** – Exploratory data analysis and predictive modelling.
- **Power BI** – Interactive dashboards and business intelligence.

## Project Folder Structure

```text
SQL/
│
├── 01 . Database_schema_setup.sql
├── 02. Data_Cleaning_views.sql
├── 03. Analytical_Queries.sql
├── 04. Files.sql
└── README.md
```

## Important Notes

- SQL scripts are intended for PostgreSQL.
- Execute scripts in the recommended order.
- Verify that the source tables and CSV data are available before creating analytical views.
- Do not upload database passwords, credentials, or other sensitive information.
- Review the individual scripts before executing them.



