---------------------------------------------------
-- 1. TABLE CREATION AND DATA INSERTION
---------------------------------------------------

-- Create EmployeeDetail table
CREATE TABLE EmployeeDetail (
    EmployeeID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary INT,
    JoiningDate DATETIME,
    Department VARCHAR(50),
    Gender VARCHAR(10)
);

-- Insert records into EmployeeDetail (Adjusted data types and spacing)
INSERT INTO EmployeeDetail (EmployeeID, FirstName, LastName, Salary, JoiningDate, Department, Gender) VALUES
(1, 'Vikas', 'Ahlawat', 600000, '2013-02-12 11:16:00', 'IT', 'Male'),
(2, 'nikita', 'Jain', 530000, '2013-02-14 11:16:00', 'HR', 'Female'),
(3, 'Ashish', 'Kumar', 1000000, '2013-02-14 11:16:00', 'IT', 'Male'),
(4, 'Nikhil', 'Sharma', 480000, '2013-02-15 11:16:00', 'HR', 'Male'),
(5, 'anish', 'kadian', 500000, '2013-02-16 11:16:00', 'Payroll', 'Male');


-- Create ProjectDetail Table
CREATE TABLE ProjectDetail (
    ProjectDetailID INT PRIMARY KEY,
    EmployeeDetailID INT,
    ProjectName VARCHAR(50),
    -- FK constraint for relationship
    FOREIGN KEY (EmployeeDetailID) REFERENCES EmployeeDetail(EmployeeID)
);

-- Insert records into ProjectDetail
INSERT INTO ProjectDetail (ProjectDetailID, EmployeeDetailID, ProjectName) VALUES
(1, 1, 'Task Track'),
(2, 1, 'CLP'),
(3, 1, 'Survey Managment'),
(4, 2, 'HR Managment'),
(5, 3, 'Task Track'),
(6, 3, 'GRS'),
(7, 3, 'DDS'),
(8, 4, 'HR Managment'),
(9, 5, 'GL Managment'); -- Note: Employee 5 added with a project to prevent NULL results in joins.
GO

---------------------------------------------------
-- 2. BASICS QUERIES (Q1-Q35)
---------------------------------------------------

-- 1. Write a query to get all employee detail from "EmployeeDetail" table
SELECT * FROM EmployeeDetail;

-- 2. Write a query to get only "FirstName" column from "EmployeeDetail" table
SELECT FirstName FROM EmployeeDetail;

-- 3. Write a query to get FirstName in upper case as "First Name".
SELECT UPPER(FirstName) AS [First Name] FROM EmployeeDetail;

-- 4. Write a query to get FirstName in upper case as "First Name". (Duplicate of Q3)
SELECT UPPER(FirstName) AS [First Name] FROM EmployeeDetail;

-- 5. Write a query for combine FirstName and LastName and display it as "Name"
SELECT CONCAT(FirstName, ' ', LastName) AS Name FROM EmployeeDetail;

-- 5.i. Select employee detail whose name is "Vikas"
SELECT * FROM EmployeeDetail WHERE FirstName = 'Vikas';

-- 5.ii/iii. Get all employee detail from EmployeeDetail table whose "FirstName" start with latter 'a'.
SELECT * FROM EmployeeDetail WHERE FirstName LIKE 'a%';

-- 5.iv. Get all employee details from EmployeeDetail table whose "FirstName" end with 'h'
SELECT * FROM EmployeeDetail WHERE FirstName LIKE '%h';

-- 6. Get all employee detail from EmployeeDetail table whose "FirstName" start with any single character between 'a-p'
SELECT * FROM EmployeeDetail WHERE FirstName LIKE '[a-p]%';

-- 7. Get all employee detail from EmployeeDetail table whose "FirstName" not start with any single character between 'a-p'
SELECT * FROM EmployeeDetail WHERE FirstName LIKE '[^a-p]%';

-- 8. Get all employee detail from EmployeeDetail table whose "Gender" end with 'le' and contain 4 letters.
SELECT * FROM EmployeeDetail WHERE Gender LIKE '__le';

-- 9. Get all employee detail from EmployeeDetail table whose "FirstName" start with 'A' and contain 5 letters
SELECT * FROM EmployeeDetail WHERE FirstName LIKE 'A____';

-- 10. Get all employee detail from EmployeeDetail table whose "FirstName" containing '%'. ex:-"Vikas". (Interpretation: Names like 'Vikas')
SELECT * FROM EmployeeDetail WHERE FirstName LIKE 'Vikas';

-- 11. Get all unique "Department" from EmployeeDetail table
SELECT DISTINCT Department FROM EmployeeDetail;

