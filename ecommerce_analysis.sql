USE ecommerce_project;
SET SQL_SAFE_UPDATES = 0;
UPDATE orders SET rating = NULL WHERE rating = 0;
SELECT COUNT(*) FROM orders WHERE rating IS NULL;
-- Q1: Total revenue (delivered orders only)
SELECT ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_percent / 100)), 2) AS total_revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered';

-- Q2: Top 5 products by revenue
SELECT p.product_name, p.category,
       SUM(o.quantity) AS units_sold,
       ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_percent / 100)), 2) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name, p.category
ORDER BY revenue DESC
LIMIT 5;

-- Q3: Monthly sales trend
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS order_month,
       ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_percent / 100)), 2) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY order_month
ORDER BY order_month;
-- Q4: Category-wise revenue, profit, margin
SELECT p.category,
       ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_percent / 100)), 2) AS revenue,
       ROUND(SUM(o.quantity * (p.unit_price * (1 - o.discount_percent / 100) - p.cost_price)), 2) AS profit,
       ROUND(SUM(o.quantity * (p.unit_price * (1 - o.discount_percent / 100) - p.cost_price))
             / SUM(o.quantity * p.unit_price * (1 - o.discount_percent / 100)) * 100, 1) AS profit_margin_pct
FROM orders o
JOIN products p ON o.product_id = p.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category
ORDER BY profit DESC;

-- Q5: City-wise sales
SELECT c.state, c.city,
       COUNT(o.order_id) AS total_orders,
       ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_percent / 100)), 2) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.product_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'Delivered'
GROUP BY c.state, c.city
ORDER BY revenue DESC;

-- Q6: Order status split (return / cancel rate)
SELECT order_status,
       COUNT(*) AS total_orders,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders), 1) AS percentage
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Q7: Top 10 customers with ranking
WITH customer_revenue AS (
    SELECT c.customer_id, c.customer_name, c.city,
           ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_percent / 100)), 2) AS revenue
    FROM orders o
    JOIN products p ON o.product_id = p.product_id
    JOIN customers c ON o.customer_id = c.customer_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name, c.city
)
SELECT customer_id, customer_name, city, revenue,
       RANK() OVER (ORDER BY revenue DESC) AS revenue_rank
FROM customer_revenue
ORDER BY revenue_rank
LIMIT 10;