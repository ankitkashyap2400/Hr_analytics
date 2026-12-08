-- creating table 
CREATE TABLE employees (
    Age INT,
    Attrition VARCHAR(10),
    BusinessTravel VARCHAR(50),
    DailyRate INT,
    Department VARCHAR(100),
    DistanceFromHome INT,
    Education INT,
    EducationField VARCHAR(100),
    EmployeeCount INT,
    EmployeeNumber INT PRIMARY KEY,
    EnvironmentSatisfaction INT,
    Gender VARCHAR(20),
    HourlyRate INT,
    JobInvolvement INT,
    JobLevel INT,
    JobRole VARCHAR(100),
    JobSatisfaction INT,
    MaritalStatus VARCHAR(50),
    MonthlyIncome INT,
    MonthlyRate INT,
    NumCompaniesWorked INT,
    Over18 VARCHAR(5),
    OverTime VARCHAR(5),
    PercentSalaryHike INT,
    PerformanceRating INT,
    RelationshipSatisfaction INT,
    StandardHours INT,
    StockOptionLevel INT,
    TotalWorkingYears INT,
    TrainingTimesLastYear INT,
    WorkLifeBalance INT,
    YearsAtCompany INT,
    YearsInCurrentRole INT,
    YearsSinceLastPromotion INT,
    YearsWithCurrManager INT
);


--Aanlysing the data
select * from employees;

-- Attrition count
SELECT Attrition, COUNT(*)
FROM employees
GROUP BY Attrition;

-- Average salary by department
SELECT Department, AVG(MonthlyIncome)
FROM employees
GROUP BY Department;

-- Average age by gender
SELECT Gender, AVG(Age)
FROM employees
GROUP BY Gender;

-- Employees working overtime
SELECT *
FROM employees
WHERE OverTime = 'Yes';


-- 1. Display all employees
SELECT * FROM employees;

-- 2. Display first 10 employees
SELECT * FROM employees LIMIT 10;

-- 3. Count total employees
SELECT COUNT(*) FROM employees;

-- 4. Find unique departments
SELECT DISTINCT Department FROM employees;

-- 5. Count employees by department
SELECT Department, COUNT(*)
FROM employees
GROUP BY Department;

-- 6. Count employees by gender
SELECT Gender, COUNT(*)
FROM employees
GROUP BY Gender;

-- 7. Count employees by attrition
SELECT Attrition, COUNT(*)
FROM employees
GROUP BY Attrition;

-- 8. Find employees who left the company
SELECT *
FROM employees
WHERE Attrition = 'Yes';

-- 9. Find employees earning more than 10000
SELECT *
FROM employees
WHERE MonthlyIncome > 10000;

-- 10. Find employees older than 35
SELECT *
FROM employees
WHERE Age > 35;

-- 11. Find average employee salary
SELECT AVG(MonthlyIncome) AS average_salary
FROM employees;

-- 12. Find highest salary
SELECT MAX(MonthlyIncome) AS highest_salary
FROM employees;

-- 13. Find lowest salary
SELECT MIN(MonthlyIncome) AS lowest_salary
FROM employees;

-- 14. Average salary by department
SELECT Department, AVG(MonthlyIncome) AS avg_salary
FROM employees
GROUP BY Department;

-- 15. Department-wise employee count
SELECT Department, COUNT(*) AS total_employees
FROM employees
GROUP BY Department
ORDER BY total_employees DESC;

-- 16. Find employees working overtime
SELECT *
FROM employees
WHERE OverTime = 'Yes';

-- 17. Count employees working overtime
SELECT OverTime, COUNT(*)
FROM employees
GROUP BY OverTime;

-- 18. Average age by department
SELECT Department, AVG(Age) AS avg_age
FROM employees
GROUP BY Department;

-- 19. Find employees with more than 10 years of experience
SELECT *
FROM employees
WHERE TotalWorkingYears > 10;

-- 20. Find employees who received a salary hike above 15%
SELECT *
FROM employees
WHERE PercentSalaryHike > 15;

-- 21. Attrition by department
SELECT Department, COUNT(*) AS employees_left
FROM employees
WHERE Attrition = 'Yes'
GROUP BY Department;

