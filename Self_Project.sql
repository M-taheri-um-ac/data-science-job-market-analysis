-- Data Science Job Market: cleaning script (MySQL 8+)
-- Input table: jobs_in_data (raw Kaggle CSV, 9,355 rows)
USE jobs_in_data;

-- 1. Raw row count
SELECT COUNT(*) AS raw_rows FROM jobs_in_data;

-- 2. Flag identical rows (all columns, including work_year)
DROP TABLE IF EXISTS jobs_dedup;
CREATE TABLE jobs_dedup AS
SELECT *,
       ROW_NUMBER() OVER (
         PARTITION BY work_year, job_title, job_category, salary_currency,
                      salary, salary_in_usd, employee_residence,
                      experience_level, employment_type, work_setting,
                      company_location, company_size
         ORDER BY work_year
       ) AS row_num
FROM jobs_in_data;

-- 3. Remove duplicates
SET SQL_SAFE_UPDATES = 0;
DELETE FROM jobs_dedup WHERE row_num > 1;
SET SQL_SAFE_UPDATES = 1;
ALTER TABLE jobs_dedup DROP COLUMN row_num;
SELECT COUNT(*) AS clean_rows FROM jobs_dedup;   -- 5,341

-- 4. Validation checks
SELECT DISTINCT experience_level FROM jobs_dedup;
SELECT DISTINCT employment_type FROM jobs_dedup;
SELECT SUM(job_title <> TRIM(job_title)) AS titles_with_spaces,
       SUM(salary_in_usd <= 0)           AS invalid_salaries,
       SUM(job_title IS NULL)            AS null_job_title,
       SUM(salary_in_usd IS NULL)        AS null_salary,
       SUM(employee_residence IS NULL)   AS null_residence
FROM jobs_dedup;

-- 5. Summary by work setting and company location
SELECT work_setting,
       CASE WHEN company_location = 'United States' THEN 'US' ELSE 'Non-US' END AS region,
       COUNT(*) AS jobs,
       ROUND(AVG(salary_in_usd)) AS avg_salary_usd
FROM jobs_dedup
GROUP BY work_setting, region
ORDER BY work_setting, region;

-- Export jobs_dedup with the Workbench result grid "Export" button as jobs_clean.csv
SELECT * FROM jobs_dedup;
