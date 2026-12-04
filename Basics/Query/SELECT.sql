--USE MyDatabase -- Used to switch between the database

-- Selecting the whole Customers table column
--SELECT *
--FROM customers

-- Retrieve Each cx name , country and score

--SELECT 
--	first_name, 
--	country, 
--	score
--FROM customers

----------------------------------------------------------------------------------------------------------------------------
--																DISTINCT

--Remove all the duplicate values from the table

--SELECT DISTINCT country
--FROM customers


----------------------------------------------------------------------------------------------------------------------------
--																  TOP
--SELECT TOP 3 *
--FROM customers	

-- Cx with top 3 highest score
--SELECT TOP 3 *
--FROM customers
--ORDER BY score DESC

-- Cx with lowest 2 score
--SELECT TOP 2 *
--FROM customers
--ORDER BY score ASC

-- Two most Recent Orders
SELECT TOP 2 *
FROM orders
ORDER BY order_date DESC