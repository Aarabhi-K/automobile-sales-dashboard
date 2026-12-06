-- =====================================================
-- PROJECT: AUTOMOBILE SALES ANALYSIS
-- AUTHOR: Arabhi Kothamangalath Mana
-- TOOLS: MySQL, Tableau, Excel
-- =====================================================


-- =====================================================
-- 1. DATABASE CREATION
-- =====================================================

CREATE DATABASE IF NOT EXISTS automobile_sales;

USE automobile_sales;


-- =====================================================
-- 2. DATA EXPLORATION
-- =====================================================

-- View sample records

SELECT *
FROM car_sales
LIMIT 10;


-- Check column names and data types

DESCRIBE car_sales;


-- Count total records

SELECT COUNT(*) AS total_records
FROM car_sales;


-- Count total columns

SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'automobile_sales'
AND table_name = 'car_sales';


-- =====================================================
-- 3. DATA QUALITY CHECKS
-- =====================================================

-- Check duplicate car IDs

SELECT
    `Car id`,
    COUNT(*) AS record_count
FROM car_sales
GROUP BY `Car id`
HAVING COUNT(*) > 1;


-- Check missing values

SELECT
    SUM(CASE WHEN `Car id` IS NULL
        OR TRIM(`Car id`) = ''
        THEN 1 ELSE 0 END) AS missing_car_id,

    SUM(CASE WHEN `Date` IS NULL
        OR TRIM(`Date`) = ''
        THEN 1 ELSE 0 END) AS missing_date,

    SUM(CASE WHEN Company IS NULL
        OR TRIM(Company) = ''
        THEN 1 ELSE 0 END) AS missing_company,

    SUM(CASE WHEN Model IS NULL
        OR TRIM(Model) = ''
        THEN 1 ELSE 0 END) AS missing_model,

    SUM(CASE WHEN `Price ($)` IS NULL
        THEN 1 ELSE 0 END) AS missing_price,

    SUM(CASE WHEN `Annual Income` IS NULL
        THEN 1 ELSE 0 END) AS missing_income

FROM car_sales;


-- Check invalid selling prices

SELECT *
FROM car_sales
WHERE `Price ($)` <= 0;


-- Check invalid annual income

SELECT *
FROM car_sales
WHERE `Annual Income` <= 0;


-- Check price distribution

SELECT
    MIN(`Price ($)`) AS minimum_price,
    MAX(`Price ($)`) AS maximum_price,
    ROUND(AVG(`Price ($)`), 2) AS average_price
FROM car_sales;


-- =====================================================
-- 4. DATA CLEANING AND TRANSFORMATION
-- =====================================================

-- Convert text dates into MySQL date format

SELECT
    `Date` AS original_date,
    STR_TO_DATE(`Date`, '%m/%d/%Y') AS converted_date
FROM car_sales
LIMIT 10;


-- Create a cleaned analytical view
-- Exclude personal identifiers such as names and phones.
-- Confirm Dealer Region column name before execution.

CREATE OR REPLACE VIEW car_sales_clean AS

SELECT
    TRIM(`Car id`) AS car_id,
    STR_TO_DATE(`Date`, '%m/%d/%Y') AS sales_date,
    TRIM(Company) AS company,
    TRIM(Model) AS model,
    TRIM(`Body Style`) AS body_style,
    TRIM(Color) AS color,
    TRIM(Engine) AS engine,
    TRIM(Transmission) AS transmission,
    TRIM(Gender) AS gender,
    `Annual Income` AS annual_income,
    `Price ($)` AS selling_price,
    TRIM(`Dealer Region`) AS dealer_region

FROM car_sales

WHERE `Car id` IS NOT NULL
AND TRIM(`Car id`) <> ''
AND STR_TO_DATE(`Date`, '%m/%d/%Y') IS NOT NULL
AND `Price ($)` > 0;


-- Validate cleaned records

SELECT COUNT(*) AS cleaned_records
FROM car_sales_clean;


-- Compare original and cleaned record counts

SELECT
    (SELECT COUNT(*) FROM car_sales)
        AS original_records,

    (SELECT COUNT(*) FROM car_sales_clean)
        AS cleaned_records,

    (SELECT COUNT(*) FROM car_sales) -
    (SELECT COUNT(*) FROM car_sales_clean)
        AS excluded_records;


-- Check duplicate IDs after cleaning
-- Investigate duplicates before proceeding to KPIs.

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT car_id) AS unique_car_ids,
    COUNT(*) - COUNT(DISTINCT car_id)
        AS additional_records
FROM car_sales_clean;


-- Check date range

