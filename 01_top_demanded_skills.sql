

/*
Top Demanded Skills
Question: What are the top demanded skills for Data Engineers?
- Identify the top 10 in-demand-skills for Data Engineers;
- Focus on remote job postings (job_work_from_home = TRUE);
- Demand counts every remote posting for the skill, with or without a disclosed salary,
  because this query does not use salary data. Query 02 and 03 use only postings with salary.
- Why? Retrieves the top 10 skills with the highest demand in the remote jobs market, providing insights into the most valuable skills for data engineers seeking remote work.
*/


SELECT 
    sd.skills,
    COUNT(sjd.skill_id) AS demand_remote_count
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
    sd.skills
ORDER BY 
    demand_remote_count DESC
LIMIT 10;


/*
Highlights:
- SQL and Python lead by far, with around 29,000 job postings each, over 60% more than the next skill
- Cloud platforms come next: AWS at ~18,000 postings and Azure at ~14,000
- Apache Spark completes the top 5 with nearly 13,000 postings, showing demand for big data processing skills

Key takeaways:
- SQL and Python are the foundation: only 445 postings separate them
- AWS is the most requested cloud, with about 1.3x the postings of Azure and 2.8x those of GCP
- Spark and Airflow are the most requested data processing and orchestration tools
- Snowflake and Databricks are practically tied, with a gap of only ~5%
- Java is a secondary language: Python appears in about 4x as many postings

Result (top 10 skills by remote postings):

┌────────────┬─────────────────────┐
│   skills   │ demand_remote_count │
│  varchar   │        int64        │
├────────────┼─────────────────────┤
│ sql        │               29221 │
│ python     │               28776 │
│ aws        │               17823 │
│ azure      │               14143 │
│ spark      │               12799 │
│ airflow    │                9996 │
│ snowflake  │                8639 │
│ databricks │                8183 │
│ java       │                7267 │
│ gcp        │                6446 │
└────────────┴─────────────────────┘
*/