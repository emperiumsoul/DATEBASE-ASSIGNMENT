-- DATABASE AND TABLE SETUP
-- UEB1105622 KINGSLEY DONKOR

DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

BEGIN;

-- 1. CREATE (INSERT OPERATIONS)

INSERT INTO users (name, email, age) VALUES
    ('Kingsley Donkor', 'kingsley@example.com', 25),
    ('Joseph Asare', 'joseph@example.com', 30),
    ('Florence Ofosu', 'florence@example.com', 28);

-- Check
SELECT * FROM users;

-- 2. READ (SELECT OPERATIONS)

-- Get all users
SELECT * FROM users;

-- Get user by id
SELECT * FROM users WHERE id = 1;

-- Filter by age
SELECT * FROM users WHERE age > 26;

-- Only specific columns
SELECT id, name, email FROM users;

-- 3. UPDATE (MODIFY OPERATIONS)

-- Update Kingsley’s age
UPDATE users SET age = 26 WHERE name = 'Kingsley Donkor';

-- Update Joseph’s email
UPDATE users 
SET email = 'joseph.asare@example.com' 
WHERE name = 'Joseph Asare';

-- Update Florence’s name
UPDATE users 
SET name = 'Florence Ofosu Jr.' 
WHERE name = 'Florence Ofosu';

-- Check after updates
SELECT * FROM users;

-- 4. DELETE (REMOVE OPERATIONS)

-- Add and delete a temporary user
INSERT INTO users (name, email, age) 
VALUES ('Temporary User', 'temp@example.com', 40);

DELETE FROM users WHERE name = 'Temporary User';

-- Check final state
SELECT * FROM users;

COMMIT;

-- Final check: the 3 names MUST exist
SELECT * FROM users;
