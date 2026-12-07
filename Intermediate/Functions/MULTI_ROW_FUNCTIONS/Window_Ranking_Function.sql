--													 WINDOW RANKING FUNCTION

-- ROW NUMBER
--  Rank the orders based on their sales highest to lowest
--select
--	OrderID,
--	ProductID,
--	Sales,
--	ROW_NUMBER() over(order by sales desc) Sales_Rank 
--from Sales.Orders


-- RANK
--  Rank the orders based on their sales highest to lowest

--SELECT
--	OrderID,
--	OrderDate,
--	Sales,
--	rank() over(order by sales) SalesRank
--FROM Sales.Orders

-- DENSE_RANK
-- Rank the orders based on their sales highest to lowest
--SELECT
--	OrderID,
--	OrderDate,
--	Sales,
--	DENSE_RANK() OVER(ORDER BY Sales DESC) Sales_Dense
--FROM SALES.Orders

-- NTILE 
--SELECT
--	Sales,
--	NTILE(2) OVER(ORDER BY SALES) Two_Bucket,
--	NTILE(3) OVER(ORDER BY SALES) Three_Bucket
--FROM Sales.Orders

-------------------------------------------------------------------------------------------------------------------
--		USE CASES QUESTIONS OF ROW_NUMBER

-- FIND THE TOP HIGHEST SALES FOR EACH PRODUCT
--SELECT
--	OrderID,
--	ProductID,
--	Sales,
--	ROW_NUMBER() over(partition by ProductID order by sales) HighestSales_Product
--FROM Sales.Orders


-- FIND THE TOP HIGHEST SALES FOR EACH PRODUCT
--select * 
--from(select	
--	OrderID,
--	ProductID,
--	sales,
--	ROW_NUMBER() over(partition by ProductID order by Sales DESC) HighestSales_Product
--from sales.Orders)t 
--where HighestSales_Product = 1

-- Find the cx with lowest 2 total of 2 sales
--select*
--from(
--	select
--		CustomerID,
--		Sum(Sales) TotalSales,
--		ROW_NUMBER() over(order by sum(sales)) RankCustomer
--	from Sales.Orders
--	group by CustomerID
--)t
--where RankCustomer <=2


-- Assign uniq id 
--select 
--	ROW_NUMBER() over(order by OrderId, OrderDate) UniqueId,*
--from Sales.OrdersArchive


-- Remove duplicate values
--select * 
--from(
--	select
--		ROW_NUMBER()over(partition by OrderID order by CreationTime DESC) Remove_Duplicates,*
--	from Sales.OrdersArchive
--)t
--where Remove_Duplicates = 1 --  and to get to know about the duplicate values Remove_Duplicate >= 2


-------------------------------------------------------------------------------------------------------------
--			USE CASES OF NTILE

-- Segment all orders into 3 categories : HIGH || MEDIUM || LOW
--SELECT
--	case
--		when buckets = 1 THEN 'HIGH'
--		when buckets = 2 THEN 'MEDIUM'
--		else 'LOW'
--	END SalesSegmentation
--FROM(
--	select
--	OrderID,
--	Sales,
--	ntile(3) over(order by sales desc) buckets
--	from Sales.Orders
--)t

-- DIVIDE THE ORDER INTO 2 GROUP TO MAKE EASY TO EXPORT THE DATA
--SELECT
--	NTILE(4) OVER(ORDER BY OrderID) Buckets,*
--FROM Sales.Orders

-----------------------------------------------------------------------------------------------------------

-- CUME_DIST

-- FIND THE PRODUCT THAT FALL WITHIN THE HIGHEST 40% OF THE PRICES

SELECT * ,
CONCAT(DistRank * 100 , '%') DistRankPercentage
FROM(
	select
		Product,
		Price,
		CUME_DIST() over(order by price desc) DistRank
	from sales.Products
)t
where DistRank <= 0.4