SELECT
    MIN(sales_date) AS first_sales_date,
    MAX(sales_date) AS last_sales_date
FROM car_sales_clean;


-- =====================================================
-- 5. KEY PERFORMANCE INDICATORS
-- =====================================================

-- Q1. What is the total sales revenue?

SELECT
    ROUND(SUM(selling_price), 2) AS total_revenue
FROM car_sales_clean;


-- Q2. How many cars were sold?

SELECT
    COUNT(DISTINCT car_id) AS total_cars_sold
FROM car_sales_clean;


-- Q3. What is the average selling price?

SELECT
    ROUND(AVG(selling_price), 2) AS average_price
FROM car_sales_clean;


-- Combined KPI summary

SELECT
    ROUND(SUM(selling_price), 2) AS total_revenue,
    COUNT(DISTINCT car_id) AS total_cars_sold,
    ROUND(AVG(selling_price), 2) AS average_price,
    MIN(selling_price) AS minimum_price,
    MAX(selling_price) AS maximum_price
FROM car_sales_clean;


-- =====================================================
-- 6. SALES TREND ANALYSIS
-- =====================================================

-- Q4. What is the annual sales performance?

SELECT
    YEAR(sales_date) AS sales_year,
    ROUND(SUM(selling_price), 2) AS revenue,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(AVG(selling_price), 2) AS average_price
FROM car_sales_clean
GROUP BY sales_year
ORDER BY sales_year;


-- Q5. What is the monthly sales trend?

SELECT
    DATE_FORMAT(sales_date, '%Y-%m') AS sales_month,
    ROUND(SUM(selling_price), 2) AS revenue,
    COUNT(DISTINCT car_id) AS cars_sold
FROM car_sales_clean
GROUP BY sales_month
ORDER BY sales_month;


-- Q6. What is the weekly sales trend?
-- Weeks begin on Monday.

SELECT
    DATE_SUB(
        sales_date,
        INTERVAL WEEKDAY(sales_date) DAY
    ) AS week_start,
    ROUND(SUM(selling_price), 2) AS revenue,
    COUNT(DISTINCT car_id) AS cars_sold
FROM car_sales_clean
GROUP BY week_start
ORDER BY week_start;


-- Q7. Which month generated the highest revenue?

SELECT
    DATE_FORMAT(sales_date, '%Y-%m') AS sales_month,
    ROUND(SUM(selling_price), 2) AS revenue
FROM car_sales_clean
GROUP BY sales_month
ORDER BY revenue DESC
LIMIT 1;


-- Q8. What is the quarterly sales performance?

SELECT
    YEAR(sales_date) AS sales_year,
    QUARTER(sales_date) AS sales_quarter,
    ROUND(SUM(selling_price), 2) AS revenue,
    COUNT(DISTINCT car_id) AS cars_sold
FROM car_sales_clean
GROUP BY sales_year, sales_quarter
ORDER BY sales_year, sales_quarter;


-- =====================================================
-- 7. COMPANY AND VEHICLE ANALYSIS
-- =====================================================

-- Q9. Which companies generate the highest revenue?

SELECT
    company,
    ROUND(SUM(selling_price), 2) AS revenue,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(AVG(selling_price), 2) AS average_price
FROM car_sales_clean
GROUP BY company
ORDER BY revenue DESC;


-- Q10. What are the top 10 models by revenue?

SELECT
    company,
    model,
    ROUND(SUM(selling_price), 2) AS revenue,
    COUNT(DISTINCT car_id) AS cars_sold
FROM car_sales_clean
GROUP BY company, model
ORDER BY revenue DESC
LIMIT 10;


-- Q11. Which body style is most popular?

SELECT
    body_style,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(SUM(selling_price), 2) AS revenue,
    ROUND(AVG(selling_price), 2) AS average_price
FROM car_sales_clean
GROUP BY body_style
ORDER BY cars_sold DESC;


-- Q12. Which car color has the highest demand?

SELECT
    color,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(SUM(selling_price), 2) AS revenue
FROM car_sales_clean
GROUP BY color
ORDER BY cars_sold DESC;


-- Q13. Which transmission type is most popular?

SELECT
    transmission,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(SUM(selling_price), 2) AS revenue
FROM car_sales_clean
GROUP BY transmission
ORDER BY cars_sold DESC;


-- Q14. Which engine type is most popular?

SELECT
    engine,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(AVG(selling_price), 2) AS average_price
FROM car_sales_clean
GROUP BY engine
ORDER BY cars_sold DESC;


-- Q15. Which company has the highest average price?

SELECT
    company,
    ROUND(AVG(selling_price), 2) AS average_price,
    COUNT(DISTINCT car_id) AS cars_sold
