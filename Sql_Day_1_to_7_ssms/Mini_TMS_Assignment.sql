CREATE DATABASE TMS_PracticeDB;
GO

USE TMS_PracticeDB;
GO

CREATE TABLE Learner
(
    Learner_ID INT PRIMARY KEY,
    Learner_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Age INT CHECK (Age > 18),
    City VARCHAR(50)
);
GO

INSERT INTO Learner
(Learner_ID, Learner_Name, Email, Age, City)
VALUES
(1, 'Arun', 'arun@gmail.com', 24, 'Jodhpur'),
(2, 'Priya', 'priya@gmail.com', 28, 'Chennai'),
(3, 'Amit', 'amit@gmail.com', 30, 'Jodhpur'),
(4, 'Sneha', 'sneha@gmail.com', 22, 'Bangalore'),
(5, 'Rahul', 'rahul@gmail.com', 26, 'Mumbai');


SELECT * FROM Learner;


SELECT Learner_Name, City
FROM Learner;


SELECT *
FROM Learner
WHERE City = 'Jodhpur';


SELECT *
FROM Learner
WHERE Age > 25;

SELECT *
FROM Learner
WHERE Learner_Name LIKE 'A%';


UPDATE Learner
SET City = 'Coimbatore'
WHERE Learner_ID = 1;

UPDATE Learner
SET Age = 27
WHERE Learner_ID = 2;

DELETE FROM Learner
WHERE Learner_ID = 5;

SELECT * FROM Learner;

SELECT DB_NAME() AS CurrentDatabase;

