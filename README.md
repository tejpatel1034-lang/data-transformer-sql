# Data Transformer 

## Project Overview
Data Transformer is a structured SQL project designed to demonstrate advanced database operations and data transformation techniques. The project simulates a corporate data analysis system that manages customer information, sales transactions, and employee performance data.

It focuses on converting raw data into meaningful insights using SQL queries.

---

## Objective
- Apply advanced SQL concepts in a practical scenario
- Perform data transformation and analysis
- Develop strong query-writing skills
- Understand real-world database operations

---

## Features Used

### Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN (implemented using UNION in MySQL)

### Subqueries
- Identify customers with orders above average value
- Identify employees with salaries above average

### Date Functions
- Extract year and month from date
- Calculate date differences using DATEDIFF
- Format date using DATE_FORMAT

### String Functions
- CONCAT for full name generation
- REPLACE for modifying string values
- UPPER and LOWER for case conversion
- TRIM to remove extra spaces

### Window Functions
- Running total using SUM() OVER
- Ranking using RANK()

### CASE Expression
- Assign discounts based on order amount
- Categorize employee salaries (high, medium, low)

---

## Program Structure

### Database
- data_transformer

### Tables

#### customers
- customerid (Primary Key)
- firstname
- lastname
- email
- registrationdate

#### orders
- orderid (Primary Key)
- customerid (Foreign Key)
- orderdate
- totalamount

#### employees
- employeeid (Primary Key)
- firstname
- lastname
- department
- hiredate
- salary

---

## How to Run
1. Create the database:
   ```sql
   create database data_transformer;
2.Subquery to find employees with salaries above the average salary
      
      select * from employees
      where salary > (select avg(salary) from employees); 

Create all tables
Insert sample data (7 records per table)
Execute queries step by step
Key Learnings
Data transformation using SQL
Use of joins and subqueries
Application of window functions
Handling string and date operations
Writing efficient and structured queries
Future Enhancements
Implementation of stored procedures
Creation of views for reporting
Integration with data visualization tools
Query optimization using indexing

## Author

Tej Patel
