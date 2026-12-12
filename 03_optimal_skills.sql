/*
Question :
-What are the most option skills for data engineer-balancing both demand and salary?
    - Create a ranking colunm that comboines demand count are median salary to identify the most valuable skills.
    - Focus only on remote Data Engineer position with sceified annual salaries.
    -Why
        - This approach highllights skills that balance market demand and financial reward. it weight skills appropriately, rather than letting rare, outlier skills distort the results.
*/

SELECT
    sd.skills,
    ROUND(MEDIAN(jpf.salary_year_avg), 0) AS median_salary,
    COUNT(jpf.*) AS demand_count,
    ROUND(LN(COUNT(jpf.*)), 1) AS ln_demand_count,
    ROUND((MEDIAN(jpf.salary_year_avg) * LN(COUNT(jpf.*)))/1_000_000, 2) AS optimal_score,
FROM job_postings_fact AS jpf
INNER JOIN skills_job_dim AS sjd
    ON jpf.job_id = sjd.job_id
INNER JOIN skills_dim AS sd
    ON sjd.skill_id = sd.skill_id
WHERE job_work_from_home = TRUE
    AND job_title_short = 'Data Engineer'
    AND jpf.salary_year_avg IS NOT NULL
GROUP BY sd.skills
HAVING COUNT(jpf.*) > 100
ORDER BY optimal_score DESC
LIMIT 25;

/*
## Summary: Most Valuable Skills for Data Engineers

Based on the analysis of remote Data Engineer job postings with specified annual salaries, **Terraform, Python, and AWS** ranked as the top three skills based on the Optimal Score.

- **Terraform** ranked first with an Optimal Score of 0.97, a median salary of $184,000, and a demand count of 193 job postings.
- **Python** ranked second with a score of 0.95. It had the highest demand, appearing in 1,133 job postings, with a median salary of $135,000.
- **AWS** ranked third with a score of 0.91, a median salary of $137,320, and a demand count of 783 job postings.

The analysis uses **Median Salary** to represent typical compensation and reduce the influence of outliers. **Natural Logarithm (LN)** is applied to the demand count to reduce the impact of disproportionately high demand figures.

The two factors are combined into an Optimal Score to evaluate skills based on both market demand and financial reward.

**Conclusion:** Terraform offers the highest balance between salary and market demand according to this scoring method. Meanwhile, Python and AWS remain highly valuable skills due to their strong market demand and competitive compensation. These skills are worth prioritizing for individuals pursuing a career in Data Engineering.
┌────────────┬───────────────┬──────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ demand_count │ ln_demand_count │ optimal_score │
│  varchar   │    double     │    int64     │     double      │    double     │
├────────────┼───────────────┼──────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │          193 │             5.3 │          0.97 │
│ python     │      135000.0 │         1133 │             7.0 │          0.95 │
│ aws        │      137320.0 │          783 │             6.7 │          0.91 │
│ sql        │      130000.0 │         1128 │             7.0 │          0.91 │
│ airflow    │      150000.0 │          386 │             6.0 │          0.89 │
│ spark      │      140000.0 │          503 │             6.2 │          0.87 │
│ snowflake  │      135500.0 │          438 │             6.1 │          0.82 │
│ kafka      │      145000.0 │          292 │             5.7 │          0.82 │
│ azure      │      128000.0 │          475 │             6.2 │          0.79 │
│ java       │      135000.0 │          303 │             5.7 │          0.77 │
│ scala      │      137290.0 │          247 │             5.5 │          0.76 │
│ kubernetes │      150500.0 │          147 │             5.0 │          0.75 │
│ git        │      140000.0 │          208 │             5.3 │          0.75 │
│ databricks │      132750.0 │          266 │             5.6 │          0.74 │
│ redshift   │      130000.0 │          274 │             5.6 │          0.73 │
│ gcp        │      136000.0 │          196 │             5.3 │          0.72 │
│ hadoop     │      135000.0 │          198 │             5.3 │          0.71 │
│ nosql      │      134415.0 │          193 │             5.3 │          0.71 │
│ pyspark    │      140000.0 │          152 │             5.0 │           0.7 │
│ mongodb    │      135750.0 │          136 │             4.9 │          0.67 │
│ docker     │      135000.0 │          144 │             5.0 │          0.67 │
│ r          │      134775.0 │          133 │             4.9 │          0.66 │
│ go         │      140000.0 │          113 │             4.7 │          0.66 │
│ github     │      135000.0 │          127 │             4.8 │          0.65 │
│ bigquery   │      135000.0 │          123 │             4.8 │          0.65 │
└────────────┴───────────────┴──────────────┴─────────────────┴───────────────┘
25 rows                                                           5 columns
  */