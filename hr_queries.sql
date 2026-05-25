CREATE DATABASE hr_db;
USE hr_db;
SELECT * From hr_cleaned;
#overall attrition rate
SELECT COUNT(*) AS TOTAL_Employees,SUM(Attrition),Sum(Attrition)/Count(*)*100,2
from hr_cleaned;
#attrition by department 
 SELECT Department,
    COUNT(*) AS Total,
    SUM(Attrition) AS Left_Count,
    ROUND(SUM(Attrition)/COUNT(*)*100, 2) 
    AS Attrition_Rate
FROM hr_cleaned
GROUP BY Department
ORDER BY Attrition_Rate DESC;

Query 3: Attrition by Job Role
SELECT JobRole,
    COUNT(*) AS Total,
    SUM(Attrition) AS Left_Count,
    ROUND(SUM(Attrition)/COUNT(*)*100, 2) 
    AS Attrition_Rate
FROM hr_cleaned
GROUP BY JobRole
ORDER BY Attrition_Rate DESC;
-- Query 4: Average Salary of Employees 
-- Who Left vs Stayed
SELECT Attrition,
    ROUND(AVG(MonthlyIncome), 2) AS Avg_Salary,
    ROUND(AVG(Age), 1) AS Avg_Age,
    ROUND(AVG(YearsAtCompany), 1) AS Avg_Experience
FROM hr_cleaned
GROUP BY Attrition;

-- Query 5: Overtime Impact on Attrition
SELECT OverTime,
    COUNT(*) AS Total,
    SUM(Attrition) AS Left_Count,
    ROUND(SUM(Attrition)/COUNT(*)*100, 2) 
    AS Attrition_Rate
FROM hr_cleaned
GROUP BY OverTime
ORDER BY Attrition_Rate DESC;