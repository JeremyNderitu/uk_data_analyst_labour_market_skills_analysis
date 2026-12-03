SELECT
    COUNT(*) AS unmatched_skill_links
FROM skills_job_dim AS s
INNER JOIN job_postings_fact AS j
    ON s.job_id = j.job_id
LEFT JOIN skills_dim AS d
    ON s.skill_id = d.skill_id
WHERE j.job_country = 'United Kingdom'
  AND j.job_title_short = 'Data Analyst'
  AND j.job_posted_date >= DATE '2025-10-01'
  AND j.job_posted_date < DATE '2026-10-01'
  AND d.skill_id IS NULL;