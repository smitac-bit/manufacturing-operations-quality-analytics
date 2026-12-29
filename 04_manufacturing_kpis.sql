/*
PROJECT: Manufacturing Operations & Quality Analytics
FILE: 04_manufacturing_kpis.sql
DATABASE: manufacturing_db

PURPOSE:
Analyse production performance, product quality,
machine efficiency and employee-machine allocation.
*/

USE manufacturing_db;


-- Q1. Machine-wise Production Performance

SELECT
    m.machine_name,
    SUM(po.quantity_produced) AS total_production
FROM production_orders po
JOIN machines m
    ON po.machine_id = m.machine_id
GROUP BY m.machine_id, m.machine_name
ORDER BY total_production DESC;


-- Q2. Machine-wise Defect Rate Analysis

SELECT
    m.machine_name,
    SUM(po.quantity_produced) AS total_produced,
    SUM(po.quantity_defective) AS total_defective,
    ROUND(
        SUM(po.quantity_defective) * 100.0 /
        NULLIF(SUM(po.quantity_produced), 0), 2
    ) AS defect_rate_percentage
FROM production_orders po
JOIN machines m
    ON po.machine_id = m.machine_id
GROUP BY m.machine_id, m.machine_name
ORDER BY defect_rate_percentage DESC;


-- Q3. Overall Manufacturing Quality

SELECT
    SUM(quantity_produced) AS total_production,
    SUM(quantity_defective) AS total_defective,
    ROUND(
        SUM(quantity_defective) * 100.0 /
        NULLIF(SUM(quantity_produced), 0), 2
    ) AS overall_defect_rate
FROM production_orders;


-- Q4. Product-wise Production Value Analysis

SELECT
    p.product_name,
    SUM(po.quantity_produced) AS total_produced,
    p.unit_price,
    SUM(po.quantity_produced * p.unit_price) AS estimated_production_value
FROM production_orders po
JOIN products p
    ON po.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.unit_price
ORDER BY estimated_production_value DESC;


-- Q5. Product-wise Quality Analysis

SELECT
    p.product_name,
    SUM(po.quantity_produced) AS total_produced,
    SUM(po.quantity_defective) AS total_defective,
    ROUND(
        SUM(po.quantity_defective) * 100.0 /
        NULLIF(SUM(po.quantity_produced), 0), 2
    ) AS defect_rate_percentage
FROM production_orders po
JOIN products p
    ON po.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY defect_rate_percentage DESC;


-- Q6. Machine Quality Classification

SELECT
    m.machine_name,
    ROUND(
        SUM(po.quantity_defective) * 100.0 /
        NULLIF(SUM(po.quantity_produced), 0), 2
    ) AS defect_rate_percentage,
    CASE
        WHEN SUM(po.quantity_defective) * 100.0 /
             NULLIF(SUM(po.quantity_produced), 0) > 5
            THEN 'High Defect Rate'
        WHEN SUM(po.quantity_defective) * 100.0 /
             NULLIF(SUM(po.quantity_produced), 0) > 3
            THEN 'Moderate Defect Rate'
        ELSE 'Low Defect Rate'
    END AS quality_status
FROM production_orders po
JOIN machines m
    ON po.machine_id = m.machine_id
GROUP BY m.machine_id, m.machine_name;


-- Q7. Machine Production Efficiency

SELECT
    m.machine_name,
    ROUND(
        (SUM(po.quantity_produced) -
         SUM(po.quantity_defective)) * 100.0 /
         NULLIF(SUM(po.quantity_produced), 0), 2
    ) AS production_efficiency_percentage
FROM production_orders po
JOIN machines m
    ON po.machine_id = m.machine_id
GROUP BY m.machine_id, m.machine_name
ORDER BY production_efficiency_percentage DESC;


-- Q8. Employee and Machine Allocation

SELECT
    e.employee_name,
    e.shift,
    m.machine_name,
    m.location
FROM employees e
JOIN machines m
    ON e.machine_id = m.machine_id
ORDER BY m.machine_name, e.employee_name;