USE employee;
SHOW TABLES;
SELECT *FROM employees;
USE employee;

-- 1. Departments
INSERT INTO departments (department_id, department_name) VALUES
(1, 'Finance'),
(2, 'HR'),
(3, 'IT');

-- 2. Location
INSERT INTO location (location) VALUES
('Kochi'),
('Bengaluru'),
('Chennai');

-- 3. Employees
INSERT INTO employees (
    employee_id, employee_name, gender, age, hire_date,
    designation, department_id, location_id, salary
) VALUES
(101, 'Arjun', 'M', 28, '2015-05-10', 'Data Analyst', 1, 1, 65000.00),
(102, 'Meera', 'F', 26, '2018-03-15', 'Senior Analyst', 3, 2, 55000.00),
(103, 'Rahul', 'M', 32, '2018-07-20', NULL, 2, 3, 45000.00);

INSERT INTO employees (
    employee_id, employee_name, gender, age, hire_date,
    designation, department_id, location_id, salary
) VALUES
(104, 'Anjali', 'F', 27, '2018-01-12', 'Data Analyst', 1, 1, 52000.00),
(105, 'Karthik', 'M', 29, '2018-05-04', 'BI Analyst', 3, 2, 58000.00),
(106, 'Neha', 'F', 25, '2018-09-18', 'Junior Analyst', 2, 3, 48000.00);


SELECT *FROM departments;
select *from location;

-- Q1. DISTINCT: Unique salaries from employees
SELECT DISTINCT salary
FROM employees;

-- Q2. Alias: age as Employee_Age, salary as Employee_Salary
SELECT employee_id, employee_name, age AS employee_age, salary AS employee_salary
FROM employees;

-- Q3a. WHERE: Salary > 50000 and hired before 2016-01-01
SELECT *
FROM employees
WHERE salary > 50000 AND hire_date < '2016-01-01';

-- 3b. UPDATE: Fill missing designation with 'Data Scientist'
SELECT *
FROM employees
WHERE designation IS NULL;
SET SQL_SAFE_UPDATES = 0;
UPDATE employees
SET designation = 'Data Scientist'
WHERE designation IS NULL;

-- Q4. ORDER BY: department_id ASC, salary DESC
SELECT *
FROM employees
ORDER BY department_id ASC, salary DESC;

-- Q5. LIMIT: First 5 employees hired in 2018
SELECT * FROM employees
WHERE YEAR(hire_date) =2018
LIMIT 5;

-- Q6a. SUM: Total salary in Finance department
SELECT SUM(e.salary) AS Total_Finance_Salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
WHERE d.department_name = 'Finance';

-- Q6b. MIN: Minimum age of employees
SELECT MIN(AGE) as Minimum_age
FROM employees;

-- Q7a. GROUP BY: Max salary per location
SELECT l.location, MAX(e.salary) AS Max_Salary
FROM employees e
JOIN location l ON e.location_id = l.location_id
GROUP BY l.location_id, l.location;

-- Q7b. GROUP BY: Avg salary for 'Analyst' designations
SELECT designation, AVG(salary) AS average_salary
FROM employees
WHERE designation LIKE '%Analyst%'
GROUP BY designation;

-- Q8a. HAVING: Departments with < 3 employees
SELECT d.department_name, COUNT(e.employee_id) AS employee_count
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name
HAVING COUNT(e.employee_id) < 3;

-- 8b. HAVING: Locations with female avg age < 30
SELECT l.location, AVG(e.age) AS avg_age
FROM employees e
JOIN location l ON e.location_id = l.location_id
WHERE e.gender = 'F'
GROUP BY l.location
HAVING AVG(e.age) < 30;

-- Q9. Inner Join: Employee name, designation, department name
SELECT e.employee_name, e.designation, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- Q10. Left Join: All departments with employee count
SELECT d.department_name, COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.department_id = e.department_id
GROUP BY d.department_name;

-- Q11. Right Join: All locations with employee names (NULL if none)
SELECT l.location, e.employee_name
FROM employees e
RIGHT JOIN location l ON e.location_id = l.location_id;


