
-- CREATE TABLES

CREATE TABLE Department (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(30)
);

CREATE TABLE Students (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(30),
    Dept_ID INT,
    Marks INT,
    City VARCHAR(30)
);

-- INSERT VALUES

INSERT INTO Department VALUES
(1, 'CSE'),
(2, 'ECE'),
(3, 'IT'),
(4, 'MECH');

INSERT INTO Students VALUES
(101, 'Bala', 1, 75, 'Chennai'),
(102, 'Arun', 2, 85, 'Madurai'),
(103, 'Priya', 1, 95, 'Salem'),
(104, 'Ravi', 3, 65, 'Chennai'),
(105, 'Divya', 2, 90, 'Trichy');

-- PART 1: SUBQUERIES

-- 1. Students scoring above average marks

SELECT *
FROM Students
WHERE Marks > (SELECT AVG(Marks) FROM Students);

-- 2. Student who scored highest marks

SELECT *
FROM Students
WHERE Marks = (SELECT MAX(Marks) FROM Students);

-- 3. Students belonging to CSE department

SELECT Student_Name
FROM Students
WHERE Dept_ID IN
(SELECT Dept_ID FROM Department
 WHERE Dept_Name = 'CSE');

-- 4. Students scoring more than Bala

SELECT Student_Name
FROM Students
WHERE Marks > (SELECT Marks FROM Students
               WHERE Student_Name = 'Bala');

-- 5. Departments having at least one student

SELECT Dept_Name
FROM Department
WHERE Dept_ID IN (SELECT Dept_ID FROM Students);


-- PART 2: VIEWS

-- 1. Create Students_View

CREATE VIEW Students_View AS
SELECT Student_ID, Student_Name, City
FROM Students;

-- 2. Display all records from Students_View

SELECT * FROM Students_View;

-- 3. Create Department_Students_View

CREATE VIEW Department_Students_View AS
SELECT Students.Student_Name,
       Department.Dept_Name
FROM Students
JOIN Department
ON Students.Dept_ID = Department.Dept_ID;

-- Display Department_Students_View

SELECT * FROM Department_Students_View;
