
-- =====================================================
-- HEXAWARE DAY 6 MAIN ASSIGNMENT
-- TRAINING MANAGEMENT SYSTEM
-- =====================================================

-- 1. CREATE DATABASE

IF DB_ID('TMS_Day6_MainDB') IS NULL
    CREATE DATABASE TMS_Day6_MainDB;
GO

USE TMS_Day6_MainDB;
GO


-- =====================================================
-- 2. CREATE TABLES
-- =====================================================

CREATE TABLE Learner
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT,
    City VARCHAR(50)
);

CREATE TABLE Course
(
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Duration_Days INT,
    Fee DECIMAL(10,2)
);

CREATE TABLE Trainer
(
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100)
);

CREATE TABLE Batch
(
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(50),
    Course_ID INT,
    Trainer_ID INT,

    FOREIGN KEY (Course_ID)
        REFERENCES Course(Course_ID),

    FOREIGN KEY (Trainer_ID)
        REFERENCES Trainer(Trainer_ID)
);

CREATE TABLE Enrollment
(
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Batch_ID INT,
    Enrollment_Date DATE,
    Completion_Status VARCHAR(20)
        DEFAULT 'In Progress',

    FOREIGN KEY (Learner_ID)
        REFERENCES Learner(Learner_ID),

    FOREIGN KEY (Batch_ID)
        REFERENCES Batch(Batch_ID),

    CHECK (Completion_Status IN
        ('Completed', 'In Progress'))
);

CREATE TABLE Attendance
(
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT,
    Attendance_Date DATE,
    Attendance_Status VARCHAR(20),

    FOREIGN KEY (Enrollment_ID)
        REFERENCES Enrollment(Enrollment_ID),

    CHECK (Attendance_Status IN
        ('Present', 'Absent', 'Leave'))
);
GO


-- =====================================================
-- 3. INSERT LEARNER DATA
-- =====================================================

INSERT INTO Learner VALUES
(1,'Arun','arun@gmail.com',24,'Chennai'),
(2,'Priya','priya@gmail.com',25,'Coimbatore'),
(3,'Rahul','rahul@gmail.com',26,'Bangalore'),
(4,'Sneha','sneha@gmail.com',23,'Madurai'),
(5,'Karthik','karthik@gmail.com',28,'Chennai'),
(6,'Anjali','anjali@gmail.com',22,'Trichy'),
(7,'Vijay','vijay@gmail.com',27,'Salem'),
(8,'Divya','divya@gmail.com',24,'Erode');


-- =====================================================
-- 4. INSERT COURSE DATA
-- =====================================================

INSERT INTO Course VALUES
(101,'Python Programming',45,15000),
(102,'SQL Server',30,12000),
(103,'Java Programming',60,20000),
(104,'MongoDB',25,10000),
(105,'Web Development',40,18000),
(106,'Software Testing',35,14000);


-- =====================================================
-- 5. INSERT TRAINER DATA
-- =====================================================

INSERT INTO Trainer VALUES
(201,'Ramesh','ramesh@gmail.com'),
(202,'Suresh','suresh@gmail.com'),
(203,'Meena','meena@gmail.com'),
(204,'Kavitha','kavitha@gmail.com'),
(205,'Rajesh','rajesh@gmail.com');


-- =====================================================
-- 6. INSERT BATCH DATA
-- =====================================================

INSERT INTO Batch VALUES
(301,'Python-A',101,201),
(302,'Python-B',101,201),
(303,'SQL-A',102,201),
(304,'Java-A',103,202),
(305,'Mongo-A',104,202),
(306,'Web-A',105,203),
(307,'Testing-A',106,203),
(308,'SQL-B',102,204);


-- =====================================================
-- 7. INSERT ENROLLMENT DATA
-- =====================================================

INSERT INTO Enrollment VALUES
(1001,1,301,'2026-01-05','Completed'),
(1002,2,301,'2026-01-06','Completed'),
(1003,3,302,'2026-01-07','Completed'),
(1004,4,302,'2026-01-08','In Progress'),
(1005,5,303,'2026-02-01','Completed'),
(1006,6,303,'2026-02-02','Completed'),
(1007,7,304,'2026-02-05','In Progress'),
(1008,8,305,'2026-03-01','Completed'),
(1009,1,306,'2026-03-05','Completed'),
(1010,2,307,'2026-03-10','In Progress'),
(1011,3,308,'2026-04-01','Completed'),
(1012,4,308,'2026-04-02','In Progress');


