-- Question : What are th most in-demand skills for data engineers?
--     -identify the top 10 in-demand skills for data engineers
--     -Focus on remote job postings
--     -Why?
--         -Retireves the top 10 skills with the hightest demand in the remote job market. providing insights into the most valuable skills for data engineers seeking remote work


.table

EXPLAIN ANALYZE
SELECT
    sd.skills,
    COUNT(DISTINCT jpf.job_id)
FROM job_postings_fact AS jpf
LEFT JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE jpf.job_title_short LIKE 'Data Engineer'
    AND jpf.job_work_from_home = TRUE
GROUP BY sd.skills
ORDER BY COUNT(DISTINCT jpf.job_id) DESC
LIMIT 10;

/*
Summary:

Based on remote Data Engineer job postings, SQL and Python are the two most in-demand skills, appearing in 38,368 and 38,117 job postings, respectively. AWS ranks third with 24,514 postings, followed by Azure (18,707) and Spark (17,591).

Other highly demanded skills include Airflow, Snowflake, Databricks, Java, and Kafka.

Why?

These results suggest that employers prioritize strong SQL and Python skills for data engineering roles, as they are essential for data manipulation, processing, and automation. Cloud platforms such as AWS and Azure are also highly valued because they support scalable data infrastructure. Additionally, tools like Spark, Airflow, Snowflake, Databricks, and Kafka are important for building, managing, and processing large-scale data pipelines.

Overall, SQL and Python are the most essential skills for aspiring Data Engineers seeking remote opportunities, followed by cloud platforms and big data technologies.
┌────────────┬────────────────────────────┐
│   skills   │ count(DISTINCT jpf.job_id) │
│  varchar   │           int64            │
├────────────┼────────────────────────────┤
│ sql        │                      38368 │
│ python     │                      38117 │
│ aws        │                      24514 │
│ azure      │                      18707 │
│ spark      │                      17591 │
│ airflow    │                      13395 │
│ snowflake  │                      11781 │
│ databricks │                      10962 │
│ java       │                       9993 │
│ kafka      │                       9315 │
└────────────┴────────────────────────────┘

*/


-- Answer
SELECT
    sd.skills,
    COUNT(jpf.*) AS demand_count
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE
    job_title_short = 'Data Engineer'
    AND
    job_work_from_home = TRUE
GROUP BY sd.skills
ORDER BY demand_count DESC
LIMIT 10;


/*
┌────────────┬──────────────┐
│   skills   │ demand_count │
│  varchar   │    int64     │
├────────────┼──────────────┤
│ sql        │        29221 │
│ python     │        28776 │
│ aws        │        17823 │
│ azure      │        14143 │
│ spark      │        12799 │
│ airflow    │         9996 │
│ snowflake  │         8639 │
│ databricks │         8183 │
│ java       │         7267 │
│ gcp        │         6446 │
└────────────┴──────────────┘
*/


SELECT
    job_title_short,
    COUNT(*) AS total_jobs
FROM job_postings_fact
WHERE job_title_short LIKE '%Data Engineer%'
    AND job_work_from_home = TRUE
GROUP BY job_title_short
ORDER BY total_jobs DESC;