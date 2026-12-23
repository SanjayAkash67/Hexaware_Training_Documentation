
-- =====================================================
-- DAY 6 - SQL FUNCTIONS, AGGREGATES AND GROUP BY
-- PROJECT: TRAINING MANAGEMENT SYSTEM
-- =====================================================


-- TASK 1: CREATE DATABASE

IF DB_ID('TMS_Training_DB') IS NULL
BEGIN
    CREATE DATABASE TMS_Training_DB;
END;
GO

USE TMS_Training_DB;
GO


-- =====================================================
-- TASK 2: CREATE TABLES
-- =====================================================

-- 1. LEARNER TABLE

IF OBJECT_ID('dbo.Learner', 'U') IS NULL
BEGIN
    CREATE TABLE Learner
    (
        Learner_ID INT PRIMARY KEY,
        Learner_Name VARCHAR(50) NOT NULL,
        Email VARCHAR(100) UNIQUE,
        Age INT CHECK (Age > 18),
        City VARCHAR(50)
    );
END;
GO


-- 2. COURSE TABLE

IF OBJECT_ID('dbo.Course', 'U') IS NULL
BEGIN
    CREATE TABLE Course
    (
        Course_ID INT PRIMARY KEY,
        Course_Name VARCHAR(100) NOT NULL,
        Duration_Days INT,
        Fee DECIMAL(10,2)
    );
END;
GO


-- 3. ENROLLMENT TABLE

IF OBJECT_ID('dbo.Enrollment', 'U') IS NULL
BEGIN
    CREATE TABLE Enrollment
    (
        Enrollment_ID INT PRIMARY KEY,
        Learner_ID INT,
        Course_ID INT,
        Enrollment_Date DATE,

        FOREIGN KEY (Learner_ID)
        REFERENCES Learner(Learner_ID),

        FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID)
    );
END;
GO


-- =====================================================
-- TASK 3: INSERT SAMPLE DATA
-- =====================================================

-- LEARNER DATA

IF NOT EXISTS (SELECT 1 FROM Learner)
BEGIN
    INSERT INTO Learner
    (Learner_ID, Learner_Name, Email, Age, City)
    VALUES
    (1, 'Arun', 'arun@gmail.com', 24, 'Chennai'),
    (2, 'Priya', 'priya@gmail.com', 26, 'Coimbatore'),
    (3, 'Rahul', 'rahul@gmail.com', 28, 'Bangalore'),
    (4, 'Anjali', 'anjali@gmail.com', 23, 'Chennai'),
    (5, 'Karthik', 'karthik@gmail.com', 30, 'Madurai');
END;


-- COURSE DATA

IF NOT EXISTS (SELECT 1 FROM Course)
BEGIN
    INSERT INTO Course
    (Course_ID, Course_Name, Duration_Days, Fee)
    VALUES
    (101, 'Python Programming', 45, 15000.00),
    (102, 'SQL Server', 30, 12000.00),
    (103, 'Java Programming', 60, 20000.00),
    (104, 'MongoDB', 25, 10000.00);
END;


-- ENROLLMENT DATA

IF NOT EXISTS (SELECT 1 FROM Enrollment)
BEGIN
    INSERT INTO Enrollment
    (Enrollment_ID, Learner_ID, Course_ID, Enrollment_Date)
    VALUES
    (1001, 1, 101, '2026-01-10'),
    (1002, 2, 101, '2026-01-12'),
    (1003, 3, 101, '2026-01-15'),
    (1004, 4, 102, '2026-02-05'),
    (1005, 5, 102, '2026-02-10'),
    (1006, 1, 103, '2026-03-01');
END;
GO


-- =====================================================
-- TASK 4: VERIFY TABLES AND DATA
-- =====================================================

SELECT * FROM Learner;

SELECT * FROM Course;

SELECT * FROM Enrollment;


-- =====================================================
-- DAY 6 PRACTICE QUESTIONS
-- =====================================================


-- 1. DISPLAY ALL COURSE NAMES IN UPPERCASE

SELECT
    UPPER(Course_Name) AS Upper_Course_Name
FROM Course;


-- 2. DISPLAY COURSE NAME AND NAME LENGTH

SELECT
    Course_Name,
    LEN(Course_Name) AS Name_Length
FROM Course;


-- 3. DISPLAY COURSE NAME, FEE AND 18% GST AMOUNT

SELECT
    Course_Name,
    Fee,
    ROUND(Fee * 0.18, 2) AS GST_Amount
FROM Course;


-- 4. DISPLAY CURRENT DATE AND TIME

SELECT
    GETDATE() AS Current_Date_Time;


-- 5. DISPLAY ENROLLMENT ID, YEAR AND MONTH

SELECT
    Enrollment_ID,
    Enrollment_Date,
    YEAR(Enrollment_Date) AS Enrollment_Year,
    MONTH(Enrollment_Date) AS Enrollment_Month
FROM Enrollment;


-- 6. COUNT TOTAL NUMBER OF LEARNERS

SELECT
    COUNT(*) AS Total_Learners
FROM Learner;


-- 7. CALCULATE TOTAL AND AVERAGE COURSE FEE

SELECT
    SUM(Fee) AS Total_Course_Fee,
    AVG(Fee) AS Average_Course_Fee
FROM Course;


-- 8. COUNT TOTAL ENROLLMENTS FOR EACH COURSE

SELECT
    Course_ID,
    COUNT(*) AS Total_Enrollments
FROM Enrollment
GROUP BY Course_ID;


-- 9. DISPLAY COURSES HAVING MORE THAN ONE ENROLLMENT

SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
INNER JOIN Enrollment E
    ON C.Course_ID = E.Course_ID
GROUP BY
    C.Course_ID,
    C.Course_Name
HAVING COUNT(E.Enrollment_ID) > 1;


-- 10. DISPLAY MAXIMUM AND MINIMUM COURSE FEE

SELECT
    MAX(Fee) AS Maximum_Course_Fee,
    MIN(Fee) AS Minimum_Course_Fee
FROM Course;


-- =====================================================
-- DAY 6 CHALLENGE
-- =====================================================

-- DISPLAY COURSE_ID AND TOTAL ENROLLMENTS
-- ONLY COURSES HAVING AT LEAST TWO ENROLLMENTS

SELECT
    Course_ID,
    COUNT(*) AS Total_Enrollments
FROM Enrollment
GROUP BY Course_ID
HAVING COUNT(*) >= 2;


-- =====================================================
-- END OF DAY 6 PRACTICE
-- =====================================================
