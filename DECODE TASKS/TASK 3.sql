SELECT
SUM(TotalPrice) AS Total_Revenue
FROM `dataset for data analytics`;
SELECT
COUNT(DISTINCT OrderID) AS Total_Orders,
COUNT(DISTINCT CustomerID) AS Total_Customers,
SUM(Quantity) AS Unit_Sold
FROM `dataset for data analytics`;
SELECT
SUM(TotalPrice) / COUNT(DISTINCT OrderID) AS Average_Order_Value
FROM`dataset for data analytics`;
SELECT 
    YEAR(Date) AS year,
    MONTH(Date) AS month,
    SUM(TotalPrice) AS revenue,
    COUNT(DISTINCT OrderID) AS orders
FROM `dataset for data analytics`
GROUP BY YEAR(Date), MONTH(Date)
ORDER BY year, month;
SELECT 
    Product,
    SUM(TotalPrice) AS revenue,
    SUM(Quantity) AS quantity_sold
FROM `dataset for data analytics`
GROUP BY Product
ORDER BY revenue ASC;
SELECT 
    Product,
    SUM(TotalPrice) AS product_revenue,
    ROUND(
        SUM(TotalPrice) * 100.0 /
        (SELECT SUM(TotalPrice) FROM `dataset for data analytics`), 2
    ) AS revenue_percentage
FROM `dataset for data analytics`
GROUP BY Product
ORDER BY revenue_percentage DESC;
SELECT 
    CustomerID,
    COUNT(DISTINCT OrderID) AS orders
FROM `dataset for data analytics`
GROUP BY CustomerID
HAVING COUNT(DISTINCT OrderID) > 1
ORDER BY orders DESC;
SELECT 
    CustomerID,
    SUM(TotalPrice) AS total_spent,
    CASE 
        WHEN SUM(TotalPrice) < 100 THEN 'Low Value'
        WHEN SUM(TotalPrice) < 500 THEN 'Medium Value'
        ELSE 'High Value'
    END AS customer_segment
FROM `dataset for data analytics`
GROUP BY CustomerID;
SELECT 
    AVG(customer_total) AS avg_customer_value
FROM
(
    SELECT 
        CustomerID,
        SUM(TotalPrice) AS customer_total
    FROM `dataset for data analytics`
    GROUP BY CustomerID
) customers;
SELECT 
    OrderStatus,
    COUNT(*) AS number_of_orders
FROM `dataset for data analytics`
GROUP BY OrderStatus;
SELECT 
    ROUND(
        SUM(CASE WHEN OrderStatus = 'Cancelled' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 
        2
    ) AS cancellation_rate
FROM `dataset for data analytics`;

