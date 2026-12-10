-- VIEW

-- CREATE A VIEW OF MONTHLY SUMMARY OF ORDERS

--CREATE VIEW V_Monthly_Summary as (
--	select
--		datetrunc(month , OrderDate) OrderMonth,
--		Sum(Sales) TotalSales,
--		count(OrderID) TotalOrders,
--		SUM(Quantity) TotalQuantities
--	from Sales.Orders
--	group by datetrunc(month , OrderDate)
--)
-- This view can be found in VIEWS >> DBO.___


-- Running Total for my view table

--SELECT
--    OrderMonth,
--    TotalSales,
--    SUM(TotalSales) OVER(ORDER BY OrderMonth) RunningTotal
--FROM dbo.V_Monthly_Summary;


-- DELETE / DROP THE VIEW TABLE
-- DROP VIEW dbo.V_Monthly_Summary;


-- UPDATE AS WELL AS DROP THE PREOVIOUS VIEW
-- IF THERE IS SALES.... EXIST THEN IT WILL BE DROPPED IF NOT THEN IT WILL BE CREATED

--IF OBJECT_ID('Sales.V_Monthly_Summary','V') is not null
--	drop view Sales.V_Monthly_Summary
--go

-- create view Sales.V_Monthly_Summary as (
--	select
--		datetrunc(month , OrderDate) OrderMonth,
--		Sum(Sales) TotalSales,
--		count(OrderID) TotalOrders,
--		SUM(Quantity) TotalQuantities
--	from Sales.Orders
--	group by datetrunc(month , OrderDate)
--)


-- TASK :> Provide view that combine details from orders,products,customers and employees
IF OBJECT_ID('sales.v_order_details_eu','V') is not null
	drop view sales.v_order_details 
go

create view sales.v_order_details_eu as (
	select
		o.OrderID,
		o.OrderDate,
		p.Product,
		p.Category,
		coalesce(c.FirstName,'') + ' ' + coalesce(c.LastName,'') CustomerName,
		c.Country CountryName,
		coalesce(e.FirstName,'') + ' ' +coalesce(e.LastName,'') SalesName,
		e.Department,
		o.Sales,
		o.Quantity
	from sales.Orders o
	left join sales.Products p 
	on p.ProductID = o.ProductID
	left join sales.Customers c
	on c.CustomerID = o.CustomerID
	left join sales.Employees e
	on e.EmployeeID = o.SalesPersonID
	where c.Country != 'USA' -- Only USA CUSTOMERS
)

create view sales.v_order_details_ as (
	select
		o.OrderID,
		o.OrderDate,
		p.Product,
		p.Category,
		coalesce(c.FirstName,'') + ' ' + coalesce(c.LastName,'') CustomerName,
		c.Country CountryName,
		coalesce(e.FirstName,'') + ' ' +coalesce(e.LastName,'') SalesName,
		e.Department,
		o.Sales,
		o.Quantity
	from sales.Orders o
	left join sales.Products p 
	on p.ProductID = o.ProductID
	left join sales.Customers c
	on c.CustomerID = o.CustomerID
	left join sales.Employees e
	on e.EmployeeID = o.SalesPersonID
)