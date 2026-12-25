select *
from users
where extract(month from signup_date::date) = 2
order by 1
