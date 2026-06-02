# DATA DEFINITION LANGUAGE
 
-- 1. SHOW ALL DATABASES
SHOW DATABASES;
 
-- 2. CREATE DATABASE
CREATE DATABASE  IF NOT EXISTS DEMO;
 
-- 3. DROP DATABASES
DROP DATABASE DEMO;
 
-- 4. ACTIVATING DATABASES
USE DEMO;
 
-- 5. CREATE NEW TABLE
CREATE TABLE IF NOT EXISTS USERS (
	u_id INTEGER PRIMARY KEY NOT NULL,
	name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    password VARCHAR(255), # DEFAULT,          #'password',
    phone_no VARCHAR(255) UNIQUE,
    Salary DECIMAL(7,2)
);
 
-- 6. DROP THE TABLE 
DROP TABLE USERS;
 
 
#--------------------------#
 
# MODIFYING TABLE
 
-- 7. ALTER COMMAND (used to ADD,MODIFY, or DELETE COLUMNS from a TABLE)
 
-- ADD A COLUMN
ALTER TABLE users ADD COLUMN address VARCHAR(255) NOT NULL;
 
-- DROP AN EXISTING COLUMN
ALTER TABLE users DROP COLUMN address;
 
-- ADD MULTIPLE COLUMNS
ALTER TABLE users ADD COLUMN(address VARCHAR(255),gender VARCHAR(10));
 
-- RENAME A COLUMN
ALTER TABLE users RENAME COLUMN u_id TO user_id,RENAME COLUMN phone_no TO ph_num;
 
-- DROP COLUMN AND ADD TO DIFFERENT POSITION
ALTER TABLE users DROP COLUMN Salary;
ALTER TABLE users ADD COLUMN Salary DECIMAL(7,2) AFTER gender;
 
-- CHANGING COLUMN POSITION WITHOUT DELETING THE COLUMN AND READING IT
ALTER TABLE users MODIFY gender VARCHAR(10) AFTER name;
 
-- CHANGE COLUMN POSITION TO FIRST COLUMN
ALTER TABLE users MODIFY name VARCHAR(255) FIRST;
ALTER TABLE users MODIFY user_id VARCHAR(255) FIRST;
 
-- SQL is not case sensitive
 
/* DESCRIBE TABLE */ 
DESCRIBE USERS;
SHOW CREATE TABLE USERS;
 
-- CHANGE COLUMN DATATYPE
ALTER TABLE users MODIFY user_id VARCHAR(100);
 
 
-- 8. RENAME TABLE
RENAME TABLE users to users1;
 
# key management
 
-- DROP EXISTING PRIMARY KEY AND ASSIGN DIFFERENT PRIMARY KEY
ALTER TABLE users1 DROP PRIMARY KEY;
ALTER TABLE users1 ADD PRIMARY KEY(ph_num);
 
-- CHANGE TO COMPOSITE PRIMARY KEY
ALTER TABLE users1 DROP PRIMARY KEY;
ALTER TABLE users1 ADD PRIMARY KEY(user_id,gender);
 
-- description of keys
SHOW KEYS FROM users1;
SHOW KEYS FROM users1 WHERE key_name = 'PRIMARY';
 
-- CREATING INDEX (DATA STRUCTURE THAT INCREASES SPEED OF DATA RETRIEVAL)
CREATE INDEX idx_name ON users1(name);
 
SHOW INDEX FROM users1;
 
DROP INDEX idx_name ON users1;
 
ALTER TABLE users1 ADD UNIQUE (email); -- ensures all the records are unique
 
 
-- CONSTRAINTS - rules or conditions applied to the data within a database
# IT ENFORCES DATA INTEGRITY AND ACCURACY OF A DATABASE
# DATA VALIDATION
 
# PRIMARY KEY
# NOT NULL
# UNIQUE
# DEFAULT
# CHECK 
# FOREIGN KEY 
# AUTO INCREMENT
 
-- add constraint DEFAULT after table creation
ALTER TABLE users1 MODIFY password VARCHAR(255) DEFAULT 'password';
 
