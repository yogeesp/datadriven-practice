select job_name,rnk from
(SELECT job_name,
rank() over(order by sum(rows_done) desc) rnk
from batch_jobs
group by job_name
)
where rnk <=5
