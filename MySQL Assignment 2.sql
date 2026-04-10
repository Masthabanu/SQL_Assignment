USE employee;

INSERT INTO departments(department_id, department_name)
VALUES(101,'Finance'),
(102,'Human Resources'),
(103,'IT'),
(104,'Marketing');

INSERT INTO location(location_id,location)
VALUES(1,'Chennai'),
(2,'Bangalore'),
(3,'Hyderabad'),
(4,'Saudi_Arabia');

INSERT INTO employees(employee_id,employee_name,gender,age,hire_date,designation,salary,department_id,location_id)
VALUES(1,'Arun','M',28,'2017-05-10','Data Analyst',55000,103,1),
(2,'Priya','F',36,'2018-03-15','HR Executive',45000,102,2),
(3,'Mohan','M',32,'2015-07-20','Finance Manager',70000,101,4),
(4,'Mastha','F',21,'2018-01-25','Marketing Analyst',52000,104,3),
(5,'Sughii','M',25,'2018-11-30','Marketing Analyst',52000,103,2),
(6,'Meena','F',47,'2018-09-18','HR Analyst',48000,102,1),
(7,'Vijay','M',31,'2016-06-22','Business Analyst',120000,103,3),
(8,'Anitha','F',37,'2018-02-14','Marketing Executive',42000,104,4),
(9,'Ravi','M',30,'2017-12-01',NULL,50000,101,2),
(10,'Divya','F',45,'2018-08-09','Business Analyst',83000,103,1);

SELECT * FROM employees;
SELECT * FROM departments;
SELECT * FROM location;

SELECT DISTINCT ROUND(salary) FROM employees;

SELECT age AS Employee_age, ROUND(salary) AS Employee_salary
FROM employees;

SELECT * FROM employees
WHERE salary > 50000 AND hire_date < '2016-01-01';

SELECT * FROM employees
WHERE designation IS NULL;

UPDATE employees
SET designation = 'Data Scientist'
WHERE employee_id = 9;

SELECT * FROM employees
ORDER BY department_id ASC, salary DESC;

SELECT * FROM employees
WHERE YEAR(hire_date) = 2018
LIMIT 5;

SELECT SUM(salary) AS Salary_Finace FROM employees
WHERE department_id = 101;

SELECT MIN(age) AS Minimum_Age
FROM employees;

SELECT location_id, MAX(salary) AS Max_Salary
FROM employees
GROUP BY location_id;

SELECT designation ,ROUND(AVG(salary)) AS Avg_Salary FROM employees
WHERE designation LIKE '%analyst'
GROUP BY designation;

SELECT department_id, COUNT(*) AS Employee_Count
FROM Employees
GROUP BY department_id
HAVING COUNT(*) < 3;

SELECT location_id, ROUND(AVG(Age)) AS Avg_Age
FROM Employees
WHERE Gender = 'F'
GROUP BY location_id
HAVING AVG(Age) < 30;

SELECT employees.employee_name,employees.designation, departments.department_name 
FROM  employees
INNER JOIN departments 
ON employees.department_id = departments.department_id;

SELECT departments.department_name, COUNT(employees.employee_id)
FROM departments 
LEFT JOIN employees 
ON departments.department_id = employees.department_id
GROUP BY departments.department_name;

SELECT location.location, employees.employee_name
FROM location
RIGHT JOIN employees
on location.location_id = employees.location_id;

SELECT departments.department_name, location.location
FROM departments
CROSS JOIN Location;

SELECT e1.Employee_name, e2.Employee_name, e1.department_id
FROM Employees e1
JOIN Employees e2
ON e1.department_id = e2.department_id;

SELECT employee_name, designation, salary ,
RANK() OVER (ORDER BY salary DESC) AS Rank_Salary
FROM employees;

SELECT Employee_name, department_id, Salary,
DENSE_RANK() OVER (PARTITION BY department_id ORDER BY Salary DESC) AS Dept_Rank
FROM Employees;

SELECT Employee_name, department_id, Salary,
SUM(Salary) OVER (PARTITION BY department_id ORDER BY employee_id) AS Running_Total
FROM Employees;



