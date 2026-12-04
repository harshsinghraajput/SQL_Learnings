-- DAY || MONTH || YEAR
--select 
--	OrderID,
--	CreationTime,
--	DAY(CreationTime) DAY, 
--	MONTH(CreationTime) MONTH, 
--	Year(CreationTime) YEAR,
--	-- DATEPART
--	DATEPART(day , CreationTime) day_dp,
--	DATEPART(month , CreationTime) month_dp,
--	DATEPART(year , CreationTime) year_dp,
--	DATEPART(hour , CreationTime) hour_dp,
--	DATEPART(week , CreationTime) week_dp,
--	DATEPART(quarter , CreationTime) quater_dp,
--	-- DATENAME
--	DATENAME(weekday , CreationTime) weekday_dn,
--	DATENAME(month , CreationTime) month_dn,
--	DATENAME(day , CreationTime) day_dn, -- output must look same but its a str
--	DATENAME(year , CreationTime) year_dn, -- output must look same but its a str
--	--DATETRUNC
--	DATETRUNC(year , CreationTime) year_dt
--from Sales.Orders

-- day , month and year - always integer return 
-- DATEPART -- SHORTHAND PART IS MM INSTEAD OF MONTH -- always return integer
-- DATENAME -- NAME OF THE MONTH || NAME OF THE DAY -- always return string value 
-- TRUNCDATE -- TRUNCATE THE DATE -- SAME SYNTAX AS DATENAME AND DATEPART ( RESETS THE VALUE )
	-- EX > IF TILL MINUTES WE WANT THEN 2025-01-01 12:34:56.0000000 INSTEAD OF THIS 2025-01-01 12:34:00.0000000
	--    >> TILL HOURS 2025-01-01 12:34:00.0000000 -- 2025-01-01 12:00:00.0000000 LIKE THIS
	--    >> DATE 2025-01-05 00:00:00.0000000 -- 2025-01-01 00:00:00.0000000 (  THERE IS NO DATE LIKE 00 SO 01) RESET
-- CHANGES THE EEND OF DATE OF MONTH -- 2025-01-12 >> 2025-01-31 || 2025-12-01 >> 2025-12-31 


-- THINK U WANT TO EXTRACT THAT HOW MANY ORDERS ARE THERE ACCORDING TO MONTH 
SELECT 
	DATETRUNC(month , CreationTime) Creation,
	COUNT(*)
FROM Sales.Orders
group by datetrunc(month , CreationTime)


-- END OF MONTH
--SELECT 
--	OrderID,
--	CreationTime,
--	EOMONTH(CreationTime) as ENDOFMONTH,
--	DATETRUNC(month, CreationTime) as STARTOFMONTH
--FROM Sales.Orders



-- WHY WE NEED THESE THINGS 

-- REPORT : SALES BY MONTH

-- HOW MANY ORDERS PLACED PERYEAR
SELECT 
	DATENAME(mm ,OrderDate),
	COUNT(*) NOOFORDERS
FROM Sales.Orders
GROUP BY DATENAME(mm ,OrderDate)

-- DATA FILTERING
select *
from Sales.Orders
where MONTH(OrderDate) = 2 
-- INSTEAD OF USE DATENAME WE SHOULD USE DATEPART IN IT


-- DATA TYPE
/*		FUNCTION				DATATYPE
	DATE MONTH YEAR DATEPART >> INT
	DATENAME                 >> STRING
	DATETRUNC				 >> DATETIME
	EOMONTH					 >> DATE
*/

/*
	WHEN TO USE WHICH DATETIME FUNC
		IF WE WANT DAY, MONTH >> NUMERIC ( DAY() , MONTH() ) || FULLNAME ( DATENAME() )
				   YEAR		  >> YEAR()
				   OTHERPARTS >> DATEPART()

*/