
-- ==========================================
-- 1. CREATE DATABASE
-- ==========================================

CREATE DATABASE TMS_ASSESSMENT;
GO

USE TMS_ASSESSMENT;
GO

-- ==========================================
-- 2. CREATE LEARNER TABLE
-- ==========================================

CREATE TABLE Learner (
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50),
    Age INT
);

-- ==========================================
-- 3. CREATE ASSESSMENT TABLE
-- ==========================================

CREATE TABLE Assessment (
    Assessment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Assessment_Name VARCHAR(50),
    Score INT,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID)
);

-- ==========================================
-- 4. INSERT LEARNER DATA
-- ==========================================

INSERT INTO Learner VALUES
(1, 'Arun', 22),
(2, 'Bala', 25),
(3, 'Charan', 21),
(4, 'Deepak', 28),
(5, 'Ezhil', 24),
(6, 'Gokul', 23),
(7, 'Hari', 26);

-- ==========================================
-- 5. INSERT ASSESSMENT DATA
-- ==========================================

INSERT INTO Assessment VALUES
(101, 1, 'SQL', 85),
(102, 1, 'Python', 90),
(103, 2, 'SQL', 75),
(104, 2, 'Python', 88),
(105, 3, 'SQL', 92),
(106, 3, 'Python', 70),
(107, 4, 'SQL', 95),
(108, 4, 'Python', 80),
(109, 5, 'SQL', 78),
(110, 5, 'Python', 89),
(111, 6, 'SQL', 65),
(112, 7, 'Python', 55);

-- ==========================================
-- 6. DISPLAY TABLE DATA
-- ==========================================

SELECT * FROM Learner;
SELECT * FROM Assessment;

-- ==========================================
-- 7. FIND LOWEST SCORING ASSESSMENT
-- ==========================================

SELECT *
FROM Assessment
WHERE Score = (SELECT MIN(Score) FROM Assessment);

-- ==========================================
-- 8. FIND LEARNERS OLDER THAN AVERAGE AGE
-- ==========================================

SELECT *
FROM Learner
WHERE Age > (SELECT AVG(Age) FROM Learner);

-- ==========================================
-- END
-- ==========================================

SELECT * FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID FROM Assessment
    WHERE Assessment_Name IN ('Python', 'JavaScript')
);

SELECT * FROM Learner L
WHERE EXISTS (
    SELECT 1 FROM Assessment A
    WHERE A.Learner_ID = L.Learner_ID
    AND A.Assessment_Name IN ('Python', 'JavaScript')
);

SELECT * FROM Learner
WHERE Learner_ID = ANY (
    SELECT Learner_ID FROM Assessment
    WHERE Assessment_Name IN ('Python', 'JavaScript')
);

SELECT * FROM Learner
WHERE Learner_ID NOT IN (
    SELECT Learner_ID FROM Assessment
);

SELECT * FROM Learner L
WHERE NOT EXISTS (
    SELECT 1 FROM Assessment A
    WHERE A.Learner_ID = L.Learner_ID
);

SELECT L.*
FROM Learner L
LEFT JOIN Assessment A ON L.Learner_ID = A.Learner_ID
WHERE A.Learner_ID IS NULL;


-- ==========================================
-- 9. CREATE COURSE TABLE
-- ==========================================

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Fee DECIMAL(10,2)
);

-- ==========================================
-- 10. CREATE ENROLLMENT TABLE
-- ==========================================

CREATE TABLE Enrollment (
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Course_ID INT,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID)
);

-- ==========================================
-- 11. INSERT COURSE DATA
-- ==========================================

INSERT INTO Course VALUES
(101, 'Python', 5000),
(102, 'SQL', 4000),
(103, 'Java', 7000),
(104, 'JavaScript', 6000),
(105, 'MongoDB', 3000),
(106, 'Data Science', 10000);

-- ==========================================
-- 12. INSERT ENROLLMENT DATA
-- ==========================================

INSERT INTO Enrollment VALUES
(1, 1, 101),
(2, 1, 102),
(3, 2, 101),
(4, 2, 103),
(5, 3, 102),
(6, 4, 103),
(7, 5, 104),
(8, 6, 105);

-- ==========================================
-- 13. DISPLAY TABLE DATA
-- ==========================================

SELECT * FROM Course;
SELECT * FROM Enrollment;

-- ==========================================
-- 14. COURSES WITHOUT ENROLLMENT
-- ==========================================

-- Using NOT IN

SELECT * FROM Course
WHERE Course_ID NOT IN (
    SELECT Course_ID FROM Enrollment
);

-- Using NOT EXISTS

SELECT * FROM Course C
WHERE NOT EXISTS (
    SELECT 1 FROM Enrollment E
    WHERE E.Course_ID = C.Course_ID
);

-- Using LEFT JOIN

SELECT C.*
FROM Course C
LEFT JOIN Enrollment E ON C.Course_ID = E.Course_ID
WHERE E.Course_ID IS NULL;

-- ==========================================
-- END
-- ==========================================


CREATE TABLE Trainer (
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50)
);

INSERT INTO Trainer VALUES
(1, 'Ramesh'),
(2, 'Suresh'),
(3, 'Karthik'),
(4, 'Praveen');

CREATE TABLE Batch (
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(50),
    Trainer_ID INT,
    FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
);

INSERT INTO Batch VALUES
(101, 'Python Batch', 1),
(102, 'SQL Batch', 1),
(103, 'Java Batch', 2),
(104, 'MongoDB Batch', 3),
(105, 'Data Science Batch', 3),
(106, 'Power BI Batch', 3);

SELECT * FROM Trainer;
SELECT * FROM Batch;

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

-- ==============================================================

SELECT L.Learner_ID, L.Learner_Name
FROM Learner L
JOIN Assessment A
    ON L.Learner_ID = A.Learner_ID
GROUP BY L.Learner_ID, L.Learner_Name
HAVING AVG(A.Score) > (
    SELECT AVG(Score)
    FROM Assessment
);

SELECT C.Course_ID, C.Course_Name, COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
JOIN Enrollment E
    ON C.Course_ID = E.Course_ID
GROUP BY C.Course_ID, C.Course_Name
HAVING COUNT(E.Enrollment_ID) > (
    SELECT AVG(CAST(Enrollment_Count AS DECIMAL(10,2)))
    FROM (
        SELECT COUNT(*) AS Enrollment_Count
        FROM Enrollment
        GROUP BY Course_ID
    ) X
);

CREATE TABLE Attendance (
    Attendance_ID INT PRIMARY KEY,
    Learner_ID INT,
    Total_Classes INT,
    Classes_Attended INT,
    FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID)
);

INSERT INTO Attendance VALUES
(1, 1, 20, 18),
(2, 2, 20, 15),
(3, 3, 20, 19),
(4, 4, 20, 12),
(5, 5, 20, 17),
(6, 6, 20, 10),
(7, 7, 20, 16);

SELECT L.Learner_ID, L.Learner_Name,
       SUM(A.Classes_Attended) AS Classes_Attended,
       SUM(A.Total_Classes) AS Total_Classes
FROM Learner L
JOIN Attendance A
    ON L.Learner_ID = A.Learner_ID
GROUP BY L.Learner_ID, L.Learner_Name
HAVING
    CAST(SUM(A.Classes_Attended) AS DECIMAL(10,2))
    / NULLIF(SUM(A.Total_Classes), 0)
    >
    (
        SELECT AVG(
            CAST(Classes_Attended AS DECIMAL(10,2))
            / NULLIF(Total_Classes, 0)
        )
        FROM Attendance
    );