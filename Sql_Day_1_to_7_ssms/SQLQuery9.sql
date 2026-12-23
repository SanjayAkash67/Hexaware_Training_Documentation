
-- =====================================================
-- 1. CREATE DATABASE
-- =====================================================

CREATE DATABASE TMS_JOIN_SUBQUERY_PRACTICE;
GO

USE TMS_JOIN_SUBQUERY_PRACTICE;
GO


-- =====================================================
-- 2. CREATE LEARNER TABLE
-- =====================================================

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50),
    Age INT
);


-- =====================================================
-- 3. CREATE COURSE TABLE
-- =====================================================

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Fee DECIMAL(10,2)
);


-- =====================================================
-- 4. CREATE TRAINER TABLE
-- =====================================================

CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50)
);


-- =====================================================
-- 5. CREATE BATCH TABLE
-- =====================================================

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(50),
    Course_ID INT,
    Trainer_ID INT,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
);


-- =====================================================
-- 6. CREATE ENROLLMENT TABLE
-- =====================================================

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Course_ID INT,
    Enrollment_Date DATE,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);


-- =====================================================
-- 7. CREATE ATTENDANCE TABLE
-- =====================================================

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Attendance_Date DATE,
    Status VARCHAR(10),
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);


-- =====================================================
-- 8. CREATE ASSESSMENT TABLE
-- =====================================================

CREATE TABLE Assessment (
    Assessment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Assessment_Name VARCHAR(50),
    Score INT,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID)
);


-- =====================================================
-- 9. INSERT LEARNER DATA
-- =====================================================

INSERT INTO Learner VALUES
(1, 'Arun', 22),
(2, 'Bala', 25),
(3, 'Charan', 21),
(4, 'Deepak', 28),
(5, 'Ezhil', 24),
(6, 'Gokul', 23),
(7, 'Hari', 26),
(8, 'Kavin', 30);


-- =====================================================
-- 10. INSERT COURSE DATA
-- =====================================================

INSERT INTO Course VALUES
(101, 'Python', 5000),
(102, 'SQL', 4000),
(103, 'Java', 7000),
(104, 'JavaScript', 6000),
(105, 'MongoDB', 3000),
(106, 'Data Science', 10000);


-- =====================================================
-- 11. INSERT TRAINER DATA
-- =====================================================

INSERT INTO Trainer VALUES
(1, 'Ramesh'),
(2, 'Suresh'),
(3, 'Karthik'),
(4, 'Praveen');


-- =====================================================
-- 12. INSERT BATCH DATA
-- =====================================================

INSERT INTO Batch VALUES
(201, 'Python Batch A', 101, 1),
(202, 'Python Batch B', 101, 1),
(203, 'SQL Batch A', 102, 2),
(204, 'Java Batch A', 103, 3),
(205, 'Java Batch B', 103, 3),
(206, 'JavaScript Batch A', 104, 3);


-- =====================================================
-- 13. INSERT ENROLLMENT DATA
-- =====================================================

INSERT INTO Enrollment VALUES
(1, 1, 101, '2026-01-05'),
(2, 1, 102, '2026-01-06'),
(3, 2, 101, '2026-01-07'),
(4, 2, 103, '2026-01-08'),
(5, 3, 102, '2026-01-09'),
(6, 4, 103, '2026-01-10'),
(7, 5, 104, '2026-01-11'),
(8, 6, 105, '2026-01-12'),
(9, 8, 104, '2026-01-13');


-- =====================================================
-- 14. INSERT ATTENDANCE DATA
-- =====================================================

INSERT INTO Attendance VALUES
(301, 1, '2026-01-15', 'Present'),
(302, 2, '2026-01-15', 'Present'),
(303, 3, '2026-01-15', 'Absent'),
(304, 4, '2026-01-15', 'Present'),
(305, 5, '2026-01-15', 'Present'),
(306, 6, '2026-01-15', 'Absent'),
(307, 7, '2026-01-15', 'Present'),
(308, 8, '2026-01-15', 'Present');


-- =====================================================
-- 15. INSERT ASSESSMENT DATA
-- =====================================================

INSERT INTO Assessment VALUES
(401, 1, 'SQL', 85),
(402, 1, 'Python', 90),
(403, 2, 'SQL', 75),
(404, 2, 'Python', 88),
(405, 3, 'SQL', 92),
(406, 3, 'Python', 70),
(407, 4, 'SQL', 95),
(408, 4, 'Python', 80),
(409, 5, 'SQL', 78),
(410, 5, 'Python', 89),
(411, 6, 'SQL', 65),
(412, 7, 'Python', 55);


-- =====================================================
-- DISPLAY ALL TABLES
-- =====================================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment;


-- =====================================================
-- PART A - EQUI JOIN
-- =====================================================

