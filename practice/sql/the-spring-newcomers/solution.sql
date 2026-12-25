select age_bucket,
    count(distinct user_id)
from users
where signup_date::date >= '2026-04-01' 
group by age_bucket
