-- Task DDL Commands

-- Creating database
create database Employee_Database;

-- Using Employee_Database
use Employee_Database;

-- Creating Departments table
create table Departments (
department_id int auto_increment not null primary key,
department_name varchar(50) not null
);
-- Creating Location table
create table Location (
location_id int auto_increment not null primary key,
location_name varchar(100) not null
);
-- Creating Employees table
create table Employees (
employee_id int auto_increment not null primary key,
Employee_name varchar(50) not null,
Gender varchar(10) not null,
Age tinyint not null check(Age >= 18),
Hire_date date not null default (current_date()),
Designation varchar(50) not null,
Salary decimal(10,2) not null check(Salary > 25000),
department_id int,
location_id int,

foreign key(department_id) references Departments(department_id),
foreign key(location_id) references Location(location_id)
);

-- Table Alteration (ALTER)

-- Adding new column "Email" into Employees Table
alter table Employees
add column Email varchar(50) unique;

-- Modifiying the data type of the "designation" column in the Employees table
alter table Employees
modify column Designation varchar(100);

-- Drop the “age” column from the Employees table
alter table Employees
drop column Age;

-- Rename the “hire_date” column to “date_of_joining”
alter table Employees
rename column Hire_date to Date_of_joining;

-- Table Renaming

-- Rename the "Departments" table to "Departments_Info"
rename table Departments to Departments_Info;

-- Rename the "Location" table to "Locations"
rename table Location to Locations;

-- Table Truncation (TRUNCATE)

-- Truncate the Employees table
truncate table Employees;

-- Database & Table Dropping (DROP)

-- Drop the Employees table
Drop table Employees;

-- Drop the employee_database
Drop database employee_database;