-- 1. Display learner name, learner ID,
-- enrollment ID and enrollment date

SELECT L.Learner_Name, L.Learner_ID, E.Enrollment_ID, E.Enrollment_Date
FROM Learner L, Enrollment E
WHERE L.Learner_ID = E.Learner_ID;


-- 2. Display course name, course fee
-- and enrollment ID

SELECT C.Course_Name, C.Fee, E.Enrollment_ID
FROM Course C, Enrollment E
WHERE C.Course_ID = E.Course_ID;


-- 3. Display batch name along with
-- assigned trainer name

SELECT B.Batch_Name, T.Trainer_Name
FROM Batch B, Trainer T
WHERE B.Trainer_ID = T.Trainer_ID;


-- 4. Display learner name, course name
-- and trainer name using multiple joins

SELECT L.Learner_Name, C.Course_Name, T.Trainer_Name
FROM Learner L, Enrollment E, Course C, Batch B, Trainer T
WHERE L.Learner_ID = E.Learner_ID
AND E.Course_ID = C.Course_ID
AND C.Course_ID = B.Course_ID
AND B.Trainer_ID = T.Trainer_ID;


-- =====================================================
-- PART B - SELF JOIN
-- =====================================================

-- 5. Find pairs of batches running
-- under the same course

SELECT
    B1.Batch_Name AS First_Batch,
    B2.Batch_Name AS Second_Batch,
    B1.Course_ID
FROM Batch B1, Batch B2
WHERE B1.Course_ID = B2.Course_ID
AND B1.Batch_ID < B2.Batch_ID;


-- 6. Find pairs of batches assigned
-- to the same trainer

SELECT
    B1.Batch_Name AS First_Batch,
    B2.Batch_Name AS Second_Batch,
    B1.Trainer_ID
FROM Batch B1, Batch B2
WHERE B1.Trainer_ID = B2.Trainer_ID
AND B1.Batch_ID < B2.Batch_ID;


-- =====================================================
-- PART C - SINGLE-ROW AND MULTI-ROW SUBQUERIES
-- =====================================================

-- 7. Find courses whose fees are
-- greater than the average course fee

SELECT *
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);


-- 8. Find learners whose age is
-- greater than average age

SELECT *
FROM Learner
WHERE Age > (
    SELECT AVG(Age)
    FROM Learner
);


-- 9. Find learners who have enrolled
-- in at least one course using IN

SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
);


-- 10. Find courses that have no
-- enrollment records using NOT EXISTS

SELECT *
FROM Course C
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Course_ID = C.Course_ID
);


-- =====================================================
-- PART D - ANY AND ALL
-- =====================================================

-- 11. Find courses whose fees are greater
-- than the fee of at least one other course

SELECT *
FROM Course C1
WHERE Fee > ANY (
    SELECT C2.Fee
    FROM Course C2
    WHERE C2.Course_ID <> C1.Course_ID
);

-- 12. Find the most expensive course using ALL

SELECT *
FROM Course
WHERE Fee >= ALL (
    SELECT Fee
    FROM Course
);


-- =====================================================
-- PART E - NESTED AND CORRELATED SUBQUERIES
-- =====================================================

-- 13. Find learners enrolled in
-- the highest-fee course

INSERT INTO Enrollment
VALUES (10, 8, 106, '2026-01-14');

SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
    WHERE Course_ID IN (
        SELECT Course_ID
        FROM Course
        WHERE Fee = (
            SELECT MAX(Fee)
            FROM Course
        )
    )
);

DELETE FROM Enrollment WHERE Enrollment_ID = 10;


-- 14. Find learners whose assessment
-- scores are greater than overall average

SELECT DISTINCT L.Learner_ID, L.Learner_Name
FROM Learner L
WHERE L.Learner_ID IN (
    SELECT A.Learner_ID
    FROM Assessment A
    WHERE A.Score > (
        SELECT AVG(Score)
        FROM Assessment
    )
);


-- 15. Find trainers handling more batches
-- than average batches per trainer

WITH TrainerBatchCounts AS (
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,
        COUNT(B.Batch_ID) AS Batch_Count
    FROM Trainer T
    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID
    GROUP BY T.Trainer_ID, T.Trainer_Name
)
SELECT *
FROM TrainerBatchCounts
WHERE Batch_Count > (
    SELECT AVG(CAST(Batch_Count AS DECIMAL(10,2)))
    FROM TrainerBatchCounts
);


-- =====================================================
-- BONUS CHALLENGE
-- =====================================================

-- Find learners who have never attended
-- any class using NOT EXISTS


SELECT *
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    INNER JOIN Attendance A
        ON E.Enrollment_ID = A.Enrollment_ID
    WHERE E.Learner_ID = L.Learner_ID
);


-- =====================================================
-- END OF PRACTICE
-- =====================================================
