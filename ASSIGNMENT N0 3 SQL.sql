/************************************************************************************
 * SQL ASSIGNMENT - UNIVERSITY DBMS: COMPLETE SOLUTION SCRIPT
 ************************************************************************************/

-- Set the default database name
DECLARE @DB_NAME NVARCHAR(100) = 'COACHX_UNIVERSITY_DB';

-- 2A. College_Table (PK on College_ID, NOT NULL on College_Name and College_Area)
CREATE TABLE College_Table (
    College_ID INT PRIMARY KEY,
    College_Name VARCHAR(100) NOT NULL,
    College_Area VARCHAR(100) NOT NULL
);

-- 2B. Department_Table (PK on Dept_ID, NOT NULL on Dept_Name and Dept_Facility)
CREATE TABLE Department_Table (
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(100) NOT NULL,
    Dept_Facility VARCHAR(100) NOT NULL,
    College_ID INT, -- Column for Foreign Key
);

-- 2C. Professor_Table (PK on Professor_ID)
CREATE TABLE Professor_Table (
    Professor_ID INT PRIMARY KEY,
    Professor_Name VARCHAR(100),
    Professor_Subject VARCHAR(100)
);

-- 2D. Student_Table (PK on Student_ID)
CREATE TABLE Student_Table (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(100),
    Student_Stream VARCHAR(100),
    Professor_ID INT -- Column for Foreign Key
);
GO

-- 3. Apply foreign key on Department table from College_table
ALTER TABLE Department_Table
ADD CONSTRAINT FK_Dept_College FOREIGN KEY (College_ID)
REFERENCES College_Table (College_ID);

-- 4. Apply foreign Key on Student_Table from Professor_Table
ALTER TABLE Student_Table
ADD CONSTRAINT FK_Student_Professor FOREIGN KEY (Professor_ID)
REFERENCES Professor_Table (Professor_ID);
GO

-- 5. Insert at least 10 Records in each table

-- College_Table (Master table for FK in Department)
INSERT INTO College_Table (College_ID, College_Name, College_Area) VALUES
(1, 'Arts and Science College', 'Downtown'),
(2, 'Engineering and Tech Campus', 'Northside'),
(3, 'Business and Management School', 'West End'),
(4, 'Creative Studies Institute', 'East End'),
(5, 'Health Sciences Academy', 'Riverdale'),
(6, 'Central Research College', 'Downtown'),
(7, 'Liberal Arts College', 'Northside'),
(8, 'Commerce College', 'West End'),
(9, 'IT and Computing School', 'East End'),
(10, 'Music and Arts School', 'Riverdale');

-- Department_Table (Needs valid College_ID)
INSERT INTO Department_Table (Dept_ID, Dept_Name, Dept_Facility, College_ID) VALUES
(101, 'Computer Science', 'Lab A', 2),
(102, 'Physics', 'Lab B', 1),
(103, 'Mechanical Engineering', 'Workshop', 2),
(104, 'Fine Arts', 'Studio 1', 4),
(105, 'Business Administration', 'Seminar Hall', 3),
(106, 'Applied Mathematics', 'Computer Lab', 1),
(107, 'Electrical Engineering', 'High Voltage Lab', 2),
(108, 'English Literature', 'Library', 7),
(109, 'Marketing', 'Data Center', 8),
(110, 'Biotechnology', 'Wet Lab', 5),
(111, 'Civil Engineering', 'Drafting Room', 2),
(112, 'Chemistry', 'Chemical Storage', 1);


-- Professor_Table (Master table for FK in Student)
INSERT INTO Professor_Table (Professor_ID, Professor_Name, Professor_Subject) VALUES
(1, 'Dr. Aris Thorne', 'Data Structures'),
(2, 'Prof. Bella Nicks', 'Calculus I'),
(3, 'Dr. Charles Drew', 'Thermodynamics'),
(4, 'Prof. Diana Ross', 'Oil Painting'),
(5, 'Dr. Ethan Hunt', 'Financial Accounting'),
(6, 'Prof. Fiona Glen', 'Quantum Mechanics'),
(7, 'Dr. George Carlin', 'VLSI Design'),
(8, 'Prof. Hannah Star', 'Victorian Poetry'),
(9, 'Dr. Ian Malcolm', 'Digital Marketing'),
(10, 'Prof. Jenny Green', 'Microbiology'),
(11, 'Dr. Karl Lemp', 'Fluid Mechanics');

