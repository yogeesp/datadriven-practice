select employee_id,emp_name,department,salary
from
(select employee_id,emp_name,department,salary,
    dense_rank() over (order by salary desc) rnk
    from employees)
where rnk = 2
