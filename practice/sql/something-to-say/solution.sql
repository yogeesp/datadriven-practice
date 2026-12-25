select sender_id,count(*)
from chat_msgs
where content is not null and trim(content)!=''
and sent_at >= '2026-01-01'
group by sender_id
having count(*) > 2
