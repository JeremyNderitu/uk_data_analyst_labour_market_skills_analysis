/*
Purpose: Count UK Data Analyst postings from 1 Oct 2025 to 30 Sep 2026 by
the job_work_from_home flag. Uses the project's standard three-way remote
definition (shared with Queries 5 and 9): Remote-flagged (TRUE), Not flagged
remote (FALSE) and Unknown / NULL. This describes how many postings are
flagged as remote; it does not compare skill demand or confirm that
unflagged postings are on-site.
*/

SELECT
    CASE
        WHEN job_work_from_home IS TRUE THEN 'Remote-flagged'
        WHEN job_work_from_home IS FALSE THEN 'Not flagged remote'
        ELSE 'Unknown / NULL'
    END AS remote_status,
    COUNT(*) AS number_of_postings
FROM job_postings_fact
WHERE job_country = 'United Kingdom'
  AND job_title_short = 'Data Analyst'
  AND job_posted_date >= DATE '2025-10-01'
  AND job_posted_date <  DATE '2026-10-01'
GROUP BY remote_status
ORDER BY number_of_postings DESC;
