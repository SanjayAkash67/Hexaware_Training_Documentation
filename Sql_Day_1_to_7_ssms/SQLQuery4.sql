
-- =====================================================
-- TMS JOIN PRACTICAL ASSESSMENT
-- Database: tms_assign_db
-- Tasks: 1 to 8
-- =====================================================

-- STEP 1: CREATE DATABASE
USE master;
GO

IF DB_ID('tms_assign_db') IS NOT NULL
BEGIN
    ALTER DATABASE tms_assign_db SET SINGLE_USER
    WITH ROLLBACK IMMEDIATE;

    DROP DATABASE tms_assign_db;
END;
GO

CREATE DATABASE tms_assign_db;
GO

USE tms_assign_db;
GO

-- =====================================================
-- STEP 2: CREATE TABLES
-- =====================================================

-- 1. LEARNER TABLE
CREATE TABLE Learner
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50),
    Email VARCHAR(100),
    Age INT,
    City VARCHAR(50)
);

-- 2. COURSE TABLE
CREATE TABLE Course
(
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Duration_Days INT
);

-- 3. TRAINER TABLE
CREATE TABLE Trainer
(
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50),
    Email VARCHAR(100)
);

-- 4. BATCH TABLE
CREATE TABLE Batch
(
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(50),
    Course_ID INT,
    Trainer_ID INT,

    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
);

-- 5. ENROLLMENT TABLE
CREATE TABLE Enrollment
(
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Batch_ID INT,
    Enrollment_Date DATE,

    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID)
);

-- 6. ATTENDANCE TABLE
CREATE TABLE Attendance
(
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Attendance_Date DATE,
    Attendance_Status VARCHAR(10),

    FOREIGN KEY (Enrollment_ID)
    REFERENCES Enrollment(Enrollment_ID),

    CHECK (Attendance_Status IN ('Present', 'Absent'))
);

-- =====================================================
-- STEP 3: INSERT SAMPLE DATA
-- =====================================================

-- LEARNER DATA

INSERT INTO Learner VALUES
(1, 'Arun', 'arun@gmail.com', 22, 'Chennai'),
(2, 'Bala', 'bala@gmail.com', 23, 'Coimbatore'),
(3, 'Charan', 'charan@gmail.com', 21, 'Madurai'),
(4, 'Deepak', 'deepak@gmail.com', 24, 'Salem'),
(5, 'Karthik', 'karthik@gmail.com', 22, 'Trichy'),
(6, 'Priya', 'priya@gmail.com', 23, 'Chennai');

-- COURSE DATA

INSERT INTO Course VALUES
(1, 'Python', 30),
(2, 'SQL', 20),
(3, 'Java', 45),
(4, 'MongoDB', 15),
(5, 'Power BI', 25);

-- TRAINER DATA

INSERT INTO Trainer VALUES
(1, 'Ravi', 'ravi@gmail.com'),
(2, 'Priya Sharma', 'priya@gmail.com'),
(3, 'Kumar', 'kumar@gmail.com'),
(4, 'Meena', 'meena@gmail.com'),
(5, 'Suresh', 'suresh@gmail.com');

-- BATCH DATA

INSERT INTO Batch VALUES
(101, 'Python Batch A', 1, 1),
(102, 'SQL Batch A', 2, 2),
(103, 'Java Batch A', 3, 3),
(104, 'MongoDB Batch A', 4, 4),
(105, 'Python Batch B', 1, 5);

-- ENROLLMENT DATA

INSERT INTO Enrollment VALUES
(201, 1, 101, '2026-12-01'),
(202, 2, 101, '2026-12-01'),
(203, 3, 102, '2026-12-02'),
(204, 4, 102, '2026-12-02'),
(205, 5, 103, '2026-12-03');

-- ATTENDANCE DATA

INSERT INTO Attendance VALUES
(301, 201, '2026-12-10', 'Present'),
(302, 202, '2026-12-10', 'Absent'),
(303, 203, '2026-12-10', 'Present'),
(304, 204, '2026-12-10', 'Absent'),
(305, 205, '2026-12-10', 'Present');


-- =====================================================
-- STEP 4: PRACTICAL ASSESSMENT
-- =====================================================


-- TASK 1: INNER JOIN
-- Display learner names with their batch names.
-- Only matching records are displayed.

SELECT
    L.Learner_Name,
    B.Batch_Name
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;


-- =====================================================

-- TASK 2: MULTIPLE JOIN
-- Display batch name, course name and trainer name.

SELECT
    B.Batch_Name,
    C.Course_Name,
    T.Trainer_Name
FROM Batch B
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;


-- =====================================================

-- TASK 3: LEFT JOIN
-- Display all learners, including learners
-- who have not enrolled.

SELECT
    L.Learner_Name,
    E.Enrollment_ID,
    B.Batch_Name
FROM Learner L
LEFT JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
LEFT JOIN Batch B
    ON E.Batch_ID = B.Batch_ID;


-- =====================================================

-- TASK 4: LEFT JOIN
-- Display all courses, including courses
-- without batches.

SELECT
    C.Course_Name,
    B.Batch_Name
FROM Course C
LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID;


-- =====================================================

-- TASK 5: LEFT JOIN
-- Display all batches with learner names,
-- even if no learner is enrolled.

SELECT
    B.Batch_Name,
    L.Learner_Name
FROM Batch B
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
LEFT JOIN Learner L
    ON E.Learner_ID = L.Learner_ID;


-- =====================================================

-- TASK 6: JOIN + GROUP BY
-- Display total number of learners in each batch.

SELECT
    B.Batch_Name,
    COUNT(DISTINCT E.Learner_ID) AS TotalLearners
FROM Batch B
LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
GROUP BY
    B.Batch_ID,
    B.Batch_Name;


-- =====================================================

-- TASK 7: JOIN + WHERE
-- Display learners who were absent from training.

SELECT
    L.Learner_Name,
    B.Batch_Name,
    A.Attendance_Date,
    A.Attendance_Status
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
WHERE A.Attendance_Status = 'Absent';


-- =====================================================
-- TASK 8: BONUS CHALLENGE
-- TRAINING PERFORMANCE REPORT
-- =====================================================

SELECT
    C.Course_Name AS CourseName,
    B.Batch_Name AS BatchName,

    COUNT(DISTINCT E.Learner_ID) AS TotalLearners,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Present'
            THEN 1
            ELSE 0
        END
    ) AS TotalPresent,

    SUM(
        CASE
            WHEN A.Attendance_Status = 'Absent'
            THEN 1
            ELSE 0
        END
    ) AS TotalAbsent

FROM Course C

LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID

LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID

LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID

GROUP BY
    C.Course_ID,
    C.Course_Name,
    B.Batch_ID,
    B.Batch_Name

ORDER BY
    C.Course_ID,
    B.Batch_ID;


-- =====================================================
-- STEP 5: VERIFY ALL TABLES
-- =====================================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;

-- =====================================================
-- END OF TMS JOIN PRACTICAL ASSESSMENT
-- =====================================================
