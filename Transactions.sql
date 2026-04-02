/*
A transaction is just a group of SQL operations treated as one unit.
Meaning:
Either everything happens
Or nothing happens
No half-done nonsense.
Real-life example:
Think of transferring money:
Money deducted from A
Money added to B
If second step fails, first should also be undone. Otherwise, chaos.
*/ 
CREATE DATABASE transactions;
USE transactions;
CREATE TABLE accounts (
    id INT,
    name VARCHAR(50),
    balance INT
);
INSERT INTO accounts VALUES
(1, 'Ali', 5000),
(2, 'Sara', 3000);
SELECT * FROM accounts;
SET SQL_SAFE_UPDATES = 0;

START TRANSACTION;
/* This tells SQL:
“Wait… don’t save anything permanently yet.” */
UPDATE accounts
SET balance = balance - 1000
WHERE id = 1;
SAVEPOINT sp1;
UPDATE accounts
SET balance = balance + 1000
WHERE id = 2;
SAVEPOINT sp2;
UPDATE accounts
SET balance = balance - 500
WHERE id = 1;
ROLLBACK TO sp2; -- Rollback to SAVEPOINT (Undo only last step)
-- A SAVEPOINT is like a checkpoint inside a transaction.

-- COMMIT:  Everything is permanently saved
