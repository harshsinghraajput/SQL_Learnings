 --													VALUE WINDOW FUNCTION
 
 -- LAG AND LEAD

 -- ANALYZE THE MOM PERFORMANCE BY FINDING THE % CHANGE
 -- IN SALES BETWEEN CURRENT AND PREV MONTH

-- select *,
-- CurrentMonthSales - PreviousMonthSales as MOM_Changes,
-- round(cast((CurrentMonthSales - PreviousMonthSales) as float) / PreviousMonthSales * 100 , 1) as Mom_Perc
-- from(
-- -- Till here 1st line
-- SELECT
--	MONTH(OrderDate) OrderMonth,
--	SUM(Sales) CurrentMonthSales,
--	LAG(SUM(Sales)) over(order by month(OrderDate)) PreviousMonthSales
-- FROM Sales.Orders
--group by MONTH(OrderDate))t
  


-- Customer Retention Analysis 
-- Avg orders days
--select
--	CustomerID ,
--	AVG(DateUntilNextOrder) AvgDays,
--	Rank() Over(Order BY coalesce(avg(DateUntilNextOrder),9999999)) RankAvg
--from(select 
--	OrderID,CustomerID,
--	OrderDate CurrentOrder,
--	Lead(OrderDate) over(partition by CustomerID Order BY OrderDate) NextOrder,
--	DATEDIFF(day,OrderDate,Lead(OrderDate)over(partition by CustomerID Order BY OrderDate))DateUntilNextOrder

--from Sales.Orders)t
--group by CustomerID


-- FIND THE HIGHEST AND LOWEST SALES OF EACH PRODUCT
-- Difference in sales between the current and lowest sales

SELECT
	OrderID,
	ProductID,
	Sales,
	FIRST_VALUE(Sales) over(partition by ProductID order by Sales) LowestSales,
	LAST_VALUE(Sales)over(partition by ProductID order by Sales rows between current row and unbounded following) HighestSales,
	-- 2nd way is by doing min max
	min(Sales) over(partition by ProductID) LowestSales2,
	Max(Sales) over(partition by ProductID) HighestSales2,

	Sales - FIRST_VALUE(Sales) over(partition by ProductID order by Sales) SalesDifference
FROM Sales.Orders