--															NULL FUNCTION

-- ISNULL
--SELECT 
--	CustomerID,
--	Score,
--	AVG(ISNULL(Score,0)) OVER () AVGSCORES
--FROM Sales.Customers

-- USE CASE

/*
DATA ABBREVATION KRNE SAY PHELE BHI USE KRNA CHAHIYE THINK IF AVERAGE NIKLNA H AND KOI NULL VALUE K KRN DIFF AVG ATA H
HANDLE THE NULL BEFORE MATHEMATICAL OPERATIONS
HANDLE THE NULL BEFORE JOIN TABLES
*/

-- DISPLAY TGE FULL NAME OF THE CUSTOMER IN A SINGLE FIELD
-- BY MERGING THEIR FIRST AND LAST NAME 
-- ADD 10 BONUS POINTS IN EACH OF CX SCORE

--SELECT 
--	CustomerID,
--	FirstName,
--	LastName,
--	FirstName +' '+COALESCE(LastName , '') AS FULLNAME,
--	COALESCE(Score, 0) + 10 AS Score_10_Bonus

--FROM Sales.Customers

-- SORT ALL TGE CS FROM LOWEST TO THE HIGHEST SCORES,
-- WITH NULL APPEARING LAST

--SELECT 
--	CustomerID,
--	Score
--FROM Sales.Customers
--ORDER BY CASE WHEN SCORE IS NULL THEN 1 ELSE 0 END , Score



-- NULLIF 
-- FINDING THE SALES PRICE FOR EACH ORDER BY DIVIDING THE SALES BY QUANTITY
--SELECT
--	OrderID,
--	Sales / NULLIF(Quantity , 0) as Price
--FROM Sales.Orders

-- ISNULL
--SELECT *
--FROM Sales.Customers
--where Score is null 


-- LEFT ANTI JOIN >> LEFT JOIN + IS NULL
-- List all the details for customer who have not placed any ordres
--select
--c.*,
--o.OrderID
--from sales.Customers c
--left join sales.Orders o
--ON c.CustomerID = o.CustomerID
--where o.CustomerID is null


-------------------------------------------------------------------------------------------------------------
-- IF WE R DEALING WITH NULL EMPTY STRING OR BLANK SPACES
--WITH ORDERS AS(
--SELECT 1 ID,'A' Category UNION
--SELECT 2 , NULL UNION
--SELECT 3 , '' UNION
--SELECT 4 , '  '
--)
--SELECT * , DATALENGTH(CATEGORY) -- LENGTH OF THE DATA  
--FROM ORDERS

-- DATA POLICY
-- WANT ONLY NULL AND EMPTY STRING USE TRIM
--WITH ORDERS AS(
--SELECT 1 ID,'A' Category UNION
--SELECT 2 , NULL UNION
--SELECT 3 , '' UNION
--SELECT 4 , '  '
--)
--SELECT 
--* , 
--DATALENGTH(CATEGORY) CAT_LEN,-- LENGTH OF THE DATA  
--DATALENGTH(TRIM(Category)) Trimmed_blank
--FROM ORDERS

--ONLY USE NULL
--WITH ORDERS AS(
--SELECT 1 ID,'A' Category UNION
--SELECT 2 , NULL UNION
--SELECT 3 , '' UNION
--SELECT 4 , '  '
--)
--SELECT 
--* , 
--NULLIF(TRIM(Category) ,'') ONLY_NULL
--FROM ORDERS

-- UNKNOWN
WITH ORDERS AS(
SELECT 1 ID,'A' Category UNION
SELECT 2 , NULL UNION
SELECT 3 , '' UNION
SELECT 4 , '  '
)
SELECT 
* , 
COALESCE(NULLIF(TRIM(Category) ,'') , 'unknown') NOT_KNOWN
FROM ORDERS