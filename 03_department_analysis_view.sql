-- HR Analytics Project | Department Analysis View
-- Database: MySQL
-- Database: HR_Analytics
-- Main cleaned table: hr_cleaned
--
-- Creates/replaces a reusable department-level summary view.
-- The view can be queried directly or connected to Power BI.

USE HR_Analytics;

CREATE OR REPLACE VIEW vw_hr_department_analysis AS
SELECT
    department,
    COUNT(*) AS total_employees,
    SUM(KPI_Met = 1) AS kpi_met_count,
    SUM(KPI_Met = 0) AS kpi_not_met_count,
    ROUND(
        100.0 * SUM(KPI_Met = 1) / NULLIF(COUNT(*), 0),
        2
    ) AS kpi_met_percentage,
    SUM(Awards_Won = 1) AS award_won_count,
    ROUND(
        100.0 * SUM(Awards_Won = 1) / NULLIF(COUNT(*), 0),
        2
    ) AS award_won_percentage,
    ROUND(AVG(age), 1) AS average_age,
    ROUND(AVG(length_of_service), 1) AS average_length_of_service,
    ROUND(AVG(avg_training_score), 2) AS average_training_score
FROM hr_cleaned
GROUP BY department;

-- Preview the view
SELECT *
FROM vw_hr_department_analysis
ORDER BY kpi_met_percentage DESC;
