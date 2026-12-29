# 📊 Exploratory Data Analysis w/ SQL: Remote Job Market Analytics

![Project overview](Images/1_1_Project1_EDA.png)

This project explores remote job postings for Data Engineers with SQL. It shows which skills employers request most, which skills pay the most, and which skills balance pay and demand. All queries run on DuckDB and MotherDuck.

The project demonstrates my ability to **write SQL analysis across tables: joining tables, aggregating results, handling missing data, designing a custom score, and turning query results into business findings**.

## 📌 Executive Summary (For Hiring Managers)

- **Project scope:** remote Data Engineer job postings, to show which skills to learn next
- **Period:** January 2023 to June 2025 (30 months)
- **Data modeling:** a postings fact table joined to company, skill and bridge tables
- **Analytics:** demand ranking, salary ranking, a combined salary-and-demand score, the monthly ranking of skills, and monthly job demand
- **Outcomes:** findings on the most requested and best-paid skills, documented with each query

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

- Source: [Dataset (Hugging Face)](https://huggingface.co/datasets/lukebarousse/data_jobs)
- Downloaded: 21/12/2026
- License: Apache-2.0, as listed on the Hugging Face dataset card

## 📌 How to Reproduce

1. Get the dataset from the Source link above.
2. Load its four tables into DuckDB or MotherDuck, with these names: `job_postings_fact`, `company_dim`, `skills_dim` and `skills_job_dim`. The queries use these names.
3. Create a Python environment in the project folder, and install the pinned packages from `requirements.txt`. The queries need only DuckDB, but the charts need the other packages.
4. Run queries 01 to 06, in the order listed in Main Queries. Each file shows its expected output in its comments.

The charts in `Images/` were generated with Claude, from my SQL results. No script in this folder regenerates them yet.

## 📌 Repository Structure

```
EDA/
├── 01_top_demanded_skills.sql        top 10 skills by remote postings
├── 02_top_paying_skills.sql          top 25 skills by median salary
├── 03_optimal_skills.sql             top 10 skills by salary and demand score
├── 04_skill_ranking_trend.sql        monthly ranking of the top skills
├── 05_monthly_job_demand.sql         total remote Data Engineer postings per month
├── Images/                           images used in this README
└── README.md
```

## 📌 Analysis Overview

All queries are in this folder. Each one answers one of the business questions in Problem & Context.

### Key Insights

- SQL (29,221) and Python (28,776) lead demand, with AWS (17,823) and Azure (14,143) next
- Terraform has the highest median salary ($184K) among postings with a salary, with 193 of them
- Airflow ($150K, 386 postings) and Kubernetes ($150.5K, 147 postings) pay less than Terraform. Airflow has twice as many postings as Terraform (386 vs 193)
- Python ($135K) and SQL ($130K) pay less than the top skills, but they have the most postings with a salary
- Rust and Golang drop out of the salary ranking because they fall below the minimum of 100 postings with a salary: only 23 and 39 of their postings disclose one
- Monthly remote Data Engineer postings fall from 1,113 in September 2024 to 397 in October 2024, and stay between 338 and 742 until June 2025

#### [Top Demanded Skills](01_top_demanded_skills.sql)

![Top 10 skills in remote Data Engineer postings](Images/1_4_Top_Demanded_Skills.png)

SQL and Python lead, with about 29,000 postings each, roughly 60% more than AWS (about 18,000). Azure has about 14,000.

#### [Salary vs Demand](02_top_paying_skills.sql)

![Median salary vs number of postings with salary](Images/1_5_Salary_vs_Demand.png)

Terraform pays the most, but has few postings. Python and SQL have the most postings with a salary, but their medians sit at the bottom of the top 25 ($135K and $130K). The 100-posting minimum removes Rust and Golang. By median, Rust ($210K) would rank first, and Golang ($184K) would tie with Terraform for second.

#### [Optimal Skills](03_optimal_skills.sql)

| Rank | Skill | Median salary | Postings with salary | Score |
|---|---|---|---|---|
| 1 | Terraform | $184,000 | 193 | 0.97 |
| 2 | Python | $135,000 | 1,133 | 0.95 |
| 3 | SQL | $130,000 | 1,128 | 0.91 |
| 4 | AWS | $137,320 | 783 | 0.91 |
| 5 | Airflow | $150,000 | 386 | 0.89 |
| 6 | Spark | $140,000 | 503 | 0.87 |
| 7 | Kafka | $145,000 | 292 | 0.82 |
| 8 | Snowflake | $135,500 | 438 | 0.82 |
| 9 | Azure | $128,000 | 475 | 0.79 |
| 10 | Java | $135,000 | 303 | 0.77 |

Terraform ranks first because it combines the highest median with a solid number of postings. Python and SQL rank high on volume, not on salary. Azure has more postings than Kafka but a lower median, so it ranks below it.

#### [Monthly Skill Ranking](04_skill_ranking_trend.sql)

The heatmap shows the top 10 skills for each month, from 2023-01 to 2025-06. The number in each cell is the skill's rank that month (1 = most remote postings). Grey cells mean the skill was not in the top 10 that month.

![Monthly skill ranking heatmap](Images/1_3_Skill_Ranking_Heatmap.png)

- SQL and Python are in the top 2 in all 30 months. SQL is rank 1 in 21 months and Python in 9
- AWS, Azure, Spark and Airflow stay in the top 10 in all 30 months
- GCP enters the top 10 in July 2023. Scala leaves after September 2024, Kafka after February 2025 and Java after March 2025

Rank shows position, not market size. A skill can keep rank 1 while the total number of postings falls. See the monthly total below.

#### [Monthly Remote Postings](05_monthly_job_demand.sql)

![Remote Data Engineer postings per month](Images/1_6_Monthly_Demand.png)

The monthly total falls sharply in October 2024 and stays much lower through June 2025. Compare a skill's count in query 04 with this total before concluding that its demand dropped.

## 📌 Limitations

- **Small salary base.** Only 1,576 of 43,853 remote postings (3.6%) disclose a salary. The medians in queries 02 and 03 come from employers who chose to share pay, so they may not represent all postings.
- **Partial 2025.** The data covers January 2023 to June 2025. 2025 has six months, so do not compare it with full years.
- **Unexplained drop.** Postings fall from about 1,100 to about 400 in October 2024. The cause is not investigated.
- **Score is for ranking.** The score in query 03 (median × LN(demand)) orders skills. Its values have no unit.
- **Ties.** Where skills tie, `ROW_NUMBER` picks one arbitrarily. Their order can change between runs.
- **Remote flag.** Remote means `job_work_from_home = TRUE`. Postings labeled `job_location = 'Anywhere'` without this flag are not counted, 37 postings are not counted.

## 📌 SQL Skills Demonstrated

- **Query design:** multi-table `INNER JOIN`, filtering with `WHERE`, sorting with `ORDER BY`, limiting with `LIMIT`
- **Common table expressions:** `WITH` to split a query into named steps (query 04)
- **Window functions:** `ROW_NUMBER() OVER (PARTITION BY month ORDER BY count DESC)` to rank skills within each month (query 04)
- **Subqueries:** filtering a window function result in an outer query, because window functions cannot go in `WHERE` (query 04)
- **Aggregations:** `COUNT`, `COUNT(DISTINCT)`, `MEDIAN`, `ROUND`, `LN`
- **Dates:** `DATE_TRUNC('month', ...)` to group postings by month (queries 04 and 05)
- **Grouping:** `GROUP BY` with `HAVING` to filter on aggregated values
- **Missing values:** `IS NOT NULL` for salary, and `IS TRUE` for boolean columns
- **Readability:** column aliases, and comments that give each query's question, results, highlights and takeaways
