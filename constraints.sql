CREATE DATABASE constraint_practice;
USE constraint_practice;

--  1 AUTO_INCREMENT
-- Meaning: Automatically generates a unique number whenever a new row is inserted.
-- It is commonly used with a PRIMARY KEY.
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50),
    age INT
);
INSERT INTO Students (student_name, age)
VALUES
('Arun', 20),
('Priya', 21),
('Rahul', 19);
SELECT * FROM Students;

-- 2 CHECK
-- Meaning: Ensures that a value satisfies a particular condition before it is inserted or updated.
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50),
    age INT CHECK (age >= 18)
);
-- valid
INSERT INTO Student (student_name, age)
VALUES ('Arun', 20);
-- invalid
INSERT INTO Student (student_name, age)
VALUES ('Rahul', 15);

-- 3 ENUM
-- Meaning: Allows a column to store only one value from a predefined list of values.
CREATE TABLE Studen (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(50),
    gender ENUM('Male', 'Female', 'Other')
);
-- Valid
INSERT INTO Studen (student_name, gender)
VALUES
('Arun', 'Male'),
('Priya', 'Female'),
('Rahul', 'Other');

-- Invalid
INSERT INTO Studen (student_name, gender)
VALUES ('Kiran', 'Unknown');


