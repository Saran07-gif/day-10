create database sales;
use sales;
CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    product VARCHAR(50),
    quantity INT,
    price DECIMAL(10, 2),
    region VARCHAR(50)
);
INSERT INTO sales (order_id, product, quantity, price, region) VALUES
(1, 'Laptop', 3, 70000, 'North'),
(2, 'Mouse', 10, 500, 'East'),
(3, 'Keyboard', 6, 1500, 'East'),
(4, 'Monitor', 2, 12000, 'South'),
(5, 'Laptop', 1, 70000, 'West'),
(6, 'Mouse', 8, 550, 'East'),
(7, 'Keyboard', 4, 1400, 'North'),
(8, 'Monitor', 7, 11500, 'East');
SELECT * FROM sales;
SELECT SUM(quantity * price) AS total_revenue
FROM sales;
SELECT *
FROM sales
WHERE region = 'East' AND quantity > 5
ORDER BY price DESC;
SELECT product, AVG(price) AS avg_price
FROM sales
GROUP BY product;