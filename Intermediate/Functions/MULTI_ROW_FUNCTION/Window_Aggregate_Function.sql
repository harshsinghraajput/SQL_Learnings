-- WINDOW AGGREGATION FUNCTION

-- COUNT

-- TOTAL NO OF ORDERS
-- Addittionally provide details of orderid and orderdate
-- total no of orders for each customer
--select
--	OrderID,
--	OrderDate,
--	count(*) over()TotalOrders,
--	customerID,
--	count(*) over(partition by CustomerID) Cx_count
--from Sales.Orders


-- find the total no of cx
-- provide all cx details
-- total scores

--select 
--	*,
--	COUNT(*) over () totalcx,
--	count(Score) over() TotalScores
--from sales.Customers


-- Find wheather the table orders contains any duplicate rows
--select 
--	OrderID,
--	count(*) over (partition by orderid) Non_Duplicate -- If values > 1 then duplicate values || If 1 then NO DUPLCIATE VALUES
--from Sales.Orders

-- CHECK FOR VALUES > 1
--SELECT * 
--FROM (
--	select 
--		OrderID,
--		count(*) over (partition by OrderID) CheckPk
--	from Sales.OrdersArchive
--)t where CheckPk > 1 

--------------------------------------------------------------------------------------------------------------------------------------

-- SUM
-- FIND THE TOTAL SALES ACROSS ALL ORDERS , provide details orderid , orderdate
-- total sales for each product
--SELECT
--	OrderID,
--	OrderDate,
--	Sales,
--	SUM(Sales) Over() TotalSales,
--	sum(sales) over(partition by productid) SalesByProducts
--FROM SALES.Orders


-- Find the % contribution of each product sales to the total sales
--select
--	OrderID,
--	ProductID,
--	Sales,
--	Sum(Sales) over() totalSales,
--	ROUND(CAST(Sales AS Float) / SUM(SALES) OVER() * 100 , 2) Percentagetotal
--from sales.Orders

--------------------------------------------------
-- AVG()
-- FIND THE AVERAGE SALES ACROSS ALL ORDERS , ADD DETAILS LIKE O.ID AND O.DATE
-- AND FIND THE AVG SALES FOR EACH PRODUCT

--SELECT
--	OrderID,
--	OrderDate,
--	Sales,
--	AVG(Sales) OVER() AverageSales,
--	AVG(Sales) OVER(PARTITION BY ProductID) AverageSalesProduct
--FROM SALES.Orders


-- find the avg scores of the cx, cid and lastName

--select
--	CustomerID,
--	LastName,
--	Score,
--	avg(Score) over() AverageScore,
--	coalesce(Score,0) CxScore,
--	avg(coalesce(Score,0)) over() CXAverageScore_NO_NULL
--from sales.Customers


-- Find all orders where sales are higher than the avg sales across all orders ( only that order)
--SELECT *
--FROM(select 
--	OrderID,
--	OrderDate,
--	Sales,
--	avg(Sales) over() AvgSales
--from Sales.Orders
--)t Where Sales > AvgSales 


-- MAX MIN

-- FIND THE HIGHEST AND LOWEST SALES OF ALL ORDERS , O.ID O.DATE
-- FIND THE HIGHEST AND LOWEST SALES FOR EACH PRODUCT

--SELECT
--	OrderID,
--	OrderDate,
--	ProductID,
--	Sales,
--	MAX(Sales) over() HighestSales,
--	MIN(Sales) over() LowestSales,
--	MAX(Sales) over(partition by ProductID) HighestSales_Product,
--	MIN(Sales) over(partition by ProductID) LowestSales_Product
--FROM Sales.Orders


-- Show the employee with highest salary
--select * 
--from(
--	select *,
--		max(salary) over() HighestSalary
--	from sales.Employees
--)t where salary = HighestSalary


-- Find the deviation of each sales from the min and max sales amounts
--select
--	OrderID,
--	OrderDate,
--	ProductID,
--	Sales,
--	max(Sales) over() HighestSales,
--	min(Sales) over() LowestSales,
--	Sales - MIN(Sales) over() DeviationFromMin,
--	MAX(Sales) over() - Sales DeviationFromMax
--from sales.Orders


------------------------------------------------------------------------------------------

--		RUNNING AND ROLLING TOTAL 
-- CALCULATE MOVING AVG OF SALES FOR EACH PROD OVER TIME
-- CALCULATE MOVING AVG OF SALES FOR EACH PROD OVER TIME , INCLUDING ONLY THE NEXT ORDER

SELECT
	OrderID,
	OrderDate,
	ProductID,
	Sales,
	avg(Sales) over(partition by ProductId) AvgByProduct,
	avg(Sales) over(partition by ProductId order by OrderDate) MovingAvg,
	avg(Sales) over(partition by ProductId order by OrderDate ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING ) RollingAvg

FROM SALES.Orders

-- moving avg
/*
	10 avg 10
	20+10/2 avg 15 
	90+20+10/3 avg is 40 ..........
*/