CREATE VIEW `view1` AS
- 1. Create the database
CREATE DATABASE IF NOT EXISTS student_db;

-- 2. Use the database
USE student_db;

-- 3. Create the students table
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INT CHECK (age > 0),
    course VARCHAR(100) NOT NULL,
    marks DECIMAL(5 , 2 ) CHECK (marks >= 0 AND marks <= 100)
);

-- 4. INSERT: Add at least 5 records
INSERT INTO students (first_name, last_name, age, course, marks) VALUES
('John', 'Doe', 20, 'Computer Science', 85.5),
('Jane', 'Smith', 22, 'Mathematics', 90.0),
('Michael', 'Brown', 19, 'Physics', 78.0),
('Emily', 'Davis', 21, 'Chemistry', 88.5),
('David', 'Wilson', 23, 'Biology', 92.0);

-- 5. SELECT: Display all records
SELECT 
    *
FROM
    students;

-- 6. SELECT: Display specific columns (first_name, course, marks)
SELECT 
    first_name, course, marks
FROM
    students;

-- 7. UPDATE: Update one record using WHERE clause
UPDATE students 
SET 
    marks = 95.0
WHERE
    student_id = 3;-- Updates Michael Brown's marks

DELETE FROM students 
WHERE
    student_id = 2;  -- Deletes Jane Smith

-- 9. TRUNCATE: Delete all records from the table
TRUNCATE TABLE students;