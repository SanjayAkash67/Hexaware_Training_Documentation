
-- ============================================================
-- HEXAWARE TECHNICAL TRAINING
-- DAY 5 HOMEWORK - DATABASE FUNDAMENTALS
-- PROJECT: TRAINING MANAGEMENT SYSTEM (TMS)
-- DATABASE: TMS_DB
-- TOOL: SQL SERVER MANAGEMENT STUDIO
-- ============================================================


-- ============================================================
-- TASK 1: CREATE DATABASE
-- ============================================================

USE master;
GO

IF DB_ID('TMS_DB') IS NULL
BEGIN
    CREATE DATABASE TMS_DB;
END;
GO

USE TMS_DB;
GO


-- ============================================================
-- CLEANUP: REMOVE OLD TABLES IF THEY EXIST
-- ============================================================

DROP TABLE IF EXISTS Assessment_Score;
DROP TABLE IF EXISTS Attendance;
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Batch;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Trainer;
DROP TABLE IF EXISTS Learner;
DROP TABLE IF EXISTS DataType_Constraint_Demo;
GO


-- ============================================================
-- TASK 1: CREATE SEVEN TABLES
-- ============================================================


-- 1. LEARNER TABLE

CREATE TABLE Learner
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Phone VARCHAR(15) NOT NULL UNIQUE,
    Gender VARCHAR(10) NOT NULL,
    Date_Of_Birth DATE NOT NULL,
    City VARCHAR(50) DEFAULT 'Coimbatore',

    CONSTRAINT CK_Learner_Gender
    CHECK (Gender IN ('Male', 'Female', 'Other'))
);


-- 2. COURSE TABLE

CREATE TABLE Course
(
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL UNIQUE,
    Duration_Days INT NOT NULL,
    Course_Fee DECIMAL(10,2) NOT NULL DEFAULT 0,

    CONSTRAINT CK_Course_Duration
    CHECK (Duration_Days > 0),

    CONSTRAINT CK_Course_Fee
    CHECK (Course_Fee >= 0)
);


-- 3. TRAINER TABLE

CREATE TABLE Trainer
(
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    Experience_Years INT NOT NULL DEFAULT 0,

    CONSTRAINT CK_Trainer_Experience
    CHECK (Experience_Years >= 0)
);


-- 4. BATCH TABLE

CREATE TABLE Batch
(
    Batch_ID INT PRIMARY KEY,
    Batch_Name VARCHAR(100) NOT NULL,
    Course_ID INT NOT NULL,
    Trainer_ID INT NOT NULL,
    Start_Date DATE NOT NULL,
    End_Date DATE NOT NULL,
    Batch_Status VARCHAR(20) NOT NULL DEFAULT 'Upcoming',

    CONSTRAINT UQ_Batch_Name UNIQUE (Batch_Name),

    CONSTRAINT FK_Batch_Course
    FOREIGN KEY (Course_ID)
    REFERENCES dbo.Course(Course_ID),

    CONSTRAINT FK_Batch_Trainer
    FOREIGN KEY (Trainer_ID)
    REFERENCES dbo.Trainer(Trainer_ID),

    CONSTRAINT CK_Batch_Dates
    CHECK (End_Date >= Start_Date),

    CONSTRAINT CK_Batch_Status
    CHECK (Batch_Status IN ('Upcoming', 'Ongoing', 'Completed'))
);


-- 5. ENROLLMENT TABLE

CREATE TABLE Enrollment
(
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT NOT NULL,
    Batch_ID INT NOT NULL,
    Enrollment_Date DATE NOT NULL DEFAULT GETDATE(),
    Enrollment_Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    CONSTRAINT FK_Enrollment_Learner
    FOREIGN KEY (Learner_ID)
    REFERENCES dbo.Learner(Learner_ID),

    CONSTRAINT FK_Enrollment_Batch
    FOREIGN KEY (Batch_ID)
    REFERENCES dbo.Batch(Batch_ID),

    CONSTRAINT UQ_Learner_Batch
    UNIQUE (Learner_ID, Batch_ID),

    CONSTRAINT CK_Enrollment_Status
    CHECK (Enrollment_Status IN ('Active', 'Completed', 'Cancelled'))
);


-- 6. ATTENDANCE TABLE

