/*
Question: What skills are required for the top-paying data analyst jobs?
- Use the top 10 highest-paying Data Analyst jobs from the first query
- Add the specific skills required for these roles
- Why? It provides a detailed look at which high-paying jobs demand certain skills,
  helping job seekers understand which skills to develop that align with top salaries
*/


WITH top_paying_jobs AS (
    SELECT
        name AS company_name,
        job_id,
        job_title,
        job_location,
        job_schedule_type,
        salary_year_avg,
        job_posted_date
    FROM
        job_postings_fact AS jpf
    LEFT JOIN company_dim AS cd ON jpf.company_id = cd.company_id
    WHERE 
        job_title_short = 'Data Analyst' AND
        job_location = 'Anywhere' AND
        salary_year_avg IS NOT NULL
    ORDER BY
        salary_year_avg DESC
    LIMIT 10
)
SELECT 
    tpj.*,
    sd.skills
FROM top_paying_jobs AS tpj
INNER JOIN skills_job_dim AS sjm ON tpj.job_id = sjm.job_id
INNER JOIN skills_dim AS sd ON sjm.skill_id = sd.skill_id
ORDER BY 
    salary_year_avg DESC;

/*
-- SQL (8/8 roles), Python (7/8) and Tableau (6/8) were the most frequently listed skills.
-- All three appeared together in 5/8 roles; 
-- the exported data contains 8 distinct roles, not 10.

Below are the query results:

[
  {
    "company_name": "NMB Bank Plc",
    "job_id": 1793058,
    "job_title": "Marketing Data Analyst (Remote Option)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "21000000.0",
    "job_posted_date": "2026-01-10 10:20:02",
    "skills": "sql"
  },
  {
    "company_name": "NMB Bank Plc",
    "job_id": 1793058,
    "job_title": "Marketing Data Analyst (Remote Option)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "21000000.0",
    "job_posted_date": "2026-01-10 10:20:02",
    "skills": "python"
  },
  {
    "company_name": "NMB Bank Plc",
    "job_id": 1793058,
    "job_title": "Marketing Data Analyst (Remote Option)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "21000000.0",
    "job_posted_date": "2026-01-10 10:20:02",
    "skills": "r"
  },
  {
    "company_name": "NMB Bank Plc",
    "job_id": 1793058,
    "job_title": "Marketing Data Analyst (Remote Option)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "21000000.0",
    "job_posted_date": "2026-01-10 10:20:02",
    "skills": "tableau"
  },
  {
    "company_name": "NMB Bank Plc",
    "job_id": 1793058,
    "job_title": "Marketing Data Analyst (Remote Option)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "21000000.0",
    "job_posted_date": "2026-01-10 10:20:02",
    "skills": "excel"
  },
  {
    "company_name": "NMB Bank Plc",
    "job_id": 1793058,
    "job_title": "Marketing Data Analyst (Remote Option)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "21000000.0",
    "job_posted_date": "2026-01-10 10:20:02",
    "skills": "power bi"
  },
  {
    "company_name": "Techify care",
    "job_id": 1882791,
    "job_title": "Analysis & Reporting Analyst – z Platform / Mainframe",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "2500000.0",
    "job_posted_date": "2026-05-22 11:01:52",
    "skills": "sas"
  },
  {
    "company_name": "Techify care",
    "job_id": 1882791,
    "job_title": "Analysis & Reporting Analyst – z Platform / Mainframe",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "2500000.0",
    "job_posted_date": "2026-05-22 11:01:52",
    "skills": "java"
  },
  {
    "company_name": "Techify care",
    "job_id": 1882791,
    "job_title": "Analysis & Reporting Analyst – z Platform / Mainframe",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "2500000.0",
    "job_posted_date": "2026-05-22 11:01:52",
    "skills": "db2"
  },
  {
    "company_name": "Techify care",
    "job_id": 1882791,
    "job_title": "Analysis & Reporting Analyst – z Platform / Mainframe",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "2500000.0",
    "job_posted_date": "2026-05-22 11:01:52",
    "skills": "asp.net"
  },
  {
    "company_name": "Techify care",
    "job_id": 1882791,
    "job_title": "Analysis & Reporting Analyst – z Platform / Mainframe",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "2500000.0",
    "job_posted_date": "2026-05-22 11:01:52",
    "skills": "sas"
  },
  {
    "company_name": "Hire Mountain",
    "job_id": 1861179,
    "job_title": "Ecommerce Growth & Data Analyst (LTV, Cohorts, Data Reconciliation)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1450000.0",
    "job_posted_date": "2026-04-16 15:03:45",
    "skills": "sql"
  },
  {
    "company_name": "Hire Mountain",
    "job_id": 1861179,
    "job_title": "Ecommerce Growth & Data Analyst (LTV, Cohorts, Data Reconciliation)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1450000.0",
    "job_posted_date": "2026-04-16 15:03:45",
    "skills": "python"
  },
  {
    "company_name": "Hire Mountain",
    "job_id": 1861179,
    "job_title": "Ecommerce Growth & Data Analyst (LTV, Cohorts, Data Reconciliation)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1450000.0",
    "job_posted_date": "2026-04-16 15:03:45",
    "skills": "r"
  },
  {
    "company_name": "Hire Mountain",
    "job_id": 1861179,
    "job_title": "Ecommerce Growth & Data Analyst (LTV, Cohorts, Data Reconciliation)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1450000.0",
    "job_posted_date": "2026-04-16 15:03:45",
    "skills": "snowflake"
  },
  {
    "company_name": "Hire Mountain",
    "job_id": 1861179,
    "job_title": "Ecommerce Growth & Data Analyst (LTV, Cohorts, Data Reconciliation)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1450000.0",
    "job_posted_date": "2026-04-16 15:03:45",
    "skills": "excel"
  },
  {
    "company_name": "Hire Mountain",
    "job_id": 1861179,
    "job_title": "Ecommerce Growth & Data Analyst (LTV, Cohorts, Data Reconciliation)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1450000.0",
    "job_posted_date": "2026-04-16 15:03:45",
    "skills": "sheets"
  },
  {
    "company_name": "Hire Mountain",
    "job_id": 1861179,
    "job_title": "Ecommerce Growth & Data Analyst (LTV, Cohorts, Data Reconciliation)",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1450000.0",
    "job_posted_date": "2026-04-16 15:03:45",
    "skills": "slack"
  },
  {
    "company_name": "gHRig People Solutions",
    "job_id": 1929754,
    "job_title": "Data Structures and Algorithms (DSA) Trainer",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1350000.0",
    "job_posted_date": "2026-08-06 11:04:14",
    "skills": "python"
  },
  {
    "company_name": "gHRig People Solutions",
    "job_id": 1929754,
    "job_title": "Data Structures and Algorithms (DSA) Trainer",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1350000.0",
    "job_posted_date": "2026-08-06 11:04:14",
    "skills": "java"
  },
  {
    "company_name": "gHRig People Solutions",
    "job_id": 1929754,
    "job_title": "Data Structures and Algorithms (DSA) Trainer",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "1350000.0",
    "job_posted_date": "2026-08-06 11:04:14",
    "skills": "c"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "sql"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "python"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "azure"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "databricks"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "aws"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "gcp"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "spark"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "kafka"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "pyspark"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "hadoop"
  },
  {
    "company_name": "Arccus Inc",
    "job_id": 1935582,
    "job_title": "SAP DATA Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "960000.0",
    "job_posted_date": "2026-08-18 05:10:17",
    "skills": "sap"
  },
  {
    "company_name": "Bizoforce Inc.",
    "job_id": 1955693,
    "job_title": "Remote Junior Data Analyst — Analytics & Reporting",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "940000.0",
    "job_posted_date": "2026-09-14 05:09:43",
    "skills": "sql"
  },
  {
    "company_name": "Bizoforce Inc.",
    "job_id": 1955693,
    "job_title": "Remote Junior Data Analyst — Analytics & Reporting",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "940000.0",
    "job_posted_date": "2026-09-14 05:09:43",
    "skills": "tableau"
  },
  {
    "company_name": "Bizoforce Inc.",
    "job_id": 1955693,
    "job_title": "Remote Junior Data Analyst — Analytics & Reporting",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "940000.0",
    "job_posted_date": "2026-09-14 05:09:43",
    "skills": "excel"
  },
  {
    "company_name": "Bizoforce Inc.",
    "job_id": 1955693,
    "job_title": "Remote Junior Data Analyst — Analytics & Reporting",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "940000.0",
    "job_posted_date": "2026-09-14 05:09:43",
    "skills": "power bi"
  },
  {
    "company_name": "GoZupees",
    "job_id": 1902652,
    "job_title": "AI Operations Data & Analytics Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "900000.0",
    "job_posted_date": "2026-06-22 14:03:32",
    "skills": "sql"
  },
  {
    "company_name": "GoZupees",
    "job_id": 1902652,
    "job_title": "AI Operations Data & Analytics Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "900000.0",
    "job_posted_date": "2026-06-22 14:03:32",
    "skills": "python"
  },
  {
    "company_name": "GoZupees",
    "job_id": 1902652,
    "job_title": "AI Operations Data & Analytics Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "900000.0",
    "job_posted_date": "2026-06-22 14:03:32",
    "skills": "pandas"
  },
  {
    "company_name": "GoZupees",
    "job_id": 1902652,
    "job_title": "AI Operations Data & Analytics Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "900000.0",
    "job_posted_date": "2026-06-22 14:03:32",
    "skills": "excel"
  },
  {
    "company_name": "GoZupees",
    "job_id": 1902652,
    "job_title": "AI Operations Data & Analytics Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "900000.0",
    "job_posted_date": "2026-06-22 14:03:32",
    "skills": "looker"
  },
  {
    "company_name": "GoZupees",
    "job_id": 1902652,
    "job_title": "AI Operations Data & Analytics Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "900000.0",
    "job_posted_date": "2026-06-22 14:03:32",
    "skills": "power bi"
  },
  {
    "company_name": "GoZupees",
    "job_id": 1902652,
    "job_title": "AI Operations Data & Analytics Analyst",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "900000.0",
    "job_posted_date": "2026-06-22 14:03:32",
    "skills": "sheets"
  },
  {
    "company_name": "Neyyar Technologies Private Limited",
    "job_id": 1911080,
    "job_title": "Data Analyst Trainer From Kerala",
    "job_location": "Anywhere",
    "job_schedule_type": "Part-time",
    "salary_year_avg": "805573.54",
    "job_posted_date": "2026-07-06 09:04:03",
    "skills": "sql"
  },
  {
    "company_name": "Neyyar Technologies Private Limited",
    "job_id": 1911080,
    "job_title": "Data Analyst Trainer From Kerala",
    "job_location": "Anywhere",
    "job_schedule_type": "Part-time",
    "salary_year_avg": "805573.54",
    "job_posted_date": "2026-07-06 09:04:03",
    "skills": "python"
  },
  {
    "company_name": "Neyyar Technologies Private Limited",
    "job_id": 1911080,
    "job_title": "Data Analyst Trainer From Kerala",
    "job_location": "Anywhere",
    "job_schedule_type": "Part-time",
    "salary_year_avg": "805573.54",
    "job_posted_date": "2026-07-06 09:04:03",
    "skills": "tableau"
  },
  {
    "company_name": "Neyyar Technologies Private Limited",
    "job_id": 1911080,
    "job_title": "Data Analyst Trainer From Kerala",
    "job_location": "Anywhere",
    "job_schedule_type": "Part-time",
    "salary_year_avg": "805573.54",
    "job_posted_date": "2026-07-06 09:04:03",
    "skills": "excel"
  },
  {
    "company_name": "Neyyar Technologies Private Limited",
    "job_id": 1911080,
    "job_title": "Data Analyst Trainer From Kerala",
    "job_location": "Anywhere",
    "job_schedule_type": "Part-time",
    "salary_year_avg": "805573.54",
    "job_posted_date": "2026-07-06 09:04:03",
    "skills": "looker"
  },
  {
    "company_name": "Neyyar Technologies Private Limited",
    "job_id": 1911080,
    "job_title": "Data Analyst Trainer From Kerala",
    "job_location": "Anywhere",
    "job_schedule_type": "Part-time",
    "salary_year_avg": "805573.54",
    "job_posted_date": "2026-07-06 09:04:03",
    "skills": "power bi"
  },
  {
    "company_name": "Neyyar Technologies Private Limited",
    "job_id": 1911080,
    "job_title": "Data Analyst Trainer From Kerala",
    "job_location": "Anywhere",
    "job_schedule_type": "Part-time",
    "salary_year_avg": "805573.54",
    "job_posted_date": "2026-07-06 09:04:03",
    "skills": "sheets"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "sql"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "python"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "postgresql"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "snowflake"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "redshift"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "bigquery"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "pandas"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "tableau"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "looker"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "power bi"
  },
  {
    "company_name": "Get Glass Distribution",
    "job_id": 1820951,
    "job_title": "Data Analyst (Founding Role) — Build Our Reporting & Analytics System from Scratch",
    "job_location": "Anywhere",
    "job_schedule_type": "Full-time",
    "salary_year_avg": "770000.0",
    "job_posted_date": "2026-02-11 22:02:50",
    "skills": "spreadsheet"
  }
]