---- FORMAT
--SELECT
--	OrderID,
--	CreationTime,
--	FORMAT(CreationTime , 'dd')dd,
--	FORMAT(CreationTime , 'ddd')ddd,
--	FORMAT(CreationTime , 'dddd')dddd,
--	FORMAT(CreationTime , 'MM')MM,
--	FORMAT(CreationTime , 'MMM')MMM,
--	FORMAT(CreationTime , 'MM')MMMMM

--FROM SALES.Orders

-- SHOW CREATION TIME OF 
	-- DAY WED JAN Q1 2025 12:34:56 PM

--select 
--	OrderID,
--	CreationTime,
--	'Day ' + format(CreationTime , 'ddd MMM')+' Q' + DATENAME(quarter , CreationTime)+' ' + format(CreationTime,'yyyy HH:mm:ss tt') CustomeFormat 
--FROM Sales.Orders

---- Report making
--select 
--	FORMAT(OrderDate , 'MMM yy') OrderDate,
--	COUNT(*)
--from Sales.Orders
--GROUP BY FORMAT(OrderDate , 'MMM yy')

----------------------------------------------------------CONVERT-----------------------------------------------------------------------------
--SELECT
--	CONVERT(INT , '123'),
--	CONVERT(DATE , '2025-08-20'),
--	CONVERT(datetime , '2025-08-20 18:20:45')


----------------------------------------------------------CAST-------------------------------------------------------------------------------
SELECT
	CAST('123' as int),
	CAST(123 as varchar),
	CAST('2025-08-20' as date),
	CAST('2025-08-20 18:20:45' as datetime2)