-- Student_Table (Needs valid Professor_ID)
INSERT INTO Student_Table (Student_ID, Student_Name, Student_Stream, Professor_ID) VALUES
(1001, 'Alex Miller', 'Engineering', 1),
(1002, 'Brent James', 'Arts', 2),
(1003, 'Cathy Jones', 'Engineering', 3),
(1004, 'David Evans', 'Fine Arts', 4),
(1005, 'Emma Foster', 'Business', 5),
(1006, 'Finn Gomez', 'Arts', 2),
(1007, 'Grace Hall', 'Engineering', 7),
(1008, 'Henry King', 'Arts', 8),
(1009, 'Ivy Lopez', 'Business', 9),
(1010, 'Jack Norris', 'Health', 10),
(1011, 'Kelly Peters', 'Engineering', 1),
(1012, 'Liam Quinn', 'Arts', 6),
(1013, 'Mia Ryan', 'Engineering', 3);
GO


---------------------------------------------------
-- TASK 2: DATA MANIPULATION AND QUERIES
---------------------------------------------------

-- 1. Give the information of College_ID and College_name from College_Table
SELECT College_ID, College_Name
FROM College_Table;

-- 2. Show Top 5 rows from Student table.
SELECT TOP 5 *
FROM Student_Table;

-- 3. What is the name of professor whose ID is 5
SELECT Professor_Name
FROM Professor_Table
WHERE Professor_ID = 5;

-- 4. Convert the name of the Professor into Upper case
SELECT UPPER(Professor_Name) AS Professor_Name_Upper
FROM Professor_Table;

-- 5. Show me the names of those students whose name is start with 'A'
SELECT Student_Name
FROM Student_Table
WHERE Student_Name LIKE 'A%';

-- 6. Give the name of those colleges whose end with 'a'
SELECT College_Name
FROM College_Table
WHERE College_Name LIKE '%a';

-- 7. Add one Salary Column in Professor_Table
ALTER TABLE Professor_Table
ADD Salary DECIMAL(10, 2);

-- Populate the new Salary column (required for Q9)
UPDATE Professor_Table
SET Salary = 65000 WHERE Professor_ID IN (1, 3, 5, 7, 9, 11);
UPDATE Professor_Table
SET Salary = 55000 WHERE Professor_ID IN (2, 4, 6, 8, 10);


-- 8. Add one Contact Column in Student_table
ALTER TABLE Student_Table
ADD Contact_No VARCHAR(20);

-- 9. Find the total Salary of Professor
SELECT SUM(Salary) AS Total_Professor_Salary
FROM Professor_Table;

-- 10. Change datatype of any one column of any one Table (Changing Professor_Subject from VARCHAR(100) to VARCHAR(255))
ALTER TABLE Professor_Table
ALTER COLUMN Professor_Subject VARCHAR(255);
GO


---------------------------------------------------
-- TASK 3: VIEWS, STORED PROCEDURES, AND JOINS
---------------------------------------------------

-- 1. Show first 5 records from Students table and Professor table Combine (using UNION)
(
    SELECT TOP 5 Student_ID AS ID, Student_Name AS Name, Student_Stream AS Detail, 'Student' AS Type
    FROM Student_Table
)
UNION ALL
(
    SELECT TOP 5 Professor_ID AS ID, Professor_Name AS Name, Professor_Subject AS Detail, 'Professor' AS Type
    FROM Professor_Table
);


-- 2. Apply Inner join on all 4 tables together (Syntax is mandatory)
SELECT
    C.College_Name,
    D.Dept_Name,
    P.Professor_Name,
    S.Student_Name
FROM College_Table C
INNER JOIN Department_Table D ON C.College_ID = D.College_ID
INNER JOIN Student_Table S ON D.Dept_ID = S.Student_ID -- Fictional join path for 4 tables
INNER JOIN Professor_Table P ON S.Professor_ID = P.Professor_ID;


-- 3. Show Some null values from Department table and Professor table.
-- (This query will show NULL if the column allows it. Since we applied NOT NULL to key columns, this query demonstrates NULL for the new columns if they were not updated.)
SELECT Professor_ID, Professor_Name, Salary, NULL AS Dummy_Dept_Column
FROM Professor_Table
WHERE Salary IS NULL -- Checking for actual NULL values (none in our updated data)

UNION ALL

SELECT Dept_ID, Dept_Name, NULL, NULL
FROM Department_Table
WHERE College_ID IS NULL; -- Checking if any department is unlinked (none in our inserted data)


-- 4. Create a View from College Table and give those records whose college name starts with C
CREATE VIEW College_C_View AS
SELECT College_ID, College_Name, College_Area
FROM College_Table
WHERE College_Name LIKE 'C%';

-- Query the View
SELECT * FROM College_C_View;


-- 5. Create Stored Procedure of Professor table whatever customer ID will be given by user it should show whole records of it.
GO
CREATE PROCEDURE GetProfessorDetailsByID (
    @ProfessorID INT
)
AS
BEGIN
    SELECT *
    FROM Professor_Table
    WHERE Professor_ID = @ProfessorID;
END
GO
-- EXECUTION TEST: EXEC GetProfessorDetailsByID 5;


-- 6. Rename the College_Table to College_Tables_Data.
EXEC sp_rename 'College_Table', 'College_Tables_Data';
GO

