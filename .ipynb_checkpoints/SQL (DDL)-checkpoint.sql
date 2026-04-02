SHOW DATABASES;

/*
======== DDL Commands ==========
CREATE
ALTER
DROP
TRUNCATE
*/

/*
Creating a database:
CREATE DATABASE database_name;
*/

CREATE DATABASE demo1;

SHOW DATABASES;

/*
Deleting a database:
DROP DATABASE database_name;
*/

DROP DATABASE demo1;
SHOW DATABASES;


/*
IF EXISTS, IF NOT EXISTS
*/
/*
What are IF EXISTS and IF NOT EXISTS?

They are conditional keywords used with DDL commands to:

Avoid errors

Make queries safe

Stop SQL from screaming when an object already exists or doesn’t

They do not create logic like IF-ELSE.
They just check existence of database objects.
*/


CREATE DATABASE demo11;      -- Error
SHOW DATABASES;

CREATE DATABASE IF NOT EXISTS demo11;   -- No error
SHOW DATABASES;   -- Next command executes  

DROP DATABASE demo10;   -- Error
DROP DATABASE IF EXISTS demo10; -- No error


/* ==============================================================================
To create a table first select a database where the table needs to be created:
USE database_name;

Creating Tables : 
CREATE TABLE table_name(
						column1 datatype,
                        column2 datatype,
                        column3 datatype);
*/

/* ================================
		MySQL Data Types
   ================================*/
/* A database table contains multiple columns with specific data types such as numeric or string or date. 
MySQL provides more data types other than just numeric and string. Each data type in MySQL 
can be determined by the following characteristics:

> The kind of values it represents.
> The space that takes up and whether the values are a fixed-length or variable length.

Data types are grouped into five categories:
1. Numeric Data Types
2. String Data Types
3. Date and Time data types
4. Spatial Data Types
5. JSON Data Types
*/


CREATE DATABASE demo1;
USE demo1;
SHOW TABLES;

CREATE TABLE student(
					first_name VARCHAR(50),
                    last_name  VARCHAR(50),
                    age INT,
                    city VARCHAR(100));
                    
SHOW TABLES;
DESC student;     -- To check schema of a table

/*
Deleting  a table:
DROP TABLE table_name;
*/

CREATE TABLE temp( name VARCHAR(100));
SHOW TABLES;

DROP TABLE temp;
SHOW TABLES;

/* ==========================================================================
Alter Command:  Used to alter the schema of the database
ALTER TABLE table_name
.............................;

Adding a column                     : ADD column_name datatype;
Droping a column                    : DROP COLUMN column_name;
Changing the name of a column       : RENAME COLUMN current_name TO new_name;
Changing data type of a column      : MODIFY column_name new_datatype;
Change name of table                : RENAME to new_name;
*/

ALTER TABLE student                  -- Adding a column
ADD dob DATE;

DESC student;

ALTER TABLE student                 -- Deleting a column
DROP COLUMN dob;

DESC student;

ALTER TABLE student                 -- Changing name of a column
RENAME COLUMN city TO address;

DESC student;

ALTER TABLE student                 -- Changing datatypoe of a column
MODIFY address VARCHAR(200);

DESC student;

ALTER TABLE student                 -- Changing name the table
RENAME TO employee;

DESC employee;


/* ================  TRUNCATE vs DROP ==================== */
SELECT * FROM employee;

INSERT INTO employee VALUES('Ravindra', 'Samlety', 41, 'Pune');
INSERT INTO employee VALUES('Sindhoora', 'Volabailu', 33, 'Hartford');

SELECT * FROM employee;

TRUNCATE TABLE employee;               -- Deletes the data inside the table not the table itself
SHOW TABLES;
SELECT * FROM employee;

DROP TABLE employee;                  -- Deletes the table itself 
SHOW TABLES;