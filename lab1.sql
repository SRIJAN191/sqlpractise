#1.	Create a database named dbemp and switch to it.
create database if not exists dbemp1;
use dbemp1;
#2.	Create an employee table with appropriate data 
#types and constraints for employee details.
Create table if not exists employee (
	EmployeeID varchar(10),
    FirstName varchar(20),
    LastName varchar(20),
    Gender char(1),
    DateofBirth date,
    Designation varchar(20),
    DepartmentName varchar(20),
    ManagerId varchar(10),
    JoinedDate date,
    Salary decimal(10,0)
);
#3.	Insert at least two employee records into the employee table.
Insert into employee(
EmployeeID ,FirstName ,LastName ,Gender ,DateofBirth ,
Designation ,DepartmentName ,ManagerId ,JoinedDate ,Salary 
) values(
'002','Season','Maharjan','M','1996-04-02','Engineer',
'Software engineering','','2022-11-02','5000000000'
),(
'005','Srijana','Maharjan','F','2000-04-02','Manager',
'Software engineering','','2025-11-02','9000000');

select FirstName , CURDATE() as CurrentDate , DateofBirth,
timestampdiff(YEAR,DateofBirth,CURDATE()) as age
from employee;

select * from employee where
timestampdiff(YEAR,DateofBirth,CURDATE()) >20 ;

#write a query to find the oldest employee
select * from employee
where DateofBirth = (select min(DateofBirth) from employee);

select * from employee
where DateofBirth = (select max(DateofBirth) from employee);

#Display the maximum slaray depratment wise
select DepartmentName, Max(Salary) as MaxSalary
from employee Group By DepartmentName;

#display the minimum Salary department wise
select DepartmentName , min(Salary) as MinSalary
from employee Group By DepartmentName;

#10 Lis the employees who act as a manager
select FirstName,Lastname from employee where
EmployeeID in (select ManagerId from employee);