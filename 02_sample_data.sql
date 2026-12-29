USE manufacturing_db;

-- Insert machine details
INSERT INTO machines VALUES
(1, 'CNC Machine A', 'CNC', 'Plant 1'),
(2, 'Lathe Machine B', 'Lathe', 'Plant 1'),
(3, 'Milling Machine C', 'Milling', 'Plant 2'),
(4, 'Drilling Machine D', 'Drilling', 'Plant 2'),
(5, 'CNC Machine E', 'CNC', 'Plant 3');

-- Insert product details
INSERT INTO products VALUES
(101, 'Steel Shaft', 'Automotive', 450.00),
(102, 'Aluminium Housing', 'Automotive', 750.00),
(103, 'Gear Assembly', 'Industrial', 1200.00),
(104, 'Metal Bracket', 'Industrial', 250.00),
(105, 'Pump Casing', 'Mechanical', 950.00);

-- Insert production order details
INSERT INTO production_orders VALUES
(1001, 101, 1, '2026-01-01', 500, 20),
(1002, 102, 2, '2026-01-02', 400, 15),
(1003, 103, 3, '2026-01-03', 600, 30),
(1004, 104, 4, '2026-01-04', 350, 10),
(1005, 105, 5, '2026-01-05', 450, 25),
(1006, 101, 1, '2026-01-06', 550, 12),
(1007, 103, 3, '2026-01-07', 700, 40),
(1008, 102, 2, '2026-01-08', 420, 8),
(1009, 104, 4, '2026-01-09', 380, 18),
(1010, 105, 5, '2026-01-10', 500, 20);

-- Insert employee details
INSERT INTO employees VALUES
(201, 'Aarav Sharma', 1, 'Morning'),
(202, 'Priya Singh', 2, 'Evening'),
(203, 'Rohan Mehta', 3, 'Morning'),
(204, 'Ananya Verma', 4, 'Night'),
(205, 'Kabir Joshi', 5, 'Evening'),
(206, 'Meera Kapoor', 1, 'Night'),
(207, 'Ishaan Gupta', 3, 'Evening');