-- 12. Get the highest "Salary" from EmployeeDetail table.
SELECT MAX(Salary) AS Highest_Salary FROM EmployeeDetail;

-- 13. Get the lowest "Salary" from EmployeeDetail table
SELECT MIN(Salary) AS Lowest_Salary FROM EmployeeDetail;

-- 14. Show "JoiningDate" in "dd mmm yyyy" format, ex- "15 Feb 2013"
SELECT FORMAT(JoiningDate, 'dd MMM yyyy') AS Formatted_JoiningDate FROM EmployeeDetail;

-- 15. Show "JoiningDate" in "yyyy/mm/dd" format, ex- "2013/02/15"
SELECT FORMAT(JoiningDate, 'yyyy/MM/dd') AS Formatted_JoiningDate FROM EmployeeDetail;

-- 16. Show only time part of the "JoiningDate"
SELECT CONVERT(TIME, JoiningDate) AS Time_Part FROM EmployeeDetail;

-- 17. Get only Year part of "JoiningDate"
SELECT YEAR(JoiningDate) AS Joining_Year FROM EmployeeDetail;

-- 18. Get only Month part of "JoiningDate"
SELECT MONTH(JoiningDate) AS Joining_Month FROM EmployeeDetail;

-- 19. Get system date
SELECT GETDATE() AS System_Date;

-- 20. Get UTC date.
SELECT GETUTCDATE() AS UTC_Date;

-- 21.a. Get the first name, current date, joiningdate and diff between current date and joining date in months.
SELECT
    FirstName,
    GETDATE() AS [Current_Date], -- Enclose the alias in brackets
    JoiningDate,
    DATEDIFF(MONTH, JoiningDate, GETDATE()) AS Difference_in_Months
FROM EmployeeDetail;

-- 21.b. Get the first name, current date, joiningdate and diff between current date and joining date in days.
SELECT
    FirstName,
    GETDATE() AS [Current_Date], -- FIX: Use brackets around the alias
    JoiningDate,
    DATEDIFF(DAY, JoiningDate, GETDATE()) AS Difference_in_Days
FROM EmployeeDetail;

-- 22. Get all employee details from EmployeeDetail table whose joining year is 2013
SELECT * FROM EmployeeDetail WHERE YEAR(JoiningDate) = 2013;

-- 23/24. Get all employee details from EmployeeDetail table whose joining month is Jan (1)
SELECT * FROM EmployeeDetail WHERE MONTH(JoiningDate) = 1;

-- 25. Get how many employee exist in "EmployeeDetail" table
SELECT COUNT(EmployeeID) AS Total_Employees FROM EmployeeDetail;

-- 26. Select only one/top 1 record from "EmployeeDetail" table
SELECT TOP 1 * FROM EmployeeDetail;

-- 27. Select all employee detail with First name "Vikas", "Ashish", and "Nikhil".
SELECT * FROM EmployeeDetail WHERE FirstName IN ('Vikas', 'Ashish', 'Nikhil');

-- 28. Select all employee detail with First name not in "Vikas", "Ashish", and "Nikhil"
SELECT * FROM EmployeeDetail WHERE FirstName NOT IN ('Vikas', 'Ashish', 'Nikhil');

-- 29. Select first name from "EmployeeDetail" table after removing white spaces from right side
SELECT RTRIM(FirstName) AS FirstName_Trimmed FROM EmployeeDetail;

-- 30. Select first name from "EmployeeDetail" table after removing white spaces from left side
SELECT LTRIM(FirstName) AS FirstName_Trimmed FROM EmployeeDetail;

-- 31. Display first name and Gender as M/F.
SELECT
    FirstName,
    CASE
        WHEN Gender = 'Male' THEN 'M'
        WHEN Gender = 'Female' THEN 'F'
        ELSE Gender
    END AS Gender_MF
FROM EmployeeDetail;

-- 32. Select first name from "EmployeeDetail" table prefixed with "Hello"
SELECT 'Hello ' + FirstName AS Greeting_Name FROM EmployeeDetail;

-- 33. Get employee details from "EmployeeDetail" table whose Salary greater than 600000
SELECT * FROM EmployeeDetail WHERE Salary > 600000;

-- 34. Get employee details from "EmployeeDetail" table whose Salary less than 700000
SELECT * FROM EmployeeDetail WHERE Salary < 700000;

-- 35. Get employee details from "EmployeeDetail" table whose Salary between 500000 than 600000
SELECT * FROM EmployeeDetail WHERE Salary BETWEEN 500000 AND 600000;
---------------------------------------------------
-- 4. ADVANCED QUERIES (Q1-Q20)
---------------------------------------------------

-- 1. Give records of ProjectDetail table
SELECT * FROM ProjectDetail;

