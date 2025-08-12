create database data_transformer;

use data_transformer;

create table customers
(customerID int primary key,
FirstName varchar(20) not null,
LastName varchar(20) not null,
email varchar(50) not null,
RegistrationDate date not null);

insert into customers
values(1, 'Amit', 'Sharma', 'amit.sharma@example.com', '2024-05-12'),
(2, 'Priya', 'Verma', 'priya.verma@example.com', '2024-06-18'),
(3, 'Rahul', 'Mehta', 'rahul.mehta@example.com', '2024-07-02'),
(4, 'Sneha', 'Kapoor', 'sneha.kapoor@example.com', '2024-08-25'),
(5, 'Vikas', 'Rao', 'vikas.rao@example.com', '2024-09-10');

create table orders
(orderID int primary key,
customerID int not null,
OrderDate date not null,
TotalAmount decimal(10) not null);

insert into orders
values(101, 1, '2024-06-01', 1500.00),
(102, 2, '2024-06-05', 2750.50),
(103, 3, '2024-07-10', 320.75),
(104, 1, '2024-07-15', 1999.99),
(105, 4, '2024-08-01', 850.00);

create table employees
(employeeID int primary key,
FirstName varchar(10) not null,
LastName varchar(10) not null,
Department varchar(20) not null,
HireDate date not null,
Salary int not null);

insert into employees
values(1, 'Rohan', 'Singh', 'Sales', '2022-03-15', 45000),
(2, 'Neha', 'Patel', 'HR', '2021-07-10', 50000),
(3, 'Amit', 'Kumar', 'IT', '2023-01-20', 60000),
(4, 'Priya', 'Sharma', 'Finance', '2020-11-05', 55000),
(5, 'Vikas', 'Rao', 'Marketing', '2022-09-18', 47000);

--query 1
select * from customers
inner join orders on
customers.customerID = orders.customerID;

--Query 2
select * from customers
left join orders on
customers.customerID = orders.customerID;

--query 3
select * from customers
right join orders on
customers.customerID = orders.customerID;

--Query 4
select * from customers
left join orders on
customers.customerID = orders.customerID
union
select * from customers
right join orders on
customers.customerID = orders.customerID;

--Query 5
select * from orders
where TotalAmount>(select avg(TotalAmount) from orders);

--Query 6
select * from employees
where Salary>(select avg(Salary) from employees);

--Query 7
select year(OrderDate) as year,month(OrderDate) as month from orders;

--Query 8
select orderID,customerID,OrderDate,TotalAmount, 
datediff(curdate(),OrderDate) as days_difference 
from orders;

--Query 9
select OrderDate, 
date_format(OrderDate , '%d-%m-%Y') as formated_date 
from orders;

--Query 10
select concat(FirstName , LastName) as fullName from customers;

--Query 11
select * , 
replace(FirstName,'Rohan','Mohan') as updated_name 
from employees;

--Query 12
select * ,
ucase(FirstName),lcase(LastName) 
from employees;

--Query 13
 select *, trim(email) from customers;

 --Query 14
 --Query 15
select * ,dense_rank() over (order by TotalAmount desc) as rank_ from orders;

--Query 16
select *,
case
when TotalAmount>=2000 then '20%'
when TotalAmount>=1000 then '15%'
when TotalAmount>=500 then '10%'
else 'no discount'
end as discount
from orders;

--Query 17
select *,
case
when Salary>=60000 then 'high'
when Salary>=50000 then 'medium'
else 'low'
end as categories
from employees;