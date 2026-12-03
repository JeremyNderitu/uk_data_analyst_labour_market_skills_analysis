/*
Purpose: Compare the number and share of postings with recorded skill data
across remote-status groups for UK Data Analyst postings from 1 Oct 2025 to
30 Sep 2026. Uses the project's standard three-way remote definition
(shared with Queries 4 and 9). The Unknown / NULL row only appears if NULL
values exist in scope. "Not flagged remote" is not a confirmed on-site group.
*/

WITH eligible_postings AS (
    SELECT
        j.job_id,
        CASE
            WHEN j.job_work_from_home IS TRUE THEN 'Remote-flagged'
            WHEN j.job_work_from_home IS FALSE THEN 'Not flagged remote'
            ELSE 'Unknown / NULL'
        END AS remote_status,
        EXISTS (
            SELECT 1
            FROM skills_job_dim AS s
            WHERE s.job_id = j.job_id
        ) AS has_skills
    FROM job_postings_fact AS j
    WHERE j.job_country = 'United Kingdom'
      AND j.job_title_short = 'Data Analyst'
      AND j.job_posted_date >= DATE '2025-10-01'
      AND j.job_posted_date <  DATE '2026-10-01'
)
SELECT
    remote_status,
    COUNT(*) AS total_postings,
    COUNT(*) FILTER (WHERE has_skills) AS postings_with_skills,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE has_skills) / NULLIF(COUNT(*), 0),
        2
    ) AS skill_coverage_percentage
FROM eligible_postings
GROUP BY remote_status
ORDER BY total_postings DESC;
