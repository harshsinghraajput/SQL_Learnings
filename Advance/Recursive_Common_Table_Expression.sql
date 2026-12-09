-- RECURSIVE COMMON TABLE EXPRESSION

-- Generate a Sequence of Numbers from 1 to 20
--with series as(
--	select
--	1 as MyNumber
	
--	union all
		
--	select
--	MyNumber + 1
--	from series
--	where MyNumber < 200
--)

--select * 
--from series
--OPTION(MAXRECURSION 5000)
/*
		EXTRA GYAN
			-- BY DEAFULT WE CAN ONLY SET RECURSION TILL 100 BUT IF WE WANT TO EXTEND THE RECUURSION THEN
                 -- THIS SHOW THAT OUR RECUURSION IS EXTENDED TILL 5000 - OPTION(MAXRECURSION 5000)
*/


-- SHOW THE EMPLOYEE HIEARCHY  BY DISPLAYING THE EMPLOYEE LEVEL WITHIN THE ORGANISATION

with cte_emp_hiearchy as 
(
	-- Anchor Query
	select
		EmployeeID,
		FirstName,
		ManagerID,
		1 as Level
	from sales.Employees
	where ManagerID is null

	union all

	-- Recursive Query
	select
		e.EmployeeID,
		e.FirstName,
		e.ManagerID,
		Level + 1
	from sales.Employees e
	inner join cte_emp_hiearchy ceh
	on e.ManagerID = ceh.EmployeeID
)
select *
from cte_emp_hiearchy