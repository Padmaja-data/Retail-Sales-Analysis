INSERT INTO dbo.RetailSales
(
 Order_ID,
 Order_Date,
 Customer_ID,
 City,
 Region,
 Category,
 Product,
 Quantity,
 Unit_Price,
 Discount_Percent,
 Sales,
 Payment_Method
)
SELECT
   Order_ID,
   Order_Date,
   Customer_ID,
   City,
   Region,
   Category,
   Product,
   Quantity,
   Unit_Price,
   Discount_Percent,
   Sales,
   Payment_Method
FROM dbo.retailsales_Staging;

SELECT COUNT(*) AS Total_Records
FROM dbo.RetailSales;


/* This query displays the first 10 records */
SELECT TOP 10 *
FROM dbo.RetailSales

--1. Sales by Category

SELECT 
  Category,
  SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Category
ORDER BY Total_Sales DESC;

--2. Sales by Region

SELECT 
   Region,
   SUM(Sales) AS Total_Sales
   FROM dbo.RetailSales
   GROUP BY Region
   ORDER BY Total_Sales DESC;


 --3. Sales by Month

SELECT
   MONTH(Order_Date) AS Sales_Month,
   SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY MONTH(Order_Date)
ORDER BY Sales_Month;


--4. Sales by Payment Method

SELECT
   Payment_Method,
   SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Payment_Method
ORDER BY Total_Sales DESC;


--5. Sales by Product

SELECT
   Product,
   SUM(Sales) AS TOTal_Sales
FROM dbo.RetailSales
GROUP BY Product
ORDER BY TOTal_Sales DESC;


--6. Quantity Sold by Product


SELECT
   Product,
   SUM(Quantity) AS Total_Quantity
FROM dbo.RetailSales
GROUP BY Product
ORDER BY Total_Quantity DESC;


--7.Top 5 Customers by Sales


SELECT TOP 5
   Customer_ID,
   SUM(Sales) AS Total_Spending
FROM dbo.RetailSales
GROUP BY Customer_ID
ORDER BY Total_Spending DESC;


--8. Sales by City


SELECT
   City,
   SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY City
ORDER BY Total_Sales DESC;


--9. Average Order Value


SELECT
   AVG(Sales) AS Average_Order_Value
FROM dbo.RetailSales;


--10. Sales by Category and Region


SELECT
   Region,
   Category,
   SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Region,Category
ORDER BY Region, Total_Sales DESC;


--11. Orders above average sales


SELECT
   Order_ID,
   City,
   Category,
   Sales
FROM dbo.RetailSales
WHERE Sales > (
    SELECT AVG(Sales)
    FROM dbo.RetailSales
)
ORDER BY Sales DESC;


--12. Order Value Classification


SELECT
   CASE 
     WHEN Sales > 10000 THEN 'High Value'
     WHEN Sales >= 5000 THEN 'Medium Value'
     ELSE 'Low Value'
   END AS Order_Category,
   COUNT(*) AS Total_Orders
FROM dbo.RetailSales
GROUP BY
   CASE 
     WHEN Sales > 10000 THEN 'High Value'
     WHEN Sales >= 5000 THEN 'Medium Value'
     ELSE 'Low Value'
   END;


--13. Discount Analysis


SELECT
   Discount_Percent,
   COUNT(*) As Total_Orders,
   SUM (Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Discount_Percent
ORDER BY Discount_Percent;


--14. Sales and Quantity Analysis


SELECT
   Category,
   SUM(Quantity) AS Total_Quantity,
   SUM(Sales) AS Total_Sales
FROM dbo.RetailSales
GROUP BY Category
ORDER BY Total_Sales DESC;


--15. Final Business Insights

--1. Electronics generated the highest sales.
--2. East region recorded the highest sales.
--3. October was the best-performing month.
--4. Credit Card was the highest sales-generating payment method.
--5. Average Order Value was approximately Rs. 5339.49.
--6. Electronics had the highest quantity sold (485 units).
--7. High Value Orders: 81.
--8. Medium Value Orders: 100.
--9. Low Value Orders: 419.
--10. Orders with 0% discount generated the highest total sales.
