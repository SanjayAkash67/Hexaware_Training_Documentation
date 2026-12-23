USE TMS_TASK_DAY_1_TO_7;
GO

SELECT
    L.Learner_Name,
    E.Enrollment_ID,
    E.Enrollment_Date
FROM Learner L
INNER JOIN Enrollment E
    ON L.Learner_ID = E.Learner_ID;

SELECT
    C.Course_Name,
    COUNT(E.Enrollment_ID) AS Total_Enrollments
FROM Course C
INNER JOIN Enrollment E
    ON C.Course_ID = E.Course_ID
GROUP BY C.Course_Name;

SELECT
    B.Batch_Name,
    T.Trainer_Name
FROM Batch B, Trainer T
WHERE B.Trainer_ID = T.Trainer_ID;

SELECT
    B1.Batch_Name AS Batch_1,
    B2.Batch_Name AS Batch_2,
    B1.Course_ID
FROM Batch B1
INNER JOIN Batch B2
    ON B1.Course_ID = B2.Course_ID
WHERE B1.Batch_ID < B2.Batch_ID;

SELECT
    Course_ID,
    Course_Name,
    Fee
FROM Course
WHERE Fee > (
    SELECT AVG(Fee)
    FROM Course
);

SELECT *
FROM Learner
WHERE Learner_ID IN (
    SELECT Learner_ID
    FROM Enrollment
);

SELECT *
FROM Learner L
WHERE NOT EXISTS (
    SELECT 1
    FROM Enrollment E
    WHERE E.Learner_ID = L.Learner_ID
);

SELECT
    L.Learner_Name,
    A.Score
FROM Learner L
INNER JOIN Assessment_Score A
    ON L.Learner_ID = A.Learner_ID
WHERE A.Score > (
    SELECT AVG(Score)
    FROM Assessment_Score
);

SELECT *
FROM Course
WHERE Course_ID IN (
    SELECT Course_ID
    FROM Course
    WHERE Fee = (
        SELECT MAX(Fee)
        FROM Course
    )
);