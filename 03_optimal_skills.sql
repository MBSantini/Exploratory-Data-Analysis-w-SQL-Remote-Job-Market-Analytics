/*
Optimal Skills
Question: Which skills offer the best balance between high salary and high demand for Data Engineers?
- Identify the top 10 skills with the best combined score of salary and demand;
- Focus on remote job postings (job_work_from_home = TRUE);
- Only postings with a disclosed yearly salary (salary_year_avg IS NOT NULL);
- Demand must be greater than or equal to 100 postings with salary;
- Score (optimal_skills) = median salary x LN(demand) / 1,000,000;
- Why? Median salary alone favors niche skills with few postings, and demand alone favors skills that pay less. The score combines both.
- Why LN? The natural log reduces the weight of very large demand counts, so Python (1,133 postings) does not dominate by volume alone. Dividing by 1,000,000 only scales the score to a readable size.
*/


SELECT 
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 1) AS median_salary,
    COUNT(jpf.salary_year_avg) AS demand_remote_count,
    ROUND(LN(COUNT(jpf.salary_year_avg)), 1) AS ln_demand_count,
    ROUND(MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.salary_year_avg))/1000000, 2) AS optimal_skills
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
    optimal_skills DESC
LIMIT 10;


/*
Highlights:
- Terraform has the highest score (0.97) with the highest median salary ($184K), even with only 193 postings
- Python (0.95) is second. AWS and SQL tie at 0.91, with 783 and 1,128 postings
- Terraform ranks first with 193 postings, fewer than any other skill in the top 4
- Python, AWS and SQL score high with the most postings, which shows the core skills are strong choices too
- The LN scale: Python has about 6x the postings of Terraform, but its LN value is only about 1.3x higher (7.0 vs 5.3)
- Azure has 475 postings but the lowest median of the top 10 ($128K), so it ranks 9th

Key takeaways:
- Terraform wins on salary; Python wins on demand; the score balances both
- Demand alone does not guarantee salary: Azure has more postings than Kafka but pays less ($128K vs $145K)
- Java ranks 10th (0.77): same median as Python ($135K), but fewer postings (303 vs 1,133)

Result (top 10 skills by optimal score, with at least 100 postings with salary):

┌───────────┬───────────────┬─────────────────────┬─────────────────┬────────────────┐
│  skills   │ median_salary │ demand_remote_count │ ln_demand_count │ optimal_skills │
│  varchar  │    double     │        int64        │     double      │     double     │
├───────────┼───────────────┼─────────────────────┼─────────────────┼────────────────┤
│ terraform │      184000.0 │                 193 │             5.3 │           0.97 │
│ python    │      135000.0 │                1133 │             7.0 │           0.95 │
│ sql       │      130000.0 │                1128 │             7.0 │           0.91 │
│ aws       │      137320.3 │                 783 │             6.7 │           0.91 │
│ airflow   │      150000.0 │                 386 │             6.0 │           0.89 │
│ spark     │      140000.0 │                 503 │             6.2 │           0.87 │
│ kafka     │      145000.0 │                 292 │             5.7 │           0.82 │
│ snowflake │      135500.0 │                 438 │             6.1 │           0.82 │
│ azure     │      128000.0 │                 475 │             6.2 │           0.79 │
│ java      │      135000.0 │                 303 │             5.7 │           0.77 │
└───────────┴───────────────┴─────────────────────┴─────────────────┴────────────────┘

*/
