--															WINDOW FUNCTIONS

-- FIND TOTAL SALES ACROSS ALL ORDERS
--SELECT
--sum(Sales) TotalSales
--FROM Sales.Orders

-- Find Total Sales Across each product
--select 
--	ProductID,
--	sum(Sales) TotalSales
--from sales.Orders
--group by ProductID

-- Find Total Sales Across each product
-- ADDTIONALLY PROVIDE DETAILS SUCH ORDER ID AND ORDER DATE
/*
select 
	OrderID,OrderDate, 
	ProductID,
	sum(Sales) TotalSales
from sales.Orders
*/
--group by ProductID -- NOW THERE WILL BE ERROR BECAUSE OF THERE ARE 3 DIMENSIONS THATS Y IT WONT WORK

-- SO NOW FOR THIS WE HAVE TO USE  >> WINDOW FUNCTIONS 

--select 
--	OrderId,
--	OrderDate,
--	ProductId,
--	sum(Sales) Over(PARTITION BY ProductId) --  OVER () THIS IS WINDOW FUNCTION
--FROM Sales.Orders


-- FIND TOTAL SALES FOR ACROSS ALL ORDERS
-- ADDITIONALLY PROVIDE DETAILS SUCH AS ORDERID , ORDERDATE
-- FIND THE TOTAL SALES EACH PRODUCT
-- FIND THE TOTAL SALES FOR EACH COMBINATIONS OF PRODUCT AND ORDER STATUS

--SELECT
--	OrderID,
--	OrderDate,
--	ProductID,
--	OrderStatus,
--	Sales,
--	Sum(Sales) Over() TotalSales,
--	Sum(Sales) Over(PARTITION BY ProductID) Total_Sales_Each_Product,
--	Sum(Sales) Over(PARTITION BY ProductID,OrderStatus) Total_Sales_Order_Status
--FROM Sales.Orders


-- ORDER BY
-- RANK EACH ORDER BASED ON BY THEIR SALES FROM HIGHEST TO LOWEST
-- ADDITIONALLY PROVIDE DETAILS SUCH ORDERID , ORDER DATE

--SELECT	
--	OrderID,
--	OrderDate,
--	Sales,
--	RANK() OVER(ORDER BY Sales DESC) HIGH_TO_LOW
--FROM Sales.Orders


-- FRAME CLAUSE

-- Calculate Total Sales by Order Status for current and next two orders 
--SELECT
--    OrderID,
--    OrderDate,
--    ProductID,
--    OrderStatus,
--    Sales,
--    SUM(Sales) OVER (
--        PARTITION BY OrderStatus 
--        ORDER BY OrderDate 
--        ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING
--    ) AS Total_Sales
--FROM Sales.Orders;

-- Calculate Total Sales by Order Status for current and previous two orders 
--SELECT
--    OrderID,
--    OrderDate,
--    ProductID,
--    OrderStatus,
--    Sales,
--    SUM(Sales) OVER (
--        PARTITION BY OrderStatus 
--        ORDER BY OrderDate 
--        ROWS 2 PRECEDING
--    ) AS Total_Sales -- ( ROWS BETWEEN 2 PRECEDING AND CURRENT ROW ) both r same
--FROM Sales.Orders;


-- Calculate Total Sales by Order Status from previous two orders only 
--SELECT
--    OrderID,
--    OrderDate,
--    ProductID,
--    OrderStatus,
--    Sales,
--    SUM(Sales) OVER (
--        PARTITION BY OrderStatus 
--        ORDER BY OrderDate 
--        ROWS 2 PRECEDING
--    ) AS Total_Sales
--FROM Sales.Orders;

-- Calculate cumulative Total Sales by Order Status up to the current order 
--SELECT
--    OrderID,
--    OrderDate,
--    ProductID,
--    OrderStatus,
--    Sales,
--    SUM(Sales) OVER (
--        PARTITION BY OrderStatus 
--        ORDER BY OrderDate 
--        ROWS UNBOUNDED PRECEDING
--    ) AS Total_Sales
--FROM Sales.Orders;

---------------------------------------------------------------------
-- RULES

-- #1 WHERE IS FIRST EXECUTED THEN WINDOW FUNC

--SELECT
--	OrderID,
--	OrderStatus,
--	ProductId,
--	Sum(Sales) Over(partition by OrderStatus) TotalSales
--From Sales.Orders
--where ProductID in (101,102)

-- #2 GROUP BY AND WINDOW FUNC CAN ONLY WORK IN SAME COLUMN 
-- Rank Customers based on their total sales (  gb and rank cannot work directly )  
--SELECT
--	CustomerID,
--	Sum(Sales) TotalSales,
--	Rank() over(order by sum(sum(sales)) desc) RankCustomers
--From Sales.Orders
--GROUP BY CustomerID