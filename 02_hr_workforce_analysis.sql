-- HR Analytics Project | Workforce and Performance Analysis
-- Database: MySQL
-- Database: HR_Analytics
-- Main cleaned table: hr_cleaned
-- All percentages are calculated from the records in each group.

USE HR_Analytics;

-- 1. Overall workforce and performance KPIs
SELECT
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage,
    SUM(Awards_Won = 1) AS award_won_count,
    ROUND(100.0 * SUM(Awards_Won = 1) / NULLIF(COUNT(*), 0), 2) AS award_won_percentage,
    ROUND(AVG(age), 1) AS average_age,
    ROUND(AVG(length_of_service), 1) AS average_length_of_service,
    ROUND(AVG(avg_training_score), 2) AS average_training_score
FROM hr_cleaned;

-- 2. Workforce distribution by department
SELECT
    department,
    COUNT(*) AS employee_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS workforce_percentage
FROM hr_cleaned
GROUP BY department
ORDER BY employee_count DESC;

-- 3. KPI achievement by department
SELECT
    department,
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    SUM(KPI_Met = 0) AS kpi_not_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage
FROM hr_cleaned
GROUP BY department
ORDER BY kpi_met_percentage DESC;

-- 4. Awards by department
SELECT
    department,
    COUNT(*) AS total_employees,
    SUM(Awards_Won = 1) AS employees_awarded,
    ROUND(100.0 * SUM(Awards_Won = 1) / NULLIF(COUNT(*), 0), 2) AS award_percentage
FROM hr_cleaned
GROUP BY department
ORDER BY award_percentage DESC;

-- 5. Workforce distribution by region
SELECT
    region,
    COUNT(*) AS employee_count,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS workforce_percentage
FROM hr_cleaned
GROUP BY region
ORDER BY employee_count DESC;

-- 6. KPI achievement by gender
SELECT
    gender,
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage
FROM hr_cleaned
GROUP BY gender
ORDER BY kpi_met_percentage DESC;

-- 7. KPI achievement by education
SELECT
    education,
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage
FROM hr_cleaned
GROUP BY education
ORDER BY kpi_met_percentage DESC;

-- 8. Performance by age group
SELECT
    Age_Group,
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage,
    ROUND(AVG(avg_training_score), 2) AS average_training_score
FROM hr_cleaned
GROUP BY Age_Group
ORDER BY Age_Group;

-- 9. Performance by length-of-service group
SELECT
    Service_Group,
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage,
    ROUND(AVG(avg_training_score), 2) AS average_training_score
FROM hr_cleaned
GROUP BY Service_Group
ORDER BY Service_Group;

-- 10. Training participation and performance
SELECT
    no_of_trainings,
    COUNT(*) AS employee_count,
    ROUND(AVG(avg_training_score), 2) AS average_training_score,
    SUM(KPI_Met = 1) AS kpi_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage
FROM hr_cleaned
GROUP BY no_of_trainings
ORDER BY no_of_trainings;

-- 11. Recruitment channel analysis
SELECT
    recruitment_channel,
    COUNT(*) AS employee_count,
    SUM(KPI_Met = 1) AS kpi_met_count,
    ROUND(100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0), 2) AS kpi_met_percentage,
    SUM(Awards_Won = 1) AS award_won_count
FROM hr_cleaned
GROUP BY recruitment_channel
ORDER BY employee_count DESC;

-- 12. Rank departments by KPI achievement rate using a CTE and window function
WITH department_kpi AS (
    SELECT
        department,
        COUNT(*) AS total_employees,
        SUM(KPI_Met = 1) AS kpi_met_count,
        100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0) AS kpi_met_percentage
    FROM hr_cleaned
    GROUP BY department
)
SELECT
    department,
    total_employees,
    kpi_met_count,
    ROUND(kpi_met_percentage, 2) AS kpi_met_percentage,
    DENSE_RANK() OVER (ORDER BY kpi_met_percentage DESC) AS department_rank
FROM department_kpi
ORDER BY department_rank, department;

-- 13. Employee-level review list: employees who did not meet the KPI
SELECT
    employee_id,
    department,
    region,
    education,
    age,
    length_of_service,
    previous_year_rating,
    no_of_trainings,
    avg_training_score,
    KPI_Status
FROM hr_cleaned
WHERE KPI_Met = 0
ORDER BY department, avg_training_score;
