CREATE DATABASE IF NOT EXISTS manufacturing_db;

USE manufacturing_db;

CREATE TABLE machines (
    machine_id INT PRIMARY KEY,
    machine_name VARCHAR(100),
    machine_type VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);

CREATE TABLE production_orders (
    order_id INT PRIMARY KEY,
    product_id INT,
    machine_id INT,
    order_date DATE,
    quantity_produced INT,
    quantity_defective INT,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (machine_id) REFERENCES machines(machine_id)
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    machine_id INT,
    shift VARCHAR(20),
    FOREIGN KEY (machine_id) REFERENCES machines(machine_id)
);