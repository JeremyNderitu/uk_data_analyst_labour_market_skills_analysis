SELECT
    s.job_id,
    s.skill_id,
    COUNT(*) AS number_of_rows
FROM skills_job_dim AS s
INNER JOIN job_postings_fact AS j
    ON s.job_id = j.job_id
WHERE j.job_country = 'United Kingdom'
  AND j.job_title_short = 'Data Analyst'
  AND j.job_posted_date >= DATE '2025-10-01'
  AND j.job_posted_date < DATE '2026-10-01'
GROUP BY s.job_id, s.skill_id
HAVING COUNT(*) > 1;