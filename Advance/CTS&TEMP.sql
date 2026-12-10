-- CTAS AND TEMP TABLES
--if OBJECT_ID('sales.MonthlyOrders','U')is not null
--	drop table sales.MonthlyOrders
--go
--SELECT	
--	DATENAME(month,OrderDate) OrderMonth,
--	Count(OrderID) TotalOrders
--into sales.MonthlyOrders
--FROM SALES.Orders
--group by DATENAME(month,OrderDate)



-- TEMP 
--SELECT * 
--	into #Orders
--FROM Sales.Orders

-- delete orders where it is delivered
--delete from #Orders
--where OrderStatus = 'Delivered' 

--select *
--from #Orders

-- Create a CTAS TABLE WITH TEMP DATA
--SELECT * 
--INTO SALES.ORDERSTEST
--FROM #Orders
