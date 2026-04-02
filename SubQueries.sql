CREATE DATABASE demo1;
USE demo1;

/*
A subquery is basically a query inside another query.
Think of it like:
“First find something… then use that result to find something else.
*/
CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    marks INT,
    city VARCHAR(50)
);
INSERT INTO students (id, name, marks, city) VALUES
(1, 'Ali', 80, 'Delhi'),
(2, 'Sara', 60, 'Mumbai'),
(3, 'John', 70, 'Delhi'),
(4, 'Ayesha', 90, 'Kolkata'),
(5, 'Rahul', 50, 'Mumbai'),
(6, 'Zoya', 85, 'Delhi');
SELECT * FROM students;
--  Students scoring above average 
SELECT name, marks
FROM students
WHERE marks > (
    SELECT AVG(marks) FROM students
);
-- Students with highest marks
SELECT name, marks
FROM students
WHERE marks = (
    SELECT MAX(marks) FROM students
);
-- Students from same city as 'Ali'
SELECT name, city
FROM students
WHERE city = (
    SELECT city FROM students WHERE name = 'Ali'
);
-- Students who scored more than 'Sara'
SELECT name, marks
FROM students
WHERE marks > (
    SELECT marks FROM students WHERE name = 'Sara'
);
-- Second Highest Marks
SELECT name, marks
FROM students
WHERE marks = (
    SELECT MAX(marks)
    FROM students
    WHERE marks < (
        SELECT MAX(marks) FROM students
    )
);
/*
Inner → highest marks
Middle → less than highest
Outer → gets second highest
*/
