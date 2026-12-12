select u.user_id,username,email,
count(distinct view_id) 
from users u
left join page_views p
on u.user_id = p.user_id
left join transactions t
on t.user_id = u.user_id
where ((viewed_at::date) >= now()- interval '60 day')
AND t.transaction_id IS NULL
group by u.user_id
having count(distinct view_id) > 10
order by 4 desc,2
