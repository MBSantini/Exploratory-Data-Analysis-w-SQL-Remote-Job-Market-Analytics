# 📊 Exploratory Data Analysis w/ SQL: Remote Job Market Analytics

![Project overview](Images/1_1_Project1_EDA.png)

This project explores remote job postings for Data Engineers with SQL. It shows which skills employers request most, which skills pay the most, which skills balance pay and demand, how the top skills rank month by month, and how many jobs are posted each month. All queries run on DuckDB and MotherDuck.

The project demonstrates my ability to **write SQL analysis across tables: joining tables, aggregating results, handling missing data, designing a custom score, ranking skills with window functions, tracking monthly trends with date grouping, and turning query results into business findings**.

## 📌 Executive Summary (For Hiring Managers)

- **Project scope:** Built 5 analytical queries that answer key questions about the remote data engineer job market
- **Period:** January 2023 to June 2025 (30 months)
- **Data modeling:** a postings fact table joined to company, skill and bridge tables
- **Analytics:** demand ranking, salary ranking, a combined salary-and-demand score, the monthly ranking of skills, and monthly job demand
- **Outcomes:** findings on the most requested and best-paid skills, how the top skills rank over time, and how monthly demand changes, documented with each query

### Main Queries

- [01_top_demanded_skills.sql](01_top_demanded_skills.sql): most requested skills
- [02_top_paying_skills.sql](02_top_paying_skills.sql): highest median salaries
- [03_optimal_skills.sql](03_optimal_skills.sql): salary and demand score
- [04_skill_ranking_trend.sql](04_skill_ranking_trend.sql): monthly ranking of the top skills
- [05_monthly_job_demand.sql](05_monthly_job_demand.sql): total remote Data Engineer postings per month

## 📌 Problem & Context

Data Engineers choose which skills to learn next. Job postings show what employers ask for, but frequency alone does not show which skills pay well. This project answers five business questions:

1. Which skills are requested most in remote Data Engineer postings?
2. Which skills have the highest median salary?
3. Which skills balance high salary with high demand?
4. How does the monthly ranking of the top skills change over time?
5. How many remote Data Engineer jobs are posted each month?

The dataset uses four linked tables built using a star schema design:

![Table structure](Images/1_2_Data_Warehouse.png)

- `job_postings_fact` (fact table): one row per job posting, with title, work type, location, posted date and salary
- `company_dim` (dimension table): one row per company, linked to postings by `company_id`
- `skills_dim` (dimension table): one row per skill, with its name and type
- `skills_job_dim` (bridge table): links postings and skills through `job_id` and `skill_id`. One posting can require many skills, and one skill can appear in many postings, so this table connects the two sides

Each query takes one of the questions above and applies it to Data Engineer postings. It filters the postings, joins the tables it needs, and returns the answer.

## 📌 Tech Stack

- Query Engine: DuckDB for fast OLAP-style analytical queries
- Language: SQL (ANSI-style with analytical functions)
- Data Model: Star schema with fact, dimension and bridge tables
- Development: VS Code for SQL editing and the terminal for the DuckDB CLI
- Version Control: Git/GitHub for versioned SQL scripts

## 📌 Data Source

