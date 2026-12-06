-- Q1: Overall KPIs
SELECT ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Profit),2) AS total_profit,
       ROUND(SUM(Profit)*100.0/SUM(Sales),2) AS margin_pct,
       COUNT(DISTINCT Order_ID) AS total_orders
FROM orders;

-- Q2: Region performance
SELECT Region, ROUND(SUM(Sales),2) AS sales, ROUND(SUM(Profit),2) AS profit
FROM orders GROUP BY Region ORDER BY sales DESC;

-- Q3: Category performance
SELECT Category, ROUND(SUM(Sales),2) AS sales, ROUND(SUM(Profit),2) AS profit
FROM orders GROUP BY Category ORDER BY profit DESC;

-- Q4: Top 10 products by sales
SELECT Product_Name, ROUND(SUM(Sales),2) AS sales
FROM orders GROUP BY Product_Name ORDER BY sales DESC LIMIT 10;

-- Q5: 10 products with the lowest profit (losses)
SELECT Product_Name, ROUND(SUM(Profit),2) AS profit
FROM orders GROUP BY Product_Name ORDER BY profit ASC LIMIT 10;

-- Q6: Monthly sales (Order_Date must be stored as yyyy-mm-dd)
SELECT substr(Order_Date,1,7) AS month, ROUND(SUM(Sales),2) AS sales
FROM orders GROUP BY month ORDER BY month;

-- Q7: Discount effect on profit
SELECT Discount, ROUND(AVG(Profit),2) AS avg_profit, COUNT(*) AS rows_count
FROM orders GROUP BY Discount ORDER BY Discount;