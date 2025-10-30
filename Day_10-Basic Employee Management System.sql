create database employees;
use employees;
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);
INSERT INTO employees (id, name, department, salary) 
VALUES (1, 'Alice', 'Engineering', 70000);

INSERT INTO employees (id, name, department, salary) 
VALUES (2, 'Bob', 'Marketing', 60000);
SELECT * FROM employees;
UPDATE employees
SET salary = 75000
WHERE id = 1;
SELECT * FROM employees;
DELETE FROM employees
WHERE id = 2;
SELECT * FROM employees;





