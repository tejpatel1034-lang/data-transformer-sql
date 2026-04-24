-- create database Datatransformer
CREATE DATABASE Datatransformer;

-- create customer table
create table customers (
    customerid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    email varchar(100),
    registrationdate date
);

-- insert customer table
insert into customers values
(1,'john','doe',' john.doe@email.com ','2022-01-10'),
(2,'jane','smith',' jane.smith@email.com ','2021-11-02'),
(3,'tej','patel',' tej.patel@email.com ','2023-03-15'),
(4,'diya','patel',' diya@email.com ','2022-07-20'),
(5,'rahul','shah',' rahul@email.com ','2021-05-18'),
(6,'meena','joshi',' meena@email.com ','2020-09-25'),
(7,'amit','kumar',' amit@email.com ','2023-01-11');

-- create orders table
create table orders (
    orderid int primary key,
    customerid int,
    orderdate date,
    totalamount decimal(10,2)
);

-- insert orders table
insert into orders values
(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75),
(103,3,'2023-07-05',1200.00),
(104,4,'2023-07-07',800.00),
(105,5,'2023-07-09',400.00),
(106,1,'2023-07-10',600.00),
(107,6,'2023-07-12',300.00);

-- create employees table 
create table employees (
    employeeid int primary key,
    firstname varchar(50),
    lastname varchar(50),
    department varchar(50),
    hiredate date,
    salary decimal(10,2)
);

-- insert employees table 
INSERT INTO Employees VALUES
(1,'Tej','Patel','Sales','2024-01-15',50000),
(2,'Vandita','Patel','HR','2022-06-10',60000),
(3,'Diya','Patel','IT','2021-03-25',75000),
(4,'Dev','Rathod','Finance','2020-08-12',45000),
(5,'Preyash','Gandhi','Sales','2023-02-18',52000),
(6,'Nancy','Walker','HR','2019-11-05',80000),
(7,'Steve','Hall','IT','2022-09-30',67000);

-- 1.INNER JOIN: Retrieve all orders and customer details where orders exist
select o.orderid, c.firstname, c.lastname, o.totalamount
from orders o
inner join customers c
on o.customerid = c.customerid;

-- 2.LEFT JOIN: Retrieve all customers and their corresponding orders
select c.firstname, o.orderid, o.totalamount
from customers c
left join orders o
on c.customerid = o.customerid;

-- 3. RIGHT JOIN: Retrieve all orders and their corresponding customers 
select o.orderid, c.firstname
from customers c
right join orders o
on c.customerid = o.customerid;

-- 4.FULL OUTER JOIN: Retrieve all customers and all orders, regardless of matching
select c.customerid, c.firstname, o.orderid
from customers c
left join orders o
on c.customerid = o.customerid
union
select c.customerid, c.firstname, o.orderid
from customers c
right join orders o
on c.customerid = o.customerid;

-- 5.Subeuery to find customers who have placed onders worth mone thaa the arverage amoant
select firstname, lastname
from customers
where customerid in (
    select customerid
    from orders
    where totalamount > (select avg(totalamount) from orders)
);

-- 6.Subquery to find employees with salaries above the average salary
select * from employees
where salary > (select avg(salary) from employees);

-- 7.Extract the year and month from the Orderate
select orderid, year(orderdate) as year, month(orderdate) as month from orders;

-- 8.Calculate the difference in days between two dates
select orderid, datediff(curdate(), orderdate) as days_difference from orders;

-- 9.Format the OrderDate to a more readable format
select orderid,date_format(orderdate,'%d-%b-%Y') as formatted_date from orders;

-- 10.Concatenate FirstName and LastName lo form a full name:
select concat(firstname,' ',lastname) as fullname from customers;

-- 11.select replace(firstname,'john','jonathan')
select replace(firstname,'john','jonathan') from customers;

-- 12.Convert FirstName to uppercase and LastName to lowercase:
select upper(firstname), lower(lastname) from customers;

-- 13 Trim extra spaces from the Email field
select trim(email) from customers;

-- 14.Calculate the running total of TotalAmount for each order
select orderid, totalamount, sum(totalamount) over (order by orderid) as running_total from orders;

-- 15.Rank orders based on TotalAmount using the RANKO function
select orderid, totalamount,rank() over (order by totalamount desc) as rank_order from orders;

-- 16.Assign a discount based on TotalAmount in orders
select orderid, totalamount,
case
    when totalamount > 1000 then '10% discount'
    when totalamount > 500 then '5% discount'
    else 'no discount'
end as discount
from orders;

-- 17.Categorize employees salaries as high, medium or low
select firstname, salary,
case
    when salary >= 70000 then 'high'
    when salary >= 50000 then 'medium'
    else 'low'
end as category
from employees;


