--Student DBMS mini project--
CREATE TABLE Students (
roll_no INT PRIMARY KEY,
name VARCHAR(50),
cgpa FLOAT
);

CREATE TABLE Courses (
course_id INT PRIMARY KEY,
course_name VARCHAR(50)
);

INSERT INTO Students VALUES (1,'Sudha',9.4),(2,'Tripti',8.8);

SELECT*FROM Students WHERE cgpa>8.0;
SELECT name FROM Students ORDER BY cgpa DESC;
SELECT COUNT(*)FROM Students;
-- Join example
SELECT s.name, c.course_name FROM Students s JOIN Courses c ON s.roll_no = c.course_id;
