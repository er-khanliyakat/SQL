SHOW DATABASES;
CREATE DATABASE IF NOT EXISTS demo1;
USE demo1;

DROP TABLE IF EXISTS employee;

CREATE TABLE employee(
			empid INT PRIMARY KEY,
            fname VARCHAR(50) NOT NULL,
            lname VARCHAR(50),
            gender CHAR(1),
            city VARCHAR(100) DEFAULT 'Jaipur',
            salary INT,
            department VARCHAR(50));
            
DESC employee;

INSERT INTO employee(empid, fname, lname, gender, city, salary, department)
VALUES (101, 'Akshita', 'BC', 'F', 'Delhi', 60000, 'Marketing'),
	   (102, 'Ankit', 'Das', 'M', 'Kolkata', 80000, 'Finance'),
       (103, 'Ankita', 'Gangurde', 'F', 'Pune', 75000, 'Engineering'),
       (104, 'Ankur', 'Varshney', 'M', 'Gaziabad', 90000, 'Research'),
       (105, 'Utkarsh', 'Sharma', 'M', 'Jaipur', 400000, 'Research'),
       (106, 'Madhu','Bagri','F', 'Mumbai',82000,'Engineering'),
	   (107, 'Mahtab', 'Alam','M', 'Hyderabad', 85000,'Marketing'),
       (108, 'Tanya', 'Bajaj','F','Panipat', 80000,'HR'),
	   (109,'Tarun', 'Shah', 'M','Jaipur', 75000,'Finance'),
       (110, 'Rishabh', 'Sharma', 'M', 'Indore',60000,'HR'),
       (111,'Rupa', 'Datta', 'F', 'Pune', 750000, 'Marketing'),
       (112,'Uma', 'Dev', 'F', 'Hyderabad', 50000, 'Finance'),
       (113,'Kumar', 'Sharma', 'M', 'Mumbai', 60000, 'Marketing'),
       (114,'Naresh', 'Avasthi', 'M', 'Pune', 750000, 'Finance'),
       (115,'Paul', 'Dave', 'M', 'Pune', 750000, 'Engineering'),
       (116, 'Kim', 'Yan', 'F', 'Mumbai', 30770, 'Marketing'),
	   (117, 'Sam', 'Das', 'M', 'Jaipur', 22000, 'Management'),
	   (118, 'Omy', 'Shah', 'F', 'Delhi', 45000, 'Finance'),
	   (119, 'Tom', 'Fox', 'M', 'Kanpur', 150000, 'Finance'),
	   (120, 'Jon', 'Cox', 'M', 'Mumbai', 24250, 'HR'),
       (121,'Madhu','BG','F','Bangalore',60000,'R&D'),
	   (122,'Kirti','Binani', 'F','Kolkata',55000,'Finance'),
	   (123, 'Govind', 'Chandak','M','Balasore',80000,'Engineering'),
	   (124, 'Suman','Ch','F','Kolkata',45000,'Accounting'),
	   (125,'Bharat','Bag' ,'M','Bangalore',100000,'Sales'),
       (126, 'Abhishek', 'Kumar', 'M', 'Hyderabad', 60000, 'Marketing'),
       (127, 'Mayank', 'Sharma', 'M', 'Delhi', 75000, 'Accounting'),
       (128, 'Shivangi', 'Shreya', 'F', 'Ranchi', 80000, 'Engineering'),
       (129, 'Rahul', 'Bhalotiya', 'M', 'Jamshedpur', 50000, 'Engineering'),
       (130, 'Dayanidhi', 'Dahima', 'M', 'Delhi', 90000, 'Sales'),
       (131,'Avadhut','Madane','M','Pune',20000,'Finance'),
	   (132,'Rahul','Kokare','M','Baramati',30000,'Accounting'),
       (133,'Suhas','Zunjar','M','Indapur',35000,'Marketing'),
       (134,'Sanjay','Tangade','M','Solapur',25000,'HR'),
       (135,'Vijay','Kokare','M','Sangali',45000,'R&D');
       
SELECT * FROM employee;                   -- * : All columns

SELECT empid, fname, lname, salary FROM employee;

SELECT department FROM employee;

SELECT DISTINCT department FROM employee;
SELECT DISTINCT city FROM employee;


/* ================================ WHERE ==================================== */

SELECT * FROM employee
WHERE city = 'Delhi';

SELECT * FROM employee
WHERE salary >= 100000;

SELECT * FROM employee
WHERE gender = 'M' and salary >= 100000;

SELECT fname, lname, department FROM employee
WHERE department = 'Research';

SELECT fname, lname, city, salary FROM employee
WHERE city = 'Jaipur' OR city = 'Delhi';

SELECT fname, lname, salary FROM employee
WHERE salary >= 80000 and salary <= 150000;

SELECT fname, lname, salary FROM employee
WHERE salary BETWEEN 80000 and 150000;

SELECT * FROM employee
WHERE fname LIKE 'A%';

SELECT * FROM employee
WHERE fname LIKE '%t';

SELECT * FROM employee
WHERE fname LIKE '%ta';

SELECT * FROM employee
WHERE city = 'Delhi' or city = 'Jaipur' or city = 'Pune';

SELECT * FROM employee
WHERE city IN ('Delhi', 'Jaipur', 'Pune');

/* =============================== ORDER BY ======================== */

SELECT * FROM employee
ORDER BY salary;                                 -- By Default ascending order

