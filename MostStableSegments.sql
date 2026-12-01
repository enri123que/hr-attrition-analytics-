WITH 
Age_attrition AS ( 
    SELECT TOP 10 'Age' AS SEGMENT, AgeGroup AS SEGMENT_VALUE,
        COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
        COUNT(EmpID) AS Total_Employees,
        ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
    FROM HR_Analytics GROUP BY AgeGroup HAVING COUNT(EmpID) >= 20 
        AND ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) < 10
    ORDER BY Attrition_Rate ASC 
),

-- LOWEST BY ROLE
Role_attrition AS(
    SELECT TOP 10 'Role' AS SEGMENT, Designation AS SEGMENT_VALUE,
        COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
        COUNT(EmpID) AS Total_Employees,
        ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
    FROM HR_Analytics GROUP BY Designation HAVING COUNT(EmpID) >= 20 
        AND ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) < 10
    ORDER BY Attrition_Rate ASC
), 

-- LOWEST BY JOB LEVEL
JobLevel_attrition AS(
    SELECT TOP 10 'Job Level' AS SEGMENT, CONCAT('Lvl ', Job_Level) AS SEGMENT_VALUE,
        COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
        COUNT(EmpID) AS Total_Employees,
        ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
    FROM HR_Analytics GROUP BY Job_Level HAVING COUNT(EmpID) >= 20
        AND ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) < 10
    ORDER BY Attrition_Rate ASC
),

-- BY BUSINESS TRAVEL
BusinessTravel_attrition AS(
    SELECT TOP 10 'Business Travel' AS SEGMENT, CONCAT(BusinessTravel, ' Travel') AS SEGMENT_VALUE,
        COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
        COUNT(EmpID) AS Total_Employees,
        ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
    FROM HR_Analytics GROUP BY BusinessTravel HAVING COUNT(EmpID) >= 20
        AND ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) < 10
    ORDER BY Attrition_Rate ASC
),

-- BY TENURE
Role_attrition AS(
    SELECT TOP 10 'Role' AS SEGMENT, Designation AS SEGMENT_VALUE,
        COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) AS Employees_Left,
        COUNT(EmpID) AS Total_Employees,
        ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) AS Attrition_Rate
    FROM HR_Analytics GROUP BY Designation HAVING COUNT(EmpID) >= 20 
        AND ROUND(100.0 * COUNT(CASE WHEN Attrition = 'LEFT' THEN EmpID END) / COUNT(EmpID), 2) < 10
    ORDER BY Attrition_Rate ASC
)

SELECT * FROM Age_attrition 
UNION
SELECT * FROM Role_attrition 
UNION
SELECT * FROM JobLevel_attrition
UNION
SELECT * FROM BusinessTravel_attrition;

--ORDER BY attrition_rate;


