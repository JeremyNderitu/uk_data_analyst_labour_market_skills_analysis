/*
Question: Which skills meet the project's demand and salary-support rules,
and does the candidate shortlist change at 20, 30 or 50 salary observations?

Candidate rule: at least 1% demand share, enough salary observations for
the selected threshold, and both demand share and median skill salary above
the median among skills meeting those support rules.
Confirm salary currency and comparability before interpreting this output.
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
),
skill_metrics AS (
    SELECT
        ps.skill_id,
        ps.skills,
        COUNT(DISTINCT ps.job_id) AS postings_mentioning_skill,
        COUNT(DISTINCT ps.job_id)
            FILTER (WHERE ps.salary_year_avg IS NOT NULL) AS salary_observations,
        PERCENTILE_CONT(0.5) WITHIN GROUP (
            ORDER BY ps.salary_year_avg
        ) FILTER (WHERE ps.salary_year_avg IS NOT NULL) AS median_annual_salary
    FROM posting_skills AS ps
    GROUP BY ps.skill_id, ps.skills
),
skill_shares AS (
    SELECT
        sm.*,
        cs.total_postings,
        100.0 * sm.postings_mentioning_skill
            / NULLIF(cs.total_postings, 0) AS demand_share_pct
    FROM skill_metrics AS sm
    CROSS JOIN cohort_size AS cs
),
support_thresholds AS (
    SELECT 20 AS min_salary_observations
    UNION ALL SELECT 30
    UNION ALL SELECT 50
),
supported_skills AS (
    SELECT
        st.min_salary_observations,
        ss.skill_id,
        ss.demand_share_pct,
        ss.median_annual_salary
    FROM support_thresholds AS st
    CROSS JOIN skill_shares AS ss
    WHERE ss.salary_observations >= st.min_salary_observations
      AND ss.demand_share_pct >= 1.0
),
threshold_benchmarks AS (
    SELECT
        min_salary_observations,
        PERCENTILE_CONT(0.5) WITHIN GROUP (
            ORDER BY demand_share_pct
        ) AS median_supported_demand_share_pct,
        PERCENTILE_CONT(0.5) WITHIN GROUP (
            ORDER BY median_annual_salary
        ) AS median_supported_skill_salary
    FROM supported_skills
    GROUP BY min_salary_observations
)
SELECT
    st.min_salary_observations,
    ss.skills,
    ss.postings_mentioning_skill,
    ss.total_postings,
    ROUND(ss.demand_share_pct::numeric, 2) AS demand_share_pct,
    ss.salary_observations,
    ROUND(ss.median_annual_salary::numeric, 2) AS median_annual_salary,
    ROUND(tb.median_supported_demand_share_pct::numeric, 2)
        AS benchmark_median_demand_share_pct,
    ROUND(tb.median_supported_skill_salary::numeric, 2)
        AS benchmark_median_skill_salary,
    (
        ss.salary_observations >= st.min_salary_observations
        AND ss.demand_share_pct >= 1.0
    ) AS meets_support_and_demand_rules,
    (
        ss.salary_observations >= st.min_salary_observations
        AND ss.demand_share_pct >= 1.0
        AND ss.demand_share_pct > tb.median_supported_demand_share_pct
        AND ss.median_annual_salary > tb.median_supported_skill_salary
    ) AS shortlist_candidate
FROM skill_shares AS ss
CROSS JOIN support_thresholds AS st
LEFT JOIN threshold_benchmarks AS tb
    ON tb.min_salary_observations = st.min_salary_observations
ORDER BY st.min_salary_observations, shortlist_candidate DESC,
         ss.demand_share_pct DESC, ss.skills;
