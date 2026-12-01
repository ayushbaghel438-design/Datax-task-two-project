-- Superstore Visual Storytelling | SQL Server (T-SQL / SSMS)
-- Purpose: validate the numbers shown in the Power BI dashboard
-- Run each block (select it, then press Execute / F5)

---------------------------------------------------------------
-- 0. Create database and table  (run this block first)
---------------------------------------------------------------
IF DB_ID('superstore_db') IS NULL CREATE DATABASE superstore_db;
GO
USE superstore_db;
GO
DROP TABLE IF EXISTS superstore;
GO
CREATE TABLE superstore (
  Row_ID INT, Order_ID VARCHAR(20), Order_Date DATE, Ship_Date DATE, Ship_Mode VARCHAR(20),
  Customer_ID VARCHAR(15), Customer_Name VARCHAR(50), Segment VARCHAR(20), Country VARCHAR(30),
  City VARCHAR(50), State VARCHAR(30), Postal_Code VARCHAR(10), Region VARCHAR(15),
  Product_ID VARCHAR(20), Category VARCHAR(20), Sub_Category VARCHAR(20), Product_Name VARCHAR(150),
  Sales DECIMAL(12,4), Quantity INT, Discount DECIMAL(4,2), Profit DECIMAL(12,4),
  Y INT   -- extra year column present in Superstore_clean.csv
);
GO

---------------------------------------------------------------
-- 0b. Load the CSV  (change the path to where YOUR file is)
-- If BULK INSERT gives a permission/path error, use the SSMS wizard instead:
-- right-click superstore_db -> Tasks -> Import Flat File -> pick Superstore_clean.csv
-- -> choose the existing table "superstore" is NOT needed; let it create a new table
-- and then change "FROM superstore" in the queries below to that table name.
---------------------------------------------------------------
BULK INSERT superstore
FROM 'C:\Users\HP\Downloads\Superstore_clean.csv'
WITH (FORMAT = 'CSV', FIRSTROW = 2, FIELDQUOTE = '"', FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a', CODEPAGE = '65001');
GO

-- Check: should return 9994
SELECT COUNT(*) AS total_rows FROM superstore;
GO

---------------------------------------------------------------
-- 1. Overall KPIs  (expected: 2297200.86 | 286397.02 | 12.47 | 5009 | 793)
---------------------------------------------------------------
SELECT ROUND(SUM(Sales),2) AS total_sales,
       ROUND(SUM(Profit),2) AS total_profit,
       CAST(SUM(Profit) * 100.0 / SUM(Sales) AS DECIMAL(6,2)) AS profit_margin_pct,
       COUNT(DISTINCT Order_ID) AS orders,
       COUNT(DISTINCT Customer_ID) AS customers
FROM superstore;

---------------------------------------------------------------
-- 2. Yearly sales, profit and YoY growth
---------------------------------------------------------------
SELECT yr,
       ROUND(sales,0) AS sales,
       ROUND(profit,0) AS profit,
       CAST(profit * 100.0 / sales AS DECIMAL(6,1)) AS margin_pct,
       CAST((sales - LAG(sales) OVER (ORDER BY yr)) * 100.0 / LAG(sales) OVER (ORDER BY yr) AS DECIMAL(6,1)) AS yoy_pct
FROM (SELECT YEAR(Order_Date) AS yr, SUM(Sales) AS sales, SUM(Profit) AS profit
      FROM superstore
      GROUP BY YEAR(Order_Date)) t
ORDER BY yr;

---------------------------------------------------------------
-- 3. Monthly seasonality (all years)
---------------------------------------------------------------
SELECT MONTH(Order_Date) AS month_no, ROUND(SUM(Sales),0) AS sales
FROM superstore
GROUP BY MONTH(Order_Date)
ORDER BY month_no;

---------------------------------------------------------------
-- 4. Category margin
---------------------------------------------------------------
SELECT Category,
       ROUND(SUM(Sales),0) AS sales,
       ROUND(SUM(Profit),0) AS profit,
       CAST(SUM(Profit) * 100.0 / SUM(Sales) AS DECIMAL(6,1)) AS margin_pct
FROM superstore
GROUP BY Category
ORDER BY margin_pct;

---------------------------------------------------------------
-- 5. Sub-Category profit (loss-makers first)
---------------------------------------------------------------
SELECT Sub_Category, ROUND(SUM(Sales),0) AS sales, ROUND(SUM(Profit),0) AS profit
FROM superstore
GROUP BY Sub_Category
ORDER BY profit;

---------------------------------------------------------------
-- 6. Discount band vs profit
---------------------------------------------------------------
SELECT discount_band, COUNT(*) AS order_lines, ROUND(SUM(Profit),0) AS profit
FROM (SELECT CASE WHEN Discount = 0   THEN '1) No discount'
                  WHEN Discount <= 0.2 THEN '2) 1-20%'
                  WHEN Discount <= 0.4 THEN '3) 21-40%'
                  ELSE '4) 40%+' END AS discount_band,
             Profit
      FROM superstore) t
GROUP BY discount_band
ORDER BY discount_band;

---------------------------------------------------------------
-- 7. Ten weakest states
---------------------------------------------------------------
SELECT TOP 10 State, ROUND(SUM(Profit),0) AS profit
FROM superstore
GROUP BY State
ORDER BY profit;

---------------------------------------------------------------
-- 8. Region margin
---------------------------------------------------------------
SELECT Region,
       ROUND(SUM(Sales),0) AS sales,
       CAST(SUM(Profit) * 100.0 / SUM(Sales) AS DECIMAL(6,1)) AS margin_pct
FROM superstore
GROUP BY Region
ORDER BY margin_pct;

---------------------------------------------------------------
-- 9. Where do heavy discounts (>20%) destroy profit most?
---------------------------------------------------------------
SELECT TOP 5 Sub_Category, COUNT(*) AS order_lines, ROUND(SUM(Profit),0) AS profit
FROM superstore
WHERE Discount > 0.2
GROUP BY Sub_Category
ORDER BY profit;
