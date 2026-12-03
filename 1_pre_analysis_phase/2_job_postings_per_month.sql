SELECT
    DATE_TRUNC('month', job_posted_date)::date AS posting_month,
    COUNT(*) AS number_of_postings
FROM job_postings_fact
WHERE job_country = 'United Kingdom'
  AND job_title_short = 'Data Analyst'
  AND job_posted_date >= DATE '2025-10-01'
  AND job_posted_date < DATE '2026-10-01'
GROUP BY posting_month
ORDER BY posting_month;
