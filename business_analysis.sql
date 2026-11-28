CREATE DATABASE business_analysis;
USE business_analysis;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100)
);
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    price DECIMAL(10,2)
);
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
    sale_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
INSERT INTO customers VALUES
(1, 'Arun', 'Chennai', 'arun@gmail.com'),
(2, 'Priya', 'Coimbatore', 'priya@gmail.com'),
(3, 'Kumar', 'Madurai', 'kumar@gmail.com'),
(4, 'Divya', 'Salem', 'divya@gmail.com'),
(5, 'Rahul', 'Chennai', 'rahul@gmail.com');
SELECT * FROM customers;
INSERT INTO products VALUES
(101, 'Laptop', 45000.00),
(102, 'Mouse', 500.00),
(103, 'Keyboard', 1000.00),
(104, 'Headphones', 1500.00),
(105, 'Monitor', 12000.00);
SELECT * FROM products;
INSERT INTO sales VALUES
(1, 1, 101, 1, '2026-11-01'),
(2, 2, 102, 2, '2026-11-02'),
(3, 3, 103, 1, '2026-11-03'),
(4, 4, 104, 3, '2026-11-04'),
(5, 5, 105, 1, '2026-11-05'),
(6, 1, 102, 2, '2026-11-06'),
(7, 2, 103, 1, '2026-11-07'),
(8, 3, 101, 1, '2026-11-08');
SELECT * FROM sales;
SELECT * FROM customers;
SELECT customer_name, city
FROM customers;
SELECT *
FROM customers
WHERE city = 'Chennai';
SELECT *
FROM products
WHERE price > 1000;
SELECT *
FROM products
ORDER BY price DESC;
SELECT COUNT(*) AS total_sales
FROM sales;
SELECT SUM(quantity) AS total_quantity
FROM sales;
SELECT MAX(price) AS highest_price
FROM products;
SELECT MIN(price) AS lowest_price
FROM products;
SELECT AVG(price) AS average_price
FROM products;
SELECT product_id, SUM(quantity) AS total_quantity
FROM sales
GROUP BY product_id;
SELECT
    customers.customer_name,
    sales.sale_id,
    sales.quantity,
    sales.sale_date
FROM customers
INNER JOIN sales
ON customers.customer_id = sales.customer_id;
SELECT
    products.product_name,
    sales.quantity,
    products.price
FROM products
INNER JOIN sales
ON products.product_id = sales.product_id;
SELECT
    sales.sale_id,
    customers.customer_name,
    products.product_name,
    sales.quantity,
    products.price,
    sales.sale_date
FROM sales
INNER JOIN customers
ON sales.customer_id = customers.customer_id
INNER JOIN products
ON sales.product_id = products.product_id;
SELECT
    SUM(s.quantity * p.price) AS total_revenue
FROM sales s
JOIN products p
ON s.product_id = p.product_id;
SELECT
    p.product_name,
    SUM(s.quantity) AS total_quantity,
    SUM(s.quantity * p.price) AS total_revenue
FROM sales s
JOIN products p
ON s.product_id = p.product_id
GROUP BY p.product_name;
SELECT
    c.customer_name,
    SUM(s.quantity) AS total_quantity,
    SUM(s.quantity * p.price) AS total_spent
FROM customers c
JOIN sales s
ON c.customer_id = s.customer_id
JOIN products p
ON s.product_id = p.product_id
GROUP BY c.customer_name;
SELECT
    p.product_name,
    SUM(s.quantity) AS total_sold
FROM products p
JOIN sales s
ON p.product_id = s.product_id
GROUP BY p.product_name
ORDER BY total_sold DESC
LIMIT 1;
