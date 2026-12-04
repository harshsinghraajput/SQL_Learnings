create table projects(
	ProjectID int identity(1,1) primary key,
	ProjectName varchar(100) NOT NULL,
	Budget DECIMAL(12,2),
	DeptID int references Departments(DeptID)
);

select * from Employees

ALTER TABLE Employees
ADD JoiningDate DATE , PhoneNumber varchar(15)

--ALTER TABLE Employees
--ADD CONSTRAINT CHK_Employee_Salary CHECK (Salary >=0 )

select * from Employees


insert into Employees(EmpName , Email , Salary , DeptID)
values
('Suman', 'suman@gmail.com', 60000, 1),
('Karan', 'karan@gmail.com', 32000, 2),
('Anjali', 'anjali@gmail.com', 50000, 3);

-- INCREMENT SALARY BY 10%
update Employees
set salary = salary * 1.10
where DeptID = 1

-- DELETE RAVI
delete from Employees
where EmpName = 'Ravi'

-- Create a total new table by using employee and filter the data then store
SELECT *
into highsalaryemployees
from Employees
where Salary > 40000


-- Move Rahul from IT TO FINANCE
update Employees
set DeptID = (
	select DeptID
	from Departments
	where DeptName = 'Finance'
)
where empname = 'Rahul'

select * from Employees
select * from Departments

DELETE FROM Employees
where Salary < 35000;

CREATE TABLE TempEmployees (
    TempID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeName VARCHAR(100)
);

insert into TempEmployees(EmployeeName)
values('Rahul'),('Amit'),('Priya')

select * from TempEmployees

truncate table TempEmployees;

insert into TempEmployees(EmployeeName)
values('Neha'),('Riya')