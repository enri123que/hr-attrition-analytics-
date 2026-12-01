-- VIEW DATA

SELECT * FROM HR_Analytics;

-- CREATE COLUMN <AGE GROUP>

ALTER TABLE HR_Analytics
	ADD AgeGroup VARCHAR(30);

-- SET AGE GROUP

UPDATE HR_Analytics
SET AgeGroup = CASE 
    WHEN Age IS NULL THEN 'Unknown'
    WHEN Age < 18 THEN 'Under 18'
    WHEN Age BETWEEN 18 AND 25 THEN '18-25'
    WHEN Age BETWEEN 25 AND 35 THEN '26-35'
    WHEN Age BETWEEN 35 AND 45 THEN '36-45'
    WHEN Age BETWEEN 45 AND 55 THEN '46-55'
    ELSE '55+'
END;

-- CREATE COLUMN EXPERIENCED LEVEL

ALTER TABLE HR_Analytics
	ADD ExperienceLevel VARCHAR(30);

-- SET ExperienceLevel

UPDATE HR_Analytics
    SET ExperienceLevel = CASE
        WHEN TotalWorkingYears < 1 THEN 'Fresher'
        WHEN TotalWorkingYears BETWEEN 1 AND 2 THEN 'Beginner'
        WHEN TotalWorkingYears BETWEEN 3 AND 5 THEN 'Mid Level'
        WHEN TotalWorkingYears BETWEEN 6 AND 10 THEN 'Senior Level'
        ELSE 'Experienced'
    END;

-- CREATE COLUMN TENURE LEVEL
ALTER TABLE HR_Analytics
	ADD Tenure VARCHAR(30);

-- SET ExperienceLevel
UPDATE HR_Analytics
    SET TenureAtCompany = CASE
        WHEN YearsAtCompany < 1 THEN 'New Hier'
        WHEN YearsAtCompany = 1 THEN '1'
        WHEN YearsAtCompany = 2 THEN '2'
        WHEN YearsAtCompany = 3 THEN '3'
        WHEN YearsAtCompany = 4 THEN '4'
        WHEN YearsAtCompany = 5 THEN '5'
        WHEN YearsAtCompany BETWEEN 6 AND 8 THEN '6 to 8'
        WHEN YearsAtCompany BETWEEN 9 AND 10 THEN '9 to 10'
        WHEN YearsAtCompany BETWEEN 11 AND 20 THEN '11 to 20'
        ELSE '20+'
    END;



-- CREATE COLUMN <SalaryBand>
ALTER TABLE HR_Analytics
	ADD SalaryBand VARCHAR(30);
-- SET SalaryBand
UPDATE HR_Analytics
    SET SalaryBand = CASE
        WHEN MonthlyIncome < 3000 THEN 'Below 3K'
        WHEN MonthlyIncome BETWEEN 3000 AND 5000 THEN '3K - 5K'
        WHEN MonthlyIncome BETWEEN 5000 AND 8000 THEN '5K - 8K'
        WHEN MonthlyIncome BETWEEN 8000 AND 10000 THEN '8K - 10K'
        ELSE 'Above 10K'
    END;

-- Update <BusinessTravel> COLUMN
UPDATE HR_Analytics
SET BusinessTravel = 
    CASE 
        WHEN BusinessTravel = 'Not_Travel' THEN 'No'
        WHEN BusinessTravel = 'Travel_Frequently' THEN 'Frequent'
        WHEN BusinessTravel IN ('Travel_Rarely', 'TravelRarely') THEN 'Rare'
        ELSE BusinessTravel -- Keeps any other existing values unchanged
    END;

-- CHECK FOR DUPLICATE
SELECT EmpID, COUNT(EmpID) AS ROW_COUNT
    FROM HR_Analytics
    GROUP BY EmpID
    HAVING COUNT(EmpID) > 1;


-- DELETE DUPLICATE

WITH NEW_TABLE AS(
    SELECT *, ROW_NUMBER() 
        OVER(
            PARTITION BY EMPID 
            ORDER BY YearsWithCurrManager DESC
        ) AS ROW_NUM 
    FROM HR_Analytics
    WHERE EMPID IN(
        SELECT EMPID 
        FROM HR_Analytics
        GROUP BY EmpID)
)
DELETE FROM NEW_TABLE
    WHERE ROW_NUM > 1;

-- VERIFY DUPLICATES
SELECT EmpID, COUNT(EmpID) AS ROW_COUNT
    FROM HR_Analytics
    GROUP BY EmpID
    HAVING COUNT(EmpID) > 1;


-- Drop Unnessary Column
ALTER TABLE HR_Analytics
DROP COLUMN EmployeeNumber,
           MonthlyRate,
           Over18,
           StandardHours;

SELECT * FROM  HR_Analytics;

USE HR_Attrition_Analytics;

SELECT COLUMN_NAME, DATA_TYPE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'HR_Analytics';


SELECT TenureAtCompany, YearsAtCompany FROM HR_Analytics;

UPDATE HR_Analytics
SET Attrition = CASE    
    WHEN Attrition = 'Yes' THEN 'LEFT'
    WHEN Attrition = 'No' THEN 'STAYED'
    ELSE Attrition
END;

SELECT COUNT(EMPID) FROM HR_Analytics WHERE MartialStatus= 'Single'  and Attrition = 'LEFT' 
UNION
SELECT COUNT(EMPID) FROM HR_Analytics WHERE MartialStatus= 'Single' ;
