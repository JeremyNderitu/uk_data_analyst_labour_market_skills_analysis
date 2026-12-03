SELECT
    job_id,
    job_title,
    job_location,
    job_country,
    search_location,
    job_work_from_home
FROM job_postings_fact
WHERE job_country = 'United Kingdom'
  AND job_location ILIKE '%Ireland%'
  AND job_location NOT ILIKE '%United Kingdom%'
  AND job_location NOT ILIKE '%UK%'
ORDER BY job_location, job_id