Create database stored_procedure;
use stored_procedure;
CREATE TABLE employees(
   emp_id INT PRIMARY KEY,
   emp_name VARCHAR(50),
   department VARCHAR(50),
   salary DECIMAL(10,2),
   City VARCHAR(50)
);
INSERT INTO employees VALUES
(1,'Anu','HR',30000,'Banglore'),
(2,'Rahul','IT',45000,'chennai'),
(3,'Priya','IT',50000,'Banglore'),
(4,'Arun','Sales',35000,'Mumbai'),
(5,'Meera','HR',40000,'Chennai'),
(6,'Kiran','Finance',55000,'Banglore'),
(7,'Sneha','Sales',38000,'Mumbai');

select*from employees;


DELIMITER //
 CREATE PROCEDURE Getemployees()
 BEGIN
 SELECT*FROM Employees;
 END//
DELIMITER ;
 
 call Getemployees();
 

 DELIMITER //
   CREATE PROCEDURE GetByDepartmenr(IN Dept VARCHAR(50))
   BEGIN
   SELECT*FROM employees WHERE department=dept;
   END//
   DELIMITER ;
   
   call GetByDepartment('IT');
   
   
   DELIMITER //
    CREATE PROCEDURE GetByCity(IN emp_city VARCHAR(50))
    BEGIN
    SELECT*FROM employees WHERE City= emp_city;
    END //
    DELIMITER ;
    
    Call GetByCity('Banglore');
    
    DELIMITER //
    CREATE PROCEDURE GetemployeeDetails(IN DEPT VARCHAR(50),IN min_salary DECIMAL(10,2))
    BEGIN
    SELECT*FROM employees WHERE department=dept AND salary>=min_salary;
    END //
    DELIMITER ;

	call GetemployeeDetails('IT',45000);
    
    
DELIMITER //
CREATE PROCEDURE Getemployeecount(out total INT)
BEGIN
SELECT COUNT(*)INTO total FROM employees;
END //
DELIMITER ;

call Getemployeecount(@result);
SELECT@result;

DELIMITER //
CREATE PROCEDURE Increasesalary(INOUT Sal DECIMAL(10,2))
BEGIN
SET sal=sal+5000;
END //
DELIMITER ;

SET@SALARY=30000;
CALL Increasesalary (@salary);
SELECT@salary;

DELIMITER //
CREATE PROCEDURE updateemployeesalary(IN id INT,IN new_salary DECIMAL(10,2))
BEGIN
UPDATE employees
SET salary=new_salary WHERE emp_id=id;
END //
DELIMITER ;

Call updateemployeesalary(1,40000);

DELIMITER // 
CREATE PROCEDURE Deleteemployee(IN ID INT)
BEGIN
DELETE FROM employee WHERE emp_id=id;
END //
DELIMITER ;

call Deleteemployee(7);

show procedure status where DB='company';

CREATE VIEW emp_view AS SELECT emp_id,emp_name,salary FROM employees;
SELECT*FROM employees;
SELECT*FROM emp_view;
CREATE VIEW IT_employees AS SELECT*FROM employees WHERE department='IT';
SELECT*FROM IT_employees;
CREATE VIEW dept_salary AS SELECT department,
AVG(salary)AS average_salary,
MAX (salary)AS maximum_salary,
MIN(salary)AS minimum_salary FROM employees GROUP BY department;

UPDATE emp_view SET salary=50000 WHERE emp_id=101;
SELECT*FROM employees;








    
    
    
    
   
 
 