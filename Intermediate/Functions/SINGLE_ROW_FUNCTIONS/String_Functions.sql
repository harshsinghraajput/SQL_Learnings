-- CONCAT
-- UPPER , LOWER
-- COMBINE FIRSTNAME AND COUNTRY
--SELECT 
--	first_name,
--	country,
--	CONCAT (first_name, '-'  ,country) as name_country,
--	lower(first_name) as lower_firstname,
--	upper(country) as upper_country
--FROM customers

-- TRIM
select 
	first_name,
	len(first_name) len_name,
	len(trim(first_name)) len_trim_name,
	len(first_name) - len(trim(first_name)) flag
FROM customers
WHERE first_name  != TRIM(first_name)


-- REPLACE 
--SELECT
--		'9044-4040-57' NUMBER,
--		REPLACE('9044-4040-57','-','') MOB_NUMBER

-----------------------------------------------------CALCULATION-------------------------------------------
-- LEN
--SELECT
--	first_name,
--	len(first_name) length_name
--from customers

-----------------------------------------------------STRING EXTRACTION-------------------------------------
-- LEFT RIGHT
--SELECT 
--	first_name,
--	left(trim(first_name) , 2 ) as first_2_char,
--	right(trim(first_name) , 2 ) as last_2_char
--from customers

-- SUBSTRING
SELECT 
	first_name,
	SUBSTRING(trim(first_name) , 2 , LEN(first_name)) AS SUBNAME
from customers