- Source: `data_jobs`, the MotherDuck database shared in Luke Barousse's [SQL for Data Engineering course](https://github.com/lukebarousse/SQL_Data_Engineering_Course). It already has the four tables used here
- Downloaded: 21/12/2026
- Related dataset: [data_jobs on Hugging Face](https://huggingface.co/datasets/lukebarousse/data_jobs) (Apache-2.0). It is a single flat table, so the queries do not run on it directly

## 📌 How to Reproduce

1. Install the DuckDB CLI and create a free [MotherDuck](https://motherduck.com) account.
2. Open `duckdb` in the terminal and attach the shared database for your region. Run only the line that matches it:

   ```sql
   -- us-east-1 or eu-central-1
   ATTACH 'md:_share/data_jobs/87603155-cdc7-4c80-85ad-3a6b0d760d93' AS data_jobs;
   -- us-west-2
   ATTACH 'md:_share/data_jobs/a94f9b8a-2b8a-473f-bb86-de09552f052d' AS data_jobs;
   -- eu-west-1
   ATTACH 'md:_share/data_jobs/058ad1f4-939b-4998-95e1-0df8f8644f3c' AS data_jobs;
   -- ap-northeast-1
   ATTACH 'md:_share/data_jobs/bfebcfd1-016a-4f13-87b1-e6cb852eda98' AS data_jobs;
   -- ap-southeast-2
   ATTACH 'md:_share/data_jobs/dddd85e6-ba93-40d0-8649-bc91194f0afe' AS data_jobs;
   -- eastus (Azure)
   ATTACH 'md:_share/data_jobs/cc8454c8-5dd6-4034-bdef-057a855c3877' AS data_jobs;
   -- uksouth (Azure)
   ATTACH 'md:_share/data_jobs/be5e4b1c-eaa8-4600-a051-b382c9ad8c11' AS data_jobs;
   ```

   Then run `USE data_jobs;`. The database has the four tables that the queries use: `job_postings_fact`, `company_dim`, `skills_dim` and `skills_job_dim`.
3. Install the pinned version of DuckDB from `requirements.txt`, for example with `pip install -r requirements.txt`. The queries need only DuckDB.
4. Run queries 01 to 05, in the order listed in Main Queries. Each file shows its expected output in its comments.

The charts in `Images/` were generated with Claude, from my SQL results.

## 📌 Repository Structure

```
EDA/
├── 01_top_demanded_skills.sql        top 10 skills by remote postings
├── 02_top_paying_skills.sql          top 25 skills by median salary
├── 03_optimal_skills.sql             top 10 skills by salary and demand score
├── 04_skill_ranking_trend.sql        monthly ranking of the top skills
├── 05_monthly_job_demand.sql         total remote Data Engineer postings per month
├── Images/                           images used in this README
├── requirements.txt                  pinned Python packages
└── README.md
```

## 📌 Analysis Overview

All queries are in this folder. Each one answers one of the business questions in Problem & Context.

### Key Insights

- SQL (29,221) and Python (28,776) lead demand, with AWS (17,823) and Azure (14,143) next
- Terraform has the highest median salary ($184K) among postings with a salary, with 193 of them
- Airflow ($150K, 386 postings) and Kubernetes ($150.5K, 147 postings) pay less than Terraform. Airflow has twice as many postings as Terraform (386 vs 193)
- Python ($135K) and SQL ($130K) pay less than the top skills, but they have the most postings with a salary
- The minimum of 100 postings with a salary removes Rust (23) and the `golang` label (39) from the salary ranking. The same language also appears as `go`, which stays in it ($140K, 113 postings)
- Monthly remote Data Engineer postings fall from 1,926 in August 2024 to 1,113 in September and 397 in October, and stay between 338 and 742 until June 2025

#### [Top Demanded Skills](01_top_demanded_skills.sql)

![Top 10 skills in remote Data Engineer postings](Images/1_4_Top_Demanded_Skills.png)

SQL and Python lead, with about 29,000 postings each, roughly 60% more than AWS (about 18,000). Azure has about 14,000.

#### [Salary vs Demand](02_top_paying_skills.sql)

![Median salary vs number of postings with salary](Images/1_5_Salary_vs_Demand.png)

Terraform pays the most, but only 193 of its postings disclose a salary. Python and SQL have the most postings with a salary, but not the highest medians: Python sits mid-table in the top 25 ($135K, tied with five other skills), and SQL ties for the lowest ($130K). The 100-posting minimum removes Rust and the `golang` label. By median, Rust ($210K) would rank first, and `golang` ($184K) would tie with Terraform for second. The `go` label, for the same language, stays in the ranking with $140K.

#### [Optimal Skills](03_optimal_skills.sql)

| Rank | Skill | Median salary | Postings with salary | Score |
|---|---|---|---|---|
| 1 | Terraform | $184,000 | 193 | 0.97 |
| 2 | Python | $135,000 | 1,133 | 0.95 |
| 3 | AWS | $137,320 | 783 | 0.91 |
| 4 | SQL | $130,000 | 1,128 | 0.91 |
| 5 | Airflow | $150,000 | 386 | 0.89 |
| 6 | Spark | $140,000 | 503 | 0.87 |
| 7 | Snowflake | $135,500 | 438 | 0.82 |
| 8 | Kafka | $145,000 | 292 | 0.82 |
| 9 | Azure | $128,000 | 475 | 0.79 |
| 10 | Java | $135,000 | 303 | 0.77 |

Score = median salary × LN(postings with salary) / 1,000,000. Skills with the same rounded score are ordered by the unrounded value.

Terraform ranks first because its median is far above the others, even with only 193 postings with a salary. Python and SQL rank high on volume, not on salary. Azure has more postings than Kafka but a lower median, so it ranks below it.

#### [Monthly Skill Ranking](04_skill_ranking_trend.sql)

The heatmap shows the top 10 skills for each month, from 2023-01 to 2025-06. The number in each cell is the skill's rank that month (1 = most remote postings). Grey cells mean the skill was not in the top 10 that month.

![Monthly skill ranking heatmap](Images/1_3_Skill_Ranking_Heatmap.png)

- SQL and Python are in the top 2 in all 30 months. SQL is rank 1 in 21 months and Python in 9
- AWS, Azure, Spark and Airflow stay in the top 10 in all 30 months
- GCP first enters the top 10 in August 2023, then leaves and returns several times. Scala leaves after September 2024, Kafka after February 2025 and Java after March 2025

Rank shows position, not market size. A skill can keep rank 1 while the total number of postings falls. See the monthly total below.

#### [Monthly Remote Postings](05_monthly_job_demand.sql)

![Remote Data Engineer postings per month](Images/1_6_Monthly_Demand.png)

The monthly total falls sharply in September and October 2024 (1,926 to 1,113 to 397) and stays much lower through June 2025. Compare a skill's count in query 04 with this total before concluding that its demand dropped.

## 📌 Limitations

- **Small salary base.** Only 1,576 of 43,853 remote postings (3.6%) disclose a salary. The medians in queries 02 and 03 come from employers who chose to share pay, so they may not represent all postings.
- **Partial 2025.** The data covers January 2023 to June 2025. 2025 has six months, so do not compare it with full years.
- **Unexplained drop.** Postings fall from about 1,900 in August 2024 to about 1,100 in September and about 400 in October. The cause is not investigated.
- **Score is for ranking.** The score in query 03 (median × LN(demand) / 1,000,000) orders skills. Its values have no unit.
- **Ties.** Where skills tie, `ROW_NUMBER` picks one arbitrarily. Their order can change between runs.
- **Duplicate label.** The data has both `go` and `golang` for the same language. The queries count them as separate skills.
- **Remote flag.** Remote means `job_work_from_home = TRUE`. The 37 postings labeled `job_location = 'Anywhere'` without this flag are not counted.

## 📌 SQL Skills Demonstrated

- **Query design:** multi-table `INNER JOIN`, filtering with `WHERE`, sorting with `ORDER BY`, limiting with `LIMIT`
- **CTE:** `WITH` to split a query into named steps
- **Window functions:** `ROW_NUMBER() OVER (PARTITION BY month ORDER BY count DESC)` to rank skills within each month
- **Subqueries:** filtering a window function result in an outer query, because window functions cannot go in `WHERE`
- **Aggregations:** `COUNT`, `COUNT(DISTINCT)`, `MEDIAN`, `ROUND`, `LN`
- **Dates:** `DATE_TRUNC('month', ...)` to group postings by month
- **Grouping:** `GROUP BY` with `HAVING` to filter on aggregated values
- **Missing values:** `IS NOT NULL` for salary, and `IS TRUE` for boolean columns
- **Readability:** column aliases, and comments that give each query's question, results, highlights and takeaways
