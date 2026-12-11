--										INDEXES

--		CLUSTERED AND NON-CLUSTERED INDEXES

--CREATE CLUSTERED INDEX idx_DBCustomers_CustomerID on Sales.Customers (CustomerID) -- CLUSTERED BUT CANNOT BE CREATED 1 AT 1DB
--CREATE INDEX idx_DBCustomers_CustomerID on Sales.Customers (CustomerID) -- BY DEFAULT NON-CLUSTERED


--DROP INDEX idx_DBCustomers_CustomerID ON Sales.Customers;

-- FIRST COPY THE COPY OF TABLE

--SELECT * 
--INTO Sales.DBCustomers
--from Sales.Customers

--			THEN CREATE A CLUSTERED
--create clustered index idx_DBCustomers_CustomerID on Sales.DBCustomers (CustomerID)

--select * 
--from Sales.DBCustomers
--where FirstName = 'Anna'

--CREATE INDEX idx_DBCustomers_FirstName on Sales.DBCustomers (FirstName)



--		COLUMN STORE CLUSTERED INDEX

--CREATE CLUSTERED COLUMNSTORE INDEX idx_DBCustomers_CS on Sales.DBCustomers;



--			   HEAP
--SELECT * 
--INTO FactInternetSales_Heap
--from FactInternetSales

--            RowStore
--select *
--into FactInternetSales_RS
--from FactInternetSales

--create clustered index idx_FactInternetSales_RS_PK ON FactInternetSales_RS(SalesOrderNumber, SalesOrderLineNumber);

--			 COLUMNSTORE
--select *
--into FactInternetSales_CS
--FROM FactInternetSales


--create clustered COLUMNSTORE index idx_FactInternetSales_CS_PK ON FactInternetSales_CS;



--			UNIQUE INDEXES
--SELECT * FROM Sales.Products;

--create unique nonclustered index idx_Products_Product
--on Sales.Products (Product)

--			FILTERED INDEXES 
--SELECT * FROM Sales.Customers
--where Country = 'Germany';

--create nonclustered index idx_Customers_Country on Sales.Customers (Country)
--where country = 'USA'




