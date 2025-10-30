create database inventory;
use inventory;
CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    price DECIMAL(10,2),
    stock INT
);
INSERT INTO inventory (product_id, product_name, category, price, stock)
VALUES
(1, 'Laptop', 'Electronics', 65000.00, 10),
(2, 'Headphones', 'Electronics', 2500.00, 25),
(3, 'Office Chair', 'Furniture', 7500.00, 15),
(4, 'Notebook', 'Stationery', 50.00, 100);
SELECT product_name, stock 
FROM inventory;
DESCRIBE inventory;
SELECT * FROM inventory;
SELECT stock FROM inventory WHERE product_name = 'Laptop';

UPDATE inventory
SET stock = stock - 1
WHERE product_id = 1;

SELECT stock FROM inventory WHERE product_name = 'Laptop';
show tables;
SELECT * FROM inventory;
INSERT INTO inventory (product_id, product_name, category, price, stock)
VALUES (5, 'Wireless Mouse', 'Electronics', 1200.00, 30);
SELECT * FROM inventory;
SELECT product_name, stock
FROM inventory
WHERE stock < 10;













