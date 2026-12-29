/*
Monthly Job Demand
Question: How many remote Data Engineer jobs were posted each month?
- Count each remote Data Engineer posting once, using job_posted_date;
- Focus on remote job postings (job_work_from_home = TRUE) with job_title_short = 'Data Engineer';
- Include postings with no skill listed, so the total is the full market size;
- Grain: one row per month;
- Why? Gives the total number of postings each month. Compare the skill counts from 04 with this total, to tell a drop in one skill from a drop in the whole market.
*/


SELECT
    DATE_TRUNC('month', job_posted_date) AS month,
    COUNT(DISTINCT job_id) AS demand_remote_count
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Engineer'
    AND job_work_from_home IS TRUE
GROUP BY
    DATE_TRUNC('month', job_posted_date)
ORDER BY
    month ASC; 


/*
Highlights:
- From 2023-01 to 2024-08, the monthly total ranges from 1,370 (2023-08) to 2,501 (2024-02)
- The total drops from 1,113 in 2024-09 to 397 in 2024-10
- From 2024-10 to 2025-06, the total stays between 338 (2024-11) and 742 (2025-01)

Key takeaways:
- Before saying a skill lost demand, compare its count in query 04 with this total

Result (remote Data Engineer postings per month):

┌─────────────────────┬─────────────────────┐
│        month        │ demand_remote_count │
│      timestamp      │        int64        │
├─────────────────────┼─────────────────────┤
│ 2023-01-01 00:00:00 │                2004 │
│ 2023-02-01 00:00:00 │                1655 │
│ 2023-03-01 00:00:00 │                1776 │
│ 2023-04-01 00:00:00 │                1413 │
│ 2023-05-01 00:00:00 │                1490 │
│ 2023-06-01 00:00:00 │                1701 │
│ 2023-07-01 00:00:00 │                1645 │
│ 2023-08-01 00:00:00 │                1370 │
│ 2023-09-01 00:00:00 │                2011 │
│ 2023-10-01 00:00:00 │                2319 │
│ 2023-11-01 00:00:00 │                2003 │
│ 2023-12-01 00:00:00 │                1897 │
│ 2024-01-01 00:00:00 │                2357 │
│ 2024-02-01 00:00:00 │                2501 │
│ 2024-03-01 00:00:00 │                2337 │
│ 2024-04-01 00:00:00 │                2044 │
│ 2024-05-01 00:00:00 │                2011 │
│ 2024-06-01 00:00:00 │                1694 │
│ 2024-07-01 00:00:00 │                2109 │
│ 2024-08-01 00:00:00 │                1926 │
│ 2024-09-01 00:00:00 │                1113 │
│ 2024-10-01 00:00:00 │                 397 │
│ 2024-11-01 00:00:00 │                 338 │
│ 2024-12-01 00:00:00 │                 668 │
│ 2025-01-01 00:00:00 │                 742 │
│ 2025-02-01 00:00:00 │                 600 │
│ 2025-03-01 00:00:00 │                 601 │
│ 2025-04-01 00:00:00 │                 343 │
│ 2025-05-01 00:00:00 │                 413 │
│ 2025-06-01 00:00:00 │                 375 │
└─────────────────────┴─────────────────────┘

*/