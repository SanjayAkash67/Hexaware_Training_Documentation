
-- ==========================================
-- TMS JOIN PRACTICE DATABASE
-- ==========================================

IF DB_ID('TMS_Join_PracticeDB') IS NULL
    CREATE DATABASE TMS_Join_PracticeDB;
GO

USE TMS_Join_PracticeDB;
GO

-- Drop existing practice tables to allow rerunning
DROP TABLE IF EXISTS dbo.Attendance;
DROP TABLE IF EXISTS dbo.Enrollment;
DROP TABLE IF EXISTS dbo.Course;
DROP TABLE IF EXISTS dbo.Learner;
GO

-- ==========================================
-- 1. CREATE TABLES
-- ==========================================

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100),
    City VARCHAR(50)
);

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration_Days INT
);

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Enrollment_Date DATE,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE,
    Status VARCHAR(20),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);
GO

-- ==========================================
-- 2. INSERT SAMPLE DATA
-- ==========================================

INSERT INTO Learner VALUES
(1, 'Arun', 'arun@gmail.com', 'Chennai'),
(2, 'Bala', 'bala@gmail.com', 'Coimbatore'),
(3, 'Charan', 'charan@gmail.com', 'Madurai'),
(4, 'Divya', 'divya@gmail.com', 'Chennai'),
(5, 'Ezhil', 'ezhil@gmail.com', 'Trichy'),
(6, 'Farhan', 'farhan@gmail.com', 'Salem');

INSERT INTO Course VALUES
(101, 'SQL Server', 30),
(102, 'MongoDB', 20),
(103, 'Python', 45),
(104, 'Java', 40);

INSERT INTO Enrollment VALUES
(1001, 1, 101, '2026-12-01'),
(1002, 2, 101, '2026-12-02'),
(1003, 3, 102, '2026-12-03'),
(1004, 4, 102, '2026-12-04'),
(1005, 5, 103, '2026-12-05'),
(1006, 1, 102, '2026-12-06');

INSERT INTO Attendance VALUES
(1, 1001, '2026-12-10', 'Present'),
(2, 1001, '2026-12-11', 'Present'),
(3, 1002, '2026-12-10', 'Absent'),
(4, 1002, '2026-12-11', 'Present'),
(5, 1003, '2026-12-10', 'Present'),
(6, 1003, '2026-12-11', 'Absent'),
(7, 1004, '2026-12-10', 'Present'),
(8, 1004, '2026-12-11', 'Present'),
(9, 1005, '2026-12-10', 'Absent'),
(10, 1005, '2026-12-11', 'Present'),
(11, 1006, '2026-12-10', 'Present'),
(12, 1006, '2026-12-11', 'Present');
GO

-- ==========================================
-- Q1. LEARNER ENROLLMENT DETAILS
-- ==========================================

SELECT
    L.Learner_ID,
    L.Learner_Name,
    E.Enrollment_ID,
    C.Course_Name,
    E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID
ORDER BY L.Learner_ID;

-- ==========================================
-- Q2. COURSE-WISE ENROLLMENT COUNT
-- ==========================================

SELECT
    C.Course_ID,
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
LEFT JOIN Enrollment E
    ON C.Course_ID = E.Course_ID
GROUP BY C.Course_ID, C.Course_Name
ORDER BY C.Course_ID;

-- ==========================================
-- Q3. LEARNERS WITHOUT ENROLLMENT
-- ==========================================

SELECT
    L.Learner_ID,
    L.Learner_Name,
    L.Email,
    L.City
FROM Learner L
LEFT JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
WHERE E.Enrollment_ID IS NULL;

-- ==========================================
-- Q4. ATTENDANCE REPORT WITH LEARNER NAMES
-- ==========================================

SELECT
    A.Attendance_ID,
    L.Learner_Name,
    C.Course_Name,
    A.Attendance_Date,
    A.Status
FROM Attendance A
INNER JOIN Enrollment E
    ON A.Enrollment_ID = E.Enrollment_ID
INNER JOIN Learner L
    ON E.Learner_ID = L.Learner_ID
INNER JOIN Course C
    ON E.Course_ID = C.Course_ID
ORDER BY A.Attendance_Date, L.Learner_Name;

-- ==========================================
-- Q5. LEARNER-WISE ATTENDANCE SUMMARY
-- ==========================================

SELECT
    L.Learner_ID,
    L.Learner_Name,
    COUNT(A.Attendance_ID) AS Total_Classes,
    SUM(CASE WHEN A.Status = 'Present' THEN 1 ELSE 0 END)
        AS Present_Count,
    SUM(CASE WHEN A.Status = 'Absent' THEN 1 ELSE 0 END)
        AS Absent_Count,
    CAST(
        100.0 * SUM(CASE WHEN A.Status = 'Present' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(A.Attendance_ID), 0)
        AS DECIMAL(5,2)
    ) AS Attendance_Percentage
FROM Learner L
LEFT JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
GROUP BY L.Learner_ID, L.Learner_Name
ORDER BY L.Learner_ID;
GO
