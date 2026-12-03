SELECT
    salary_rate,
    COUNT(*) AS total_postings,
    COUNT(salary_year_avg) AS postings_with_annual_salary,
    COUNT(salary_hour_avg) AS postings_with_hourly_salary
FROM job_postings_fact
WHERE job_country = 'United Kingdom'
  AND job_title_short = 'Data Analyst'
  AND job_posted_date >= DATE '2025-10-01'
  AND job_posted_date < DATE '2026-10-01'
GROUP BY salary_rate
ORDER BY total_postings DESC;
