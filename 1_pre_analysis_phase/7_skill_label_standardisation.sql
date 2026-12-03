/*
Purpose: Standardise duplicate skill labels in skills_dim. Some skills have
more than one skill_id (e.g. 'power bi' = 186, 'powerbi' = 206 and 207), so
grouping by skill_id splits one skill into several rows and understates its
demand. Labels are matched after lower-casing and removing spaces; each
group is assigned its lowest skill_id and that ID's label.

Run Step 1 once before the analysis queries. Queries 1, 3, 7, 8 and 9 join
to skills_dim_clean instead of skills_dim and count distinct postings per
canonical_skill_id, so a posting linked to two IDs of the same skill is
counted once.
*/

-- Step 1: create the standardised skills view

CREATE OR REPLACE VIEW skills_dim_clean AS
SELECT
    skill_id,
    skills AS original_label,
    MIN(skill_id) OVER (
        PARTITION BY LOWER(REPLACE(skills, ' ', ''))
    ) AS canonical_skill_id,
    FIRST_VALUE(skills) OVER (
        PARTITION BY LOWER(REPLACE(skills, ' ', ''))
        ORDER BY skill_id
    ) AS skills,
    type
FROM skills_dim;

-- Step 2: list every merged group to confirm each merge is the same skill
SELECT
    canonical_skill_id,
    skills AS canonical_label,
    STRING_AGG(skill_id || ' (' || original_label || ')', ', ' ORDER BY skill_id)
        AS merged_skill_ids
FROM skills_dim_clean
GROUP BY canonical_skill_id, skills
HAVING COUNT(*) > 1
ORDER BY canonical_skill_id;

-- Step 3: count in-scope postings linked to more than one ID of the same skill
SELECT
    d.skills,
    COUNT(*) AS postings_with_duplicate_links
FROM (
    SELECT sj.job_id, d.canonical_skill_id
    FROM skills_job_dim AS sj
    INNER JOIN job_postings_fact AS j
        ON sj.job_id = j.job_id
    INNER JOIN skills_dim_clean AS d
        ON sj.skill_id = d.skill_id
    WHERE j.job_country = 'United Kingdom'
      AND j.job_title_short = 'Data Analyst'
      AND j.job_posted_date >= DATE '2025-10-01'
      AND j.job_posted_date <  DATE '2026-10-01'
    GROUP BY sj.job_id, d.canonical_skill_id
    HAVING COUNT(*) > 1
) AS dup
INNER JOIN (
    SELECT DISTINCT canonical_skill_id, skills FROM skills_dim_clean
) AS d
    ON dup.canonical_skill_id = d.canonical_skill_id
GROUP BY d.skills
ORDER BY postings_with_duplicate_links DESC, d.skills;
