/*
Purpose: Show the 30 most common full job titles within the standardized
Data Analyst category for UK postings from 1 Oct 2025 to 30 Sep 2026.
Use this to inspect possible role-classification and seniority mix issues;
titles alone do not confirm a posting actual responsibilities or level.
*/

SELECT
    job_title,
    COUNT(*) AS number_of_postings
FROM job_postings_fact
WHERE job_country = 'United Kingdom'
  AND job_title_short = 'Data Analyst'
  AND job_posted_date >= DATE '2025-10-01'
  AND job_posted_date < DATE '2026-10-01'
GROUP BY job_title
ORDER BY number_of_postings DESC, job_title
LIMIT 30;