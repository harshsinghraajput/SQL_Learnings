
--Q1. Select all columns from Products. How many rows are there?
 --SELECT * FROM Products

 --Q2. List ProductName and UnitPrice for every product, most expensive first.
 --SELECT ProductName , UnitPrice 
 --FROM Products
 --ORDER BY UnitPrice DESC;

 --Q3. Return the top 5 most expensive products (name and price only).
 --SELECT TOP 5 ProductName , UnitPrice
 --FROM Products
 --ORDER BY UnitPrice DESC

 --Q4. List all distinct Country values from Customers.
 --SELECT DISTINCT Country
 --FROM Customers

 --Q5. Find all products where UnitPrice is between 10 and 20 inclusive, sorted by price ascending.
 --SELECT UnitPrice
 --FROM Products
 --WHERE UnitPrice BETWEEN 10 AND 20

--Q6. List the distinct CategoryIDs that have at least one product.
--SELECT DISTINCT CategoryID
--FROM Products
--ORDER BY CategoryID

--Q7. Count products per CategoryID.
--SELECT 
--	CategoryID,
--	COUNT (*) AS ProductCount
--FROM Products 
--GROUP BY CategoryID

--Q8. Average UnitPrice per CategoryID, rounded to 2 decimals.
--SELECT 
--	CategoryID,
--	ROUND(AVG(UnitPrice),2) AS AvgPrice
--FROM Products
--GROUP BY CategoryID

--Q9. Minimum and maximum UnitPrice across all products.
--SELECT MIN(UnitPrice) AS Cheapest , MAX(UnitPrice) AS Expensive
--FROM Products

--Q10. Per SupplierID: product count and most expensive price.
--SELECT 
--	SupplierID,
--	COUNT (*) AS Product_count,
--	MAX(UnitPrice) AS Expensive
--FROM Products
--GROUP BY SupplierID
--ORDER BY SupplierID;


	