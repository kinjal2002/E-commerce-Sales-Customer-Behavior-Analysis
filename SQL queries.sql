CREATE DATABASE ecommerce;
USE ecommerce;

CREATE TABLE transactions (
    InvoiceNo VARCHAR(20),
    StockCode VARCHAR(20),
    Description VARCHAR(255),
    Quantity INT,
    InvoiceDate DATETIME,
    UnitPrice DECIMAL(10,2),
    CustomerID VARCHAR(20),
    Country VARCHAR(50)
)

SELECT COUNT(*) FROM transactions;

SELECT * FROM transactions LIMIT 10;

-- Monthly Revenue Trend
SELECT DATE_FORMAT(InvoiceDate, '%Y-%m') AS Month,
       ROUND(SUM(Quantity * UnitPrice),2) AS Revenue
FROM transactions
GROUP BY Month
ORDER BY Month;

-- Top 10 Best-Selling Products
Select Description, SUM(quantity) as TotalSold
from transactions
group by Description
order by TotalSold desc limit 10;

-- Top 10 Countries by Sales
select Country , ROUND(SUM(Quantity * UnitPrice)) as Sales
from transactions
group by Country
order by Sales desc limit 10;

-- Customer Retention (Repeat Buyers)
SELECT CustomerID, COUNT(DISTINCT InvoiceNo) AS OrdersCount
FROM transactions
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
HAVING OrdersCount > 1
ORDER BY OrdersCount DESC
LIMIT 10;

-- Total number of records
SELECT COUNT(*) FROM transactions;

-- Total number of unique customers
SELECT COUNT(DISTINCT CustomerID) AS UniqueCustomers
FROM transactions
WHERE CustomerID IS NOT NULL;

-- Total number of unique products
Select COUNT(distinct StockCode) as UniqueProducts from transactions;

-- Top 10 Best-Selling Products (by quantity)
SELECT Description, SUM(Quantity) AS TotalSold
FROM transactions
GROUP BY Description
ORDER BY TotalSold DESC
LIMIT 10;

 
-- Average Price per Product
SELECT Description, ROUND(AVG(UnitPrice), 2) AS AvgPrice
FROM transactions
GROUP BY Description
ORDER BY AvgPrice DESC
LIMIT 10;

-- Top 10 Customers by Spend
SELECT CustomerID,
       ROUND(SUM(Quantity * UnitPrice), 2) AS TotalSpend
FROM transactions
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY TotalSpend DESC
LIMIT 10;

-- Repeat Customers (placed more than 1 order)
SELECT CustomerID,
       COUNT(DISTINCT InvoiceNo) AS OrdersCount
FROM transactions
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
HAVING OrdersCount > 1
ORDER BY OrdersCount DESC
LIMIT 10;

-- Revenue by Country
SELECT Country,
       ROUND(SUM(Quantity * UnitPrice), 2) AS Revenue
FROM transactions
GROUP BY Country
ORDER BY Revenue DESC;

-- Number of Customers by Country
SELECT Country,
       COUNT(DISTINCT CustomerID) AS Customers
FROM transactions
WHERE CustomerID IS NOT NULL
GROUP BY Country
ORDER BY Customers DESC;


-- Revenue by Day of Week
SELECT DAYNAME(InvoiceDate) AS DayOfWeek,
       ROUND(SUM(Quantity * UnitPrice), 2) AS Revenue
FROM transactions
GROUP BY DayOfWeek
ORDER BY Revenue DESC;

-- Revenue by Hour of Day
SELECT HOUR(InvoiceDate) AS Hour,
       ROUND(SUM(Quantity * UnitPrice), 2) AS Revenue
FROM transactions
GROUP BY Hour
ORDER BY Hour;








