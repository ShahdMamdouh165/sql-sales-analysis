create database retail_sales_db

CREATE TABLE retail_sales (
    transaction_id VARCHAR(20),
    transaction_date DATE,
    customer_id VARCHAR(20),
    customer_gender VARCHAR(20),
    customer_age_group VARCHAR(20),
    customer_segment VARCHAR(20),
    product_id VARCHAR(20),
    product_name VARCHAR(100),
    category VARCHAR(50),
    brand VARCHAR(50),
    quantity INT,
    unit_price FLOAT,
    discount_pct FLOAT,
    sales_amount FLOAT,
    payment_method VARCHAR(50),
    sales_channel VARCHAR(50),
    region VARCHAR(50)
);
SELECT * 
FROM retail_sales;

SELECT SUM(sales_amount) AS total_sales
FROM retail_sales;

SELECT COUNT(transaction_id) AS total_orders
FROM retail_sales;

SELECT region,
       SUM(sales_amount) AS total_sales
FROM retail_sales
GROUP BY region
ORDER BY total_sales DESC;

SELECT TOP 10 
    product_name,
    SUM(quantity) AS total_quantity
FROM retail_sales
GROUP BY product_name
ORDER BY total_quantity DESC;

SELECT category,
       SUM(sales_amount) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

SELECT customer_segment,
       COUNT(customer_id) AS total_customers
FROM retail_sales
GROUP BY customer_segment;

SELECT payment_method,
       SUM(sales_amount) AS total_sales
FROM retail_sales
GROUP BY payment_method
ORDER BY total_sales DESC;

SELECT transaction_id,
       sales_amount,
       CASE
           WHEN sales_amount >= 500 THEN 'High Sales'
           WHEN sales_amount >= 200 THEN 'Medium Sales'
           ELSE 'Low Sales'
       END AS sales_category
FROM retail_sales;

SELECT product_name,
       SUM(sales_amount) AS total_sales,
       RANK() OVER(ORDER BY SUM(sales_amount) DESC) AS product_rank
FROM retail_sales
GROUP BY product_name;

SELECT MONTH(transaction_date) AS month_num,
       SUM(sales_amount) AS total_sales
FROM retail_sales
GROUP BY MONTH(transaction_date)
ORDER BY month_num;

SELECT AVG(sales_amount) AS average_order_value
FROM retail_sales;