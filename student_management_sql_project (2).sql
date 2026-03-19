
-- Student Management System SQL Project

-- 1. Create Database
CREATE DATABASE college_db;
USE college_db;

-- 2. Create Tables
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    department VARCHAR(50),
    year INT
);

CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50),
    credits INT
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 3. Insert Sample Data
INSERT INTO Students (name, department, year) VALUES
('Rahul','CSE',3),
('Priya','ECE',2),
('Arjun','CSE',1);

INSERT INTO Courses (course_name, credits) VALUES
('Database Systems',4),
('Data Structures',3),
('Operating Systems',4);

INSERT INTO Marks (student_id, course_id, marks) VALUES
(1,1,85),
(1,2,90),
(2,1,78),
(3,3,88);

-- 4. Example Queries

-- View all students
SELECT * FROM Students;

-- Students with marks
SELECT s.name, c.course_name, m.marks
FROM Marks m
JOIN Students s ON s.student_id = m.student_id
JOIN Courses c ON c.course_id = m.course_id;

-- Average marks of each student
SELECT s.name, AVG(m.marks) AS average_marks
FROM Marks m
JOIN Students s ON s.student_id = m.student_id
GROUP BY s.name;

-- Update marks
UPDATE Marks
SET marks = 95
WHERE student_id = 1 AND course_id = 1;

-- Delete a student
DELETE FROM Students
WHERE student_id = 3;