DESC users1;
 
 
CREATE TABLE IF NOT EXISTS customers(
	Customer_id INT AUTO_INCREMENT PRIMARY KEY NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 18),
    country VARCHAR(50) DEFAULT 'INDIA'
);
 
-- ADD FOREIGN KEY COLUMN
ALTER TABLE customers ADD user_id INT NOT NULL UNIQUE;
 
ALTER TABLE users1 MODIFY USER_ID INT NOT NULL UNIQUE;
-- ADD FOREIGN KEY CONSTRAINT
ALTER TABLE Customers ADD CONSTRAINT FK_customer_user
FOREIGN KEY (user_id)
REFERENCES users1(user_id);
 
 
-- 16TH FEB
-- DML(Data Manipulation Language) - INSERT, WHERE,LIMIT,ALIAS,GROUP BY, AGGREGATION (SUM,MIN,MAX,COUNT,AVG),UPDATE,DELETE,TRUNCATE
 
INSERT INTO users1 VALUES(100,'David','M', 'david123@gmail.com','passw123','+965124282','#134,2nd street,London','89000');
SELECT * FROM users1;
INSERT INTO users1 VALUES(101,'Mike','M', 'mike123@gmail.com','passw1231','+965992812','#121,1st street,London','87000');
INSERT INTO users1 VALUES(102,'Angela','F', 'angela123@gmail.com','passw1241','+965882812','#123,1st street,London','79000');
 
 
-- other way to add multiple values together in a table 
INSERT INTO users1 VALUES(100,'David','M', 'david123@gmail.com','passw123','+965124282','#134,2nd street,London','89000'),
		(101,'Mike','M', 'mike123@gmail.com','passw1231','+965992812','#121,1st street,London','87000');

 
INSERT INTO users1 VALUES(103,'sophia','F','sophia9345@gmail.com','pass15234','+9575641243','132 new york','82000'),
		(104,'Patrick','M','patrick@gmail.com','pas16f03','+846324','#632,england','93243');       
 
 
-- where clause
SELECT *FROM users1 WHERE gender = 'M';
SELECT *FROM users1 WHERE gender = 'F';
 
SELECT *FROM users1 WHERE name = 'sophia';
 
SELECT *FROM users1 WHERE salary > 80000;
 
 
-- using limit  operator with where clause
SELECT *FROM users1 WHERE salary > 85000 LIMIT 2;
 
SELECT user_id,name,salary FROM users1;
 
-- to display column name  as emp_name, use an ALIAS
SELECT user_id,name AS 'emp_name',salary FROM users1;

use demo1;
SELECT * FROM users1 WHERE user_id = 101 OR user_id = 103;
-- alternate 
SELECT * FROM users1 WHERE user_id IN (101,103,104);
-- SORT 
-- show all users sorted by salary in descending order
SELECT * FROM users1 ORDER BY salary DESC;

-- show all Male users sorted by salary in descending order 
SELECT * FROM users1 WHERE gender = 'M' ORDER BY salary DESC;

-- total salary of all users in the database 
SELECT SUM(salary) AS 'Total salary' FROM users1;
SELECT ROUND(SUM(salary)) AS 'Total salary' FROM users1;

-- average salary of a user 
SELECT ROUND(AVG(salary)) AS 'Total salary' FROM users1;

-- Total number of users 
SELECT COUNT(user_id) FROM users1;

-- display the user with lowest salary 
SELECT MIN(salary) FROM users1;
SELECT user_id,name,salary FROM users1 ORDER BY salary ASC LIMIT 1;

SELECT COUNT(distinct user_id) AS di_user_id FROM users1;

-- average salaries of both Male and female
SELECT gender,ROUND(AVG(salary)) AS 'Avg.Sal' FROM users1 GROUP BY gender;

SELECT * FROM users1;

INSERT INTO users1 VALUES (108,"Elina","M","elina84@outlook,com","Aiq23452","+24741537","Las vegas","77000");