-- 2. Write the query to get the department and department wise total (sum) salary from "EmployeeDetail" table.
SELECT Department, SUM(Salary) AS Total_Salary
FROM EmployeeDetail
GROUP BY Department;

-- 3. Write the query to get the department and department wise total (sum) salary, display it in ascending order according to salary.
SELECT Department, SUM(Salary) AS Total_Salary
FROM EmployeeDetail
GROUP BY Department
ORDER BY Total_Salary ASC;

-- 4. Write the query to get the department and department wise total (sum) salary, display it in descending order according to salary
SELECT Department, SUM(Salary) AS Total_Salary
FROM EmployeeDetail
GROUP BY Department
ORDER BY Total_Salary DESC;

-- 5. Write the query to get the department, total no. of departments, total (sum) salary with respect to department
SELECT
    Department,
    (SELECT COUNT(DISTINCT Department) FROM EmployeeDetail) AS Total_Departments_Count,
    SUM(Salary) AS Total_Salary_Per_Dept
FROM EmployeeDetail
GROUP BY Department;

-- 6. Get department wise average salary from "EmployeeDetail" table order by salary ascending
SELECT Department, AVG(Salary) AS Average_Salary
FROM EmployeeDetail
GROUP BY Department
ORDER BY Average_Salary ASC;

-- 7. Get department wise maximum salary from "EmployeeDetail" table order by salary ascending
SELECT Department, MAX(Salary) AS Maximum_Salary
FROM EmployeeDetail
GROUP BY Department
ORDER BY Maximum_Salary ASC;

-- 8/9. Get department wise minimum salary from "EmployeeDetail" table order by salary ascending
SELECT Department, MIN(Salary) AS Minimum_Salary
FROM EmployeeDetail
GROUP BY Department
ORDER BY Minimum_Salary ASC;

-- 10. Join both the table that is Employee and ProjectDetail based on some common paramter
SELECT E.FirstName, E.LastName, P.ProjectName
FROM EmployeeDetail E
INNER JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID;

-- 11. Get employee name, project name order by firstname from "EmployeeDetail" and "ProjectDetail" for those employee which have assigned project already. (INNER JOIN)
SELECT E.FirstName, E.LastName, P.ProjectName
FROM EmployeeDetail E
INNER JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID
ORDER BY E.FirstName;

-- 12. Get employee name, project name order by firstname from "EmployeeDetail" and "ProjectDetail" for all employee even they have not assigned project. (LEFT JOIN)
SELECT E.FirstName, E.LastName, P.ProjectName
FROM EmployeeDetail E
LEFT JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID
ORDER BY E.FirstName;

-- 13. Get employee name, project name... if project is not assigned then display "-No Project Assigned" (LEFT JOIN with ISNULL/COALESCE)
SELECT
    E.FirstName,
    E.LastName,
    COALESCE(P.ProjectName, '-No Project Assigned') AS Project_Name
FROM EmployeeDetail E
LEFT JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID
ORDER BY E.FirstName;

-- 14. Get all project name even they have not matching any employeeid, in left table (RIGHT JOIN)
SELECT E.FirstName, E.LastName, P.ProjectName
FROM EmployeeDetail E
RIGHT JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID
ORDER BY E.FirstName;

-- 15/16/17. Get complete record (employeename, project name) from both tables, if no match found then show NULL (FULL OUTER JOIN)
SELECT E.FirstName, E.LastName, P.ProjectName
FROM EmployeeDetail E
FULL OUTER JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID;

-- 18. Write down the query to fetch EmployeeName & Project who has assign more than one project
SELECT E.FirstName, E.LastName, P.ProjectName
FROM EmployeeDetail E
INNER JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID
WHERE E.EmployeeID IN (
    SELECT EmployeeDetailID
    FROM ProjectDetail
    GROUP BY EmployeeDetailID
    HAVING COUNT(ProjectDetailID) > 1
)
ORDER BY E.FirstName, P.ProjectName;

-- 19. Write down the query to fetch ProjectName on which more than one employee are working along with EmployeeName
SELECT P.ProjectName, E.FirstName, E.LastName
FROM EmployeeDetail E
INNER JOIN ProjectDetail P ON E.EmployeeID = P.EmployeeDetailID
WHERE P.ProjectName IN (
    SELECT ProjectName
    FROM ProjectDetail
    GROUP BY ProjectName
    HAVING COUNT(EmployeeDetailID) > 1
)
ORDER BY P.ProjectName, E.FirstName;

-- 20. Apply Cross Join in Both the tables
SELECT E.FirstName, E.LastName, P.ProjectName
FROM EmployeeDetail E
CROSS JOIN ProjectDetail P;