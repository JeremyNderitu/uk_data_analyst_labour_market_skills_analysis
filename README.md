# Which skills should aspiring UK Data Analysts learn first?

**An analysis of 5,070 UK Data Analyst job postings (October 2025 to September 2026) using SQL.**

## The answer

**Learn SQL first, then Excel and Power BI, then Python.** These four skills appear far more often than any others in UK Data Analyst postings. SQL is mentioned in almost half of them. If you're targeting remote roles, move Python and Tableau up the list: both appear noticeably more often in remote-flagged postings.

| Priority | Skill | Share of postings | Why |
|---|---|---:|---|
| 1 | SQL | 48.7% | Most requested skill overall and in remote roles |
| 2 | Excel | 42.1% | Near-universal in on-site and hybrid roles |
| 3 | Power BI | 40.1% | The dominant BI tool in the UK market, 2× Tableau |
| 4 | Python | 31.8% | Rises to 39.1% in remote-flagged roles |
| Next | Tableau, R | 18.8%, 10.8% | Worth adding for remote or specialist roles |

## Key findings

### 1. Four skills dominate demand

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/01_skill_demand_dark.png">
  <img src="assets/01_skill_demand.png" alt="Skill demand in UK Data Analyst postings">
</picture>

SQL appears in 2,468 of 5,070 eligible postings (48.7%), followed by Excel (42.1%), Power BI (40.1%) and Python (31.8%). The next skill, Tableau, drops to 18.8%. Beyond the top six, no skill reaches 10%. For someone choosing where to spend limited learning time, the top four are clearly the core.

The ranking holds under a sensitivity check. Removing the 48 postings titled "Data Architect", which may be misclassified, changes none of the top four ranks and moves their shares by less than 0.4 percentage points.

### 2. Remote roles lean more technical

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/02_remote_vs_not_flagged_dark.png">
  <img src="assets/02_remote_vs_not_flagged.png" alt="Skill demand by remote flag">
</picture>

SQL leads in both groups. Remote-flagged postings (322) mention Python (+7.9 pts), Tableau (+10.8 pts) and R (+9.0 pts) more often than postings not flagged remote (4,748), and Excel (−14.7 pts) and Power BI (−6.3 pts) less often. The remote group is small, so treat these gaps as directional rather than precise.

### 3. Salary data can't separate the skills

Only 11.7% of postings include an annual salary, and the currency isn't documented. Among those that do, postings mentioning Python and those that don't share the **same median advertised salary (40,000)**. So the claim that "Python pays more" isn't supported in this data. For that reason, the recommendation is based on **demand, not pay**.

## Hypotheses tested

| Hypothesis | Result |
|---|---|
| H1: SQL, Python, Power BI and Tableau each rank in the top five skills | **Supported.** They rank 1, 4, 3 and 5 |
| H2: Postings mentioning Python have a higher median salary than those that don't | **Not supported.** Both medians are 40,000 (n = 209 vs 385) |

## Data and scope

- **Source:** job-postings dataset from Luke Barousse's [SQL for Data Analytics](https://www.lukebarousse.com/) course. It has four tables in a star schema: `job_postings_fact`, `company_dim`, `skills_dim` and `skills_job_dim`.
- **Cohort:** `job_country = 'United Kingdom'`, `job_title_short = 'Data Analyst'`, posted 1 Oct 2025 to 30 Sep 2026. All seniority levels are included.

| Coverage measure | Value |
|---|---:|
| Eligible postings | 5,070 |
| With at least one recorded skill | 4,169 (82.2%) |
| With an annual salary | 594 (11.7%) |
| Remote-flagged | 322 (6.4%) |
| No seniority signal in the job title | 3,947 (77.9%) |

## Method and quality checks

The project follows five phases: **Ask → Prepare → Process → Analyse → Share**.

1. **Ask:** defined the audience (aspiring analysts), the decision (which skills to prioritise), the scope and two hypotheses before running any analysis.
2. **Prepare:** profiled monthly coverage (every month has 303 to 678 postings), skill coverage and salary coverage, and flagged 16 geographically uncertain postings.
3. **Process:** confirmed there are no duplicate postings, no duplicate posting–skill pairs and no orphaned skill links. Found 11 skills stored under more than one ID (for example `power bi` and `powerbi`) and merged them in a cleaned view, `skills_dim_clean`. This corrected Power BI from 1,945 to 2,033 postings.
4. **Analyse:** nine queries covering skill demand, a Data Architect sensitivity check, the remote comparison, seniority profiling and exploratory skill–pay analysis at three support thresholds (20, 30 and 50 salary observations).
5. **Share:** this README.

Skill share = postings mentioning the skill ÷ **all** eligible postings, so postings with no recorded skills are counted in the denominator rather than ignored.

## Limitations

- **Postings are adverts, not hires.** They show what employers ask for, not who gets hired or how many vacancies exist.
- **Skills are extracted, not verified.** 17.8% of postings have no recorded skills. Mentions don't distinguish essential from desirable skills.
- **"Go" and "C" are excluded** from the headline results. "Go" appears in about 6% of postings across every data role (Analyst, Engineer, Scientist alike), which points to the English word being picked up rather than the programming language.
- **Salary is exploratory only.** Coverage is low and the currency is undocumented. Any pay associated with a skill is not caused by it; seniority and location also play a part.
- **Results are not entry-level specific.** Most titles carry no seniority signal, so the ranking describes the broad Data Analyst category.
- **"Not flagged remote" doesn't confirm on-site work.**

## How to run it

1. Create the tables: `sql_load/CREATE_tables.sql` (PostgreSQL).
2. Load the four CSVs into those tables. The raw data isn't included in this repository; it's available through the course.
3. **Profiling and quality checks:** run files 1 to 6 in `1_pre_analysis_phase/`. These use the raw tables only.
4. **Create the cleaned skills view:** run file 7, `1_pre_analysis_phase/7_skill_label_standardisation.sql`. Step 1 creates `skills_dim_clean`; Steps 2 and 3 list the merged skill groups. The analysis queries depend on this view, so it must exist before step 5.
5. **Analysis:** run files 1 to 9 in `2_analysis_phase/` in order. Their outputs are the CSVs in `results/`.

```
├── 1_pre_analysis_phase/   Profiling, quality checks, skill-label cleaning
├── 2_analysis_phase/       Analysis queries 1 to 9
├── assets/                 Charts used in this README (light and dark versions)
├── docs/                   Project plan
├── foundational_queries/   Guided course queries (starting point)
├── results/                Aggregate CSV outputs
└── sql_load/               Table definitions
```

## Credits and my contribution

This project started from Luke Barousse's SQL for Data Analytics course; the `foundational_queries/` folder holds the guided queries. Everything else is my own work, built with AI assistance (Claude Code): the UK scope and cohort rules, the data-quality checks, the skill-label standardisation, the Data Architect sensitivity check, the remote comparison, the salary support thresholds, the hypotheses and the recommendation.
