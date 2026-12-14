USE amazon_sales_project;

-- Q14. Identify the top 5 most valuable customers using a composite score that combines three key metrics:
-- 1. Total Revenue (50% weight): The total amount of money spent by the customer.
-- 2. Order Frequency (30% weight): The number of orders placed by the customer, indicating their loyalty and engagement.
-- 3. Average Order Value (20% weight): The average value of each order placed by the customer, reflecting the typical transaction size.

USE amazon_sales_project;

WITH customer_metrics AS (
    SELECT
        CustomerID,
        SUM(SalePrice) AS Total_Revenue,
        COUNT(DISTINCT OrderID) AS Order_Frequency,
        AVG(SalePrice) AS Average_Order_Value
    FROM orders
    WHERE Status = 'Delivered'
    GROUP BY CustomerID
),
normalized AS (
    SELECT
        CustomerID,
        Total_Revenue,
        Order_Frequency,
        Average_Order_Value,
        PERCENT_RANK() OVER (ORDER BY Total_Revenue) AS Revenue_Score,
        PERCENT_RANK() OVER (ORDER BY Order_Frequency) AS Frequency_Score,
        PERCENT_RANK() OVER (ORDER BY Average_Order_Value) AS AOV_Score
    FROM customer_metrics
),
scored AS (
    SELECT
        CustomerID,
        Total_Revenue,
        Order_Frequency,
        Average_Order_Value,
        (
            Revenue_Score * 0.50
            + Frequency_Score * 0.30
            + AOV_Score * 0.20
        ) AS Composite_Score
    FROM normalized
)
SELECT
    CustomerID,
    ROUND(Total_Revenue, 2) AS Total_Revenue,
    Order_Frequency,
    ROUND(Average_Order_Value, 2) AS Average_Order_Value,
    ROUND(Composite_Score, 4) AS Composite_Score
FROM scored
ORDER BY Composite_Score DESC
LIMIT 5;


-- Q15. Calculate the month-over-month growth rate in total revenue across the entire dataset. (SQL)
-- For calculating the Month Over Month growth rate in Total Revenue,
-- use the LAG() window function to extract the previous month's revenue
-- and calculate the month-over-month growth rate.

USE amazon_sales_project;

WITH MonthlyRevenue AS (
    SELECT
        DATE_FORMAT(OrderDate, '%Y-%m') AS Order_month,
        SUM(SalePrice) AS TotalRevenue
    FROM orders
    GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
),
PreviousMonth AS (
    SELECT
        Order_month,
        TotalRevenue,
        LAG(TotalRevenue) OVER (
            ORDER BY Order_month
        ) AS PrevMonthRevenue
    FROM MonthlyRevenue
)
SELECT
    Order_month,
    TotalRevenue,
    PrevMonthRevenue,
    ROUND(
        (TotalRevenue - PrevMonthRevenue) * 100.0
        / NULLIF(PrevMonthRevenue, 0),
        2
    ) AS MOM_Growth_Percent
FROM PreviousMonth
ORDER BY Order_month;

-- Q16. Calculate the rolling 3-month average revenue for each product category. (SQL)

USE amazon_sales_project;

WITH cte AS (
    SELECT
        ProductCategory,
        DATE_FORMAT(OrderDate, '%Y-%m') AS Year_month_period,
        SUM(SalePrice) AS Revenue
    FROM orders
    WHERE Status = 'Delivered'
    GROUP BY
        ProductCategory,
        DATE_FORMAT(OrderDate, '%Y-%m')
)
SELECT
    *,
    ROUND(
        AVG(Revenue) OVER (
            PARTITION BY ProductCategory
            ORDER BY Year_month_period
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ),
        2
    ) AS three_month_rolling_avg
FROM cte;

-- Question 17: Update the orders table to apply a 15% discount on the Sale Price for orders placed by customers who have made at least 10 orders.

