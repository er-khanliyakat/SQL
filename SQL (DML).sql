SHOW DATABASES;

CREATE DATABASE IF NOT EXISTS demo1;
USE demo1;

CREATE TABLE IF NOT EXISTS employee(
									first_name VARCHAR(50),
                                    last_name VARCHAR(50),
                                    age INT,
                                    address VARCHAR(100));
                                    
SHOW TABLES;
DESC employee;


/* ===============================================================================
DML Commands:
	INSERT
    UPDATE
    DELETE
==================================================================================*/

/*
INSERT Command : 

INSERT INTO table_name
VALUES (value1, value2, value3);

INSERT INTO table_name (column1, column2, column3)
VALUES (value1, value2, value3);

INSERT INTO table_name (column1, column2, column3)
VALUES (value1, value2, value3),
	   (value1, value2, value3),
       (value1, value2, value3);
*/

SELECT * FROM employee;

INSERT INTO employee
VALUES ('Ankur', 'Varshney', 38, 'Gaziabad');
SELECT * FROM employee;

INSERT INTO employee (first_name, last_name, age, address)
VALUES ('Ankita', 'Gangurde', 25, 'Nasik');

INSERT INTO employee (age, first_name, address, last_name)
VALUES (25, 'Arshiya', 'Mumbai', 'Syed');
SELECT * FROM employee;

INSERT INTO employee (first_name, last_name, address)
VALUES ('Madhu', 'Bagri', 'Bangalore');
SELECT * FROM employee;

INSERT INTO employee (first_name, last_name, age, address)
VALUES ('Mahtab', 'Alam', 30, 'Patna'),
	   ('Naveen', 'Kumar', 25, 'Kashipur'),
       ('Nissar', 'Malik', 25, 'Kashmir'),
       ('Rahul', 'Mulka', 36, 'Mumbai'),
       ('Rajat', 'Saxena', 27, 'Delhi'),
       ('Rishav', 'Bhojak', '25', 'Mumbai'),
       ('Swetha', 'Bonagiri', 33, 'Hyederabad'),
       ('Tanya', 'Bajaj', 54, 'Panipat'),
       ('Tarun', 'Shah', 44, 'Surat'),
       ('Utkarsh','Sharma', 31, 'Jaipur');
       
SELECT * FROM employee;


/*=================================================================
Update Command : used to update already existing data
UPDATE table_name
SET column1 = value1, column2 = value2.........
WHERE condition;
*/

SET SQL_SAFE_UPDATES = 0;

UPDATE employee
SET age = 24
WHERE first_name = 'Tanya';

SELECT * FROM employee;

UPDATE employee
SET address = 'Mumbai'
WHERE first_name SET= 'Ankur' and last_name = 'Varshney';

SELECT * FROM employee;

UPDATE employee
SET address = 'Jaipur'
WHERE address = 'Mumbai';

SELECT * FROM employee;

UPDATE employee
SET age = 30, address = 'Karachi'
WHERE first_name = 'Rajat';

SELECT * FROM employee;


/* =======================================================
DELETE command: Used to delete rows from table
DELETE FROM table_name
WHERE condition;
*/

DELETE FROM employee
WHERE address = 'Karachi';
SELECT * FROM employee;

DELETE FROM employee
WHERE address = 'Jaipur' and age < 30;
SELECT * FROM employee;