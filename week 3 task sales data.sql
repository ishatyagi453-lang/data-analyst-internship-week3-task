CREATE DATABASE salesdb;
USE salesdb;

#query1
DESCRIBE sales_data_sample;

#query2: View the Data
SELECT * FROM sales_data_sample
LIMIT 10;

#query3: Count Total Records
SELECT COUNT(*) AS Total_Records
FROM sales_data_sample;

#query4: Total Sales
SELECT SUM(SALES) AS Total_Sales
FROM sales_data_sample;

#query5: Average Sales
SELECT AVG(SALES) AS Average_Sales
FROM sales_data_sample;

#query6: Maximum Sale
SELECT MAX(SALES) AS Highest_Sale
FROM sales_data_sample;

#query7: Sales by Country
SELECT COUNTRY,
SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY COUNTRY
ORDER BY Total_Sales DESC;

#query8: Sales by Product Line
SELECT PRODUCTLINE,
SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY PRODUCTLINE
ORDER BY Total_Sales DESC;

#query8: Top 10 Customers
SELECT CUSTOMERNAME,
SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY CUSTOMERNAME
ORDER BY Total_Sales DESC
LIMIT 10;

#query9: Sales by Year
SELECT YEAR(ORDERDATE) AS Order_Year,
SUM(SALES) AS Total_Sales
FROM sales_data_sample
GROUP BY YEAR(ORDERDATE);

#query10: Top 10 Highest Sales Orders
SELECT ORDERNUMBER,
CUSTOMERNAME,
SALES
FROM sales_data_sample
ORDER BY SALES DESC
LIMIT 10;