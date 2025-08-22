
-- DATABASE AND TABLE SETUP
-- UEB1105622 KINGSLEY DONKOR COMPUTER ENGINEERING

CREATE DATABASE IF NOT EXISTS testdb;
USE testdb;

DROP TABLE IF EXISTS users;   -- optional reset for clean run
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- START TRANSACTION (all operations can be undone)


START TRANSACTION;


-- 1. CREATE/INSERT OPERATIONS


-- Insert single user
INSERT INTO users (name, email, age) 
VALUES ('John Doe', 'john@example.com', 28);

SELECT * FROM users;

-- Insert multiple users
INSERT INTO users (name, email, age) VALUES
    ('Kingsley Donkor', 'kingsley@example.com', 25),
    ('Joseph Asare', 'joseph@example.com', 35),
    ('Florence Ofosu', 'florence@example.com', 30);

SELECT * FROM users;


-- 2. READ/SELECT OPERATIONS


SELECT * FROM users;
SELECT * FROM users WHERE id = 1;
SELECT * FROM users WHERE age > 25;
SELECT id, name, email FROM users;


-- 3. UPDATE OPERATIONS


UPDATE users SET age = 29 WHERE id = 1;
SELECT * FROM users WHERE id = 1;

UPDATE users 
SET name = '', email = 'kinsley.donkor@example.com' 
WHERE id = 1;
SELECT * FROM users WHERE id = 1;

UPDATE users SET age = 26 WHERE name = 'Kingsley Donkor';
SELECT * FROM users;


-- 4. DELETE OPERATIONS


DELETE FROM users WHERE id = 4;
SELECT * FROM users;

DELETE FROM users WHERE age > 35;
SELECT * FROM users;

DELETE FROM users WHERE name = 'Joseph Asare';
SELECT * FROM users;


-- UNDO CHANGES


ROLLBACK;


SELECT * FROM users;
