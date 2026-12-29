USE manufacturing_db;

-- 1. Display all machines
SELECT *
FROM machines;

-- 2. Display all products
SELECT *
FROM products;

-- 3. Display all production orders
SELECT *
FROM production_orders;

-- 4. Find production orders with more than 450 units produced
SELECT *
FROM production_orders
WHERE quantity_produced > 450;

-- 5. Display production orders from highest to lowest production
SELECT *
FROM production_orders
ORDER BY quantity_produced DESC;

-- 6. Display the top 3 production orders by quantity
SELECT *
FROM production_orders
ORDER BY quantity_produced DESC
LIMIT 3;

-- 7. Count total production orders
SELECT COUNT(*) AS total_orders
FROM production_orders;

-- 8. Calculate total units produced
SELECT SUM(quantity_produced) AS total_production
FROM production_orders;

-- 9. Calculate average production per order
SELECT AVG(quantity_produced) AS average_production
FROM production_orders;

-- 10. Find maximum and minimum production
SELECT
    MAX(quantity_produced) AS maximum_production,
    MIN(quantity_produced) AS minimum_production
FROM production_orders;

-- 11. Calculate total defective units
SELECT SUM(quantity_defective) AS total_defective
FROM production_orders;