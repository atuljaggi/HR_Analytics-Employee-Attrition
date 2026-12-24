-- HR Analytics Project | Data Quality Checks
-- Database: MySQL
-- Database: HR_Analytics
-- Main cleaned table: hr_cleaned
-- This script is read-only. It checks the prepared dataset before analysis.

USE HR_Analytics;

-- 1. Total records and distinct employees
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT employee_id) AS distinct_employee_ids
FROM hr_cleaned;

-- 2. Duplicate employee IDs (expected result: no rows if IDs are unique)
SELECT
    employee_id,
    COUNT(*) AS record_count
FROM hr_cleaned
GROUP BY employee_id
HAVING COUNT(*) > 1
ORDER BY record_count DESC;

-- 3. Missing values in key analytical columns
SELECT
    SUM(employee_id IS NULL) AS missing_employee_id,
    SUM(department IS NULL) AS missing_department,
    SUM(region IS NULL) AS missing_region,
    SUM(education IS NULL) AS missing_education,
    SUM(gender IS NULL) AS missing_gender,
    SUM(age IS NULL) AS missing_age,
    SUM(length_of_service IS NULL) AS missing_length_of_service,
    SUM(KPI_Met IS NULL) AS missing_kpi_met,
    SUM(Awards_Won IS NULL) AS missing_awards_won,
    SUM(avg_training_score IS NULL) AS missing_avg_training_score
FROM hr_cleaned;

-- 4. Check KPI and award category distribution
SELECT KPI_Status, COUNT(*) AS employee_count
FROM hr_cleaned
GROUP BY KPI_Status
ORDER BY employee_count DESC;

SELECT Award_Status, COUNT(*) AS employee_count
FROM hr_cleaned
GROUP BY Award_Status
ORDER BY employee_count DESC;

-- 5. Check distinct values in important categorical columns
SELECT DISTINCT department
FROM hr_cleaned
ORDER BY department;

SELECT DISTINCT gender
FROM hr_cleaned
ORDER BY gender;

SELECT DISTINCT education
FROM hr_cleaned
ORDER BY education;

SELECT DISTINCT recruitment_channel
FROM hr_cleaned
ORDER BY recruitment_channel;

-- 6. Check numeric ranges for possible outliers or invalid values
SELECT
    MIN(age) AS minimum_age,
    MAX(age) AS maximum_age,
    MIN(length_of_service) AS minimum_service,
    MAX(length_of_service) AS maximum_service,
    MIN(no_of_trainings) AS minimum_trainings,
    MAX(no_of_trainings) AS maximum_trainings,
    MIN(avg_training_score) AS minimum_training_score,
    MAX(avg_training_score) AS maximum_training_score
FROM hr_cleaned;

-- 7. Reconcile key project totals
SELECT
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    SUM(KPI_Met = 0) AS kpi_not_met_count,
    SUM(Awards_Won = 1) AS award_won_count,
    SUM(Awards_Won = 0) AS no_award_count
FROM hr_cleaned;
