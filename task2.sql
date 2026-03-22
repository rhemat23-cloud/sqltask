-- Create sample Employees table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(50),
    Salary DECIMAL(10,2)
);

-- Insert sample data
INSERT INTO Employees (EmpID, Name, Age, Department, Salary) VALUES
(1, 'Alice', 28, 'HR', 45000),
(2, 'Bob', 35, 'IT', 60000),
(3, 'Charlie', 40, 'Finance', 75000),
(4, 'David', 25, 'IT', 50000),
(5, 'Eva', 30, 'HR', 47000);
1. SELECT with WHERE and Operators
Sql

Copy code
-- Equal to (=)
SELECT * FROM Employees WHERE Department = 'IT';

-- Not equal to (!= or <>)
SELECT * FROM Employees WHERE Department <> 'HR';

-- Less than (<)
SELECT * FROM Employees WHERE Age < 30;

-- Greater than (>)
SELECT * FROM Employees WHERE Salary > 50000;

-- Less than or equal to (<=)
SELECT * FROM Employees WHERE Age <= 30;

-- Greater than or equal to (>=)
SELECT * FROM Employees WHERE Salary >= 60000;
2. UPDATE with WHERE and Operators
Sql

Copy code
-- Increase salary by 10% for employees older than 35
UPDATE Employees
SET Salary = Salary * 1.10
WHERE Age > 35;

-- Change department to 'Admin' for employees with salary <= 47000
UPDATE Employees
SET Department = 'Admin'
WHERE Salary <= 47000;
3. DELETE with WHERE and Operators
Sql

Copy code
-- Delete employees from IT department with salary < 55000
DELETE FROM Employees
WHERE Department = 'IT' AND Salary < 55000;

-- Delete employees aged >= 40
DELETE FROM Employees
WHERE Age >= 40;
