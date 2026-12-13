select server_name,
sum(case when log_level = 'ERROR' then 1 else 0 end)
from server_logs
group by 1
order by 1
limit 1
