
/* ==========================================
   TMS BUSINESS REPORTS - SQL SERVER
   Database: TMS_DB
   ========================================== */

/* STEP 1: CREATE DATABASE */

IF DB_ID('TMS_DB1') IS NULL
    CREATE DATABASE TMS_DB1;
GO

USE TMS_DB1;
GO

/* STEP 2: CREATE TABLES */

/* 1. LEARNER TABLE */

IF OBJECT_ID('Learner', 'U') IS NULL
BEGIN
    CREATE TABLE Learner (
        Learner_ID INT PRIMARY KEY,
        Learner_Name VARCHAR(50) NOT NULL,
        Email VARCHAR(100) UNIQUE,
        Age INT,
        City VARCHAR(50)
    );
END;
GO

/* 2. COURSE TABLE */

IF OBJECT_ID('Course', 'U') IS NULL
BEGIN
    CREATE TABLE Course (
        Course_ID INT PRIMARY KEY,
        Course_Name VARCHAR(50) NOT NULL,
        Fee DECIMAL(10,2) NOT NULL
    );
END;
GO

/* 3. TRAINER TABLE */

IF OBJECT_ID('Trainer', 'U') IS NULL
BEGIN
    CREATE TABLE Trainer (
        Trainer_ID INT PRIMARY KEY,
        Trainer_Name VARCHAR(50) NOT NULL,
        Email VARCHAR(100)
    );
END;
GO

/* 4. BATCH TABLE */

IF OBJECT_ID('Batch', 'U') IS NULL
BEGIN
    CREATE TABLE Batch (
        Batch_ID INT PRIMARY KEY,
        Batch_Name VARCHAR(50),
        Course_ID INT,
        Trainer_ID INT,
        FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
        FOREIGN KEY (Trainer_ID) REFERENCES Trainer(Trainer_ID)
    );
END;
GO

/* 5. ENROLLMENT TABLE */

IF OBJECT_ID('Enrollment', 'U') IS NULL
BEGIN
    CREATE TABLE Enrollment (
        Enrollment_ID INT PRIMARY KEY,
        Learner_ID INT,
        Batch_ID INT,
        Enrollment_Date DATE,
        FOREIGN KEY (Learner_ID) REFERENCES Learner(Learner_ID),
        FOREIGN KEY (Batch_ID) REFERENCES Batch(Batch_ID)
    );
END;
GO

/* 6. ATTENDANCE TABLE */

IF OBJECT_ID('Attendance', 'U') IS NULL
BEGIN
    CREATE TABLE Attendance (
        Attendance_ID INT PRIMARY KEY,
        Enrollment_ID INT,
        Attendance_Date DATE,
        Attendance_Status VARCHAR(10),
        FOREIGN KEY (Enrollment_ID)
            REFERENCES Enrollment(Enrollment_ID),
        CHECK (Attendance_Status IN ('Present', 'Absent'))
    );
END;
GO

/* 7. ASSESSMENT_SCORE TABLE */

IF OBJECT_ID('Assessment_Score', 'U') IS NULL
BEGIN
    CREATE TABLE Assessment_Score (
        Assessment_ID INT PRIMARY KEY,
        Enrollment_ID INT,
        Score DECIMAL(5,2),
        Assessment_Date DATE,
        FOREIGN KEY (Enrollment_ID)
            REFERENCES Enrollment(Enrollment_ID)
    );
END;
GO

/* ==========================================
   STEP 3: INSERT SAMPLE DATA
   ========================================== */

/* LEARNER DATA */

IF NOT EXISTS (SELECT 1 FROM Learner)
BEGIN
    INSERT INTO Learner
    VALUES
    (101, 'Arun', 'arun@gmail.com', 22, 'Chennai'),
    (102, 'Priya', 'priya@gmail.com', 23, 'Coimbatore'),
    (103, 'Amit', 'amit@gmail.com', 24, 'Madurai'),
    (104, 'Sneha', 'sneha@gmail.com', 22, 'Salem'),
    (105, 'Rahul', 'rahul@gmail.com', 25, 'Trichy');
END;

/* COURSE DATA */

IF NOT EXISTS (SELECT 1 FROM Course)
BEGIN
    INSERT INTO Course
    VALUES
    (301, 'Python', 25000),
    (302, 'Java', 20000),
    (303, 'SQL', 15000);
END;

/* TRAINER DATA */

IF NOT EXISTS (SELECT 1 FROM Trainer)
BEGIN
    INSERT INTO Trainer
    VALUES
    (401, 'Rajesh', 'rajesh@gmail.com'),
    (402, 'Kumar', 'kumar@gmail.com'),
    (403, 'Divya', 'divya@gmail.com');
END;

/* BATCH DATA */

