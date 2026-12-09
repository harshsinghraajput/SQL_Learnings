-- Common Table Expression 

-- STANDALONE COMMON TABLE EXPRESSION AND MULTIPLE STANDALONE COMMON TABLE EXPRESSION

-- Step1: Find the total Sales Per Customer (Standalone CTE)
WITH CTE_Total_Sales AS
(
    SELECT
        CustomerID,
        SUM(Sales) AS TotalSales
    FROM Sales.Orders
    GROUP BY CustomerID
)
-- Step2: Find the last order date for each customer (Standalone CTE)
, CTE_Last_Order AS
(
    SELECT
        CustomerID,
        MAX(OrderDate) AS Last_Order
    FROM Sales.Orders
    GROUP BY CustomerID
)
-- Step3: Rank Customers based on Total Sales Per Customer (Nested CTE)
, CTE_Customer_Rank AS
(
    SELECT
        CustomerID,
        TotalSales,
        RANK() OVER (ORDER BY TotalSales DESC) AS CustomerRank
    FROM CTE_Total_Sales
)
-- Step4: Segment customers based on their total sales (Nested CTE)
, CTE_Customer_Segments AS
(
    SELECT
        CustomerID,
        TotalSales,
        CASE 
            WHEN TotalSales > 100 THEN 'High'
            WHEN TotalSales > 80  THEN 'Medium'
            ELSE 'Low'
        END AS CustomerSegments
    FROM CTE_Total_Sales
)
-- main query

select
	c.CustomerID,
	c.FirstName,
	c.LastName,
	cts.TotalSales,
	clo.Last_Order,
	crc.CustomerRank,
    ccs.CustomerSegments
from sales.Customers c
left join CTE_Total_Sales cts -- # 1
on cts.CustomerID = c.CustomerID -- # 1
left join CTE_Last_Order clo -- # 2
on clo.CustomerID = c.CustomerID -- # 2
left join CTE_Customer_Rank crc -- # 3
on crc.CustomerID = c.CustomerID -- # 3 
left join CTE_Customer_Segments ccs
on ccs.CustomerID = c.CustomerID

WHERE cts.TotalSales IS NOT NULL
ORDER BY crc.CustomerRank;