-- 22. Attrition rate by department
SELECT
    Department,
    COUNT(*) AS total_employees,
    SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END) AS employees_left,
    ROUND(
        100.0 * SUM(CASE WHEN Attrition = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS attrition_rate
FROM employees
GROUP BY Department;

-- 23. Average salary by job role
SELECT JobRole, AVG(MonthlyIncome) AS avg_salary
FROM employees
GROUP BY JobRole
ORDER BY avg_salary DESC;

-- 24. Find employees who left and worked overtime
SELECT *
FROM employees
WHERE Attrition = 'Yes'
AND OverTime = 'Yes';

-- 25. Find the top 10 highest-paid employees


SELECT EmployeeNumber, Age, Department, JobRole, MonthlyIncome
FROM employees
ORDER BY MonthlyIncome DESC
LIMIT 10;


-- 
-- Rank 1: Display all records
SELECT * FROM employees;


-- Rank 2: Display first 10 records
SELECT * FROM employees LIMIT 10;


-- Rank 3: Count total employees
SELECT COUNT(*) FROM employees;


-- Rank 4: Find unique departments
SELECT DISTINCT department FROM employees;


-- Rank 5: Find employees older than 35
SELECT * FROM employees WHERE age > 35;


-- Rank 6: Find employees earning more than 10000
SELECT * FROM employees WHERE monthlyincome > 10000;


-- Rank 7: Sort employees by salary (highest first)
SELECT * FROM employees ORDER BY monthlyincome DESC;


-- Rank 8: Find employees who left the company
SELECT * FROM employees WHERE attrition = 'Yes';


-- Rank 9: Count employees by department
SELECT department, COUNT(*)
FROM employees
GROUP BY department;


-- Rank 10: Average salary by department
SELECT department, AVG(monthlyincome)
FROM employees
GROUP BY department;


-- Rank 11: Find highest salary in each department
SELECT department, MAX(monthlyincome)
FROM employees
GROUP BY department;


-- Rank 12: Count employees by job role
SELECT jobrole, COUNT(*)
FROM employees
GROUP BY jobrole;


-- Rank 13: Find average age by gender
SELECT gender, ROUND(AVG(age), 2)
FROM employees
GROUP BY gender;


-- Rank 14: Find departments with more than 100 employees
SELECT department, COUNT(*) AS total
FROM employees
GROUP BY department
HAVING COUNT(*) > 100;
-- Rank 15: Calculate overall attrition rate
SELECT
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE attrition = 'Yes') / COUNT(*),
        2
    ) AS attrition_rate
FROM employees;





-- Rank 16: Calculate attrition rate by department
SELECT
    department,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE attrition = 'Yes') / COUNT(*),
        2
    ) AS attrition_rate
FROM employees
GROUP BY department;


-- Rank 17: Find employees earning above company average
SELECT *
FROM employees
WHERE monthlyincome > (
    SELECT AVG(monthlyincome) FROM employees
);


-- Rank 18: Find the second-highest salary
SELECT MAX(monthlyincome)
FROM employees
WHERE monthlyincome < (
    SELECT MAX(monthlyincome) FROM employees
);


-- Rank 19: Find employees with more than 10 years of experience
SELECT *
FROM employees
WHERE totalworkingyears > 10;


-- Rank 20: Find attrition count by overtime status
SELECT overtime, COUNT(*)
FROM employees
WHERE attrition = 'Yes'
GROUP BY overtime;


-- Rank 21: Find the top 3 highest-paid employees in each department
SELECT *
FROM (
    SELECT
        employeenumber,
        department,
        monthlyincome,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY monthlyincome DESC
        ) AS salary_rank
    FROM employees
) ranked
WHERE salary_rank <= 3;


-- Rank 22: Rank employees by salary
SELECT
    employeenumber,
    department,
    monthlyincome,
    RANK() OVER (
        ORDER BY monthlyincome DESC
    ) AS salary_rank
FROM employees;


-- Rank 23: Find average salary by job role and department
SELECT
    department,
    jobrole,
    ROUND(AVG(monthlyincome), 2) AS avg_salary
FROM employees
GROUP BY department, jobrole
ORDER BY department, avg_salary DESC;


-- Rank 24: Compare each employee's salary with department average
SELECT
    employeenumber,
    department,
    monthlyincome,
    ROUND(
        AVG(monthlyincome) OVER (PARTITION BY department), 2
    ) AS department_avg_salary
FROM employees;


-- Rank 25: Identify attrition percentage by job role
SELECT
    jobrole,
    COUNT(*) AS total_employees,
    COUNT(*) FILTER (WHERE attrition = 'Yes') AS employees_left,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE attrition = 'Yes') / COUNT(*),
        2
    ) AS attrition_percentage




FROM employees
GROUP BY jobrole
ORDER BY attrition_percentage DESC;

-- Rank 1: Employees earning above their department's average salary
SELECT *
FROM employees e
WHERE monthlyincome > (
    SELECT AVG(monthlyincome)
    FROM employees
    WHERE department = e.department
);


-- Rank 2: Find the third-highest distinct salary
SELECT DISTINCT monthlyincome
FROM employees
ORDER BY monthlyincome DESC
OFFSET 2 LIMIT 1;


-- Rank 3: Employees who have worked longer than their department's average tenure
SELECT *
FROM employees e
WHERE yearsatcompany > (
    SELECT AVG(yearsatcompany)
    FROM employees
    WHERE department = e.department
);


-- Rank 4: Find employees with the highest salary in each department
SELECT *
FROM employees e
WHERE monthlyincome = (
    SELECT MAX(monthlyincome)
    FROM employees
    WHERE department = e.department
);


-- Rank 5: Find employees whose salary is above the company average
-- but below their department's maximum salary
SELECT *
FROM employees e
WHERE monthlyincome > (
    SELECT AVG(monthlyincome) FROM employees
)AND monthlyincome < (
    SELECT MAX(monthlyincome)
    FROM employees
 WHERE department = e.department);
