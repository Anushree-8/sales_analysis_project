-- SALES ANALYSIS PROJECT
DROP TABLE IF EXISTS sales_data;

CREATE TABLE sales_data (
    order_id VARCHAR(20),
    order_date DATE,
    customer_id VARCHAR(20),
    product VARCHAR(100),
    category VARCHAR(50),
    region VARCHAR(30),
    salesperson VARCHAR(50),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(5,2),
    sales DECIMAL(12,2),
    profit DECIMAL(12,2)
);

-- IMPORTANT: run the COPY command in the psql terminal, not as normal SQL in VS Code:
-- \copy sales_data FROM 'C:\Users\HP\Downloads\sales_analysis_dataset.csv' WITH (FORMAT csv, HEADER true);

SELECT COUNT(*) AS total_orders FROM sales_data;
SELECT ROUND(SUM(sales),2) AS total_sales FROM sales_data;
SELECT ROUND(SUM(profit),2) AS total_profit FROM sales_data;
SELECT ROUND(AVG(sales),2) AS average_order_sales FROM sales_data;

SELECT region, ROUND(SUM(sales),2) AS total_sales
FROM sales_data GROUP BY region ORDER BY total_sales DESC;

SELECT region, ROUND(SUM(profit),2) AS total_profit
FROM sales_data GROUP BY region ORDER BY total_profit DESC;

SELECT category, ROUND(SUM(sales),2) AS total_sales
FROM sales_data GROUP BY category ORDER BY total_sales DESC;

SELECT category, ROUND(SUM(profit),2) AS total_profit
FROM sales_data GROUP BY category ORDER BY total_profit DESC;

SELECT product, ROUND(SUM(sales),2) AS total_sales
FROM sales_data GROUP BY product ORDER BY total_sales DESC LIMIT 10;

SELECT product, ROUND(SUM(profit),2) AS total_profit
FROM sales_data GROUP BY product ORDER BY total_profit DESC LIMIT 10;

SELECT EXTRACT(MONTH FROM order_date) AS month_number,
       TO_CHAR(order_date,'Mon') AS month,
       ROUND(SUM(sales),2) AS total_sales
FROM sales_data
GROUP BY EXTRACT(MONTH FROM order_date), TO_CHAR(order_date,'Mon')
ORDER BY month_number;

SELECT salesperson, ROUND(SUM(sales),2) AS total_sales,
       ROUND(SUM(profit),2) AS total_profit
FROM sales_data GROUP BY salesperson ORDER BY total_sales DESC;