-- =====================================================
-- 8. INSERT ATTENDANCE DATA
-- =====================================================

INSERT INTO Attendance VALUES
(1,1001,'2026-01-10','Present'),
(2,1002,'2026-01-10','Present'),
(3,1003,'2026-01-11','Absent'),
(4,1004,'2026-01-11','Present'),
(5,1001,'2026-01-15','Present'),
(6,1002,'2026-01-15','Absent'),

(7,1005,'2026-02-05','Present'),
(8,1006,'2026-02-05','Present'),
(9,1007,'2026-02-06','Absent'),
(10,1005,'2026-02-10','Present'),
(11,1006,'2026-02-10','Present'),
(12,1007,'2026-02-10','Present'),

(13,1008,'2026-03-05','Present'),
(14,1009,'2026-03-05','Absent'),
(15,1010,'2026-03-06','Present'),
(16,1008,'2026-03-10','Present'),

(17,1011,'2026-04-05','Present'),
(18,1012,'2026-04-05','Absent'),
(19,1011,'2026-04-10','Present'),
(20,1012,'2026-04-10','Present');
GO


-- =====================================================
-- VERIFY ALL TABLES
-- =====================================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;


-- =====================================================
-- PROBLEM 1: TOP FIVE COURSES BY COMPLETION
-- =====================================================

SELECT TOP 5
    C.Course_ID,
    C.Course_Name,
    COUNT(DISTINCT E.Learner_ID) AS Completed_Learners

FROM Course C

LEFT JOIN Batch B
    ON C.Course_ID = B.Course_ID

LEFT JOIN Enrollment E
    ON B.Batch_ID = E.Batch_ID
    AND E.Completion_Status = 'Completed'

GROUP BY
    C.Course_ID,
    C.Course_Name

ORDER BY
    Completed_Learners DESC,
    C.Course_Name;


-- =====================================================
-- PROBLEM 2: ATTENDANCE PERCENTAGE
-- =====================================================

-- A. COUNT PRESENT RECORDS

SELECT
    COUNT(*) AS Total_Present_Records
FROM Attendance
WHERE Attendance_Status = 'Present';


-- B. CALCULATE OVERALL ATTENDANCE PERCENTAGE

SELECT
    COUNT(*) AS Total_Attendance_Records,

    SUM(
        CASE
            WHEN Attendance_Status = 'Present'
            THEN 1 ELSE 0
        END
    ) AS Present_Records,

    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attendance_Status = 'Present'
                THEN 1 ELSE 0
            END
        )
        / NULLIF(COUNT(*),0)
        AS DECIMAL(5,2)
    ) AS Attendance_Percentage

FROM Attendance;


-- C. MONTH-WISE ATTENDANCE SUMMARY

SELECT
    YEAR(Attendance_Date) AS Attendance_Year,

    MONTH(Attendance_Date) AS Attendance_Month,

    COUNT(*) AS Total_Sessions,

    SUM(
        CASE
            WHEN Attendance_Status = 'Present'
            THEN 1 ELSE 0
        END
    ) AS Present_Sessions,

    CAST(
        100.0 *
        SUM(
            CASE
                WHEN Attendance_Status = 'Present'
                THEN 1 ELSE 0
            END
        )
        / NULLIF(COUNT(*),0)
        AS DECIMAL(5,2)
    ) AS Attendance_Percentage

FROM Attendance

GROUP BY
    YEAR(Attendance_Date),
    MONTH(Attendance_Date)

ORDER BY
    Attendance_Year,
    Attendance_Month;


-- =====================================================
-- PROBLEM 3: TRAINERS WITH ABOVE-AVERAGE BATCH LOAD
-- =====================================================

WITH TrainerLoad AS
(
    SELECT
        T.Trainer_ID,
        T.Trainer_Name,

        COUNT(B.Batch_ID) AS Total_Batches

    FROM Trainer T

    LEFT JOIN Batch B
        ON T.Trainer_ID = B.Trainer_ID

    GROUP BY
        T.Trainer_ID,
        T.Trainer_Name
)

SELECT *
FROM TrainerLoad

WHERE Total_Batches >
(
    SELECT AVG(CAST(Total_Batches AS DECIMAL(10,2)))
    FROM TrainerLoad
)

ORDER BY Total_Batches DESC;


-- =====================================================
-- END OF DAY 6 MAIN ASSIGNMENT
-- =====================================================
