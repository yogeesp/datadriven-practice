select distinct department,salary
from (SELECT department,salary,
    dense_rank() over (partition by department order by salary desc) rnk
from employees)
where rnk = 5
