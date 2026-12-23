-- Q1
SELECT * FROM Course WHERE Fee > (SELECT AVG(Fee) FROM Course);

-- Q2
SELECT * FROM Learner WHERE Age = (SELECT MAX(Age) FROM Learner);

-- Q3
SELECT * FROM Assessment_Score WHERE Score > (SELECT AVG(Score) FROM Assessment_Score);

-- Q4
SELECT * FROM Learner WHERE Learner_ID IN (SELECT Learner_ID FROM Enrollment);

-- Q5
SELECT * FROM Course WHERE Course_ID IN (SELECT Course_ID FROM Enrollment);

-- Q6
SELECT * FROM Learner WHERE Learner_ID NOT IN (SELECT Learner_ID FROM Enrollment WHERE Learner_ID IS NOT NULL);

-- Q7
SELECT * FROM Learner L WHERE EXISTS (SELECT 1 FROM Enrollment E WHERE E.Learner_ID = L.Learner_ID);

-- Q8
SELECT * FROM Course C WHERE NOT EXISTS (SELECT 1 FROM Enrollment E WHERE E.Course_ID = C.Course_ID);

-- Q9
SELECT * FROM Course WHERE Fee > ANY (SELECT Fee FROM Course);

-- Q10
SELECT * FROM Course WHERE Fee > ALL (SELECT Fee FROM Course WHERE Course_ID <> (SELECT Course_ID FROM Course WHERE Fee = (SELECT MAX(Fee) FROM Course)));

-- Q11
SELECT * FROM Learner WHERE Learner_ID IN (SELECT Learner_ID FROM Enrollment WHERE Course_ID IN (SELECT Course_ID FROM Course WHERE Fee = (SELECT MAX(Fee) FROM Course)));

-- Q12
SELECT Course_ID, (SELECT MAX(A.Score) FROM Assessment_Score A WHERE A.Course_ID = C.Course_ID) AS Highest_Score FROM Course C;

-- Q13
SELECT * FROM Learner L WHERE (SELECT COUNT(*) FROM Attendance A WHERE A.Learner_ID = L.Learner_ID) > (SELECT AVG(CAST(Cnt AS FLOAT)) FROM (SELECT COUNT(*) AS Cnt FROM Attendance GROUP BY Learner_ID) X);

-- Q14
SELECT C.Course_Name, D.Enrollment_Count FROM Course C JOIN (SELECT Course_ID, COUNT(*) AS Enrollment_Count FROM Enrollment GROUP BY Course_ID) D ON C.Course_ID = D.Course_ID;

-- Q15
WITH TrainerCounts AS (SELECT T.Trainer_ID, T.Trainer_Name, COUNT(B.Batch_ID) AS Batch_Count FROM Trainer T LEFT JOIN Batch B ON T.Trainer_ID = B.Trainer_ID GROUP BY T.Trainer_ID, T.Trainer_Name) SELECT * FROM TrainerCounts WHERE Batch_Count > (SELECT AVG(CAST(Batch_Count AS FLOAT)) FROM TrainerCounts);