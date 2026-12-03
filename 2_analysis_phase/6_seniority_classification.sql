/*
Purpose: Provisionally group UK Data Analyst postings from 1 Oct 2025 to
30 Sep 2026 using seniority, junior, and training-related words in the full
title, then report group counts and shares. This is a title-based signal
check, not a verified measure of each role actual seniority.
*/

WITH title_signals AS (
    SELECT
        job_id,
        COALESCE(job_title, '') ~*
            '\m(junior|jr|graduate|entry[ -]level|trainee)\M'
            AS has_junior_signal,
        COALESCE(job_title, '') ~*
            '\m(apprentice|apprenticeship|intern|internship|placement)\M'
            AS has_training_signal,
        COALESCE(job_title, '') ~*
            '\m(senior|sr|lead|principal|head|manager|director)\M'
            AS has_senior_signal
    FROM job_postings_fact
    WHERE job_country = 'United Kingdom'
      AND job_title_short = 'Data Analyst'
      AND job_posted_date >= DATE '2025-10-01'
      AND job_posted_date < DATE '2026-10-01'
),
classified_postings AS (
    SELECT
        job_id,
        CASE
            WHEN has_senior_signal
                 AND (has_junior_signal OR has_training_signal)
                THEN 'Conflicting title signals'
            WHEN has_senior_signal
                THEN 'Senior / leadership title signal'
            WHEN has_training_signal
                THEN 'Apprenticeship / internship / placement'
            WHEN has_junior_signal
                THEN 'Junior / entry-level title signal'
            ELSE 'No clear seniority signal'
        END AS provisional_group
    FROM title_signals
)
SELECT
    provisional_group,
    COUNT(*) AS number_of_postings,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_all_postings
FROM classified_postings
GROUP BY provisional_group
ORDER BY number_of_postings DESC, provisional_group;