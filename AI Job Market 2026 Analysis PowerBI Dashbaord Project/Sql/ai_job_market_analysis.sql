CREATE DATABASE ai_job_market_2026;
USE ai_job_market_2026;
CREATE TABLE jobs_raw (
    job_id VARCHAR(20),
    job_title VARCHAR(255),
    salary_usd INT,
    salary_currency VARCHAR(10),
    experience_level VARCHAR(10),
    employment_type VARCHAR(10),
    company_location VARCHAR(100),
    company_size VARCHAR(10),
    employee_residence VARCHAR(100),
    remote_ratio INT,
    required_skills TEXT,
    education_required VARCHAR(100),
    years_experience INT,
    industry VARCHAR(100),
    posting_date DATE,
    application_deadline DATE,
    job_description_length INT,
    benefits_score DECIMAL(4,2),
    company_name VARCHAR(255)
);
SELECT COUNT(*) FROM jobs_raw;
SELECT 
    COUNT(*) AS total_rows,
    COUNT(salary_usd) AS salary_not_null,
    COUNT(*) - COUNT(salary_usd) AS salary_null
FROM jobs_raw;
SELECT experience_level, COUNT(*) 
FROM jobs_raw
GROUP BY experience_level;
SELECT required_skills 
FROM jobs_raw
LIMIT 5;
CREATE TABLE job_skills (
    job_id VARCHAR(20),
    skill_name VARCHAR(100)
);
CREATE TABLE numbers (n INT);
INSERT INTO numbers (n)
VALUES (1),(2),(3),(4),(5),(6),(7),(8),(9),(10),
       (11),(12),(13),(14),(15);
INSERT INTO job_skills (job_id, skill_name)
SELECT 
    j.job_id,
    TRIM(
        SUBSTRING_INDEX(
            SUBSTRING_INDEX(j.required_skills, ',', numbers.n),
            ',', 
            -1
        )
    ) AS skill_name
FROM jobs_raw j
JOIN numbers 
    ON CHAR_LENGTH(j.required_skills) 
       - CHAR_LENGTH(REPLACE(j.required_skills, ',', '')) 
       >= numbers.n - 1;
SELECT COUNT(*) FROM job_skills;
SELECT DISTINCT skill_name
FROM job_skills
ORDER BY skill_name;
CREATE VIEW skill_salary_analysis AS
SELECT 
    js.skill_name,
    COUNT(DISTINCT jr.job_id) AS job_count,
    AVG(jr.salary_usd) AS avg_salary,
    AVG(jr.years_experience) AS avg_experience
FROM job_skills js
JOIN jobs_raw jr 
    ON js.job_id = jr.job_id
GROUP BY js.skill_name;

SELECT * FROM skill_salary_analysis
ORDER BY avg_salary DESC;