SELECT * FROM employee
ORDER BY salary ASC;

SELECT * FROM employee
ORDER BY salary DESC;                            -- Descending order

SELECT * FROM employee
ORDER BY fname;

SELECT * FROM employee
ORDER BY salary, fname;

SELECT * FROM employee
ORDER BY salary DESC, fname ASC;

SELECT * FROM employee
WHERE gender = 'M'
ORDER BY salary DESC;

SELECT * FROM employee
WHERE gender = 'F' and salary > 70000
ORDER BY salary DESC;


/* ============================= LIMIT =================================== */

SELECT * FROM employee
LIMIT 5;

SELECT * FROM employee
LIMIT 3;

SELECT * FROM employee
WHERE gender = 'M'
LIMIT 3;

-- Extract employees with top 3 salaries
SELECT * FROM employee
ORDER BY salary DESC
LIMIT 3;

-- Extract employees having lowest 3 salaries
SELECT * FROM employee
ORDER BY salary
LIMIT 3;

-- Extract the employee having highest salary
SELECT * FROM employee
ORDER BY salary DESC
LIMIT 1;

-- Extract the employee having lowest salary
SELECT * FROM employee
ORDER BY salary
LIMIT 1;

-- Extract the employee having second highest salary
SELECT * FROM employee
ORDER BY salary DESC
LIMIT 1,1;

-- Extract the employee having third highest salary
SELECT * FROM employee
ORDER BY salary DESC
LIMIT 2,1;

-- Extract the employee having second lowest salary
SELECT * FROM employee
ORDER BY salary
LIMIT 1,1;


SELECT * FROM employee
ORDER BY salary DESC
LIMIT 1,4;


/* =========================== Aggregate Functions =============================== 
COUNT()    -   Returns Number of rows
SUM()      -   Returns the sum
AVG()      -   Returns The average
MIN()      -   Returns the minimum value
MAX()      -   Returns the maximum value
*/

SELECT COUNT(*) FROM employee;

SELECT COUNT(*) FROM employee                        -- Number of employees having salary above 100000
WHERE salary >= 100000;

SELECT COUNT(*) FROM employee
WHERE gender = 'F';                                  -- Number of female employees

SELECT COUNT(DISTINCT department) FROM employee;     -- Number of departments

SELECT SUM(salary) FROM employee;

SELECT SUM(salary) FROM employee
WHERE gender = 'M';

SELECT AVG(salary) FROM employee;                     -- Average salary for organisation

SELECT AVG(salary) FROM employee
WHERE gender = 'F';                                   -- Average salary of female employees

SELECT AVG(salary) FROM employee
WHERE gender = 'M';

SELECT AVG(salary) FROM employee
WHERE city = 'Jaipur';

SELECT MAX(salary) FROM employee;                    -- Maximum salary

SELECT MAX(salary) FROM employee
WHERE city = 'Jaipur';

SELECT MIN(salary) FROM employee;                    -- Minimum salary

SELECT MIN(salary) FROM employee
WHERE city = 'Jaipur';


/* ============================== GROUP BY ============================= */

SELECT department, COUNT(*) FROM employee
GROUP BY department;                                     -- Number of employees in each department

SELECT department, COUNT(*) AS no_of_employees FROM employee
GROUP BY department;                                     -- Giving an alias

SELECT city, COUNT(*) AS no_of_employees FROM employee
GROUP BY city;

SELECT city, COUNT(*) AS no_of_employees FROM employee
GROUP BY city
ORDER BY no_of_employees DESC;                            -- Number of employees in each city in descending order

-- Extract average salary of employees in each department in descending order
SELECT department, AVG(salary) as avg_salary FROM employee
GROUP BY department
ORDER BY avg_salary DESC;

-- Extract city having highest average salary
SELECT city, AVG(salary) as avg_salary FROM employee
GROUP BY city
ORDER BY avg_salary DESC
LIMIT 1;

-- Extract highest paid employee from each department is descending order
SELECT department , MAX(salary) as highest_salary FROM employee
GROUP BY department
ORDER BY highest_salary DESC;

-- Extract average salary of male employees in each department in descending order
SELECT department, AVG(salary) as avg_salary FROM employee
WHERE gender = 'M'
GROUP BY department
ORDER BY avg_salary DESC;

-- HAVING
-- Cities having avg_salary more than 100000
SELECT city, AVG(salary) as avg_salary FROM employee
GROUP BY city
HAVING avg_salary > 100000;

-- Departments having average salary more than 100000 in descending order
SELECT department, AVG(salary) as avg_salary FROM employee
GROUP BY department
HAVING avg_salary > 100000
ORDER BY avg_salary DESC;

-- Departments having average female salary more than 50000 in descending order
SELECT department, AVG(salary) as avg_salary FROM employee
WHERE gender = 'F'
GROUP BY department
HAVING avg_salary > 50000
ORDER BY avg_salary DESC;

-- Departments having average salary between 80000 to 200000
SELECT department, AVG(salary) as avg_salary FROM employee
GROUP BY department
HAVING avg_salary >= 80000 and avg_salary <= 200000;

SELECT department, AVG(salary) as avg_salary FROM employee
GROUP BY department
HAVING avg_salary BETWEEN 80000 and 200000;

/* ======================
SELECT     ------------
WHERE      ------------
GROUP BY   ------------
HAVING     ------------
ORDER BY   ------------
LIMIT      ------------
======================== */
