/*
PROJECT: Manufacturing Operations & Quality Analytics
FILE: 06_views.sql
DATABASE: manufacturing_db

PURPOSE:
Create reusable views for machine-wise and product-wise
production and quality performance reporting.
*/

USE manufacturing_db;


-- VIEW 1: Machine Production Summary

CREATE OR REPLACE VIEW machine_production_summary AS
SELECT
    m.machine_id,
    m.machine_name,
    SUM(po.quantity_produced) AS total_produced,
    SUM(po.quantity_defective) AS total_defective,
    ROUND(
        SUM(po.quantity_defective) * 100.0 /
        NULLIF(SUM(po.quantity_produced), 0), 2
    ) AS defect_rate_percentage
FROM machines m
JOIN production_orders po
    ON m.machine_id = po.machine_id
GROUP BY m.machine_id, m.machine_name;


-- VIEW 2: Product Production Summary

CREATE OR REPLACE VIEW product_production_summary AS
SELECT
    p.product_id,
    p.product_name,
    SUM(po.quantity_produced) AS total_produced,
    SUM(po.quantity_defective) AS total_defective,
    ROUND(
        SUM(po.quantity_defective) * 100.0 /
        NULLIF(SUM(po.quantity_produced), 0), 2
    ) AS defect_rate_percentage
FROM products p
JOIN production_orders po
    ON p.product_id = po.product_id
GROUP BY p.product_id, p.product_name;


-- VIEW 3: Machine Quality Classification

CREATE OR REPLACE VIEW machine_quality_performance AS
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
FROM machines m
JOIN production_orders po
    ON m.machine_id = po.machine_id
GROUP BY m.machine_id, m.machine_name;


-- Verify the views

SELECT * FROM machine_production_summary;
SELECT * FROM product_production_summary;
SELECT * FROM machine_quality_performance;