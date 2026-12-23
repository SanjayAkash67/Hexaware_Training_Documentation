
-- =============================================
-- DAY 5 PRACTICAL ASSESSMENT
-- PROJECT: TRAINING MANAGEMENT SYSTEM (TMS)
-- DATABASE: TMS_Practical_DB
-- =============================================

-- STEP 1: CREATE DATABASE

CREATE DATABASE TMS_Practical_DB;
GO

USE TMS_Practical_DB;
GO


-- =============================================
-- STEP 2: CREATE TABLES
-- =============================================

-- 1. LEARNER TABLE

CREATE TABLE Learner_Practical
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    City VARCHAR(100)
);


-- 2. COURSE TABLE

CREATE TABLE Course_Practical
(
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(100) NOT NULL,
    Fee DECIMAL(10,2) CHECK (Fee > 0)
);


-- 3. TRAINER TABLE

CREATE TABLE Trainer_Practical
(
    Trainer_ID INT PRIMARY KEY,
    Trainer_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE
);


-- 4. ENROLLMENT TABLE

CREATE TABLE Enrollment_Practical
(
    Enrollment_ID INT PRIMARY KEY,
    Learner_ID INT,
    Course_ID INT,

    FOREIGN KEY (Learner_ID)
    REFERENCES Learner_Practical(Learner_ID),

    FOREIGN KEY (Course_ID)
    REFERENCES Course_Practical(Course_ID)
);


-- =============================================
-- STEP 3: INSERT LEARNER RECORDS
-- =============================================

INSERT INTO Learner_Practical
(Learner_ID, Learner_Name, Email, City)
VALUES
(101, 'Akash', 'akash@gmail.com', 'Coimbatore'),
(102, 'Rahul', 'rahul@gmail.com', 'Chennai'),
(103, 'Priya', 'priya@gmail.com', 'Bangalore');


-- =============================================
-- STEP 4: INSERT COURSE RECORDS
-- =============================================

INSERT INTO Course_Practical
(Course_ID, Course_Name, Fee)
VALUES
(201, 'Python Programming', 15000.00),
(202, 'SQL Server', 12000.00);


-- =============================================
-- STEP 5: INSERT TRAINER RECORDS
-- =============================================

INSERT INTO Trainer_Practical
(Trainer_ID, Trainer_Name, Email)
VALUES
(301, 'Arun Kumar', 'arun@gmail.com'),
(302, 'Sneha', 'sneha@gmail.com');


-- =============================================
-- STEP 6: INSERT ENROLLMENT RECORDS
-- =============================================

INSERT INTO Enrollment_Practical
(Enrollment_ID, Learner_ID, Course_ID)
VALUES
(401, 101, 201),
(402, 102, 202);


-- =============================================
-- STEP 7: DISPLAY ALL TABLE RECORDS
-- =============================================

SELECT * FROM Learner_Practical;

SELECT * FROM Course_Practical;

SELECT * FROM Trainer_Practical;

SELECT * FROM Enrollment_Practical;


-- =============================================
-- STEP 8: WHERE CONDITION
-- FIND LEARNERS FROM COIMBATORE
-- =============================================

SELECT *
FROM Learner_Practical
WHERE City = 'Coimbatore';


-- =============================================
-- STEP 9: UPDATE COURSE FEE
-- =============================================

UPDATE Course_Practical
SET Fee = 18000.00
WHERE Course_ID = 201;

-- VERIFY UPDATED FEE

SELECT * FROM Course_Practical;


-- =============================================
-- STEP 10: DELETE LEARNER WITHOUT ENROLLMENT
-- LEARNER 103 HAS NO ENROLLMENT
-- =============================================

DELETE FROM Learner_Practical
WHERE Learner_ID = 103;

-- VERIFY DELETED RECORD

SELECT * FROM Learner_Practical;


-- =============================================
-- STEP 11: FOREIGN KEY CONSTRAINT ERROR
-- TRY INVALID LEARNER ID 999
-- =============================================

BEGIN TRY

    INSERT INTO Enrollment_Practical
    (Enrollment_ID, Learner_ID, Course_ID)
    VALUES
    (403, 999, 201);

END TRY

BEGIN CATCH

    PRINT 'FOREIGN KEY CONSTRAINT ERROR:';

    PRINT ERROR_MESSAGE();

END CATCH;


-- =============================================
-- STEP 12: FINAL VERIFICATION
-- =============================================

SELECT * FROM Learner_Practical;

SELECT * FROM Course_Practical;

SELECT * FROM Trainer_Practical;

SELECT * FROM Enrollment_Practical;

-- END OF PRACTICAL ASSESSMENT
