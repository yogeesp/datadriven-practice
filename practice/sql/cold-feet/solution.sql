select u.user_id,username,email
from users u
left join user_sessions us
on u.user_id = us.user_id
where us.user_id is null
