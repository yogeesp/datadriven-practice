select count(distinct u.user_id)
from users u
inner join transactions t
on u.user_id = t.user_id
where account_status = 'active'
and extract(month from transaction_date) = 4
and extract(year from transaction_date) = 2026
