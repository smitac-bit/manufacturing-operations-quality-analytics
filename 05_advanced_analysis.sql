/*
PROJECT: Manufacturing Operations & Quality Analytics
FILE: 05_advanced_analysis.sql
DATABASE: manufacturing_db

PURPOSE:
Perform advanced production analysis using date functions,
subqueries and window functions.
*/

USE manufacturing_db;


-- Q1. Daily Production Analysis

SELECT
    order_date,
    SUM(quantity_produced) AS daily_production,
    SUM(quantity_defective) AS daily_defective
FROM production_orders
GROUP BY order_date
ORDER BY order_date;


-- Q2. Monthly Production Analysis

SELECT
    YEAR(order_date) AS production_year,
    MONTH(order_date) AS production_month,
    SUM(quantity_produced) AS total_production
FROM production_orders
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY production_year, production_month;


-- Q3. Production Orders Above Average Quantity

SELECT
    order_id,
    order_date,
    quantity_produced
FROM production_orders
WHERE quantity_produced > (
    SELECT AVG(quantity_produced)
    FROM production_orders
)
ORDER BY quantity_produced DESC;


-- Q4. Rank Machines Based on Production Volume

SELECT
    m.machine_name,
    SUM(po.quantity_produced) AS total_production,
    RANK() OVER (
        ORDER BY SUM(po.quantity_produced) DESC
    ) AS production_rank
FROM production_orders po
JOIN machines m
    ON po.machine_id = m.machine_id
GROUP BY m.machine_id, m.machine_name;


-- Q5. Rank Production Orders Within Each Machine

SELECT
    machine_id,
    order_id,
    quantity_produced,
    RANK() OVER (
        PARTITION BY machine_id
        ORDER BY quantity_produced DESC
    ) AS machine_production_rank
FROM production_orders;


-- Q6. Compare Each Order Against Overall Production

SELECT
    order_id,
    quantity_produced,
    SUM(quantity_produced) OVER () AS overall_production,
    ROUND(
        quantity_produced * 100.0 /
        NULLIF(SUM(quantity_produced) OVER (), 0), 2
    ) AS contribution_percentage
FROM production_orders
ORDER BY quantity_produced DESC;


-- Q7. Identify Production Orders With High Defect Rates

SELECT
    order_id,
    quantity_produced,
    quantity_defective,
    ROUND(
        quantity_defective * 100.0 /
        NULLIF(quantity_produced, 0), 2
    ) AS defect_rate_percentage
FROM production_orders
WHERE quantity_defective * 100.0 /
      NULLIF(quantity_produced, 0) > 5
ORDER BY defect_rate_percentage DESC;