CREATE TABLE Attendance
(
    Attendance_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Attendance_Date DATE NOT NULL DEFAULT GETDATE(),
    Attendance_Status VARCHAR(15) NOT NULL DEFAULT 'Present',

    CONSTRAINT FK_Attendance_Enrollment
    FOREIGN KEY (Enrollment_ID)
    REFERENCES dbo.Enrollment(Enrollment_ID),

    CONSTRAINT UQ_Enrollment_Attendance_Date
    UNIQUE (Enrollment_ID, Attendance_Date),

    CONSTRAINT CK_Attendance_Status
    CHECK (Attendance_Status IN ('Present', 'Absent', 'Late'))
);


-- 7. ASSESSMENT_SCORE TABLE

CREATE TABLE Assessment_Score
(
    Score_ID INT PRIMARY KEY,
    Enrollment_ID INT NOT NULL,
    Assessment_Name VARCHAR(100) NOT NULL,
    Score DECIMAL(5,2) NOT NULL,
    Maximum_Score DECIMAL(5,2) NOT NULL DEFAULT 100,
    Assessment_Date DATE NOT NULL DEFAULT GETDATE(),

    CONSTRAINT FK_Score_Enrollment
    FOREIGN KEY (Enrollment_ID)
    REFERENCES dbo.Enrollment(Enrollment_ID),

    CONSTRAINT CK_Assessment_Score
    CHECK (Score >= 0 AND Score <= Maximum_Score),

    CONSTRAINT CK_Maximum_Score
    CHECK (Maximum_Score > 0)
);
GO


-- ============================================================
-- TASK 1: INSERT SAMPLE DATA
-- ============================================================


-- INSERT 5 LEARNERS

INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Phone, Gender, Date_Of_Birth, City)
VALUES
(101, 'Amit', 'amit@gmail.com', '9876543210', 'Male', '2002-05-10', 'Chennai'),
(102, 'Nisha', 'nisha@gmail.com', '9876543211', 'Female', '2001-08-15', 'Coimbatore'),
(103, 'Ravi', 'ravi@gmail.com', '9876543212', 'Male', '2002-02-20', 'Madurai'),
(104, 'Priya', 'priya@gmail.com', '9876543213', 'Female', '2003-01-12', 'Salem'),
(105, 'Arun', 'arun@gmail.com', '9876543214', 'Male', '2001-11-25', 'Trichy');


-- INSERT 3 COURSES

INSERT INTO Course
(Course_ID, Course_Name, Duration_Days, Course_Fee)
VALUES
(201, 'Python Programming', 30, 15000.00),
(202, 'Java Programming', 45, 18000.00),
(203, 'MongoDB', 20, 12000.00);


-- INSERT 3 TRAINERS

INSERT INTO Trainer
(Trainer_ID, Trainer_Name, Email, Experience_Years)
VALUES
(301, 'Bhavna', 'bhavna@gmail.com', 5),
(302, 'Amit Kumar', 'amitk@gmail.com', 7),
(303, 'Rahul', 'rahul@gmail.com', 4);


-- INSERT 3 BATCHES

INSERT INTO Batch
(Batch_ID, Batch_Name, Course_ID, Trainer_ID,
 Start_Date, End_Date, Batch_Status)
VALUES
(401, 'Python Batch A', 201, 301, '2026-12-14', '2027-01-12', 'Ongoing'),
(402, 'Java Batch A', 202, 302, '2026-12-15', '2027-01-28', 'Ongoing'),
(403, 'MongoDB Batch A', 203, 303, '2026-12-16', '2027-01-04', 'Ongoing');


-- INSERT 5 ENROLLMENTS

INSERT INTO Enrollment
(Enrollment_ID, Learner_ID, Batch_ID, Enrollment_Date, Enrollment_Status)
VALUES
(501, 101, 401, '2026-12-14', 'Active'),
(502, 102, 401, '2026-12-14', 'Active'),
(503, 103, 402, '2026-12-15', 'Active'),
(504, 104, 403, '2026-12-16', 'Active'),
(505, 105, 402, '2026-12-16', 'Active');


-- INSERT ATTENDANCE RECORDS

