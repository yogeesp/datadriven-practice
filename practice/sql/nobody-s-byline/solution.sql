select creator_id
from content_items
where creator_id is not null
group by creator_id
having count(*) >=4
