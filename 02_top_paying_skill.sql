-- Question: What are the hight-paying skills for data engineers?
--     Calcualte the median salary for each  skill required in data engineer position
--     Focus on remote positions with specified salaries
--     Include skill frequency to identify both salary and demand
--     Why?
--         Help indentify which skills comamand the higtest compensation while also showing how common those skills are, providing a more complete picture for skill development priorities.
--         The median is used instead of the average to reduce the impact of outlier salaries

.table

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_skill
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE job_work_from_home = TRUE
    AND job_title_short = 'Data Engineer'
GROUP BY sd.skills
HAVING COUNT(jpf.*) > 100
ORDER BY median_salary DESC
LIMIT 25;

/*
## Conclusion: What Are the Highest-Paying Skills for Data Engineers?

Based on the analysis of remote Data Engineer positions with specified salaries, **Rust has the highest median salary at 210,000**, with a skill demand frequency of 232. Golang and Terraform rank second, both with a median salary of 184,000. However, Terraform has significantly higher demand, appearing 3,248 times compared to Golang's 912 times.

When considering both salary and market demand, **Airflow and Kubernetes stand out as particularly valuable skills**. Airflow has a median salary of 150,000 and a demand frequency of 9,996, while Kubernetes has a median salary of 150,500 and a demand frequency of 4,202. Terraform is also worth highlighting, offering a relatively high median salary of 184,000 with strong market demand.

Overall, although Rust offers the highest median salary, its demand frequency is relatively low. In contrast, Terraform, Airflow, and Kubernetes demonstrate a stronger balance between salary potential and market demand.

**In conclusion,** skill development should not be based on salary alone. Considering both compensation and market demand provides a more balanced perspective when identifying valuable


┌────────────┬───────────────┬──────────────┐
│   skills   │ median_salary │ demand_skill │
│  varchar   │    double     │    int64     │
├────────────┼───────────────┼──────────────┤
│ rust       │      210000.0 │          232 │
│ golang     │      184000.0 │          912 │
│ terraform  │      184000.0 │         3248 │
│ spring     │      175500.0 │          364 │
│ neo4j      │      170000.0 │          277 │
│ gdpr       │      169616.0 │          582 │
│ zoom       │      168438.0 │          127 │
│ graphql    │      167500.0 │          445 │
│ mongo      │      162250.0 │          265 │
│ fastapi    │      157500.0 │          204 │
│ django     │      155000.0 │          265 │
│ bitbucket  │      155000.0 │          478 │
│ crystal    │      154224.0 │          129 │
│ atlassian  │      151500.0 │          249 │
│ c          │      151500.0 │          444 │
│ typescript │      151000.0 │          388 │
│ kubernetes │      150500.0 │         4202 │
│ airflow    │      150000.0 │         9996 │
│ ruby       │      150000.0 │          736 │
│ css        │      150000.0 │          262 │
│ node       │      150000.0 │          179 │
│ redis      │      149000.0 │          605 │
│ vmware     │      148798.0 │          136 │
│ ansible    │      148798.0 │          475 │
│ jupyter    │      147500.0 │          400 │
└────────────┴───────────────┴──────────────┘

*/