INSERT INTO Attendance
(Attendance_ID, Enrollment_ID, Attendance_Date, Attendance_Status)
VALUES
(601, 501, '2026-12-14', 'Present'),
(602, 501, '2026-12-15', 'Present'),
(603, 502, '2026-12-14', 'Present'),
(604, 502, '2026-12-15', 'Absent'),
(605, 503, '2026-12-15', 'Present'),
(606, 503, '2026-12-16', 'Late'),
(607, 504, '2026-12-16', 'Present'),
(608, 504, '2026-12-17', 'Present'),
(609, 505, '2026-12-16', 'Absent'),
(610, 505, '2026-12-17', 'Present');


-- INSERT ASSESSMENT SCORES

INSERT INTO Assessment_Score
(Score_ID, Enrollment_ID, Assessment_Name, Score,
 Maximum_Score, Assessment_Date)
VALUES
(701, 501, 'Python Assessment', 85, 100, '2026-12-17'),
(702, 502, 'Python Assessment', 90, 100, '2026-12-17'),
(703, 503, 'Java Assessment', 78, 100, '2026-12-17'),
(704, 504, 'MongoDB Assessment', 88, 100, '2026-12-17'),
(705, 505, 'Java Assessment', 75, 100, '2026-12-17');


-- ============================================================
-- TASK 1: DISPLAY ALL RECORDS
-- ============================================================

SELECT * FROM Learner;
SELECT * FROM Course;
SELECT * FROM Trainer;
SELECT * FROM Batch;
SELECT * FROM Enrollment;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Score;


-- ============================================================
-- TASK 1: WHERE CONDITIONS
-- ============================================================

-- Learners from Coimbatore

SELECT *
FROM Learner
WHERE City = 'Coimbatore';


-- Male learners

SELECT *
FROM Learner
WHERE Gender = 'Male';


-- Courses with duration greater than 25 days

SELECT *
FROM Course
WHERE Duration_Days > 25;


-- ============================================================
-- TASK 1: UPDATE RECORD
-- ============================================================

UPDATE Learner
SET City = 'Erode'
WHERE Learner_ID = 102;

SELECT *
FROM Learner
WHERE Learner_ID = 102;


-- ============================================================
-- TASK 1: DELETE RECORD WITHOUT DEPENDENCIES
-- ============================================================

-- Insert a temporary learner

INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Phone, Gender, Date_Of_Birth, City)
VALUES
(106, 'Temporary Learner', 'temp@gmail.com',
 '9876543215', 'Male', '2002-06-10', 'Chennai');

-- Delete the temporary learner

DELETE FROM Learner
WHERE Learner_ID = 106;

-- Verify deletion

SELECT *
FROM Learner
WHERE Learner_ID = 106;


-- ============================================================
-- TASK 1: JOIN QUERY
-- LEARNER, COURSE, BATCH AND TRAINER
-- ============================================================

SELECT
    L.Learner_ID,
    L.Learner_Name,
    C.Course_Name,
    B.Batch_Name,
    T.Trainer_Name,
    E.Enrollment_Status
FROM Enrollment E
INNER JOIN Learner L
    ON E.Learner_ID = L.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
INNER JOIN Trainer T
    ON B.Trainer_ID = T.Trainer_ID;


-- ============================================================
-- TASK 1: ATTENDANCE AND ASSESSMENT DETAILS
-- ============================================================

SELECT
    L.Learner_Name,
    C.Course_Name,
    A.Attendance_Date,
    A.Attendance_Status,
    S.Assessment_Name,
    S.Score,
    S.Maximum_Score
FROM Enrollment E
INNER JOIN dbo.Learner L
    ON E.Learner_ID = L.Learner_ID
INNER JOIN Batch B
    ON E.Batch_ID = B.Batch_ID
INNER JOIN Course C
    ON B.Course_ID = C.Course_ID
LEFT JOIN Attendance A
    ON E.Enrollment_ID = A.Enrollment_ID
LEFT JOIN Assessment_Score S
    ON E.Enrollment_ID = S.Enrollment_ID
ORDER BY L.Learner_Name, A.Attendance_Date;


-- ============================================================
-- TASK 1: INVALID FOREIGN KEY INSERTION
-- EXPECTED ERROR
-- ============================================================

BEGIN TRY

    INSERT INTO Enrollment
    (Enrollment_ID, Learner_ID, Batch_ID, Enrollment_Date)
    VALUES
    (999, 9999, 401, GETDATE());

END TRY

