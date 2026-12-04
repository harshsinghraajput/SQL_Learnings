-- Using sales db , retrieve all the orders of along with customer , prdouct and employee details 
-- Order id , cx name , prd name , sales , price , sales person name 

select 
	o.OrderID,
	o.Sales,
	c.FirstName as CustomerFirstName,
	c.LastName as CustomerLastName,
	p.Product as ProductName,
	p.Price,
	e.FirstName as EmployeeFirstName,
	e.LastName as EmployeeLastName 
from sales.Orders as o
left join sales.Customers as c
on o.CustomerID = c.CustomerID
left join sales.Products as p
on o.ProductID = p.ProductID
left join sales.Employees as e
on o.SalesPersonID = e.EmployeeID