FROM car_sales_clean
GROUP BY company
ORDER BY average_price DESC;


-- =====================================================
-- 8. REGIONAL SALES ANALYSIS
-- =====================================================

-- Q16. Which dealer region generates the most revenue?

SELECT
    dealer_region,
    ROUND(SUM(selling_price), 2) AS revenue,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(AVG(selling_price), 2) AS average_price
FROM car_sales_clean
GROUP BY dealer_region
ORDER BY revenue DESC;


-- Q17. Which body styles are popular in each region?

SELECT
    dealer_region,
    body_style,
    COUNT(DISTINCT car_id) AS cars_sold
FROM car_sales_clean
GROUP BY dealer_region, body_style
ORDER BY dealer_region, cars_sold DESC;


-- =====================================================
-- 9. CUSTOMER DEMOGRAPHIC ANALYSIS
-- =====================================================

-- Q18. What are the purchasing patterns by gender?

SELECT
    gender,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(SUM(selling_price), 2) AS revenue,
    ROUND(AVG(selling_price), 2) AS average_price
FROM car_sales_clean
GROUP BY gender
ORDER BY revenue DESC;


-- Q19. How does spending vary by income group?
-- Income brackets are illustrative analytical segments.

WITH customer_segments AS (

    SELECT
        car_id,
        selling_price,

        CASE
            WHEN annual_income < 50000
                THEN 'Under 50K'
            WHEN annual_income < 100000
                THEN '50K - 100K'
            WHEN annual_income < 200000
                THEN '100K - 200K'
            ELSE '200K and Above'
        END AS income_group

    FROM car_sales_clean
    WHERE annual_income > 0
)

SELECT
    income_group,
    COUNT(DISTINCT car_id) AS cars_sold,
    ROUND(AVG(selling_price), 2) AS average_price,
    ROUND(SUM(selling_price), 2) AS revenue
FROM customer_segments
GROUP BY income_group
ORDER BY average_price DESC;


-- =====================================================
-- 10. ADVANCED SQL ANALYSIS
-- Requires MySQL 8.0 or later
-- =====================================================

-- Q20. What is the year-over-year revenue growth?
-- Verify comparable annual coverage before interpretation.

WITH yearly_sales AS (

    SELECT
        YEAR(sales_date) AS sales_year,
        SUM(selling_price) AS revenue
    FROM car_sales_clean
    GROUP BY sales_year

),

previous_sales AS (

    SELECT
        sales_year,
        revenue,

        LAG(sales_year) OVER (
            ORDER BY sales_year
        ) AS previous_year,

        LAG(revenue) OVER (
            ORDER BY sales_year
        ) AS previous_year_revenue

    FROM yearly_sales
)

SELECT
    sales_year,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_year_revenue, 2)
        AS previous_year_revenue,

    CASE
        WHEN sales_year = previous_year + 1
        THEN ROUND(
            (revenue - previous_year_revenue)
            / NULLIF(previous_year_revenue, 0) * 100,
            2
        )
    END AS yoy_growth_pct

FROM previous_sales
ORDER BY sales_year;


-- Q21. What is the month-over-month revenue growth?

WITH monthly_sales AS (

    SELECT
        CAST(
            DATE_FORMAT(sales_date, '%Y-%m-01')
            AS DATE
        ) AS sales_month,

        SUM(selling_price) AS revenue

    FROM car_sales_clean
    GROUP BY sales_month

),

previous_sales AS (

    SELECT
        sales_month,
        revenue,

        LAG(sales_month) OVER (
            ORDER BY sales_month
        ) AS previous_month,

        LAG(revenue) OVER (
            ORDER BY sales_month
        ) AS previous_month_revenue

    FROM monthly_sales
)

SELECT
    sales_month,
    ROUND(revenue, 2) AS revenue,
    ROUND(previous_month_revenue, 2)
        AS previous_month_revenue,

    CASE
        WHEN TIMESTAMPDIFF(
            MONTH, previous_month, sales_month
        ) = 1
        THEN ROUND(
            (revenue - previous_month_revenue)
            / NULLIF(previous_month_revenue, 0) * 100,
            2
        )
    END AS mom_growth_pct

FROM previous_sales
ORDER BY sales_month;


-- Q22. What percentage of total revenue
-- does each company contribute?

SELECT
    company,
    ROUND(SUM(selling_price), 2) AS revenue,

    ROUND(
        SUM(selling_price) /
        NULLIF(SUM(SUM(selling_price)) OVER (), 0)
        * 100,
        2
    ) AS revenue_contribution_pct