IF NOT EXISTS (SELECT 1 FROM Batch)
BEGIN
    INSERT INTO Batch
    VALUES
    (201, 'Python Batch A', 301, 401),
    (202, 'Python Batch B', 301, 401),
    (203, 'Java Batch A', 302, 402),
    (204, 'SQL Batch A', 303, 403);
END;

/* ENROLLMENT DATA */

IF NOT EXISTS (SELECT 1 FROM Enrollment)
BEGIN
    INSERT INTO Enrollment
    VALUES
    (501, 101, 201, '2026-12-01'),
    (502, 102, 201, '2026-12-01'),
    (503, 103, 203, '2026-12-02'),
    (504, 104, 204, '2026-12-02'),
    (505, 105, 202, '2026-12-03');
END;

/* ATTENDANCE DATA */

IF NOT EXISTS (SELECT 1 FROM Attendance)
BEGIN
    INSERT INTO Attendance
    VALUES
    (601, 501, '2026-12-10', 'Present'),
    (602, 501, '2026-12-11', 'Present'),
    (603, 501, '2026-12-12', 'Present'),
    (604, 502, '2026-12-10', 'Present'),
    (605, 502, '2026-12-11', 'Absent'),
    (606, 502, '2026-12-12', 'Present'),
    (607, 503, '2026-12-10', 'Present'),
    (608, 503, '2026-12-11', 'Absent'),
    (609, 504, '2026-12-10', 'Present'),
    (610, 504, '2026-12-11', 'Present'),
    (611, 504, '2026-12-12', 'Present'),
    (612, 504, '2026-12-13', 'Present'),
    (613, 505, '2026-12-10', 'Absent');
END;

/* ASSESSMENT SCORE DATA */

IF NOT EXISTS (SELECT 1 FROM Assessment_Score)
BEGIN
    INSERT INTO Assessment_Score
    VALUES
    (701, 501, 85, '2026-12-15'),
    (702, 502, 90, '2026-12-15'),
    (703, 503, 75, '2026-12-15'),
    (704, 504, 95, '2026-12-15'),
    (705, 505, 70, '2026-12-15');
END;


/* ==========================================
   STEP 4: VERIFY TABLE DATA
   ========================================== */

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;


/* ==========================================
   QUERY 1: HIGHEST-FEE COURSE
   ========================================== */

SELECT
    l.Learner_ID,
    l.Learner_Name,
    c.Course_Name,
    c.Fee
FROM Learner l
INNER JOIN Enrollment e
    ON l.Learner_ID = e.Learner_ID
INNER JOIN Batch b
    ON e.Batch_ID = b.Batch_ID
INNER JOIN Course c
    ON b.Course_ID = c.Course_ID
WHERE c.Fee = (
    SELECT MAX(Fee)
    FROM Course
);


/* ==========================================
   QUERY 2: ABOVE-AVERAGE ATTENDANCE
   ========================================== */

SELECT
    l.Learner_Name,
    COUNT(a.Attendance_ID) AS Total_Present_Attendance
FROM Learner l
INNER JOIN Enrollment e
    ON l.Learner_ID = e.Learner_ID
INNER JOIN Attendance a
    ON e.Enrollment_ID = a.Enrollment_ID
WHERE a.Attendance_Status = 'Present'
GROUP BY
    l.Learner_ID,
    l.Learner_Name
HAVING COUNT(a.Attendance_ID) > (
    SELECT AVG(CAST(Total_Present AS DECIMAL(10,2)))
    FROM (
        SELECT
            e2.Learner_ID,
            COUNT(a2.Attendance_ID) AS Total_Present
        FROM Enrollment e2
        LEFT JOIN Attendance a2
            ON e2.Enrollment_ID = a2.Enrollment_ID
            AND a2.Attendance_Status = 'Present'
        GROUP BY e2.Learner_ID
    ) AS Attendance_Average
);


/* ==========================================
   QUERY 3: TRAINER WORKLOAD REPORT
   ========================================== */

SELECT
    t.Trainer_ID,
    t.Trainer_Name,
    COUNT(b.Batch_ID) AS Total_Batches
FROM Trainer t
LEFT JOIN Batch b
    ON t.Trainer_ID = b.Trainer_ID
GROUP BY
    t.Trainer_ID,
    t.Trainer_Name
HAVING COUNT(b.Batch_ID) > (
    SELECT AVG(CAST(Batch_Count AS DECIMAL(10,2)))
    FROM (
        SELECT
            t2.Trainer_ID,
            COUNT(b2.Batch_ID) AS Batch_Count
        FROM Trainer t2
        LEFT JOIN Batch b2
            ON t2.Trainer_ID = b2.Trainer_ID
        GROUP BY t2.Trainer_ID
    ) AS Trainer_Average
);
