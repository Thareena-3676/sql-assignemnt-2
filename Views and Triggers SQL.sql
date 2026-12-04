create database subqueries;
use subqueries;
CREATE TABLE department(
 dept_id INT PRIMARY KEY,
 dept_name VARCHAR(50),
 Location VARCHAR(50)
);
INSERT INTO departments VALUES
(1,'IT','Banglore'),
(2,'HR','chennai'),
(3,'Finance','mumbai'),
(4,'sales','Hyderabad'),
(5,'marketing','pune');

CREATE TABLE employees(
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
age INT,
salary DECIMAL(10,2),
dept_id INT,
experience INT,
city VARCHAR(50),
FOREIGN KEY(dept_id)REFERENCES departments(dept_id)
);

INSERT INTO employees VALUES
(101,'Anu',25,35000,1,2,'Banglore'),
(102,'Rahul',28,55000,1,5,'Banglore'),
(103,'Priya',26,45000,2,3,'chennai'),
(104,'Arun',30,75000,1,7,'Banglore'),
(105,'Sneha',24,30000,3,1,'Mumbai'),
(106,'Kiran',32,80000,3,8,'mumbai'),
(107,'Meera',27,50000,2,4,'chennai'),
(108,'Vijay',29,60000,4,6,'Hyderabad'),
(109,'Neha',23,20000,4,1,'Hyderabad'),
(110,'Amil',35,90000,5,10,'pune'),
(111,'Divya',26,42000,5,3,'Pune'),
(112,'Ravi',31,70000,1,8,'Banglore');

select*from employees;
select*from departments;
select*from employees where salary>(select avg(salary)as average_salary from employees;
select*from employees WHERE dept_id=(SELECT dept_idfrom departments WHERE dept_name='IT');
select*from employees where salary=(select MAX (salary)from employees);
select*from employees where dept_id IN (select dept_idfrom departments where location IN('Banglore','Mumbai')
);
select*from employees
  WHERE dept_id IN(
  SELECT dept_id
  FROM employees
  GROUP BY dept_id
  HAVING AVG(salary)>50000
);
select*from employees where salary>ANY(SELECT salary FROM employees WHERE dept_id=1);
select*from employees where salary>ALL(select salary from employees where dept_id=2);
select emp_name,salary,(select max (salary)from employees)AS highest_salary from employees;
select*from employees e where salary>(select avg(salary)from employees where dept.id=e.dept_id);
select*from employees e where salary=(select max(salary)from employees where dept_id=e.dept_id);
select*from employees where salary>(select avg(salary)from employees);
select*from employees where dept_id=(select max(dept_id)from departments);



