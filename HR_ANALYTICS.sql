CREATE DATABASE HR_Analytics;
USE HR_Analytics;

CREATE TABLE Employees (
    Employee_ID VARCHAR(12) PRIMARY KEY,
    Gender VARCHAR(10),
    Age INT,
    Department VARCHAR(30),
    Job_Role VARCHAR(50),
    Education VARCHAR(30),
    Monthly_Income DECIMAL(10,2),
    Years_At_Company INT,
    Job_Satisfaction TINYINT,
    OverTime VARCHAR(3),
    Attrition VARCHAR(3),
    Joining_Date DATE,
    Performance_Rating TINYINT,
    Work_Life_Balance TINYINT,
    Business_Travel VARCHAR(25),
    Age_group varchar(50),
    Salary_band varchar(50),
    Tenure_group varchar(50)
);

SELECT COUNT(*) AS Total_Employees FROM Employees;
SELECT * FROM Employees LIMIT 10;
DESCRIBE hr_employees ;
SELECT COUNT(*) AS Total_Employees FROM Employees;
SELECT
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM Employees;
SELECT
    Department,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM Employees
GROUP BY Department
ORDER BY Attrition_Count DESC;
SELECT
    Gender,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM Employees
GROUP BY Gender;
SELECT
    Age_Group,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM Employees
GROUP BY Age_Group
ORDER BY Attrition_Count DESC;
SELECT
    OverTime,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM Employees
GROUP BY OverTime;
SELECT
    Salary_Band,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM Employees
GROUP BY Salary_Band
ORDER BY Attrition_Rate DESC;
SELECT
    Tenure_Group,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM Employees
GROUP BY Tenure_Group
ORDER BY Attrition_Rate DESC;
SELECT
    Job_Satisfaction,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM Employees
GROUP BY Job_Satisfaction
ORDER BY Job_Satisfaction;
SELECT
    Department,
    ROUND(AVG(Monthly_Income), 2) AS Average_Salary
FROM Employees
GROUP BY Department
ORDER BY Average_Salary DESC;
SELECT
    Job_Role,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM Employees
GROUP BY Job_Role
ORDER BY Attrition_Rate DESC;
SELECT
    Performance_Rating,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count
FROM Employees
GROUP BY Performance_Rating
ORDER BY Performance_Rating;
SELECT
    Business_Travel,
    COUNT(*) AS Total_Employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS Attrition_Count,
    ROUND(
        SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2
    ) AS Attrition_Rate
FROM Employees
GROUP BY Business_Travel
ORDER BY Attrition_Rate DESC;