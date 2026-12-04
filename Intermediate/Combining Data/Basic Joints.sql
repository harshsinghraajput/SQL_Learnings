--------------------------------------------------- BASIC JOINTS--------------------------------------------------------------

-- 													 NO JOINTS
--SELECT *
--FROM customers

--SELECT *
--FROM orders


--												    INNER JOINTS
-- Return only the matching data between both the tables ( default is inner join)

-- Get all cx along with orders but only for cx who have placed the order
--select * -- Here we are getting all te details which is not needed  
--select
--	c.id, --  think if we have column name id and id same in both table so we can write customers.id
--		--  To specify that can write tablename.id 
--	c.first_name,
--	c.country,
--	o.order_id,
--	o.sales
--from customers as c -- Alias name 
--inner join orders as o -- Alias name
--on id = customer_id

--												    LEFT JOINTS
-- RETURNS ALL THE PART FROM LEFT AND MATCHING FROM RIGHT

--select 
--	c.id, 
--	c.first_name,
--	c.country,
--	o.order_id,
--	o.sales
--from customers as c
--left join orders as o
--on c.id = o.customer_id

--												     RIGHT JOINTS
-- RETURNS ALL THE PART FROM RIGHT AND MATCHING FROM LEFT

--select 
--	c.id, 
--	c.first_name,
--	c.country,
--	o.order_id,
--	o.sales
--from customers as c
--RIGHT join orders as o
--on c.id = o.customer_id


 --												     FULL JOINTS
-- RETURNS ALL THE PART 

select 
	c.id, 
	c.first_name,
	c.country,
	o.order_id,
	o.sales
from customers as c
FULL join orders as o
on c.id = o.customer_id