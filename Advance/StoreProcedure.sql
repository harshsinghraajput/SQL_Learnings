-- STORE PROCEDURE

-- STEP 1 : WRITE A QUERY
-- FOR US CUSTOMER FIND THE TOTAL NUMBER OF CUSTOMERS AND THE AVERAGE SCORE

-- STEP 2 : TURNING QUERY INTO STORED PROCEDURE

-- STEP 2
--CREATE PROCEDURE GetCustomerSummary as 
--begin
-- STEP 2
-- STEP 1
--SELECT
--	COUNT(*) TOTALCx,
--	avg(Score) AVGScore
--FROM Sales.Customers
--WHERE COUNTRY = 'USA'
-- STEP 1
-- STEP 2
--END

--EXEC GetCustomerSummary -- Execute

-- FOR GERMAN CX FIND THE TOTAL NUMBER OF CX AND THE AVG SCORE
--CREATE PROCEDURE GetCustomerSummaryGermany as
--begin
--SELECT
--	COUNT(*) TOTALCx,
--	avg(Score) AVGScore
--FROM Sales.Customers
--WHERE COUNTRY = 'Germany'
--END

--EXEC GetCustomerSummaryGermany

-- ABOVE IS REPETATION OF CODE LIKE WE ARE ONLY CHECKING COUNTRY BUT FOR DIFFERENT COUNTRY ITS BAD PRACTISE

-- TO AVOID REPETATION
--ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA' as -- USA SET DEFAULT
--begin
--	select
--		count(*) TotalCx,
--		avg(Score) AVGScore
--	from Sales.Customers
--	where Country = @Country
--end;

--exec GetCustomerSummary @Country = 'USA'

--DROP PROCEDURE GetCustomerSummaryGermany;


--DEFINE STORE PROCEDURE

--CREATE PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA'
--AS
--BEGIN
---- FOR US CUSTOMER FIND THE TOTAL NUMBER OF CUSTOMERS AND THE AVERAGE SCORE
--	SELECT
--		count(*) TotalCX,
--		AVG(Score) AVGScore
--	FROM Sales.Customers
--	where Country = @Country

---- Find the Total Number of Orders and Total Sales
--	select
--		count(OrderID) TotalOrder,
--		sum(Sales) TotalSales
--	from sales.orders o 
--	join Sales.Customers c
--	on o.CustomerID = c.CustomerID
--	where c.Country = @Country

--END

--exec GetCustomerSummary

-- Variables

ALTER PROCEDURE GetCustomerSummary @Country nvarchar(50) = 'USA'
AS
BEGIN
-- ERROR HANDLING
BEGIN TRY
DECLARE @TotalCustomer INT , @AVGScore FLOAT;

-- CLEANUP (NO NULL VALUES TO SMASHUP OUR DATA RESULT)
IF EXISTS (SELECT 1 FROM Sales.Customers WHERE SCORE IS NULL AND Country = @Country)
begin
	print('Updating Null Scores to 0');
	update sales.Customers
	set score = 0
	where score is null and Country = @Country;
end
else
begin
	print('No Update Score Found')
end

-- FOR US CUSTOMER FIND THE TOTAL NUMBER OF CUSTOMERS AND THE AVERAGE SCORE
	SELECT
		@TotalCustomer = count(*),
		@AVGScore = AVG(Score)
	FROM Sales.Customers
	where Country = @Country
	
	PRINT 'Total Customers from ' + @Country + ':' + CAST(@TotalCustomer as nvarchar)
	PRINT 'Average Score from ' + @Country + ':' + CAST(@AVGScore as nvarchar)

-- Find the Total Number of Orders and Total Sales
	select
		coUnt(OrderID) TotalOrder,
		sum(Sales) TotalSales
	from sales.orders o 
	join Sales.Customers c
	on o.CustomerID = c.CustomerID
	where c.Country = @Country

END TRY
BEGIN CATCH
		PRINT('An Error Occured.');
		PRINT('Error Message: ' + ERROR_MESSAGE());
		PRINT('Error Number.' + CAST(ERROR_NUMBER() AS NVARCHAR)); 
		PRINT('Error Line: ' + CAST(ERROR_LINE() AS NVARCHAR));
		PRINT('Error Procedure: ' + ERROR_PROCEDURE());
END CATCH


END

exec GetCustomerSummary