SELECT
    CustomerID,
    OrderID,
    SalePrice,
    CASE
        WHEN CustomerID IN (
            SELECT CustomerID
            FROM orders
            GROUP BY CustomerID
            HAVING COUNT(DISTINCT OrderID) >= 10
        )
        THEN ROUND(SalePrice * 0.85, 2)
        ELSE 'No discount'
    END AS discounted_price
FROM orders;

-- Question 18: Calculate the average number of days between consecutive orders for customers who have placed at least five orders.

WITH order_gaps AS (
    SELECT
        CustomerID,
        OrderDate,
        LAG(OrderDate) OVER (
            PARTITION BY CustomerID
            ORDER BY OrderDate
        ) AS PreviousOrderDate
    FROM orders
),
eligible_customers AS (
    SELECT
        CustomerID
    FROM orders
    GROUP BY CustomerID
    HAVING COUNT(DISTINCT OrderID) >= 5
)
SELECT
    og.CustomerID,
    ROUND(
        AVG(DATEDIFF(og.OrderDate, og.PreviousOrderDate)),
        2
    ) AS Avg_Days_Between_Orders
FROM order_gaps og
JOIN eligible_customers ec
    ON og.CustomerID = ec.CustomerID
WHERE og.PreviousOrderDate IS NOT NULL
GROUP BY og.CustomerID
ORDER BY Avg_Days_Between_Orders;

-- Question 19: Identify customers who have generated revenue that is more than 30% higher than the average revenue per customer.

WITH CustomerRevenue AS (
    SELECT
        CustomerID,
        SUM(SalePrice) AS TotalRevenue
    FROM orders
    GROUP BY CustomerID
),
AvgRevenue AS (
    SELECT
        AVG(TotalRevenue) AS AvgRevenuePerCustomer
    FROM CustomerRevenue
)
SELECT
    cr.CustomerID,
    ROUND(cr.TotalRevenue, 2) AS TotalRevenue,
    ROUND(ar.AvgRevenuePerCustomer, 2) AS AvgRevenuePerCustomer,
    ROUND(
        (cr.TotalRevenue - ar.AvgRevenuePerCustomer)
        * 100.0 / ar.AvgRevenuePerCustomer,
        2
    ) AS Percent_Above_Average
FROM CustomerRevenue cr
CROSS JOIN AvgRevenue ar
WHERE cr.TotalRevenue > 1.30 * ar.AvgRevenuePerCustomer
ORDER BY cr.TotalRevenue DESC;

-- Question 20: Determine the top 3 product categories that have shown the highest increase in sales over the past year compared to the previous year.

WITH YearlyRevenue AS (
    SELECT
        ProductCategory,
        YEAR(OrderDate) AS OrderYear,
        SUM(SalePrice) AS TotalRevenue
    FROM orders
    WHERE YEAR(OrderDate) IN (2019, 2020)
      AND Status = 'Delivered'
    GROUP BY ProductCategory, YEAR(OrderDate)
),
Revenue AS (
    SELECT
        ProductCategory,
        SUM(CASE WHEN OrderYear = 2020 THEN TotalRevenue ELSE 0 END) AS Revenue_2020,
        SUM(CASE WHEN OrderYear = 2019 THEN TotalRevenue ELSE 0 END) AS Revenue_2019
    FROM YearlyRevenue
    GROUP BY ProductCategory
)
SELECT
    ProductCategory,
    ROUND(Revenue_2019, 2) AS Revenue_2019,
    ROUND(Revenue_2020, 2) AS Revenue_2020,
    ROUND(Revenue_2020 - Revenue_2019, 2) AS IncreasedRevenue,
    ROUND(
        (Revenue_2020 - Revenue_2019) * 100.0
        / NULLIF(Revenue_2019, 0),
        2
    ) AS Growth_Percent
FROM Revenue
ORDER BY IncreasedRevenue DESC
LIMIT 3;