USE northwind;


-- =========================================
-- PART 2: INNER JOIN QUERIES
-- =========================================


-- 1. Show each order with the customer's name

SELECT
    o.id AS order_id,
    c.first_name,
    c.last_name
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.id;


-- 2. Show each order detail with the product name

SELECT
    od.order_id,
    p.product_name,
    od.quantity,
    od.unit_price
FROM order_details od
INNER JOIN products p
    ON od.product_id = p.id;


-- 3. Show each product with its category name

SELECT
    p.product_name,
    p.category
FROM products p;


-- 4. Show customer name, order date, and shipping country

SELECT
    c.first_name,
    c.last_name,
    o.order_date,
    o.ship_country_region
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.id;



-- =========================================
-- PART 3: BUSINESS QUESTIONS
-- =========================================


-- QUESTION 1:
-- Who are the top 10 customers with the most orders?

SELECT
    c.first_name,
    c.last_name,
    COUNT(o.id) AS order_count
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
GROUP BY
    c.id,
    c.first_name,
    c.last_name
ORDER BY order_count DESC
LIMIT 10;


-- QUESTION 2:
-- What are the top 10 best-selling products?

SELECT
    p.product_name,
    SUM(od.quantity) AS total_quantity
FROM products p
INNER JOIN order_details od
    ON p.id = od.product_id
GROUP BY
    p.id,
    p.product_name
ORDER BY total_quantity DESC
LIMIT 10;


-- QUESTION 3:
-- What is the total revenue of each category?

SELECT
    p.category,
    SUM(od.quantity * od.unit_price) AS total_revenue
FROM products p
INNER JOIN order_details od
    ON p.id = od.product_id
GROUP BY p.category
ORDER BY total_revenue DESC;


-- QUESTION 4:
-- Which country has the highest number of orders?

SELECT
    ship_country_region,
    COUNT(id) AS order_count
FROM orders
GROUP BY ship_country_region
ORDER BY order_count DESC;


-- QUESTION 5:
-- Who was the top customer in 1997?

SELECT
    c.first_name,
    c.last_name,
    COUNT(o.id) AS order_count
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
WHERE YEAR(o.order_date) = 1997
GROUP BY
    c.id,
    c.first_name,
    c.last_name
ORDER BY order_count DESC
LIMIT 1;