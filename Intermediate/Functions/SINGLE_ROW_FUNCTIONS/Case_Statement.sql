----------------------------------------------------------CASE STATEMENT--------------------------------------------------------------
-- USE CASES 

-- #1 DATA TRANSFORMATION : DERIVE NEW INFORMATION 
/*
	GENERATE A REPORT SHOWING THE TOTAL SALES FOR EACH CATEGORY
		- HIGH   - SALES > 50
		- MEDIUM - SALES > 20
		- LOW    - EQUAL OR LOWER THAN 20
	SORT ALL FROM HIGHEST TO LOWEST
*/
--SELECT 
--	Category,
--	Sum(Sales) AS TotalSales
--FROM(
--SELECT
--	OrderID,
--	Sales,
--	CASE 
--		WHEN Sales > 50 THEN 'HIGH'
--		WHEN Sales > 20 then 'MEDIUM'
		
--		ELSE 'LOW'
--	END Category
--FROM Sales.Orders
--)t
--GROUP BY Category
--ORDER BY TotalSales DESC

-- #2 MAPPING - TRANSFORM VALUES FROM 1 TO NEW OR ANOTHER VALUE
-- Retrieve employee details with gender displayed full text
--SELECT
--	EmployeeID,
--	FirstName,
--	LastName,
--	Gender,
--	CASE
--		when Gender = 'M' THEN 'MALE'
--		when Gender = 'F' THEN 'FEMALE'
--		else 'Not Available'
--	END GenderFullText
--FROM Sales.Employees


-- Retrieve all details with abbreviated values country code
--select 
--	CustomerID,
--	FirstName,
--	LastName,
--	Country,
--	case
--		when Country = 'Germany' then 'DE'
--		when Country = 'USA' then 'US'
--		ELSE 'N/A'
--	end CountryAbbr,
--	case Country
--		when 'Germany' then 'de'
--		when 'USA' then 'us'
--		ELSE 'N/A'
--	end Country_Quick
--from Sales.Customers


-- >> This extra Stuff is to get the actual insight about how many countries exist without repetation
--select distinct Country
--from sales.Customers


-- #3 Handling Nulls : Replace Nulls with specific values
/*
	>> FIND THE AVG SCORES OF THE CX AND TREAT NULLS AS 0
	>> ADDITIONAL PVD DETAILS SUCH AS CID AND LASTNAME
*/

--SELECT 
--	CustomerID,
--	LastName,
--	Score,
--	AVG(Score) Over() AvgScore_null,
--	case
--		when Score is null then 0
--		else Score
--	END ScoreClean,
--	AVG(
--	case
--		when Score is null then 0
--		else Score
--	END
--	) OVER () AVG_CLEAN
--FROM Sales.Customers

-- #4 Conditon Aggregation : Apply aggregates func only on subsets of data ( who full fills the certain conditions)
-- Count how many times each cx has made on order with sales > 30

Select 
	CustomerID,
	SUM(case
		when Sales > 30 then 1
		else 0
	end) TotalOrderHighSales,
	Count(*) TotalOrders
from sales.Orders
group by CustomerID

