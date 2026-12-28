CREATE DATABASE ROUTE;
USE ROUTE;
CREATE TABLE STUDENTS(student_id INT,student_name VARCHAR(50),course VARCHAR(50),city VARCHAR(30),course_fee DECIMAL(10,2),joined_on DATE);
select * from students;
describe students;
create table courses(course_id INT,course_name VARCHAR(50),trainer_name VARCHAR(50),duration INT,course_fee DECIMAL(10,2),start_date DATE);
select * from courses;
insert into students (student_id,student_name,course,city,course_fee,joined_on) values (1,'Anjali Nair','Excel','Kochi',8500.00,'2026-06-01'),(2,'Rahul menon','Power BI','Kochi',12000.00,'2026-06-030'),(3,'Fathima Beevi','SQL','Aluva',10000.00,'2026-06-10'),(4,'Arjun Das','Python','Thrissur',15000.00,'2026-06-15'),(5,'Neha Joseph','Excel','Kochi',8500.00,'2026-07-01');
SELECT * FROM STUDENTS;
insert into students (student_id,student_name,course) values(6,'Aswin Thomas','SQL');
INSERT INTO COURSES values(001,'Excel','sarath',4,8500.00,'2026-06-01');
INSERT INTO COURSES values(002,'Power BI','shahana',4,12000.00,'2026-06-07');
select student_name as name ,course_fee as fee from students;
DROP TABLE