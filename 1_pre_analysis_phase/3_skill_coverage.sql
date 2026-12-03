/* 

This query is designed to show the total number of job postings within our 12 month scope, 
while also displaying the number of those postings that have atleast one skill, allowing us to 
see the datasets coverage when it comes to job postings with skills. 

coverage: 82.23%

*/

SELECT
    COUNT(*) AS total_postings,
    COUNT(*) FILTER (
        WHERE EXISTS (
            SELECT 1
            FROM skills_job_dim AS s
            WHERE s.job_id = j.job_id
        )
    ) AS postings_with_skills
FROM job_postings_fact AS j
WHERE j.job_country = 'United Kingdom'
  AND j.job_title_short = 'Data Analyst'
  AND j.job_posted_date >= DATE '2025-10-01'
  AND j.job_posted_date < DATE '2026-10-01';