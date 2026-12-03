/*
Independent comparison: How does skill demand differ by remote-work flag?

"Not flagged remote" does not necessarily mean confirmed on-site work.
Skill shares use all postings in each segment as the denominator, while
skill coverage shows the share of postings with any recorded skills.
Duplicate skill IDs are merged via the skills_dim_clean view
(1_pre_analysis_phase/7_skill_label_standardisation.sql); run it first.
*/

WITH eligible_postings AS (
    SELECT
        job_id,
        CASE
            WHEN job_work_from_home IS TRUE THEN 'Remote-flagged'
            WHEN job_work_from_home IS FALSE THEN 'Not flagged remote'
            ELSE 'Unknown / NULL'
        END AS remote_status
    FROM job_postings_fact
    WHERE job_country = 'United Kingdom'
      AND job_title_short = 'Data Analyst'
      AND job_posted_date >= DATE '2025-10-01'
      AND job_posted_date <  DATE '2026-10-01'
),
posting_skills AS (
    SELECT DISTINCT ep.job_id, ep.remote_status, d.canonical_skill_id AS skill_id, d.skills
    FROM eligible_postings AS ep
    INNER JOIN skills_job_dim AS sj ON ep.job_id = sj.job_id
    INNER JOIN skills_dim_clean AS d ON sj.skill_id = d.skill_id
),
group_sizes AS (
    SELECT remote_status, COUNT(*) AS total_postings
    FROM eligible_postings
    GROUP BY remote_status
),
group_skill_coverage AS (
    SELECT
        ep.remote_status,
        COUNT(*) FILTER (
            WHERE EXISTS (
                SELECT 1 FROM skills_job_dim AS sj
                WHERE sj.job_id = ep.job_id
            )
        ) AS postings_with_skills
    FROM eligible_postings AS ep
    GROUP BY ep.remote_status
),
pooled_skill_demand AS (
    SELECT skill_id, skills, COUNT(DISTINCT job_id) AS total_postings_mentioning_skill
    FROM posting_skills
    GROUP BY skill_id, skills
),
top_skills AS (
    SELECT skill_id, skills
    FROM pooled_skill_demand
    ORDER BY total_postings_mentioning_skill DESC, skills
    LIMIT 15
),
segment_skill_counts AS (
    SELECT
        remote_status,
        skill_id,
        COUNT(DISTINCT job_id) AS postings_mentioning_skill
    FROM posting_skills
    GROUP BY remote_status, skill_id
)
SELECT
    gs.remote_status,
    gs.total_postings,
    gsc.postings_with_skills,
    ROUND(
        100.0 * gsc.postings_with_skills / NULLIF(gs.total_postings, 0),
        2
    ) AS skill_coverage_pct,
    ts.skills,
    COALESCE(ssc.postings_mentioning_skill, 0) AS postings_mentioning_skill,
    ROUND(
        100.0 * COALESCE(ssc.postings_mentioning_skill, 0)
            / NULLIF(gs.total_postings, 0),
        2
    ) AS share_of_segment_postings_pct
FROM group_sizes AS gs
INNER JOIN group_skill_coverage AS gsc ON gs.remote_status = gsc.remote_status
CROSS JOIN top_skills AS ts
LEFT JOIN segment_skill_counts AS ssc
    ON ssc.remote_status = gs.remote_status
   AND ssc.skill_id = ts.skill_id
ORDER BY gs.remote_status, share_of_segment_postings_pct DESC, ts.skills;
