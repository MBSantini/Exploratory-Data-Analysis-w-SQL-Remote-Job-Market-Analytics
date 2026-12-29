/*
Skill Ranking Trend
Question: How does the monthly ranking of the top skills for Data Engineers change over time?
- Top skills: dynamic. For each month, the top 10 skills for Data Engineers by number of remote postings in that month. The list can change from month to month;
- Focus on remote job postings (job_work_from_home = TRUE) with job_title_short = 'Data Engineer';
- Group the postings by month and year, using job_posted_date. Sort by month, then by skill;
- Grain: one row per skill per month, with the number of remote postings that mention the skill;
- Ranking only: the output shows positions, not market size. For the monthly total, see 05_monthly_job_demand.sql;
- Why? Shows which skills stay in the top 10 each month and which enter or leave. This helps see which skills are gaining or losing rank.
*/


WITH skill_count AS(
    SELECT 
        sd.skills,
        COUNT(sjd.skill_id) AS demand_remote_count,
        DATE_TRUNC('month', jpf.job_posted_date) AS month
    FROM
        job_postings_fact AS jpf
    INNER JOIN
        skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
    INNER JOIN
        skills_dim AS sd ON sjd.skill_id = sd.skill_id
    WHERE
        jpf.job_title_short = 'Data Engineer'
        AND jpf.job_work_from_home IS TRUE
    GROUP BY
        sd.skills,
        DATE_TRUNC('month', jpf.job_posted_date)
)
SELECT 
    month,
    skills,
    demand_remote_count
FROM (
    SELECT 
        month,
        skills,
        demand_remote_count,
        ROW_NUMBER() OVER (PARTITION BY month ORDER BY demand_remote_count DESC) AS skill_rank
    FROM
        skill_count
) ranked_skills
WHERE
    skill_rank <= 10
ORDER BY
    month ASC,
    skill_rank ASC;


/*
Highlights:
- SQL and Python are in the top 2 in all 30 months
- SQL is rank 1 in 21 months, Python in 9 months
- AWS, Azure, Spark and Airflow stay in the top 10 in all 30 months
- Snowflake is in the top 10 in 29 months, Databricks in 28 months

Key takeaways:
- The top 10 changes most after 2024. Scala leaves after 2024-09, Kafka after 2025-02, Java after 2025-03
- GCP enters in 2023-07 and stays in 13 months. BigQuery enters in 2025-05 and stays in 2 months
- Redshift, Git and Tableau appear only in a few months, so their ranks are less reliable
- Ranks show position, not market size. Compare with query 05 before saying a skill lost demand

Result (300 rows = 10 skills x 30 months, from 2023-01 to 2025-06).

┌─────────────────────┬────────────┬─────────────────────┐
│        month        │   skills   │ demand_remote_count │
│      timestamp      │  varchar   │        int64        │
├─────────────────────┼────────────┼─────────────────────┤
│ 2023-01-01 00:00:00 │ sql        │                1314 │
│ 2023-01-01 00:00:00 │ python     │                1298 │
│ 2023-01-01 00:00:00 │ aws        │                 814 │
│ 2023-01-01 00:00:00 │ spark      │                 692 │
│ 2023-01-01 00:00:00 │ azure      │                 677 │
│ 2023-01-01 00:00:00 │ airflow    │                 429 │
│ 2023-01-01 00:00:00 │ java       │                 403 │
│ 2023-01-01 00:00:00 │ kafka      │                 384 │
│ 2023-01-01 00:00:00 │ scala      │                 374 │
│ 2023-01-01 00:00:00 │ snowflake  │                 338 │
│ 2023-02-01 00:00:00 │ sql        │                1067 │
│ 2023-02-01 00:00:00 │ python     │                1059 │
│ 2023-02-01 00:00:00 │ aws        │                 693 │
│ 2023-02-01 00:00:00 │ spark      │                 547 │
│ 2023-02-01 00:00:00 │ azure      │                 538 │
│ 2023-02-01 00:00:00 │ snowflake  │                 332 │
│ 2023-02-01 00:00:00 │ java       │                 324 │
│ 2023-02-01 00:00:00 │ kafka      │                 320 │
│ 2023-02-01 00:00:00 │ airflow    │                 313 │
│ 2023-02-01 00:00:00 │ scala      │                 298 │
│          ·          │  ·         │                  ·  │
│          ·          │  ·         │                  ·  │
│          ·          │  ·         │                  ·  │
│ 2025-05-01 00:00:00 │ sql        │                 296 │
│ 2025-05-01 00:00:00 │ python     │                 279 │
│ 2025-05-01 00:00:00 │ aws        │                 186 │
│ 2025-05-01 00:00:00 │ azure      │                 135 │
│ 2025-05-01 00:00:00 │ spark      │                 119 │
│ 2025-05-01 00:00:00 │ snowflake  │                  96 │
│ 2025-05-01 00:00:00 │ airflow    │                  85 │
│ 2025-05-01 00:00:00 │ databricks │                  80 │
│ 2025-05-01 00:00:00 │ gcp        │                  75 │
│ 2025-05-01 00:00:00 │ bigquery   │                  61 │
│ 2025-06-01 00:00:00 │ python     │                 259 │
│ 2025-06-01 00:00:00 │ sql        │                 252 │
│ 2025-06-01 00:00:00 │ aws        │                 165 │
│ 2025-06-01 00:00:00 │ azure      │                 134 │
│ 2025-06-01 00:00:00 │ spark      │                  94 │
│ 2025-06-01 00:00:00 │ snowflake  │                  92 │
│ 2025-06-01 00:00:00 │ airflow    │                  90 │
│ 2025-06-01 00:00:00 │ gcp        │                  80 │
│ 2025-06-01 00:00:00 │ databricks │                  80 │
│ 2025-06-01 00:00:00 │ bigquery   │                  63 │
└─────────────────────┴────────────┴─────────────────────┘
*/

