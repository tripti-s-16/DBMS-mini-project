-- DBMS Mini Project - Student Course Management System
-- NIT Srinagar

-- 1. Create Students Table
CREATE TABLE Students (
    roll_no INT PRIMARY KEY,
    name VARCHAR(100),
    cgpa DECIMAL(3,2)
);

-- 2. Create Courses Table
CREATE TABLE Courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100)
);

-- 3. Create Enrollments Table (links Students and Courses)
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY,
    roll_no INT,
    course_id INT,
    FOREIGN KEY (roll_no) REFERENCES Students(roll_no),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);

-- 4. Insert Students
INSERT INTO Students VALUES (101, 'Tripti', 8.5);
INSERT INTO Students VALUES (102, 'Riya', 9.1);

-- 5. Insert Courses
INSERT INTO Courses VALUES (1, 'DBMS');
INSERT INTO Courses VALUES (2, 'DSA');
INSERT INTO Courses VALUES (3, 'Operating Systems');

-- 6. Insert Enrollments
INSERT INTO Enrollments VALUES (1, 101, 1);
INSERT INTO Enrollments VALUES (2, 101, 2);
INSERT INTO Enrollments VALUES (3, 102, 1);

-- 7. Show all Students
SELECT * FROM Students;

-- 8. Show Students with CGPA > 9
SELECT * FROM Students WHERE cgpa > 9;

-- 9. Correct JOIN - Students with their Courses
SELECT s.name, s.cgpa, c.course_name
FROM Students s
JOIN Enrollments e ON s.roll_no = e.roll_no
JOIN Courses c ON e.course_id = c.course_id;

-- 10. Update CGPA
UPDATE Students SET cgpa = 8.8 WHERE roll_no = 101;

-- 11. Delete Enrollment
DELETE FROM Enrollments WHERE enrollment_id = 3;
