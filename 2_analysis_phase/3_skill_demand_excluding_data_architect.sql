/*
Purpose: Recalculate the top 15 skill demand ranking and posting shares
for UK Data Analyst postings from 1 Oct 2025 to 30 Sep 2026 after excluding
postings titled exactly Data Architect. Compare with the full-cohort ranking
(Query 1) to assess whether this specific exclusion changes the shortlist.
The denominator is calculated from the reduced cohort rather than typed in.
Duplicate skill IDs are merged via the skills_dim_clean view
(1_pre_analysis_phase/7_skill_label_standardisation.sql); run it first.
*/

WITH eligible_postings AS (
    SELECT job_id
    FROM job_postings_fact
    WHERE job_country = 'United Kingdom'
      AND job_title_short = 'Data Analyst'
      AND job_posted_date >= DATE '2025-10-01'
      AND job_posted_date <  DATE '2026-10-01'
      AND job_title IS DISTINCT FROM 'Data Architect'
),
cohort_size AS (
    SELECT COUNT(*) AS total_postings
    FROM eligible_postings
)
SELECT
    d.skills,
    COUNT(DISTINCT ep.job_id) AS postings_mentioning_skill,
    ROUND(
        100.0 * COUNT(DISTINCT ep.job_id) / NULLIF(cs.total_postings, 0),
        2
    ) AS percentage_of_all_postings
FROM eligible_postings AS ep
INNER JOIN skills_job_dim AS s
    ON ep.job_id = s.job_id
INNER JOIN skills_dim_clean AS d
    ON s.skill_id = d.skill_id
CROSS JOIN cohort_size AS cs
GROUP BY d.canonical_skill_id, d.skills, cs.total_postings
ORDER BY postings_mentioning_skill DESC, d.skills
LIMIT 15;
