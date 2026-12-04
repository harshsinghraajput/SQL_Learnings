-- Retrieve where score is not equal to 0
-- SELECT * 
-- FROM customers
-- WHERE score != 0 

--Retrieve Customers from Germany

--SELECT *
--FROM customers
--WHERE country = 'Germany'

-- Retrive Cx From Germany but only name and country
SELECT 
	first_name,
	country
FROM customers
WHERE country = 'Germany'