# Manufacturing Operations & Quality Analytics

## Project Overview

This project uses MySQL to analyse manufacturing operations, production performance, and product quality.

The objective is to explore how SQL can support data-driven decision-making in a manufacturing environment through production analysis, defect tracking, machine performance evaluation, and employee-machine allocation.

## Database Structure

The project uses four relational tables:

- **machines** – Machine details, types, and plant locations.
- **products** – Product names, categories, and unit prices.
- **production_orders** – Production quantities, defective quantities, dates, and machine/product references.
- **employees** – Employee details, assigned machines, and shifts.

## Tools Used

- MySQL
- MySQL Workbench
- GitHub

## SQL Concepts Applied

- Database and table creation
- Primary and foreign keys
- SELECT, WHERE, ORDER BY, LIMIT
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- CASE statements
- Subqueries
- Date functions
- Window functions (RANK and PARTITION BY)
- Views
- NULL handling and data-cleaning checks

## Key Analysis Areas

1. Machine-wise production performance
2. Machine-wise defect-rate analysis
3. Overall manufacturing quality
4. Product-wise production value
5. Product-wise quality analysis
6. Production efficiency based on non-defective output
7. Daily and monthly production trends
8. Production-order ranking
9. Employee-machine allocation

## Initial Dataset Observations

The initial sample dataset contains 10 production orders.

- Total production: 4,850 units
- Total defective units: 198
- Overall defect rate: 4.08%
- Highest production volume: Milling Machine C
- Highest defect rate: Milling Machine C

These observations are based on the initial sample dataset and are illustrative, not representative of an entire factory.

## Project Structure

```text
Manufacturing-Operations-Quality-Analytics/
│
├── 01_database_and_tables.sql
├── 02_sample_data.sql
├── 03_basic_analysis.sql
├── 04_manufacturing_kpis.sql
├── 05_advanced_analysis.sql
├── 06_views.sql
└── README.md
## Business Insights & Recommendations

Based on the initial sample dataset:

### Key Insights

1. Milling Machine C recorded the highest production volume (1,300 units) and the highest defect rate (5.38%).
2. Lathe Machine B recorded the lowest defect rate (2.80%).
3. The overall defect rate across all production orders was 4.08%.
4. The analysis highlights differences in production quality across machines.

### Recommendations

- Investigate the causes of the higher defect rate on Milling Machine C.
- Review machine maintenance and operating conditions.
- Study the practices followed on machines with lower defect rates.
- Monitor defect rates regularly to identify quality issues early.

*Note: These findings are based on a small illustrative dataset of 10 production orders. Further data would be required before making operational decisions.*
