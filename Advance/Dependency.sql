-- DEPENDENCY

-- NON-CORELATED SUBQUERY
-- SHOW ALL CUSTOMER DETAILS AND FIND THE TOTAL ORDERS OF EACH CUSTOMER
SELECT *,
(SELECT COUNT(*) FROM SALES.Orders o WHERE c.CustomerID = o.CustomerID) TotalSales
FROM Sales.Customers c


-- CORRELATED SUBQUERY
-- SHOW ALL DETAILS OF ORDERS MADE BY CUSTOMER IN GERMANY
--SELECT
--*
--FROM SALES.Orders o
--WHERE EXISTS(SELECT 1
--			 FROM Sales.Customers c
--			 WHERE Country = 'Germany'
--			 and o.CustomerID = c.CustomerID) 

-- o.customerID is used which means it is dependent on mainquery so its correlated
