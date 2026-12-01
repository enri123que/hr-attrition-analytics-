SELECT 'Age Group' AS SEGMENT, AgeGroup AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY AgeGroup
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION OVER TIME

SELECT 'Overtime' AS SEGMENT, Overtime AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY Overtime
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION ROLE

SELECT 'Role' AS SEGMENT, Designation AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY Designation
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20
 
UNION -- UNION EXPERIENCE LEVEL

SELECT 'Experience' AS SEGMENT, ExperienceLevel AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY ExperienceLevel
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION TENURE

SELECT 'Tenure' AS SEGMENT, TenureAtCompany AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY TenureAtCompany
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION INCOME

SELECT 'Monthly Income' AS SEGMENT, SalaryBand AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY SalaryBand
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION MARITAL S

SELECT 'Marital Status' AS SEGMENT, MartialStatus AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY MartialStatus
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20


UNION -- UNION EDUCATION FIELD

SELECT 'Education Field' AS SEGMENT, EducationField AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY EducationField
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION JOB INV

SELECT 'Job Involvement' AS SEGMENT, CONCAT('Score ', JobInvolvement) AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY JobInvolvement
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION WORK-LIFE BALANCE

SELECT 'Work-life Balance' AS SEGMENT, CONCAT('Score ', WorkLifeBalance) AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY WorkLifeBalance
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION EMP SATISFACTION

SELECT 'Employement Satisfaction' AS SEGMENT, CONCAT('Score ', EmployementSatisfaction) AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY EmployementSatisfaction
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

UNION -- UNION JOB LEVEL

SELECT 'Job Level' AS SEGMENT, CONCAT('Lvl ', Job_Level) AS SEGMENT_VALUE,
    COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
    COUNT(EmpID) AS Total_Employees,
    ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
FROM HR_Analytics GROUP BY Job_Level
HAVING 100.0 * SUM(CASE WHEN Attrition = 'LEFT' THEN 1 ELSE 0 END) / COUNT(*) > 25 AND COUNT(EmpID) >= 20

ORDER BY Attrition_Rate DESC ;






SELECT * FROM HR_Analytics;