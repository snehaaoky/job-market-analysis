show databases;
use project_job_market_analysis;
show tables;
select * from Market;
describe Market;

-- 2. States with Most Number of Jobs
SELECT Job_Location,
       COUNT(*) AS Total_Jobs
FROM Market
GROUP BY Job_Location
ORDER BY Total_Jobs DESC;

-- 3. Average Minimal and Maximal Salaries in Different States
SELECT Job_Location,
       ROUND(AVG(Lower_Salary),2) AS Avg_Min_Salary,
       ROUND(AVG(Upper_Salary),2) AS Avg_Max_Salary
FROM Market
GROUP BY Job_Location
ORDER BY Job_Location;

-- 4. Average Salary in Different States
SELECT Job_Location,
       ROUND(AVG(Avg_SalaryK),2) AS Average_Salary_K
FROM Market
GROUP BY Job_Location
ORDER BY Average_Salary_K DESC;

-- 5.  Top 5 Industries with Maximum Number of Data Science Related Job Postings
SELECT Industry,
       COUNT(*) AS Total_Postings
FROM Market
WHERE Job_Title LIKE '%Data%'
GROUP BY Industry
ORDER BY Total_Postings DESC
LIMIT 5;

-- 6. Companies with Maximum Number of Job Openings
SELECT Company_Name,
       COUNT(*) AS Total_Openings
FROM Market
GROUP BY Company_Name
ORDER BY Total_Openings DESC;

-- 7. Job Titles with Most Number of Jobs
SELECT Job_Title,
       COUNT(*) AS Total_Jobs
FROM Market
GROUP BY Job_Title
ORDER BY Total_Jobs DESC;

-- 8. Salary of Job Titles with Most Number of Jobs
-- To avoid decimal points (ROUND is used)
SELECT Job_Title,
       COUNT(*) AS Total_Jobs,
       ROUND(AVG(Lower_Salary),2) AS Avg_Lower_Salary,
       ROUND(AVG(Upper_Salary),2) AS Avg_Upper_Salary,
       ROUND(AVG(Avg_SalaryK),2) AS Average_Salary_K
FROM Market
GROUP BY Job_Title
ORDER BY Total_Jobs DESC;

-- 9. Skills Required by Companies for Each Job Title
SELECT
    Company_Name,Job_Title,Python,spark,aws,excel,sql_,sas,keras,
    pytorch,scikit,tensor,hadoop,tableau,bi,flink,mongo,google_an
FROM Market
ORDER BY Company_Name, Job_Title;

-- 10. Relation between Average Salary and Education
SELECT Degree,
    AVG(Avg_SalaryK) AS Average_Salary_K
FROM Market
GROUP BY Degree;

