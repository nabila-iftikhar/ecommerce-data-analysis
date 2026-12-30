-- E-commerce Data Analysis (Level 5: Advanced, end-to-end case study)
-- MySQL 8. First import sample_ecommerce_orders.csv into table ecommerce_orders
-- (phpMyAdmin Import, or LOAD DATA INFILE). Sample/practice data only.
CREATE DATABASE IF NOT EXISTS ecommerce_analysis;
USE ecommerce_analysis;

CREATE TABLE IF NOT EXISTS ecommerce_orders (
  order_id VARCHAR(12) PRIMARY KEY,
  order_date DATE NOT NULL,
  customer_id VARCHAR(12) NOT NULL,
  city VARCHAR(40) NOT NULL,
  category VARCHAR(40) NOT NULL,
  product VARCHAR(60) NOT NULL,
  quantity INT NOT NULL CHECK (quantity > 0),
  unit_price_pkr DECIMAL(12,2) NOT NULL,
  amount_pkr DECIMAL(12,2) NOT NULL,
  status ENUM('Completed','Cancelled','Returned') NOT NULL
);

-- KPI summary
SELECT COUNT(*) AS total_orders,
       SUM(status='Completed') AS completed_orders,
       SUM(CASE WHEN status='Completed' THEN amount_pkr ELSE 0 END) AS revenue_pkr,
       ROUND(AVG(CASE WHEN status='Completed' THEN amount_pkr END),0) AS avg_order_value,
       ROUND(100*SUM(status='Cancelled')/COUNT(*),1) AS cancelled_pct,
       ROUND(100*SUM(status='Returned')/COUNT(*),1) AS returned_pct
FROM ecommerce_orders;

-- Revenue by month (completed only)
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       COUNT(*) AS orders, SUM(amount_pkr) AS revenue_pkr
FROM ecommerce_orders WHERE status='Completed'
GROUP BY month ORDER BY month;

-- Revenue by city
SELECT city, COUNT(*) AS orders, SUM(amount_pkr) AS revenue_pkr,
       ROUND(AVG(amount_pkr),0) AS avg_order_value
FROM ecommerce_orders WHERE status='Completed'
GROUP BY city ORDER BY revenue_pkr DESC;

-- Revenue by category
SELECT category, COUNT(*) AS orders, SUM(quantity) AS units_sold,
       SUM(amount_pkr) AS revenue_pkr
FROM ecommerce_orders WHERE status='Completed'
GROUP BY category ORDER BY revenue_pkr DESC;

-- Top 10 products by revenue
SELECT product, category, SUM(quantity) AS units_sold, SUM(amount_pkr) AS revenue_pkr
FROM ecommerce_orders WHERE status='Completed'
GROUP BY product, category ORDER BY revenue_pkr DESC LIMIT 10;

-- Repeat customers
SELECT COUNT(*) AS customers,
       SUM(order_count > 1) AS repeat_customers,
       ROUND(100*SUM(order_count > 1)/COUNT(*),1) AS repeat_pct
FROM (SELECT customer_id, COUNT(*) AS order_count
      FROM ecommerce_orders WHERE status='Completed'
      GROUP BY customer_id) c;

-- Top customers by spend
SELECT customer_id, COUNT(*) AS orders, SUM(amount_pkr) AS total_spend_pkr
FROM ecommerce_orders WHERE status='Completed'
GROUP BY customer_id ORDER BY total_spend_pkr DESC LIMIT 10;

-- Cancellation / return rate by category (quality check)
SELECT category, COUNT(*) AS orders,
       ROUND(100*SUM(status='Cancelled')/COUNT(*),1) AS cancelled_pct,
       ROUND(100*SUM(status='Returned')/COUNT(*),1) AS returned_pct
FROM ecommerce_orders GROUP BY category ORDER BY cancelled_pct DESC;