FROM car_sales_clean
GROUP BY company
ORDER BY revenue DESC;


-- Q23. Rank companies by total revenue

WITH company_sales AS (

    SELECT
        company,
        SUM(selling_price) AS revenue
    FROM car_sales_clean
    GROUP BY company

)

SELECT
    company,
    ROUND(revenue, 2) AS revenue,

    DENSE_RANK() OVER (
        ORDER BY revenue DESC
    ) AS company_rank

FROM company_sales
ORDER BY company_rank;


-- Q24. What are the top three models
-- within each company?

WITH model_sales AS (

    SELECT
        company,
        model,
        SUM(selling_price) AS revenue
    FROM car_sales_clean
    GROUP BY company, model

),

ranked_models AS (

    SELECT
        company,
        model,
        revenue,

        DENSE_RANK() OVER (
            PARTITION BY company
            ORDER BY revenue DESC
        ) AS model_rank

    FROM model_sales
)

SELECT
    company,
    model,
    ROUND(revenue, 2) AS revenue,
    model_rank

FROM ranked_models
WHERE model_rank <= 3
ORDER BY company, model_rank;


-- Q25. What is the cumulative monthly revenue?

WITH monthly_sales AS (

    SELECT
        DATE_FORMAT(sales_date, '%Y-%m') AS sales_month,
        SUM(selling_price) AS revenue
    FROM car_sales_clean
    GROUP BY sales_month

)

SELECT
    sales_month,
    ROUND(revenue, 2) AS monthly_revenue,

    ROUND(
        SUM(revenue) OVER (
            ORDER BY sales_month
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ),
        2
    ) AS cumulative_revenue

FROM monthly_sales
ORDER BY sales_month;


-- =====================================================
-- 11. YTD PERFORMANCE ANALYSIS
-- =====================================================

-- Use the latest dataset date as the reporting date.

SET @report_date = (
    SELECT MAX(sales_date)
    FROM car_sales_clean
);

SET @current_year_start = MAKEDATE(
    YEAR(@report_date), 1
);

SET @previous_year_start = DATE_SUB(
    @current_year_start, INTERVAL 1 YEAR
);

SET @previous_year_end = DATE_SUB(
    @report_date, INTERVAL 1 YEAR
);


-- Q26. Compare current YTD and previous YTD performance

WITH ytd_metrics AS (

    SELECT

        SUM(CASE
            WHEN sales_date BETWEEN
                @current_year_start AND @report_date
            THEN selling_price
            ELSE 0
        END) AS current_ytd_revenue,

        SUM(CASE
            WHEN sales_date BETWEEN
                @previous_year_start
                AND @previous_year_end
            THEN selling_price
            ELSE 0
        END) AS previous_ytd_revenue,

        COUNT(DISTINCT CASE
            WHEN sales_date BETWEEN
                @current_year_start AND @report_date
            THEN car_id
        END) AS current_ytd_cars_sold,

        COUNT(DISTINCT CASE
            WHEN sales_date BETWEEN
                @previous_year_start
                AND @previous_year_end
            THEN car_id
        END) AS previous_ytd_cars_sold,

        AVG(CASE
            WHEN sales_date BETWEEN
                @current_year_start AND @report_date
            THEN selling_price
        END) AS current_ytd_average_price,

        AVG(CASE
            WHEN sales_date BETWEEN
                @previous_year_start
                AND @previous_year_end
            THEN selling_price
        END) AS previous_ytd_average_price

    FROM car_sales_clean
)

SELECT
    @report_date AS reporting_date,

    ROUND(current_ytd_revenue, 2)
        AS current_ytd_revenue,

    ROUND(previous_ytd_revenue, 2)
        AS previous_ytd_revenue,

    ROUND(
        (current_ytd_revenue - previous_ytd_revenue)
        / NULLIF(previous_ytd_revenue, 0) * 100,
        2
    ) AS revenue_growth_pct,

    current_ytd_cars_sold,
    previous_ytd_cars_sold,

    ROUND(
        (current_ytd_cars_sold - previous_ytd_cars_sold)
        / NULLIF(previous_ytd_cars_sold, 0) * 100,
        2
    ) AS sales_volume_growth_pct,

    ROUND(current_ytd_average_price, 2)
        AS current_ytd_average_price,

    ROUND(previous_ytd_average_price, 2)
        AS previous_ytd_average_price,

    ROUND(
        (current_ytd_average_price -
         previous_ytd_average_price)
        / NULLIF(previous_ytd_average_price, 0) * 100,
        2
    ) AS average_price_growth_pct

FROM ytd_metrics;


-- =====================================================
-- END OF PROJECT
-- =====================================================
