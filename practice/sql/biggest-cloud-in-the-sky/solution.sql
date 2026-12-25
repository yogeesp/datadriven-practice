select svc_name,amount from
(SELECT svc_name,amount,
    row_number() over(order by amount desc nulls last,svc_name) rnk
from cloud_costs)
where rnk =1
