SELECT
    jpf.job_id ID,
    cd.name Comapny,
    jpf.job_title Job_Title,
    jpf.job_location Location,
    jpf.job_country Country,
    jpf.job_via Platform,
    jpf.salary_year_avg Salary,
    jpf.job_posted_date ::date Posted_On
FROM
    job_postings_fact jpf LEFT JOIN company_dim cd 
ON
    jpf.company_id = cd.company_id 
WHERE
    jpf.salary_year_avg IS NOT NULL and jpf.job_title like '%Data Engineer%' and job_country = 'Canada'
ORDER BY
    jpf.salary_year_avg DESC
LIMIT 10         