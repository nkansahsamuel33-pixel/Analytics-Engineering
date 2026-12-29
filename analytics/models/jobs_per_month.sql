

SELECT 
    date_trunc('month', search_date) AS month,
    search_term AS role,
    count(*) AS postings

FROM {{ref("job_postings")}}
GROUP by month, role
order by month, role