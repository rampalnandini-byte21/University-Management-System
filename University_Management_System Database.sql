CREATE DATABASE university_management_system;
USE university_management_system;

CREATE TABLE Students (
student_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL
);

CREATE TABLE Departments (
department_id INT AUTO_INCREMENT PRIMARY KEY,
department_name VARCHAR(100) NOT NULL,
department_email VARCHAR(100) NOT NULL
);

CREATE TABLE Instructors (
instructor_id INT AUTO_INCREMENT PRIMARY KEY,
first_name VARCHAR(100) NOT NULL,
last_name VARCHAR(100) NOT NULL,
email VARCHAR(100) NOT NULL,
department_id INT NOT NULL,
FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Courses (
course_id INT AUTO_INCREMENT PRIMARY KEY,
course_name VARCHAR(100) NOT NULL,
course_duration VARCHAR(50) NOT NULL,
max_marks INT NOT NULL,
department_id INT NOT NULL,
FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

CREATE TABLE Enrollments (
enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
student_id INT NOT NULL,
course_id INT NOT NULL,
enrollment_date DATE NOT NULL,
FOREIGN KEY (student_id) REFERENCES Students(student_id),
FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

INSERT INTO Students (first_name, last_name, email)
VALUES
('Alice', 'Cooper', 'alice.cooper@uni-student.com'),
('Jack', 'Smith', 'jack.smith@uni-student.com'),
('Veronica', 'Lodge', 'veronica.lodge@uni-student.com'),
('Stefan', 'Stinson', 'stefan.stinson@uni-student.com'),
('Mark', 'Troy', 'mark.troy@uni-student.com'),
('Lorelai', 'Gilmore', 'lorelai.gilmore@uni-student.com'),
('Emma', 'Geller', 'emma.geller@uni-student.com'),
('Carson', 'Wellington', 'carson.wellington@uni-student.com'),
('Dean', 'Laurentis', 'dean.laurentis@uni-student.com'),
('Hannah', 'Parker', 'hannah.parker@uni-student.com');

INSERT INTO Departments (department_name, department_email)
VALUES
('Computer Science', 'cs@uni-department.com'),
('Data Science', 'datascience@uni-department.com'),
('Business Administration', 'business@uni-department.com'),
('Cyber Security', 'cybersecurity@uni-department.com'),
('Psychology', 'psychology@uni-department.com');

INSERT INTO Instructors (first_name, last_name, email, department_id)
VALUES
('Christopher', 'Patterson', 'christopher.patterson@uni-professor.com', 1),
('Joseph', 'Wells', 'joseph.wells@uni-professor.com', 2),
('Alisha', 'Hargrove', 'alisha.hargrove@uni-professor.com', 3),
('Richard', 'Decker', 'richard.decker@uni-professor.com', 4),
('Sarah', 'Collins', 'sarah.collins@uni-professor.com', 5);

INSERT INTO Courses (course_name, course_duration, max_marks, department_id)
VALUES
('Programming Fundamentals', '6 Months', 100, 1),
('Data Structures and Algorithms', '6 Months', 100, 1),
('Database Fundamentals', '6 Months', 100, 2),
('Statistics', '6 Months', 100, 2),
('Principles of Management', '6 Months', 100, 3),
('Entrepreneurship', '6 Months', 100, 3),
('Network Security', '6 Months', 100, 4),
('Ethical Hacking', '6 Months', 100, 4),
('Cognitive Psychology', '6 Months', 100, 5),
('Developmental Psychology', '6 Months', 100, 5);

INSERT INTO Enrollments (student_id, course_id, enrollment_date)
VALUES
(1, 1, '2026-06-01'),
(1, 2, '2026-06-01'),
(1, 3, '2026-06-01'),

(2, 4, '2026-06-01'),
(2, 5, '2026-06-01'),

(3, 6, '2026-06-03'),
(3, 10, '2026-06-03'),

(4, 7, '2026-06-03'),
(4, 8, '2026-06-03'),
(4, 4, '2026-06-03'),

(5, 1, '2026-06-03'),
(5, 2, '2026-06-03'),

(6, 6, '2026-06-03'),
(6, 9, '2026-06-03'),

(7, 3, '2026-06-05'),
(7, 4, '2026-06-05'),

(8, 5, '2026-06-05'),
(8, 8, '2026-06-05'),

(9, 1, '2026-06-07'),
(9, 3, '2026-06-07'),

(10, 9, '2026-06-07'),
(10, 10, '2026-06-07'),
(10, 6, '2026-06-07');

-- Query 1
SELECT * FROM Students;

-- Query 2
SELECT * FROM Departments;

-- Query 3
SELECT * FROM Instructors;

-- Query 4
SELECT * FROM Courses;

-- Query 5
SELECT * FROM Enrollments;

-- Query 6
UPDATE Students
SET email = 'veronica.lodge20@uni-student.com'
WHERE student_id = 3;

-- Query 7
DELETE FROM Enrollments
WHERE enrollment_id = 23;

-- Query 8
SELECT * FROM Enrollments
ORDER BY enrollment_date DESC;

-- Query 9
SELECT COUNT(*)
FROM Enrollments;

-- Query 10
SELECT SUM(max_marks)
FROM Courses;

-- Query 11
SELECT AVG(max_marks)
FROM Courses;

-- Query 12
SELECT enrollment_date, COUNT(*)
FROM Enrollments
GROUP BY enrollment_date;

-- Query 13
SELECT course_id, COUNT(*)
FROM Enrollments
GROUP BY course_id;

-- Query 14
SELECT department_id, COUNT(*)
FROM Courses
GROUP BY department_id;

-- Query 15
SELECT course_id, COUNT(*)
FROM Enrollments
GROUP BY course_id
ORDER BY COUNT(*) DESC;

-- Query 16
SELECT Students.first_name,
       Students.last_name,
       Courses.course_name,
       Enrollments.enrollment_date
FROM Students
JOIN Enrollments
ON Students.student_id = Enrollments.student_id
JOIN Courses
ON Courses.course_id = Enrollments.course_id;

-- Query 17
SELECT Courses.course_name,
       Departments.department_name
FROM Courses
JOIN Departments
ON Courses.department_id = Departments.department_id;

-- Query 18
SELECT Instructors.first_name,
       Instructors.last_name,
       Departments.department_id,  Departments.department_name
FROM Instructors
JOIN Departments
ON Instructors.department_id = Departments.department_id;
