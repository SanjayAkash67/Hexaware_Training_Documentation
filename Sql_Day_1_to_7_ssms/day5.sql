USE HexawareTraining;
GO

SELECT DB_NAME() AS CurrentDatabase;
GO

-- 1. LEARNERS
CREATE TABLE Learners (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    Age INT
);
GO

-- 2. COURSES
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    DurationDays INT NOT NULL,
    CourseLevel VARCHAR(30)
);
GO

-- 3. TRAINERS
CREATE TABLE Trainers (
    TrainerID INT PRIMARY KEY,
    TrainerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    ExperienceYears INT
);
GO

-- 4. BATCHES
CREATE TABLE Batches (
    BatchID INT PRIMARY KEY,
    BatchName VARCHAR(100) NOT NULL,
    CourseID INT,
    TrainerID INT,
    StartDate DATE,

    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (TrainerID) REFERENCES Trainers(TrainerID)
);
GO

-- 5. ENROLLMENTS
CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    BatchID INT,
    EnrollmentDate DATE,
    EnrollmentStatus VARCHAR(30),

    FOREIGN KEY (StudentID) REFERENCES Learners(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID),
    FOREIGN KEY (BatchID) REFERENCES Batches(BatchID)
);
GO

-- 6. ATTENDANCE
CREATE TABLE Attendance (
    AttendanceID INT PRIMARY KEY,
    StudentID INT,
    BatchID INT,
    AttendanceDate DATE,
    AttendanceStatus VARCHAR(20),

    FOREIGN KEY (StudentID) REFERENCES Learners(StudentID),
    FOREIGN KEY (BatchID) REFERENCES Batches(BatchID)
);
GO

-- 7. ASSESSMENT SCORES
CREATE TABLE Assessment_Scores (
    AssessmentID INT PRIMARY KEY,
    StudentID INT,
    BatchID INT,
    AssessmentDate DATE,
    AssessmentType VARCHAR(50),
    Score DECIMAL(5,2),

    FOREIGN KEY (StudentID) REFERENCES Learners(StudentID),
    FOREIGN KEY (BatchID) REFERENCES Batches(BatchID)
);
GO

INSERT INTO Learners VALUES
(101, 'Arun Kumar', 'arun@gmail.com', '9876543210', 22),
(102, 'Priya Sharma', 'priya@gmail.com', '9876543211', 23),
(103, 'Rahul Verma', 'rahul@gmail.com', '9876543212', 24),
(104, 'Sneha Reddy', 'sneha@gmail.com', '9876543213', 21),
(105, 'Karthik Raj', 'karthik@gmail.com', '9876543214', 25);
GO

INSERT INTO Courses VALUES
(201, 'Python Programming', 30, 'Beginner'),
(202, 'Java Development', 45, 'Intermediate'),
(203, 'MongoDB', 20, 'Beginner'),
(204, 'Data Structures', 25, 'Intermediate'),
(205, 'Web Development', 40, 'Advanced');
GO

INSERT INTO Trainers VALUES
(301, 'Ramesh Kumar', 'ramesh@hexaware.com', 5),
(302, 'Divya Sharma', 'divya@hexaware.com', 4),
(303, 'Suresh Babu', 'suresh@hexaware.com', 7),
(304, 'Meena Raj', 'meena@hexaware.com', 3),
(305, 'Vikram Singh', 'vikram@hexaware.com', 6);
GO

INSERT INTO Batches VALUES
(401, 'Python Batch A', 201, 301, '2026-12-01'),
(402, 'Java Batch A', 202, 302, '2026-12-05'),
(403, 'MongoDB Batch A', 203, 303, '2026-12-10'),
(404, 'DS Batch A', 204, 304, '2026-12-12'),
(405, 'Web Batch A', 205, 305, '2026-12-15');
GO

INSERT INTO Enrollments VALUES
(501, 101, 201, 401, '2026-12-01', 'Enrolled'),
(502, 102, 202, 402, '2026-12-05', 'Enrolled'),
(503, 103, 203, 403, '2026-12-10', 'Enrolled'),
(504, 104, 204, 404, '2026-12-12', 'Enrolled'),
(505, 105, 205, 405, '2026-12-15', 'Enrolled');
GO

INSERT INTO Attendance VALUES
(601, 101, 401, '2026-12-16', 'Present'),
(602, 102, 402, '2026-12-16', 'Present'),
(603, 103, 403, '2026-12-16', 'Absent'),
(604, 104, 404, '2026-12-16', 'Present'),
(605, 105, 405, '2026-12-16', 'Absent');
GO

INSERT INTO Assessment_Scores VALUES
(701, 101, 401, '2026-12-17', 'Quiz', 85),
(702, 102, 402, '2026-12-17', 'Assignment', 90),
(703, 103, 403, '2026-12-17', 'Practical', 78),
(704, 104, 404, '2026-12-17', 'Quiz', 95),
(705, 105, 405, '2026-12-17', 'Assignment', 82);
GO

SELECT 'Learners' AS TableName, COUNT(*) AS TotalRecords FROM Learners
UNION ALL
SELECT 'Courses', COUNT(*) FROM Courses
UNION ALL
SELECT 'Trainers', COUNT(*) FROM Trainers
UNION ALL
SELECT 'Batches', COUNT(*) FROM Batches
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM Enrollments
UNION ALL
SELECT 'Attendance', COUNT(*) FROM Attendance
UNION ALL
SELECT 'Assessment_Scores', COUNT(*) FROM Assessment_Scores;

SELECT * FROM Learners;
SELECT * FROM Courses;
SELECT * FROM Trainers;
SELECT * FROM Batches;
SELECT * FROM Enrollments;
SELECT * FROM Attendance;
SELECT * FROM Assessment_Scores;