SELECT
  row_number() OVER () as employee_id, -- create row number
  row_number() OVER (PARTITION BY job_title ORDER BY salary_in_usd DESC) AS job_title_id,-- create row number within job_title
  rank() OVER (PARTITION BY job_title ORDER BY salary_in_usd DESC) AS job_title_rank, -- create rank
  dense_rank() OVER (PARTITION BY job_title ORDER BY salary_in_usd DESC) AS job_title_dense_rank, -- create rank
  first_value(salary_in_usd) OVER (PARTITION BY job_title ORDER BY salary_in_usd DESC) AS job_title_highest_salary,-- highest salary for job_title
  MAX(salary_in_usd) OVER (PARTITION BY job_title) AS job_title_max_salary,
  job_title,
  salary_in_usd,
FROM data_jobs
ORDER BY job_title, salary_in_usd DESC;