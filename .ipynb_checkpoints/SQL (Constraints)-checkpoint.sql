/*
MySql Constraints

CREATE TABLE table_name (
	column1 datatype constraint,
    column2 datatype constraint,
    column3 datatype constraint,
    --------------------------
    );
    
Constrains:
> NOT NULL    - Null values not allowed
> UNIQUE      - Duplicate values not allowed
> DEFAULT     - Allows to specify default value for a column
> PRIMARY KEY - Uniquely identifies each row in the table
> FOREIGN KEY - Maitaining or establishing links between tables
> CHECK       - To apply conditions
*/

USE demo1;

DROP TABLE IF EXISTS employee;

CREATE TABLE employee(
				empid INT UNIQUE NOT NULL,
                fname VARCHAR(50) NOT NULL,
                lname VARCHAR(50),
                city VARCHAR(50) DEFAULT 'Bangalore',
                age INT CHECK (age >= 21));
                
DESC employee;

INSERT INTO employee (empid, fname, lname, city, age)
VALUES (101, 'Ankita', 'BC', 'Delhi', 23);

SELECT * FROM employee;

INSERT INTO employee (empid, fname, lname, city, age)                -- Error
VALUES (101, 'Ankit', 'Das', 'Kolkata', 28);

INSERT INTO employee (empid, fname, city, age)                
VALUES (102, 'Ankit', 'Kolkata', 28);

SELECT * FROM employee;

INSERT INTO employee (empid, lname, city, age)                -- Error
VALUES (103, 'Gangurde', 'Pune', 28);

INSERT INTO employee (empid, fname, lname, age)              
VALUES (104, 'Avdhut', 'Madane', 28);

SELECT * FROM employee;

INSERT INTO employee (empid, fname, lname, city, age)                
VALUES (105, 'Spongebob', 'Squarepants', 'Seaworld', 10);




/* Create a new database demo2
Create a table student with following fields:
			student ID, 
            fname,
            lname,
            age,
            gender,
            standard
            
Choose suitable datatypes and constraints,
insert at least 3 rows
show the complete data in the table

CREATE TABLE employee(
				empid INT UNIQUE NOT NULL,
                fname VARCHAR(50) NOT NULL,
                lname VARCHAR(50),
                city VARCHAR(50) DEFAULT 'Bangalore',
                age INT CHECK (age >= 21));
                */