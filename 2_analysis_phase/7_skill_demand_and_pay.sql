/*
Question: Which skills are commonly mentioned, and what is the median
annual salary in postings that mention each skill?

Scope: UK postings classified as Data Analyst, 1 Oct 2025 to 30 Sep 2026.
The denominator is the complete eligible posting cohort. Skill shares can
sum to more than 100% because a posting can mention multiple skills.
Confirm salary currency and comparability before interpreting salary results.
Duplicate skill IDs are merged via the skills_dim_clean view
(1_pre_analysis_phase/7_skill_label_standardisation.sql); run it first.
*/

WITH eligible_postings AS (
    SELECT job_id, salary_year_avg
    FROM job_postings_fact
    WHERE job_country = 'United Kingdom'
      AND job_title_short = 'Data Analyst'
      AND job_posted_date >= DATE '2025-10-01'
      AND job_posted_date <  DATE '2026-10-01'
),
posting_skills AS (
    SELECT DISTINCT ep.job_id, ep.salary_year_avg, d.canonical_skill_id AS skill_id, d.skills
    FROM eligible_postings AS ep
    INNER JOIN skills_job_dim AS sj ON ep.job_id = sj.job_id
    INNER JOIN skills_dim_clean AS d ON sj.skill_id = d.skill_id
),
cohort_size AS (
    SELECT COUNT(*) AS total_postings FROM eligible_postings
)
SELECT
    ps.skill_id,
    ps.skills,
    COUNT(DISTINCT ps.job_id) AS postings_mentioning_skill,
    cs.total_postings,
    ROUND(
        100.0 * COUNT(DISTINCT ps.job_id) / NULLIF(cs.total_postings, 0),
        2
    ) AS demand_share_pct,
    COUNT(DISTINCT ps.job_id)
        FILTER (WHERE ps.salary_year_avg IS NOT NULL) AS salary_observations,
    ROUND(
        (PERCENTILE_CONT(0.5) WITHIN GROUP (
            ORDER BY ps.salary_year_avg
        ) FILTER (WHERE ps.salary_year_avg IS NOT NULL))::numeric,
        2
    ) AS median_annual_salary
FROM posting_skills AS ps
CROSS JOIN cohort_size AS cs
GROUP BY ps.skill_id, ps.skills, cs.total_postings
ORDER BY postings_mentioning_skill DESC, ps.skills;
