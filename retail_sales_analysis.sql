-- =========================================================
-- CUSTOMER PERFORMANCE ANALYSIS
-- =========================================================

-- 1. Who are the top 10 customers by total sales?

Select "Customer ID", "Customer Name", Sum(Sales) AS TotalSales
From ORders
Group by "Customer ID", "Customer Name"
Order by TotalSales DESC
Limit 10;



-- 2. Who are the top 10 customers by total profit?

Select "Customer ID", "Customer Name", Sum(Profit) AS TotalProfit
From ORDERS
Group by "Customer ID", "Customer Name"
Order by TotalProfit DESC
Limit 10;


-- 3. Which high-revenue customers generated an overall negative profit margin?

Select "Customer ID", "Customer Name", Sum(Sales) AS TotalSales,
Sum(Profit) AS TotalProfit, Round((Sum(Profit)/Sum(Sales))*100,2) AS ProfitMarginPercent
From ORDERS
Group by "Customer ID", "Customer Name"
Having ProfitMarginPercent<0
And TotalSales>5500
Order by ProfitMarginPercent ASC, TotalSales DESC;


-- 4. Which customers placed the highest number of unique orders?

Select Count(Distinct "Order ID") AS UniqueOrders, "Customer ID", "Customer Name"
From ORders
Group by "Customer ID","Customer Name"
Order by UniqueOrders DESC
Limit 10;

-- =========================================================
-- PRODUCT PERFORMANCE ANALYSIS
-- =========================================================

-- 1. Which products generated the highest total sales?

Select "Product Name", "Product ID", Sum(Sales) AS TotalSales
From Orders
Group by "Product Name", "Product ID"
Order by TotalSales DESC
Limit 10;


-- 2. Which products generated the highest total profits?

Select  "Product Name","Product ID", Sum(Profit) AS TotalProfit
From ORders
Group by "Product Name","Product ID"
Order by TotalProfit DESC
Limit 10;


-- 3. Which products generated the largest overall losses?

Select  "Product Name","Product ID", Sum(Profit) AS TotalProfit
From ORders
Group by "Product Name","Product ID"
Having TotalProfit<0
ORder by TotalProfit
Limit 10;


-- 4. Which product categories generate the highest total profit?

Select Category, Sum(profit) AS TotalProfit
From Orders
Group by Category
Order by TotalProfit DESC;


-- 5. Which sub-categories generate the highest total profit?

Select "Sub-Category", Category, Sum(profit) AS TotalProfit
From Orders
Group by "Sub-Category", Category
Order by TotalProfit DESC;

-- =========================================================
-- REGIONAL PERFORMANCE ANALYSIS
-- =========================================================

-- 1. Which states generated the highest total sales?

Select State, Sum(Sales) AS TotalSales, Count(Distinct "Order ID") AS UniqueOrders,
Round(Sum(Sales)/Count(Distinct "Order ID"),2) AS SalesPerOrder
From Orders
Group by State
Order by TotalSales DESC
Limit 10;


-- 2. Which states generated the highest total profit?

SELECT State,
SUM(Profit) AS TotalProfit,
COUNT(DISTINCT "Order ID") AS UniqueOrders,
ROUND(SUM(Profit) / COUNT(DISTINCT "Order ID"), 2) AS ProfitPerOrder
FROM Orders
GROUP BY State
ORDER BY TotalProfit DESC
LIMIT 10;


-- 3. Which states generated an overall loss?

Select State, Sum(Sales) AS TotalSales, Sum(Profit) AS TotalProfit, 
Round(Sum(Profit) / Sum(Sales)*100,2) AS ProfitMarginPercent 
From Orders 
Group by State 
having TotalProfit<0 
Order by ProfitMarginPercent;


-- 4. Which product sub-categories are driving Texas's losses?

Select State, "Sub-Category", Sum(Sales) AS TotalSales, Sum(Profit) AS TotalProfit, 
Count(Distinct "Order ID") AS UniqueOrders, AVG(Discount) AS AverageDiscount
From Orders
Where State = 'Texas'
Group by State, "Sub-Category"
Order by TotalProfit;


-- =========================================================
-- DISCOUNT & PROFITABILITY ANALYSIS
-- =========================================================

-- 1. How does profitability vary across different discount levels?

Select Discount, Sum(Profit) AS TotalProfit, Count(Distinct "Order ID") AS UniqueOrders,
Round(Sum(Profit) / Sum(Sales)*100,2) AS ProfitMarginPercent,
Round(Sum(Profit)/Count(Distinct "Order ID"),2) AS ProfitPerOrder
From Orders
Group by Discount
Order by Discount;


-- 2. Which product sub-categories are receiving the most high-discount sales, and are they profitable? 

Select "Sub-Category", Sum(Sales) AS TotalSales, AVG(Discount) AS AverageDiscount,
Sum(Profit) AS TotalProfit, Round(Sum(Profit)/Sum(Sales)*100,2) AS ProfitMarginPercent,
Count(Distinct "Order ID") AS UniqueOrders
From Orders
Where Discount>=0.3
Group by "Sub-Category"
Order by TotalProfit;