-- UPDATE operator/command
UPDATE users1 SET email = "patrick555@outlook.com" WHERE email = "patrick@gmail.com";
UPDATE users1 SET email = "elina84@outlook.com" WHERE email = "elina84@outlook,com";
UPDATE users1 SET password = "pass1234", address = "edinburgh" WHERE password = "passw123" AND address = "#7654, 7th avenuer, edinburgh";

-- duplicate table (method 1)
CREATE TABLE users2 AS SELECT * FROM users1;

-- duplicate table (method 2) (imports the structure,PK,FK as well along with table duplication
CREATE TABLE users3 LIKE users1; #import structure of table
INSERT INTO users3 SELECT * FROM users1;  #import contents of table 

-- DELETE command 
# delete single row 
DELETE FROM users2 WHERE user_id = 103;
SELECT * FROM users2;

# delete multiple rows 
DELETE FROM users2 WHERE user_id IN (104,108);


# append operation / union data operation
# append rows from one table to another 
INSERT INTO users2 SELECT * FROM users1;

-- view non-duplicate rows 
SELECT DISTINCT * FROM users2;
SELECT * FROM users2;

-- TRUNCATE command 
SELECT * FROM users3;
TRUNCATE TABLE users3;
SELECT * FROM users3;  # no records found in users3

SELECT * FROM users1;



DROP TABLE users3;

CREATE TABLE IF NOT EXISTS users3 (
	user_id INTEGER PRIMARY KEY AUTO_INCREMENT,
	name VARCHAR(255),
    email VARCHAR(255) UNIQUE,
    password VARCHAR(255) DEFAULT '123456789',          #'password',
    phone_no VARCHAR(255) UNIQUE,
    address VARCHAR(255),
    gender VARCHAR(10),
    Salary DECIMAL(7,2)
);

-- increment in steps of 2 from 1000 
ALTER TABLE users3 AUTO_INCREMENT = 1000;
SET AUTO_INCREMENT_INCREMENT = 2;

INSERT INTO users3(name,email,password,phone_no,address,Gender,Salary) VALUES 
("katie","katie17439@gmail.com","pas1542","+72367892","manhattan","F","75000"),
('sophia','sophia9345@gmail.com','pass15234','+9575641243','132 new york','F','82000'); 

INSERT INTO users3(name,email,phone_no,address,Gender,Salary) VALUES
('dave','dave14@gmail.com','+9575634','california','M','93000');

INSERT INTO users3(name,email,phone_no,address,Gender,Salary) VALUES ('micheal','mikei823@gmail.com','+957563424','new orleans','M','88000');

SELECT * FROM users3;

-- case statement 

SELECT *,CASE 
	  WHEN salary < 85000 THEN 'salary is lesser than 85K'
      WHEN salary >= 85000 AND salary < 92000 THEN 'Salary is greater than 85K but less than 92k'
      WHEN salary >=92000 THEN 'salary greater than 92K'
      ELSE 'Other'
END AS salary_value FROM users3;

-- operators in sql (=,<,<=,>,>=,<>)

-- extract users data who is not a female 
SELECT * FROM users3 WHERE gender <> 'F';

-- Loading data from sql_invoicing,sql_hr,sql_inventory,sql_store for analysis 

USE sql_store;
SELECT * FROM sql_store.customers;

SELECT * FROM sql_store.customers WHERE customer_id = 1;

SELECT first_name,last_name,city,points,points/100 as 'Points/100' FROM customers;

-- print list of customers born before jan1 1990 
SELECT * FROM customers WHERE birth_date <= '1990-01-01';

-- print list of customers born after jan1 1990 
SELECT * FROM customers WHERE birth_date >= '1990-01-01';

-- date(Y,M,D) processing
-- extract details of a customer born in 1993 year
SELECT * FROM customers WHERE year(birth_date) = 1993;
-- extract details of a customer born in march month 
SELECT * FROM customers WHERE month(birth_date) = 03;
-- extract details of a customer born in march month 
SELECT * FROM customers WHERE day(birth_date) = 13;

SELECT NOW(),CURDATE();

-- Add 30 days to the current date
SELECT DATE_ADD(CURDATE(), INTERVAL 30 DAY);

-- subtract 30 days to the current date 
SELECT DATE_SUB(CURDATE(), INTERVAL 30 DAY);

-- calculating the date difference 
SELECT DATEDIFF('2026-01-18' ,'2026-02-17');

-- current date in a specific formnat 
SELECT DATE_FORMAT(NOW(), '%d %M %Y') AS 'current_date';
SELECT *,DATE_FORMAT(birth_date,"%d-%m-%Y") AS Date_of_birth FROM customers;


-- view the age column 
SELECT *,TIMESTAMPDIFF(YEAR,birth_date,CURDATE()) AS Age FROM customers;

-- appending the age column in the table from the birth_date column 
ALTER TABLE customers ADD COLUMN age INT AFTER birth_date;
UPDATE customers SET age = TIMESTAMPDIFF(YEAR,birth_date,CURDATE());

SELECT * FROM customers;

-- IN, OR,AND,NOT,NOT IN, BETWEEN

#customers born before 1990 and points less than 1000
SELECT * FROM customers WHERE NOT (birth_date > '1990-01-01' OR points > 1000); 

#display customers from the cities mentioned in the list
SELECT * FROM customers WHERE city IN ('atalanta','chicago','orlando','nashville');

#display customers from the cities not mentioned in the list
SELECT * FROM customers WHERE city NOT IN ('atalanta','chicago','orlando','nashville');

# AND and between operators
SELECT * FROM customers WHERE points > 1000 AND points < 3000;
SELECT * FROM customers WHERE points BETWEEN 1000 AND 3000;
-- LIKE operator, group by and having clause 

SELECT * FROM customers;
-- print customers whose first_name startswith ____
SELECT * FROM customers WHERE first_name LIKE 'b%'; #startswith b
SELECT * FROM customers WHERE first_name LIKE 'a%'; #startswith a
-- print customers whose first_name endswith ____
SELECT * FROM customers WHERE first_name LIKE '%e'; #endswith e
SELECT * FROM customers WHERE first_name LIKE '%a'; #endswith a
-- print customers whose first_name includes ______
SELECT * FROM customers WHERE last_name LIKE '%seb%'; #includes 
SELECT * FROM customers WHERE last_name LIKE '%mac%'; #includes 

SELECT * FROM customers WHERE last_name LIKE '_o%'; # _o -> second character is o
SELECT * FROM customers WHERE last_name LIKE '__s%'; # --s -> third character is s

SELECT * FROM customers WHERE last_name LIKE 'b_%'; #startswith b and has atleast 2 characters

UPDATE demo1.users1 SET email = REPLACE(email,'outlook.com','gmail.com'); -- replace outlook.com with gmail.com
SELECT * FROM demo1.users1;

-- DELETE FROM customers WHERE first_name LIKE '%a';

SELECT * FROM customers;
SELECT * FROM orders;

-- statewise total points
SELECT state,SUM(points) AS 'statewise points' FROM customers GROUP BY state;
-- city wise total points
SELECT city,SUM(points) AS 'citywise points' FROM customers GROUP BY city;

SELECT state,COUNT(*) AS total_customers from customers GROUP BY state HAVING COUNT(*) >= 1;

SELECT gender,ROUND(AVG(salary)) AS 'Avg.Sal' FROM demo1.users1 GROUP BY gender;

-- list the total number of customers based on each of the office_id using GROUP BY 
SELECT office_id,COUNT(*) FROM sql_hr.employees GROUP BY office_id HAVING COUNT(*) >=3;



-- JOINS 
-- inner join 
SELECT * FROM customers;
SELECT * FROM orders;

SELECT * FROM customers c
JOIN orders o
ON o.customer_id = c.customer_id;

-- LEFT JOIN (LEFT OUTER JOIN)
SELECT * FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- show only customers with no orders using joins 
SELECT c.*,o.customer_id,o.order_id FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id WHERE o.order_id iS NULL;

-- show all customers and how many orders they placed 
SELECT c.customer_id,c.first_name, COUNT(o.order_id) AS total_orders FROM customers c 
JOIN orders o
ON c.customer_id = o.customer_id 
GROUP BY c.customer_id,c.first_name;

-- RIGHT JOIN (show all orders even if customer is missing)
SELECT * FROM customers c RIGHT JOIN orders o ON c.customer_id = o.customer_id;

USE sql_invoicing;
-- join across tables from multiple databases 
SELECT * FROM sql_store.order_items oi JOIN sql_inventory.products p 
ON oi.product_id = p.product_id;

-- check for null orders based on product_id
SELECT * FROM sql_store.order_items oi JOIN sql_inventory.products p ON oi.product_id = p.product_id 
WHERE p.product_id IS NULL;

-- SELF JOIN 

-- shows the emp details and who they report to 
SELECT * FROM sql_hr.employees;
SELECT 
	e.first_name AS employee_first, e.last_name as employee_last,
    m.first_name as manager_first, m.last_name as manager_last,  
    e.office_id 
 FROM sql_hr.employees e JOIN sql_hr.employees m ON e.reports_to = m.employee_id
 ORDER BY e.office_id,m.first_name;

-- updating one emp manager details 
UPDATE sql_hr.employees SET reports_to = 56274 WHERE employee_id = 72540;
-- using joins to check who that employee reports_to
SELECT 
	e.first_name AS employee, e.last_name as employee_last,
    m.first_name as manager, m.last_name as manager_last,  
    e.reports_to 
 FROM sql_hr.employees e JOIN sql_hr.employees m ON e.reports_to = m.employee_id
 ORDER BY e.office_id,m.first_name;
 
 -- --------------------------------
 USE sql_invoicing;
SELECT * FROM invoices i RIGHT JOIN clients c ON i.client_id = c.client_id;
 
 
 -- FULL OUTER JOIN (not directly supported in mysql) 
 -- alternatively using UNION of left join + right join 
 
SELECT * FROM clients c LEFT JOIN invoices i ON c.client_id = i.client_id
UNION
SELECT * FROM clients c RIGHT JOIN invoices i ON c.client_id = i.client_id;


-- UNION 
SELECT name FROM sql_invoicing.clients
UNION 
SELECT first_name FROM sql_store.customers ORDER BY name;

USE demo1;

CREATE TABLE users4 AS -- this line will create a new table for the below written query (append users2 table with itself)
SELECT user_id,name,gender,email,password,phone_no,address,salary FROM users2 
UNION ALL 
SELECT user_id,name,gender,email,password,phone_no,address,salary FROM users2;

SELECT * FROM users2;

-- to append users2 table with the records from the query below 
INSERT INTO users2
SELECT user_id,name,gender,email,password,phone_no,address,salary FROM users2 
UNION ALL 
SELECT user_id,name,gender,email,password,phone_no,address,salary FROM users2;



-- SUBQUERIES. (A query inside a query)

USE sql_invoicing;

SELECT AVG(invoice_total) FROM invoices; -- initial query     ans returned = 152.388235


SELECT * FROM invoices WHERE invoice_total > 152.388235; 

-- rewriting the above query as a subquery

SELECT * FROM invoices WHERE invoice_total > (SELECT AVG(invoice_total) FROM invoices);

-- SCALAR SUBQUERY  (returns 1 record/1 value only)

SELECT invoice_id,invoice_total,(SELECT AVG(invoice_total) FROM invoices) AS average_invoice FROM invoices;

-- MULTIROW SUBQUERY 

SELECT * FROM sql_hr.employees;
SELECT office_id,MAX(salary) FROM employees GROUP BY office_id; -- initial query / subquery output is multirow 
-- initial query fed to the main query 
-- returns the complete details of the employees having the maximum salary from each office_id
SELECT * FROM employees WHERE (office_id,salary) IN (SELECT office_id,MAX(salary) FROM employees GROUP BY office_id);

-- returns the complete details of all employees other the max salaried employee from each office_id
SELECT * FROM employees WHERE (office_id,salary) NOT IN (SELECT office_id,MAX(salary) FROM employees GROUP BY office_id); 

-- COLUMN subquery (1 column, multiple values)
USE sql_invoicing;
SELECT DISTINCT client_id FROM invoices; -- intital query  
SELECT name,client_id FROM clients WHERE client_id IN (SELECT DISTINCT client_id FROM invoices); -- subquery code 

-- correlated subquery

SELECT invoice_id,client_id,invoice_total FROM invoices i
WHERE invoice_total >= (SELECT AVG(invoice_total) FROM invoices WHERE client_id =i.client_id);

-- example correlated subquery 
-- customers who have placed more than 1 order 
SELECT customer_id,first_name,last_name FROM customers c
WHERE (SELECT COUNT(*) FROM orders o WHERE o.customer_id = c.customer_id) > 1;

-- each customer has how many orders?
SELECT c.customer_id,COUNT(order_id) AS no_od_orders FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY customer_id;

-- nested query / subquery 
-- find customers who ordered products that cost more than 7$
SELECT * FROM customers
WHERE customer_id IN 
(
	SELECT customer_id 
    FROM orders 
    WHERE order_id IN 
    (
    SELECT order_id FROM order_items WHERE unit_price > 7
    )
);

-- Window functions - functions that allow to perform calculations across a set of related rows(window) 
# ROW NUMBER(), RANK(), DENSE_RANK(),OVER(), PARTITION BY AND ORDER BY 
USE sql_hr;
SELECT *,ROW_NUMBER() OVER(ORDER BY salary DESC) AS salary_sort_no
FROM employees LIMIT 5;

-- rank (compares and assign the rank for the data
SELECT *, RANK() OVER(ORDER BY salary DESC) AS rnk1
FROM employees;


-- run this part of the script to create a new database for window functions
CREATE DATABASE IF NOT EXISTS window_funcs;
USE window_funcs;

CREATE TABLE employee
( emp_id INT
, emp_name VARCHAR(50)
, dept_name VARCHAR(50)
, salary INT);

INSERT INTO employee VALUES(101, 'Mohan', 'Admin', 4000);
INSERT INTO employee VALUES(102, 'Rajkumar', 'HR', 3000);
INSERT INTO employee VALUES(103, 'Akbar', 'IT', 4000);
INSERT INTO employee VALUES(104, 'Dorvin', 'Finance', 6500);
INSERT INTO employee VALUES(105, 'Rohit', 'HR', 3000);
INSERT INTO employee VALUES(106, 'Rajesh',  'Finance', 5000);
INSERT INTO employee VALUES(107, 'Preet', 'HR', 7000);
INSERT INTO employee VALUES(108, 'Maryam', 'Admin', 4000);
INSERT INTO employee VALUES(109, 'Sanjay', 'IT', 6500);
INSERT INTO employee VALUES(110, 'Vasudha', 'IT', 7000);
INSERT INTO employee VALUES(111, 'Melinda', 'IT', 8000);
INSERT INTO employee VALUES(112, 'Komal', 'IT', 10000);
INSERT INTO employee VALUES(113, 'Gautham', 'Admin', 2000);
INSERT INTO employee VALUES(114, 'Manisha', 'HR', 3000);
INSERT INTO employee VALUES(115, 'Chandni', 'IT', 4500);
INSERT INTO employee VALUES(116, 'Satya', 'Finance', 6500);
INSERT INTO employee VALUES(117, 'Adarsh', 'HR', 3500);
INSERT INTO employee VALUES(118, 'Tejaswi', 'Finance', 5500);
INSERT INTO employee VALUES(119, 'Cory', 'HR', 8000);
INSERT INTO employee VALUES(120, 'Monica', 'Admin', 5000);
INSERT INTO employee VALUES(121, 'Rosalin', 'IT', 6000);
INSERT INTO employee VALUES(122, 'Ibrahim', 'IT', 8000);
INSERT INTO employee VALUES(123, 'Vikram', 'IT', 8000);
INSERT INTO employee VALUES(124, 'Dheeraj', 'IT', 11000);

USE window_funcs;
SELECT * FROM employee;

USE sql_hr;

-- row number 
SELECT *,ROW_NUMBER() OVER(ORDER BY salary DESC) AS salary_sort_no
FROM employee;

-- rank 
SELECT *,RANK() OVER(ORDER BY salary DESC) AS salary_sort_no
FROM employee;

-- dense rank 
SELECT *,DENSE_RANK() OVER(ORDER BY salary DESC) AS salary_sort_no
FROM employee;

SELECT *, 
ROW_NUMBER() OVER(ORDER BY salary DESC) AS row_num,
RANK() OVER(ORDER BY salary DESC) AS rnk,
DENSE_RANK() OVER(ORDER BY salary DESC) AS dns_rnk
FROM employee;

SELECT *, 
ROW_NUMBER() OVER(PARTITION BY dept_name ORDER BY salary DESC) AS row_num,
RANK() OVER(PARTITION BY dept_name ORDER BY salary DESC) AS rnk,
DENSE_RANK() OVER(PARTITION BY dept_name ORDER BY salary DESC) AS dns_rnk
FROM employee;

-- find employees having the highest salary in each department 

SELECT * FROM 
(SELECT *, 
DENSE_RANK() OVER(PARTITION BY dept_name ORDER BY salary DESC) AS RN
FROM employee) AS x
WHERE x.RN = 1;

-- find employees having the 2nd highest salary in each department 
SELECT * FROM 
(SELECT *, 
DENSE_RANK() OVER(PARTITION BY dept_name ORDER BY salary DESC) AS RN
FROM employee) AS x
WHERE x.RN = 1 OR x.RN = 2;

-- COMMON TABLE EXPRESSIONS (CTEs)
-- temporary result set which you can reference multiple times within a single query using a WITH keyword
-- find employees having the 1st and 2nd highest salary in each department 
WITH x AS(
SELECT *, DENSE_RANK() OVER(PARTITION BY dept_name ORDER BY salary DESC) AS RN
FROM employee)
SELECT * FROM x WHERE x.RN=1 or x.RN=2;


-- CTE example
WITH high_salary_emp AS 
(
SELECT * FROM employee WHERE salary > 6000 
)
SELECT * FROM high_salary_emp;

-- Ex - 2 Employees earning above the department average 
WITH dept_avg AS (
SELECT dept_name,AVG(salary) AS avg_salary
FROM employee 
GROUP BY dept_name)

SELECT e.emp_id,e.emp_name,e.dept_name,e.salary 
FROM employee e
JOIN dept_avg d ON e.dept_name = d.dept_name 
WHERE e.salary > d.avg_salary;

-- multiple ctes in 1 query 
WITH dept_total AS
(
SELECT dept_name,SUM(salary) AS total_salary FROM employee
GROUP BY dept_name),

dept_count AS 
( SELECT dept_name,COUNT(*) AS total_employees 
FROM employee GROUP BY dept_name)

SELECT t.dept_name,
t.dept_name,t.total_salary,c.total_employees
FROM dept_total t 
JOIN dept_count c
ON t.dept_name = c.dept_name;

-- temporary table creation 
CREATE TEMPORARY TABLE high_paid AS
SELECT * FROM employee WHERE salary > 6000;

SELECT COUNT(*) FROM high_paid;
SELECT AVG(salary) FROM high_paid;
SELECT * FROM high_paid WHERE dept_name ='IT';
-- check the. temp settings
SHOW VARIABLES LIKE 'tmp%';

CREATE TABLE demo_test(id INT);
CREATE TEMPORARY TABLE demo_test(id INT);
SELECT * FROM demo_test;

DROP TEMPORARY TABLE demo_test; -- drop temp table 
SHOW CREATE TABLE demo_test;

