select topic,count(msg_id)
from stream_msgs
group by topic
having count(msg_id) <6
