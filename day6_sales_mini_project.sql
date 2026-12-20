USE practice;

CREATE TABLE sales (
    order_id INT PRIMARY KEY,
    customer VARCHAR(50),
    city VARCHAR(50),
    product VARCHAR(50),
    quantity INT,
    price INT,
    order_date DATE
);

INSERT INTO sales VALUES
(1, 'Riya', 'Pune', 'Laptop', 1, 50000, '2026-01-05'),
(2, 'Amit', 'Mumbai', 'Phone', 2, 25000, '2026-01-12'),
(3, 'Sneha', 'Pune', 'Phone', 1, 25000, '2026-02-03'),
(4, 'Rahul', 'Nagpur', 'Laptop', 1, 50000, '2026-02-14'),
(5, 'Pooja', 'Mumbai', 'Tablet', 2, 18000, '2026-02-20'),
(6, 'Kunal', 'Pune', 'Laptop', 2, 50000, '2026-03-08'),
(7, 'Neha', 'Nashik', 'Tablet', 1, 18000, '2026-03-15'),
(8, 'Isha', 'Pune', 'Phone', 3, 25000, '2026-03-22'),
(9, 'Amit', 'Mumbai', 'Laptop', 1, 50000, '2026-04-02'),
(10, 'Riya', 'Pune', 'Tablet', 1, 18000, '2026-04-10'),
(11, 'Rahul', 'Nagpur', 'Phone', 2, 25000, '2026-04-18'),
(12, 'Pooja', 'Mumbai', 'Phone', 1, 25000, '2026-05-05');

SELECT * FROM sales;
SELECT COUNT(*) FROM sales;
SELECT SUM(quantity * price) AS total_revenue
FROM sales;
SELECT city, SUM(quantity * price) AS revenue
FROM sales
GROUP BY city
ORDER BY revenue DESC;
SELECT product, SUM(quantity * price) AS revenue
FROM sales
GROUP BY product;
SELECT AVG(quantity * price) AS avg_order_value
FROM sales;
SELECT city, SUM(quantity * price) AS revenue
FROM sales
GROUP BY city
ORDER BY revenue DESC
LIMIT 1;
SELECT customer, SUM(quantity * price) AS revenue
FROM sales
GROUP BY customer
HAVING SUM(quantity * price) > 90000;
SELECT MONTH(order_date) AS month, COUNT(*) AS total_orders
FROM sales
GROUP BY MONTH(order_date)
ORDER BY month;
SELECT MONTH(order_date) AS month, SUM(quantity * price) AS revenue
FROM sales
GROUP BY MONTH(order_date)
ORDER BY month;
SELECT order_id, customer, quantity * price AS revenue
FROM sales
WHERE quantity * price > (SELECT AVG(quantity * price) FROM sales);