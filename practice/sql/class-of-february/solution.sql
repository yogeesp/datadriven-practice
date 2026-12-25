select * 
from users
where extract(month from signup_date::date) = 02
and account_status = 'inactive'
