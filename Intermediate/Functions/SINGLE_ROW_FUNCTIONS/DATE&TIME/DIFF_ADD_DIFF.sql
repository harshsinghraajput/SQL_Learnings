-- Calculation

-- DATEADD ( ADDITION OR SUBSTRACTION )
--SELECT
--	OrderID,
--	OrderDate,
--	DATEADD(day , -6 , OrderDate) SIX_DAYS_BEFORE,
--	DATEADD(month , 3 , OrderDate) THREE_MONTHS_LATER,
--	DATEADD(year , 2 , OrderDate) TWO_YEARS_LATER
--FROM Sales.Orders

-- DATEDIFF
-- Calculate the age
--SELECT 
--	EmployeeID,
--	FirstName,
--	LastName,
--	BirthDate,
--	DATEDIFF(year , BirthDate , GETDATE()) AGE
--FROM Sales.Employees

-- Find the avg shipping duration in days for each month
--select
--	MONTH(OrderDate) as ORDERDATE,
--	AVG(DATEDIFF(day , OrderDate, ShipDate)) avg_ship
--from Sales.Orders
--GROUP BY MONTH(OrderDate)

-- Time Gap Analaysis
-- Find the no of days b/w order and the prev order
-- select 
--	OrderID,
--	OrderDate CurrentDate,
--	LAG(OrderDate) OVER(ORDER BY OrderDate) PreviousOrderDate,
--	DATEDIFF(day , LAG(OrderDate) OVER(ORDER BY OrderDate) , OrderDate) N_OF_DAYS
-- from Sales.Orders