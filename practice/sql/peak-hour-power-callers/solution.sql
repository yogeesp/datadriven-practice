SELECT user_id,count(*)
from api_calls
where extract (hour from call_time) between 15 and 17
group by user_id
having count(*) >= 3
order by 2 desc
