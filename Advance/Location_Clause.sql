--												LOCATION CLAUSE

-- FROM

-- Find the products that have a price 
-- higher than the avg price of all products
--SELECT * 
--FROM(
--		SELECT
--			ProductID,
--			Price,
--			avg(Price) over() AvgPrice
--		FROM SALES.Products
--)t
--where price > AvgPrice

--Rank Customer Based on their total amount of sales

--select * ,
--rank()over(order by totalSales DESC) RANKCx
--from(	
--		select
--			sum(sales) totalSales
--		from Sales.Orders
--		group by CustomerID)t



-- SELECT

-- SHOW PRODUCT ID , PRODUCT NAME , PRICE AND TOTAL NO OF ORDERS
--SELECT
--	ProductID,
--	Product,
--	Price,
--	(select count(*) from sales.Orders) TotalOrders
--FROM Sales.Products


-- JOIN

-- all Customer details and find the total orders of each cx

--SELECT
--*
--FROM SALES.Customers c
--LEFT JOIN(
--			SELECT
--				CustomerID,
--				COUNT(*) TotalOrders
--			FROM SALES.Orders
--			group by CustomerID
--)o
--ON c.CustomerID = o.CustomerID



-- WHERE

-- COMPARISION OPERATORS
-- Find the products that have a price higher than the avg price of all products

--select	
--	ProductID,
--	Price,
--	(select avg(price) from sales.Products) AvgPrice
--from Sales.Products
--where Price > (select avg(price) from sales.Products)



-- Logical Operators

-- IN OPERATOR
-- Show details of orders made by customer in Germany

--select * 
--from sales.Orders
--where CustomerID IN (select CustomerID from sales.Customers where Country = 'Germany')

-- Show details of orders made by customer not in Germany
--select *
--from sales.Orders
--where CustomerID not in (select CustomerID from sales.Customers where Country = 'Germany')


--ANY OPERATOR
-- FIND FEMALE EMPLOYEES WHOSE SALARIES ARE GREATER THAN THE ANY MALE EMPLOYEE

--SELECT
--	EmployeeID,
--	FirstName,
--	Salary
--FROM SALES.Employees
--WHERE Gender = 'F'
--and Salary > any(select salary from sales.Employees where Gender = 'M');


-- ALL OPERATOR
-- FIND FEMALE EMPLOYEES WHOSE SALARIES ARE GREATER THAN THE ALL MALE EMPLOYEE
--SELECT
--	EmployeeID,
--	FirstName,
--	Salary
--from sales.Employees
--where Gender = 'F'
--AND Salary > ALL(select salary from sales.Employees where Gender = 'M');


--EXISTS

-- SHOW ALL DETAILS OF ORDERS MADE BY CUSTOMER IN GERMANY
--SELECT
--*
--FROM SALES.Orders o
--WHERE EXISTS(SELECT 1
--			 FROM Sales.Customers c
--			 WHERE Country = 'Germany'
--			 and o.CustomerID = c.CustomerID) 