BEGIN CATCH

    PRINT 'EXPECTED FOREIGN KEY ERROR:';
    PRINT ERROR_MESSAGE();

END CATCH;


-- ============================================================
-- TASK 2: DATABASE NORMALIZATION
-- ============================================================

/*
UNNORMALIZED FORM (UNF)

Learner_ID | Learner_Name | Course | Trainer | Attendance_Dates

101        | Amit         | Python | Bhavna  | 14-Dec, 15-Dec
102        | Nisha        | Python | Bhavna  | 14-Dec, 16-Dec
103        | Ravi         | Java   | Amit    | 15-Dec, 16-Dec


PROBLEMS:
1. Multiple attendance dates in one column.
2. Repeated learner and course information.
3. Trainer details are repeated.
4. Updating trainer information requires multiple changes.
5. Insertion and deletion anomalies are possible.


FIRST NORMAL FORM (1NF)

Make every column atomic. One attendance date per row.

Learner_ID | Learner_Name | Course | Trainer | Attendance_Date

101        | Amit         | Python | Bhavna  | 14-Dec
101        | Amit         | Python | Bhavna  | 15-Dec
102        | Nisha        | Python | Bhavna  | 14-Dec
102        | Nisha        | Python | Bhavna  | 16-Dec
103        | Ravi         | Java   | Amit    | 15-Dec
103        | Ravi         | Java   | Amit    | 16-Dec


SECOND NORMAL FORM (2NF)

Remove partial dependencies.

Learner table:
Learner_ID (PK), Learner_Name

Course table:
Course_ID (PK), Course_Name, Trainer_ID

Enrollment table:
Enrollment_ID (PK), Learner_ID (FK), Course_ID (FK)

Attendance table:
Attendance_ID (PK), Enrollment_ID (FK), Attendance_Date


THIRD NORMAL FORM (3NF)

Remove transitive dependencies.

Trainer table:
Trainer_ID (PK), Trainer_Name

Course table:
Course_ID (PK), Course_Name, Trainer_ID (FK)

Learner table:
Learner_ID (PK), Learner_Name

Enrollment table:
Enrollment_ID (PK), Learner_ID (FK), Course_ID (FK)

Attendance table:
Attendance_ID (PK), Enrollment_ID (FK), Attendance_Date


FINAL ERD RELATIONSHIPS:

TRAINER 1 ------ MANY COURSE
COURSE 1 ------- MANY ENROLLMENT
LEARNER 1 ------ MANY ENROLLMENT
ENROLLMENT 1 --- MANY ATTENDANCE

In the complete TMS database, BATCH connects COURSE
and TRAINER, and ENROLLMENT references BATCH.

NORMALIZATION BENEFITS:

1. Reduces duplicate information.
2. Prevents insertion anomalies.
3. Prevents update anomalies.
4. Prevents deletion anomalies.
5. Improves data consistency.
*/


-- ============================================================
-- TASK 5: SQL VS NOSQL - THEORY ANSWERS
-- ============================================================

/*
1. SQL VS NOSQL

SQL:
Relational databases use tables, rows, columns and structured schemas.
Example: SQL Server.

NoSQL:
Non-relational databases support flexible data structures.
Example: MongoDB.


2. ACID PROPERTIES

A - Atomicity:
A transaction happens completely or not at all.
Example: Bank transfer.

C - Consistency:
Data remains valid after a transaction.
Example: Account balance cannot violate constraints.

I - Isolation:
Concurrent transactions do not improperly interfere.
Example: Two users updating separate records.

D - Durability:
Committed data remains saved even after a system failure.


3. BASE PROPERTIES

Basically Available:
System remains available for requests.

Soft State:
Data may change over time due to asynchronous updates.

Eventual Consistency:
Replicas eventually become consistent.


4. RELATIONAL VS DOCUMENT DATABASE

Relational:
Stores data in tables with rows and columns.
Uses relationships and foreign keys.

Document:
Stores data as BSON documents.
Supports nested objects and arrays.


5. WHY SQL SERVER FOR ENROLLMENT AND ATTENDANCE?

Enrollment and attendance require structured relationships,
foreign keys, consistency and transactional reliability.


6. WHY MONGODB FOR COURSE CONTENT AND FEEDBACK?

Course content can contain nested topics and modules.
Feedback can have flexible fields and different structures.


7. POLYGLOT PERSISTENCE

Using multiple database technologies in one application.
Example: SQL Server for enrollment and MongoDB for course content.


8. FOUR SQL SERVER SYSTEM DATABASES

master:
Stores server-level configuration and metadata.

model:
Template for new databases.

msdb:
Stores SQL Server Agent jobs and related information.

tempdb:
Stores temporary objects and intermediate results.


9. THREE MONGODB SYSTEM DATABASES

admin:
Administrative and authentication information.

local:
Instance-specific information such as replication data.

config:
Sharding configuration metadata.


10. DELETE VS TRUNCATE VS DROP

DELETE:
Removes selected rows using WHERE.
Can be rolled back within a transaction.

TRUNCATE:
Removes all rows while keeping the table structure.
Cannot use WHERE.

DROP:
Removes the entire table including its structure.
*/


