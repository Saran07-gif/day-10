create database customer_purchases;
use customer_purchases;
CREATE TABLE customer_purchases (
    purchase_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    product VARCHAR(50),
    amount DECIMAL(10,2)
);
INSERT INTO customer_purchases (purchase_id, customer_name, product, amount)
VALUES
(1, 'Ravi', 'Laptop', 65000.00),
(2, 'Anita', 'Headphones', 2500.00),
(3, 'Ravi', 'Mouse', 1200.00),
(4, 'Kiran', 'Office Chair', 7500.00),
(5, 'Anita', 'Keyboard', 1500.00),
(6, 'Deepa', 'Tablet', 22000.00),
(7, 'Suresh', 'Monitor', 12000.00),
(8, 'Ravi', 'USB Cable', 500.00),
(9, 'Deepa', 'Power Bank', 1800.00),
(10, 'Anita', 'Laptop', 63000.00);
SELECT * FROM customer_purchases;
SELECT 
    customer_name,
    SUM(amount) AS total_spending
FROM customer_purchases
GROUP BY customer_name;
SELECT 
    customer_name,
    SUM(amount) AS total_spending
FROM customer_purchases
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 5;
SELECT 
    customer_name,
    SUM(amount) AS total_spending,
    ROW_NUMBER() OVER (ORDER BY SUM(amount) DESC) AS rank_position
FROM customer_purchases
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 5;






