/*
Top Paying Skills
Question: What are the top paying skills for Data Engineers?
- Identify the top 25 highest-paying skills for Data Engineers;
- Focus on remote job postings (job_work_from_home = TRUE);
- Only postings with a disclosed yearly salary (salary_year_avg IS NOT NULL);
- Demand must be greater than or equal to 100 postings with salary;
- Why? Retrieves the top 25 skills with the highest median salaries in the remote jobs market, providing insights into the most lucrative skills for data engineers seeking remote work.
- Why the salary filter? The median uses only postings with salary. Counting demand on the same postings keeps this query consistent with query 03, so both use the same base.
*/


SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 2) AS median_salary,
    COUNT(jpf.salary_year_avg) AS demand_remote_count
FROM
    job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd 
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd 
    ON sjd.skill_id = sd.skill_id
WHERE
    jpf.job_title_short = 'Data Engineer'
    AND jpf.job_work_from_home IS TRUE
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY
    sd.skills
HAVING 
    COUNT(jpf.salary_year_avg) >= 100
ORDER BY 
    median_salary DESC
LIMIT 25;


/*
Highlights:
- Terraform leads at $184K, with 193 postings that disclose a salary. Kubernetes, Airflow and Kafka follow at $145K to $150.5K
- Python ($135K) and SQL ($130K) are in the top 25 too, with the most postings with salary in the list (1,133 and 1,128)
- Terraform is the only skill above $150.5K in the top 25
- Rust and Golang drop out of the list because they fall below the minimum of 100 postings with a salary: only 23 and 39 of their remote postings disclose one
- The top 5 are infrastructure, orchestration and processing skills: Terraform, Kubernetes, Airflow, Kafka and Spark

Key takeaways:
- Salary and demand are not the same ranking: Terraform pays most, while Python and SQL have the most postings
- Salary disclosure is rare for niche skills, so their high medians rest on few postings (Rust: 23 of 232)
- Core skills (Python, SQL, AWS) pay about $130K to $137K, but they are the most requested skills

Result (top 25 skills by median salary, with at least 100 postings with salary):

┌────────────┬───────────────┬─────────────────────┐
│   skills   │ median_salary │ demand_remote_count │
│  varchar   │    double     │        int64        │
├────────────┼───────────────┼─────────────────────┤
│ terraform  │      184000.0 │                 193 │
│ kubernetes │      150500.0 │                 147 │
│ airflow    │      150000.0 │                 386 │
│ kafka      │      145000.0 │                 292 │
│ spark      │      140000.0 │                 503 │
│ go         │      140000.0 │                 113 │
│ git        │      140000.0 │                 208 │
│ pyspark    │      140000.0 │                 152 │
│ aws        │     137320.31 │                 783 │
│ scala      │     137290.48 │                 247 │
│ gcp        │      136000.0 │                 196 │
│ mongodb    │      135750.0 │                 136 │
│ snowflake  │      135500.0 │                 438 │
│ github     │      135000.0 │                 127 │
│ docker     │      135000.0 │                 144 │
│ hadoop     │      135000.0 │                 198 │
│ bigquery   │      135000.0 │                 123 │
│ java       │      135000.0 │                 303 │
│ python     │      135000.0 │                1133 │
│ r          │      134775.0 │                 133 │
│ nosql      │      134415.0 │                 193 │
│ databricks │      132750.0 │                 266 │
│ mysql      │      130500.0 │                 101 │
│ redshift   │      130000.0 │                 274 │
│ sql        │      130000.0 │                1128 │
└────────────┴───────────────┴─────────────────────┘

*/