-- ============================================================
-- TASK 6: SQL DATA TYPES AND CONSTRAINTS
-- ============================================================


-- CREATE DEMONSTRATION TABLE

CREATE TABLE DataType_Constraint_Demo
(
    Demo_ID INT PRIMARY KEY,

    Person_Name VARCHAR(100) NOT NULL,

    Birth_Date DATE,

    Salary DECIMAL(10,2) CHECK (Salary >= 0),

    Is_Active BIT DEFAULT 1,

    Created_At DATETIME DEFAULT GETDATE(),

    Email VARCHAR(150) UNIQUE,

    Course_ID INT,

    CONSTRAINT FK_Demo_Course
    FOREIGN KEY (Course_ID)
    REFERENCES Course(Course_ID)
);


-- INSERT DATA DEMONSTRATING ALL SIX DATA TYPES

INSERT INTO DataType_Constraint_Demo
(Demo_ID, Person_Name, Birth_Date, Salary,
 Is_Active, Created_At, Email, Course_ID)
VALUES
(1, 'Sanjay', '2002-05-10', 25000.50,
 1, GETDATE(), 'sanjay@example.com', 201);


-- DISPLAY DATA

SELECT *
FROM DataType_Constraint_Demo;


-- ============================================================
-- TASK 6: CONSTRAINT DEMONSTRATIONS
-- ============================================================

/*
PRIMARY KEY:
Uniquely identifies every row.
Example: Demo_ID.

FOREIGN KEY:
Connects one table with another table.
Example: Course_ID references Course.

UNIQUE:
Prevents duplicate values.
Example: Email.

NOT NULL:
Prevents missing values.
Example: Person_Name.

CHECK:
Restricts values based on a condition.
Example: Salary >= 0.

DEFAULT:
Provides an automatic value when no value is supplied.
Example: Is_Active = 1.
*/


-- DEMONSTRATE DEFAULT CONSTRAINT

INSERT INTO DataType_Constraint_Demo
(Demo_ID, Person_Name, Birth_Date, Salary, Email, Course_ID)
VALUES
(2, 'Test Learner', '2003-03-15', 18000,
 'test@example.com', 202);

-- Is_Active and Created_At use DEFAULT values

SELECT *
FROM DataType_Constraint_Demo;


-- ============================================================
-- FINAL VERIFICATION
-- ============================================================

PRINT '========== DATABASE VERIFICATION ==========';

SELECT DB_NAME() AS Current_Database;

PRINT '========== ALL TABLES ==========';

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;


PRINT '========== TOTAL RECORD COUNTS ==========';

SELECT 'Learner' AS Table_Name, COUNT(*) AS Total_Records
FROM Learner
UNION ALL
SELECT 'Course', COUNT(*) FROM Course
UNION ALL
SELECT 'Trainer', COUNT(*) FROM Trainer
UNION ALL
SELECT 'Batch', COUNT(*) FROM Batch
UNION ALL
SELECT 'Enrollment', COUNT(*) FROM Enrollment
UNION ALL
SELECT 'Attendance', COUNT(*) FROM Attendance
UNION ALL
SELECT 'Assessment_Score', COUNT(*) FROM Assessment_Score
UNION ALL
SELECT 'DataType_Constraint_Demo', COUNT(*)
FROM DataType_Constraint_Demo;


PRINT '========== DAY 5 SQL SERVER HOMEWORK COMPLETED ==========';

GO
