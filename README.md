# Automobile Sales Analysis | SQL & Tableau

## Project Overview

This end-to-end data analytics project analyzes automobile sales performance using MySQL and Tableau to identify revenue trends, vehicle demand, customer purchasing patterns, and regional sales performance.

The project combines data exploration, data quality checks, data transformation, advanced SQL analysis, and interactive dashboard development to support data-driven business decisions.

## Interactive Dashboard

[View Interactive Tableau Dashboard](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana/viz/CarSalesDashboard_17107166896220/Dashboard1)

## Dataset Overview

- Total Records: 23,906
- Original Fields: 16
- Original Data Format: Microsoft Excel
- Exported Data Format: CSV
- Database: MySQL

The dataset includes automobile sales transactions, vehicle characteristics, customer demographics, selling prices, and dealer information.

## Business Objectives

- Evaluate overall automobile sales performance.
- Analyze revenue and sales volume trends.
- Measure year-over-year and month-over-month growth.
- Identify top-performing companies and vehicle models.
- Understand vehicle preferences and purchasing patterns.
- Evaluate regional sales performance.
- Identify potential business growth opportunities.

## Tools & Technologies

- MySQL
- SQL
- Tableau
- Tableau Public
- Microsoft Excel
- CSV

## Project Workflow

### 1. Data Extraction and Import

- Export the underlying dataset from Tableau.
- Resolve CSV encoding issues.
- Create a MySQL database.
- Import the automobile sales dataset.
- Validate the imported record count against Tableau.

### 2. Data Exploration and Quality Checks

- Examine dataset structure and data types.
- Check for missing values.
- Identify duplicate car IDs.
- Investigate invalid selling prices and income values.
- Review numerical distributions.

### 3. Data Cleaning and Transformation

- Convert text-based dates into MySQL date format.
- Standardize column names.
- Remove unnecessary whitespace.
- Apply data quality filters.
- Create a reusable analytical SQL view.
- Exclude direct personal identifiers from the analytical view.

### 4. Exploratory Data Analysis

The SQL analysis covers:

- Total sales revenue
- Total cars sold
- Average selling price
- Annual sales performance
- Monthly and weekly sales trends
- Quarterly sales performance
- Company-wise revenue analysis
- Top-performing vehicle models
- Vehicle body style preferences
- Vehicle color preferences
- Engine and transmission preferences
- Regional sales performance
- Customer demographic analysis
- Income-based purchasing patterns

### 5. Advanced SQL Analysis

- Year-over-year revenue growth
- Month-over-month revenue growth
- Revenue contribution percentages
- Company revenue rankings
- Top three vehicle models within each company
- Cumulative monthly revenue
- Current and previous year-to-date performance comparison

### 6. Tableau Dashboard Development

Developed an interactive dashboard to visualize automobile sales performance and key business metrics.

Dashboard features include:

- YTD total sales
- YTD average selling price
- YTD total cars sold
- Year-over-year growth
- Weekly sales trends
- Sales by vehicle body style
- Sales by vehicle color
- Cars sold by dealer region
- Company-wise sales performance

## SQL Skills Demonstrated

| SQL Concept | Business Application |
| --- | --- |
| SELECT and WHERE | Data exploration and filtering |
| GROUP BY | Sales segmentation |
| HAVING | Duplicate detection |
| SUM, AVG, COUNT | KPI calculations |
| MIN and MAX | Distribution analysis |
| CASE WHEN | Customer segmentation |
| TRIM | Data cleaning |
| STR_TO_DATE | Date transformation |
| CREATE VIEW | Reusable analytical dataset |
| CTEs | Structured analytical queries |
| LAG | Period-over-period growth |
| DENSE_RANK | Company and vehicle ranking |
| PARTITION BY | Group-level analysis |
| Window Functions | Cumulative revenue |
| NULLIF | Division-by-zero prevention |
| SQL Variables | Dynamic YTD reporting |

## Technical Skills Demonstrated

- Data Extraction
- Data Validation
- Data Cleaning and Transformation
- Exploratory Data Analysis
- Business Intelligence
- KPI Development
- Time-Series Analysis
- Revenue Analysis
- Customer Segmentation
- Advanced SQL
- Data Visualization
- Interactive Dashboard Development

## Repository Contents

| File | Description |
| --- | --- |
| automobile_sales_analysis.sql | SQL queries for data exploration, cleaning, KPI calculations, and advanced analysis |
| Car Sales Data.csv | Exported automobile sales dataset |
| Automobile Sales Dashboard.twbx | Packaged Tableau dashboard workbook |
| README.md | Project documentation |

## How to Reproduce the Analysis

1. Download the CSV dataset.
2. Create the automobile_sales database in MySQL.
3. Import the CSV into a table named car_sales.
4. Verify column names and data types.
5. Open automobile_sales_analysis.sql in MySQL Workbench.
6. Execute the SQL queries section by section.
7. Open the Tableau workbook to explore the interactive dashboard.
8. Compare SQL results with Tableau metrics.

Advanced SQL queries require MySQL 8.0 or later.

## Business Applications

This analysis supports:

- Sales performance monitoring
- Revenue growth analysis
- Vehicle demand analysis
- Regional sales strategy
- Customer purchasing behavior analysis
- Inventory planning
- Business performance reporting

## Data Quality and Limitations

- The imported record count matches the Tableau source.
- ASCII encoding was used as an import workaround, which might affect special characters.
- Duplicate records and missing values require validation.
- Growth comparisons require comparable reporting periods.
- Dataset redistribution permissions and privacy must be verified before public sharing.

## Project Links

- [Interactive Tableau Dashboard](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana/viz/CarSalesDashboard_17107166896220/Dashboard1)
- [GitHub Repository](https://github.com/Aarabhi-K/automobile-sales-dashboard)

## Author

Arabhi Kothamangalath Mana

Data Analytics | Business Intelligence | SQL | Tableau

[GitHub Profile](https://github.com/Aarabhi-K) | [Tableau Portfolio](https://public.tableau.com/app/profile/arabhi.kothamangalath.mana)
