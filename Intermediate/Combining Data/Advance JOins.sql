----------------------------------------------------ADVANCED JOINTS-----------------------------------------------------------
--												     LEFT ANTI JOINTS
-- RETURNS PART OF LEFT WHICH DONT HAVE COOMON OF RIGHT

-- Retrive all the information of the customer who have not placed any orders 
--select *
--from customers as c 
--left join orders as o
--on c.id = o.customer_id
--where o.customer_id is null		

--												     RIGHT ANTI JOINTS
-- RETURNS PART OF LEFT WHICH DONT HAVE COOMON OF RIGHT

-- Get all orders without matching the cx 
--select *
--from customers as c 
--right join orders as o
--on c.id = o.customer_id
--where c.id is null	

--												     FULL ANTI JOINTS
-- NO MATCH IN BOTH TABLES

-- Get all orders without matching the cx 
--select *
--from customers as c 
--full join orders as o
--on c.id = o.customer_id
--where c.id is null or o.customer_id is null

--												     INNER ANTI JOINTS
-- Get all the cx along with their orders but only for cx who have placed and order without inner join
--select *
--from customers as c
--left join orders as o
--on c.id = o.customer_id
--where o.customer_id IS NOT NULL

--														CROSS JOINTS

SELECT *
FROM customers
CROSS JOIN orders