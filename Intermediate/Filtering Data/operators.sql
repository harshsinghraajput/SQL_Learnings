-- Between
--select *
--from customers
--where score between 100 and 500

-- In / Not In 
-- Retrieve all cx from germany or usa
--select *
--from customers
----where country = 'Germany' or country = 'USA'   -- This is first way
--where country in ('Germany' , 'USA')

-- Pattern - Like
-- Find all cx which names start with M
select * 
from customers
--where first_name LIKE 'M%'

-- Find all customers whose name ends with n
--where first_name LIKE '%n'

-- Find all customers whose firstname contains 'r'
--where first_name like '%r%'

-- Find all customers whose firstname contains 'r' in 3rd postion
where first_name like '__r%'