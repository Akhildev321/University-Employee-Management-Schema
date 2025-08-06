create database UniversityDB;
USE UniversityDB;

-- creating Employees table
create table Employees(
id integer primary key,
name text not null,
age integer default 25,
department text,
salary real,
manager_id integer
);

-- inserting data into Employees table
insert into Employees (id,name,age,department,salary,manager_id)
values (1, 'Akhil Dev', 24, 'Developer', 47500, NULL),
(2, 'Amit Yadav', 22, 'Marketing', 47000, 1001),
(3, 'Sneha Roy', 23, 'HR', NULL, NULL),
(4, 'Priya Mehta', 28, 'HR', NULL, NULL),
(5, 'Raj Patel', DEFAULT, 'Engineering', NULL, NULL);

-- INSERT OPERATIONS
INSERT INTO Employees(id,name,age,department,salary,manager_id) values (6, 'Mahesh babu', 27, 'Team Lead', 100000, NULL);
INSERT INTO Employees(id,name,age,department,salary,manager_id) values (7, 'Thala', 44, 'Head', 30000, NULL);
INSERT INTO Employees(id,name,age,department,salary,manager_id) values (8, 'Cherry', 40, 'Bench', 10000, NULL);
INSERT INTO Employees (id,name,age,department,salary,manager_id)
values (7, 'Nikhil', 24, 'Tester', 40000, NULL),
(8, 'Amit Yadav', 22, 'Manager', 45000, 1002),
(9, 'Vamshi', 24, 'Analyst', NULL, NULL),
(10, 'Ravi Sumanth', 28, 'HR', 30000, NULL);

-- UPDATE OPERATIONS
update Employees
set salary = 44500
where salary is NULL and id > 0;

update Employees 
set salary = salary + 5000
where salary > 40000 and id > 0;

UPDATE Employees
SET salary = salary * 0.95
WHERE salary IS NOT NULL and id > 0;

UPDATE Employees
SET age = age + 1
WHERE age = 23 and id = 3;

UPDATE Employees
SET age = 30
WHERE department = 'Marketing' and id = 2;

-- DELETE OPERATIONS
delete from Employees
where id = 7 and salary= 10000;

delete from Employees
where department = 'HR' and salary < 40000 and id >0;

delete from Employees 
where manager_id = 1002 and id = 8;

select * from Employees;
