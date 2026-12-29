Drop database if exists Employee_Database;

-- Creating database
create database Employee_Database;

-- Using Employee_Database
use Employee_Database;

-- Creating Departments table
create table Departments (
	department_id int primary key,
	department_name varchar(50)
);
-- Creating Location table
create table Location (
	location_id int primary key,
	location_name varchar(100)
);
-- Creating Employees table
create table Employees (
	employee_id int primary key,
	Employee_name varchar(50),
	Gender varchar(10),
	Age tinyint,
	Hire_date date,
	Designation varchar(50),
	Salary decimal(10,2),
	department_id int,
	location_id int,

	foreign key(department_id) references Departments(department_id),
	foreign key(location_id) references Location(location_id)
);

/*
Departments Table
1. Ensure that the "department_id" uniquely identifies each department.
2. Set up constraints on the "department_name" to avoid duplicate and null entries.
*/

alter table Departments
modify department_name int not null unique;

/*
Locations Table
Establish a mechanism to automatically generate unique identifiers for each location, ensuring that they are incremented sequentially.
*/

-- Find the Foreign Key Constraint
show create table employees;

-- Drop the foreign key constraint
alter table employees
drop foreign key employees_ibfk_2;

-- add AUTO_INCREMENT to the Parent Column
alter table location
modify location_id int auto_increment;

-- Re-add the Foreign Key Constraint 
alter table employees
ADD constraint employees_ibfk_2
foreign key (location_id) references location(location_id);


-- Employees Table

-- Create a restriction to ensure that the employee's name is always provided.
alter table employees
modify column Employee_name varchar(50) not null;

-- Limit the acceptable values for the "gender" field to only 'M' or 'F'
alter table employees
add constraint ck_gender check (Gender IN ('M', 'F'));

-- Enforce a condition to ensure that the employee's age is 18 or above
alter table employees
add constraint emp_gender check (Age >= 18);

-- Automatically assign the current date to the "hire_date" field if not specified.
alter table employees
modify column Hire_date date default (current_date());


