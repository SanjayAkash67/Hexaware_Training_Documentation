
-- ==========================================
-- 1. CREATE DATABASE
-- ==========================================

CREATE DATABASE TMS_FEE;
GO

USE TMS_FEE;
GO

-- ==========================================
-- 2. CREATE TABLE
-- ==========================================

CREATE TABLE Course (
    Course_ID INT PRIMARY KEY,
    Course_Name VARCHAR(50),
    Fee DECIMAL(10,2)
);

-- ==========================================
-- 3. INSERT SAMPLE DATA
-- ==========================================

INSERT INTO Course VALUES
(101, 'Python', 5000),
(102, 'SQL', 4000),
(103, 'Java', 7000),
(104, 'MongoDB', 3000),
(105, 'Data Science', 10000),
(106, 'Power BI', 6000),
(107, 'C Programming', 4000),
(108, 'AWS', 12000);

-- ==========================================
-- 4. DISPLAY ALL COURSES
-- ==========================================

SELECT * FROM Course;

-- ==========================================
-- 5. SELF JOIN - GREATER THAN
-- ==========================================

SELECT
    A.Course_Name AS Course_1,
    A.Fee AS Fee_1,
    B.Course_Name AS Course_2,
    B.Fee AS Fee_2
FROM Course A
JOIN Course B ON A.Fee > B.Fee;

-- ==========================================
-- 6. SELF JOIN - LESS THAN
-- ==========================================

SELECT
    A.Course_Name AS Course_1,
    A.Fee AS Fee_1,
    B.Course_Name AS Course_2,
    B.Fee AS Fee_2
FROM Course A
JOIN Course B ON A.Fee < B.Fee;

-- ==========================================
-- 7. SELF JOIN - EQUAL FEES
-- ==========================================

SELECT
    A.Course_Name AS Course_1,
    A.Fee AS Fee_1,
    B.Course_Name AS Course_2,
    B.Fee AS Fee_2
FROM Course A
JOIN Course B
ON A.Fee = B.Fee
AND A.Course_ID < B.Course_ID;

-- ==========================================
-- 8. SELF JOIN - FEE DIFFERENCE
-- ==========================================

SELECT
    A.Course_Name AS Course_1,
    A.Fee AS Fee_1,
    B.Course_Name AS Course_2,
    B.Fee AS Fee_2,
    A.Fee - B.Fee AS Fee_Difference
FROM Course A
JOIN Course B ON A.Fee > B.Fee;

-- ==========================================
-- 9. SUBQUERY - GREATER THAN AVERAGE
-- ==========================================

SELECT Course_Name, Fee
FROM Course
WHERE Fee > (SELECT AVG(Fee) FROM Course);

-- ==========================================
-- 10. SUBQUERY - LESS THAN AVERAGE
-- ==========================================

SELECT Course_Name, Fee
FROM Course
WHERE Fee < (SELECT AVG(Fee) FROM Course);

-- ==========================================
-- 11. SUBQUERY - HIGHEST FEE
-- ==========================================

SELECT Course_Name, Fee
FROM Course
WHERE Fee = (SELECT MAX(Fee) FROM Course);

-- ==========================================
-- 12. SUBQUERY - LOWEST FEE
-- ==========================================

SELECT Course_Name, Fee
FROM Course
WHERE Fee = (SELECT MIN(Fee) FROM Course);

-- ==========================================
-- 13. ANY - GREATER THAN ANY COURSE
-- ==========================================

SELECT Course_Name, Fee
FROM Course
WHERE Fee > ANY (SELECT Fee FROM Course);

-- ==========================================
-- 14. ALL - GREATER THAN ALL OTHER COURSES
-- ==========================================

SELECT Course_Name, Fee
FROM Course
WHERE Fee > ALL (
    SELECT Fee
    FROM Course B
    WHERE B.Course_ID <> Course.Course_ID
);

-- ==========================================
-- 15. ALL - LESS THAN ALL OTHER COURSES
-- ==========================================

SELECT Course_Name, Fee
FROM Course
WHERE Fee < ALL (
    SELECT Fee
    FROM Course B
    WHERE B.Course_ID <> Course.Course_ID
);

-- ==========================================
-- 16. ORDER BY - ASCENDING
-- ==========================================

SELECT Course_Name, Fee
FROM Course
ORDER BY Fee ASC;

-- ==========================================
-- 17. ORDER BY - DESCENDING
-- ==========================================

SELECT Course_Name, Fee
FROM Course
ORDER BY Fee DESC;

-- ==========================================
-- 18. SELF JOIN - COMPARE EACH COURSE
-- ==========================================

SELECT
    A.Course_Name AS Course_1,
    A.Fee AS Course_1_Fee,
    B.Course_Name AS Course_2,
    B.Fee AS Course_2_Fee,
    CASE
        WHEN A.Fee > B.Fee THEN 'Course 1 is Costlier'
        WHEN A.Fee < B.Fee THEN 'Course 2 is Costlier'
        ELSE 'Both Fees are Equal'
    END AS Comparison_Result
FROM Course A
JOIN Course B ON A.Course_ID < B.Course_ID;

-- ==========================================
-- END OF PRACTICE
-- ==========================================



-- SELF JOIN: Compare every course with every other course

SELECT
    C1.Course_Name AS First_Course,
    C2.Course_Name AS Second_Course,
    C1.Fee AS First_Fee,
    C2.Fee AS Second_Fee
FROM Course C1
JOIN Course C2
    ON C1.Course_ID <> C2.Course_ID
WHERE C1.Fee > C2.Fee;
