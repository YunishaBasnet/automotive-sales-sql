
-- ============================================
-- Automotive Sales Business Analytics
-- Author: Yunisha Basnet
-- Database: MySQL 8.0+
-- ============================================

USE finalmodule;

-- 1. Overall Sales KPIs

SELECT
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT VehicleID) AS vehicles_sold,
    COUNT(DISTINCT CustomerID) AS total_customers,
    SUM(Price) AS total_revenue,
    ROUND(AVG(Price), 2) AS average_sale_price
FROM BillOfSale;


-- 2. Revenue by Vehicle Model

SELECT
    p.Model,
    COUNT(*) AS units_sold,
    SUM(b.Price) AS total_revenue,
    ROUND(AVG(b.Price), 2) AS average_price
FROM BillOfSale b
JOIN PriceSticker p
    ON b.VehicleID = p.VehicleID
GROUP BY p.Model
ORDER BY total_revenue DESC;


-- 3. Salesperson Performance

SELECT
    SalespersonName,
    COUNT(*) AS transactions,
    SUM(Price) AS total_revenue,
    ROUND(AVG(Price), 2) AS average_sale
FROM BillOfSale
GROUP BY SalespersonName
ORDER BY total_revenue DESC;


-- 4. Customer Purchase Analysis

SELECT
    c.CustomerID,
    COUNT(b.BillOfSaleID) AS purchases,
    SUM(b.Price) AS total_spending
FROM CustomerData c
JOIN BillOfSale b
    ON c.CustomerID = b.CustomerID
GROUP BY c.CustomerID
ORDER BY total_spending DESC;


-- 5. Vehicle Category Analysis
-- Demonstrates CASE WHEN

SELECT
    CASE
        WHEN p.Model LIKE '%SUV%' THEN 'SUV'
        WHEN p.Model LIKE '%Truck%' THEN 'Truck'
        WHEN p.Model LIKE '%Sedan%' THEN 'Sedan'
        ELSE 'Other'
    END AS vehicle_category,
    COUNT(*) AS units_sold,
    SUM(b.Price) AS revenue
FROM BillOfSale b
JOIN PriceSticker p
    ON b.VehicleID = p.VehicleID
GROUP BY vehicle_category
ORDER BY revenue DESC;


-- 6. Monthly Reported Sales
-- Based on salesperson performance reports

SELECT
    DATE_FORMAT(MonthYear, '%Y-%m') AS sales_month,
    SUM(TotalSalesValue) AS reported_revenue,
    SUM(TotalCommissionEarned) AS total_commission
FROM SalespersonPerformanceReport
GROUP BY DATE_FORMAT(MonthYear, '%Y-%m')
ORDER BY sales_month;


-- 7. Salesperson Revenue Ranking
-- Demonstrates CTE and window function

WITH salesperson_sales AS (
    SELECT
        SalespersonName,
        SUM(Price) AS revenue
    FROM BillOfSale
    GROUP BY SalespersonName
)
SELECT
    SalespersonName,
    revenue,
    DENSE_RANK() OVER (
        ORDER BY revenue DESC
    ) AS revenue_rank
FROM salesperson_sales;


-- 8. Revenue Contribution Percentage

SELECT
    p.Model,
    SUM(b.Price) AS revenue,
    ROUND(
        SUM(b.Price) * 100.0 /
        NULLIF(SUM(SUM(b.Price)) OVER (), 0),
        2
    ) AS revenue_percentage
FROM BillOfSale b
JOIN PriceSticker p
    ON b.VehicleID = p.VehicleID
GROUP BY p.Model
ORDER BY revenue DESC;


-- 9. Above-Average Sales
-- Demonstrates subquery

SELECT
    BillOfSaleID,
    VehicleID,
    Price
FROM BillOfSale
WHERE Price > (
    SELECT AVG(Price)
    FROM BillOfSale
)
ORDER BY Price DESC;


-- 10. Commission Rate Analysis

SELECT
    SalespersonID,
    SUM(TotalSalesValue) AS reported_sales,
    SUM(TotalCommissionEarned) AS commission,
    ROUND(
        SUM(TotalCommissionEarned) * 100.0 /
        NULLIF(SUM(TotalSalesValue), 0),
        2
    ) AS commission_rate_pct
FROM SalespersonPerformanceReport
GROUP BY SalespersonID
ORDER BY reported_sales DESC;

