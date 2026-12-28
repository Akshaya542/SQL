DROP DATABASE IF EXISTS route_corp;  
CREATE DATABASE route_corp;  
USE route_corp;  
CREATE TABLE departments (  
dept_id INT PRIMARY KEY,  
dept_name VARCHAR(30) NOT NULL UNIQUE,  
location VARCHAR(30) NOT NULL  
);  
CREATE TABLE departments (  
dept_id INT PRIMARY KEY,  
dept_name VARCHAR(30) NOT NULL UNIQUE,  
location VARCHAR(30) NOT NULL  
); 
CREATE TABLE employees (  
emp_id INT PRIMARY KEY AUTO_INCREMENT,  
first_name VARCHAR(30) NOT NULL,  
last_name VARCHAR(30) NOT NULL,  
email VARCHAR(60) NOT NULL UNIQUE,  
phone CHAR(10) NOT NULL,  
city VARCHAR(30) NOT NULL,  
dept_id INT NOT NULL,  
job_title VARCHAR(40) NOT NULL,  
salary DECIMAL(10,2) NOT NULL CHECK (salary > 0),  
bonus_pct DECIMAL(4,2) DEFAULT 0,  
join_date DATE NOT NULL,  
status ENUM('Active','On Leave','Resigned') DEFAULT 'Active',  
FOREIGN KEY (dept_id) REFERENCES departments(dept_id)  
);  
INSERT INTO departments VALUES  
(1, 'IT', 'Trivandrum'),  
(2, 'HR', 'Kochi'),  
(3, 'Sales', 'Kochi'),  
(4, 'Finance', 'Kottayam'),  
(5, 'Marketing', 'Bengaluru');  
INSERT INTO employees  
(first_name, last_name, email, phone, city, dept_id, job_title, salary, bonus_pct, join_date, status) VALUES 
('Arun','Kumar','arun.kumar@routecorp.com','9847012345','Trivandrum',1,'Software Developer',62000,5.00,'2021-06-14','Active'), 
('Meera','Nair','meera.nair@routecorp.com','9895123456','Kochi',2,'HR Executive',38000,2.50,'2022-01-10','Active'), 
('Rahul','Menon','rahul.menon@gmail.com','9446234567','Kochi',3,'Sales Manager',75000,10.00,'2019-03-25','Active'), 
('Sneha','Pillai','sneha.pillai@routecorp.com','9961345678','Trivandrum',4,'Accountant',45000,3.00,'2020-08-01','Active'), 
('Vishnu','Prasad','vishnu.p@yahoo.com','9744456789','Kozhikode',1,'Data Analyst',52000,4.00,'2022-07-18','Active'), 
('Anjali','Das','anjali.das@routecorp.com','9633567890','Trivandrum',5,'Content Strategist',41000,2.00,'2023-02-06','On Leave'), 
('Farhan','Ali','farhan.ali@routecorp.com','9540678901','Bengaluru',1,'Senior Developer',95000,8.00,'2018-11-12','Active'), 
('Divya','Raj','divya.raj@gmail.com','9388789012','Kochi',3,'Sales Executive',33000,6.00,'2023-09-04','Active'), 
('Joseph','Thomas','joseph.thomas@routecorp.com','9072890123','Kottayam',4,'Finance Manager',82000,7.50,'2017-05-22','Active'), 
('Lakshmi','Menon','lakshmi.menon@routecorp.com','9846901234','Trivandrum',2,'HR Manager',68000,5.00,'2019-10-14','Active'), 
('Kiran','Babu','kiran.babu@outlook.com','9567012398','Kozhikode',5,'Marketing Manager',72000,6.00,'2020-01-20','Resigned'), 
('Neha','Sharma','neha.sharma@routecorp.com','9811123450','Bengaluru',1,'QA Engineer',48000,3.50,'2022-04-11','Active'), 
('Sajith','Kumar','sajith.kumar@routecorp.com','9745234501','Kochi',3,'Sales Executive',35000,5.50,'2024-01-08','Active'), 
('Reshma','Joy','reshma.joy@gmail.com','9496345012','Kottayam',4,'Accountant',43000,3.00,'2021-12-03','Active'), 
('Anand','Krishnan','anand.k@routecorp.com','9809456123','Trivandrum',1,'DevOps Engineer',78000,6.50,'2019-07-29','On Leave'), 
('Pooja','Varma','pooja.varma@routecorp.com','9387567234','Kochi',5,'Graphic Designer',36000,0,'2024-03-18','Active'), 
('Gokul','Raj','gokul.raj@yahoo.com','9072678345','Trivandrum',3,'Sales Executive',31000,4.50,'2024-06-24','Resigned'), 
('Teena','Mathew','teena.mathew@routecorp.com','9846789456','Kottayam',2,'Recruiter',37000,2.50,'2023-05-15','Active'), 
('Imran','Khan','imran.khan@routecorp.com','9633890567','Bengaluru',3,'Regional Sales Head',98000,12.00,'2016-09-05','Active'), 
('Sreya','Nambiar','sreya.nambiar@routecorp.com','9744901678','Kochi',1,'Data Analyst',54000,4.00,'2021-02-22','Active'); 
CREATE TABLE leave_requests (
    request_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT NOT NULL,
    leave_type ENUM('Sick', 'Casual', 'Paid') NOT NULL,
    start_date DATE NOT NULL,
    number_of_days INT NOT NULL CHECK (number_of_days BETWEEN 1 AND 30),
    reason VARCHAR(255),
    approval_status ENUM('Pending', 'Approved', 'Rejected')
    DEFAULT 'Pending',
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
INSERT INTO leave_requests
(emp_id, leave_type, start_date, number_of_days, reason, approval_status)
VALUES
(1, 'Sick', '2026-11-10', 2, 'Fever', 'Approved'),
(2, 'Casual', '2026-11-12', 1, 'Personal work', 'Pending'),
(3, 'Paid', '2026-11-15', 3, 'Family vacation', 'Approved'),
(4, 'Sick', '2026-11-18', 2, 'Health issue', 'Rejected');

INSERT INTO leave_requests(emp_id, leave_type, start_date, number_of_days, reason)
VALUES(5, 'Casual', '2026-11-20', 1, 'Personal appointment'),(6, 'Paid', '2026-11-22', 4, 'Family function');

INSERT INTO employees(first_name, last_name, email, phone, city, dept_id,job_title, salary, join_date)
VALUES
('Akhil', 'Varma', 'akhil.varma@routecorp.com','9876543210', 'Kochi', 3, 'Sales Executive', 40000, CURDATE()),
('Nithya', 'Raj', 'nithya.raj@routecorp.com','9876543211', 'Trivandrum', 1, 'Software Developer', 55000, CURDATE());
SELECT * FROM leave_requests;
ALTER TABLE employees ADD COLUMN blood_group VARCHAR(5);
ALTER TABLE employees MODIFY COLUMN job_title VARCHAR(60) NOT NULL;
use route_corp;
ALTER TABLE departments RENAME COLUMN location TO office_city;
ALTER TABLE employees DROP COLUMN blood_group;
SELECT first_name, last_name, city, salary FROM employees WHERE city = 'Kochi';
SELECT DISTINCT city FROM employees;
SELECT * FROM employees WHERE dept_id = 3 AND salary > 34000;
SELECT * FROM employees WHERE city = 'Bengaluru' OR salary > 80000;
SELECT * FROM employees WHERE status <> 'Active';
SELECT * FROM employees WHERE join_date BETWEEN '2021-01-01' AND '2022-12-31';
SELECT * FROM employees WHERE salary BETWEEN 40000 AND 60000;
SELECT * FROM employees WHERE city IN ('Kochi', 'Kottayam', 'Kozhikode');
SELECT * FROM employees WHERE first_name LIKE 'S%';
SELECT * FROM employees WHERE email NOT LIKE '%routecorp.com';
SELECT *FROM employees WHERE last_name LIKE '%Menon%' OR job_title LIKE '%Manager%';
SELECT * FROM employees ORDER BY salary DESC, join_date ASC;
SELECT * FROM employees ORDER BY salary DESC LIMIT 3;
SELECT * FROM employees ORDER BY join_date DESC LIMIT 5;
SELECT * FROM employees WHERE dept_id = 1 AND status = 'Active' AND salary > 50000 AND bonus_pct >= 4 ORDER BY first_name ASC;
SELECT CONCAT(first_name, ' ', last_name, ' | ', city) AS Full_Name FROM employees;
SELECT first_name,last_name, UPPER(LEFT(city, 3)) AS City_Code FROM employees;
SELECT first_name,last_name,RIGHT(phone, 4) AS Last_4_Digits FROM employees;
SELECT first_name,job_title,REPLACE(job_title, 'Executive', 'Exec') AS Updated_Job_Title FROM employees;
SELECT first_name,last_name,salary,bonus_pct,ROUND(salary * bonus_pct / 100) AS Bonus_Amount FROM employees;
SELECT first_name,salary,FLOOR(salary / 1000) AS Rounded_Down,CEIL(salary / 1000) AS Rounded_Up FROM employees;
SELECT first_name,last_name,
salary AS Current_Salary,ROUND(salary * POW(1.10, 3), 2) AS Salary_After_3_Years FROM employees;
SELECT first_name,last_name,salary,ROUND(SQRT(salary), 2) AS Salary_Index FROM employees;
UPDATE employees SET status = 'Active',bonus_pct = 3.00 WHERE first_name = 'Anjali' AND last_name = 'Das';
SET SQL_SAFE_UPDATES = 0;
UPDATE employees SET status = 'Active' WHERE join_date < '2018-01-01';
DELETE FROM employees WHERE status = 'Resigned'AND emp_id NOT IN (SELECT emp_id FROM leave_requests);
TRUNCATE TABLE leave_requests;
DROP TABLE departments;
-- 	Error Code: 3730. Cannot drop table 'departments' referenced by a foreign key constraint 'employees_ibfk_1' on table 'employees'.	0.016 sec