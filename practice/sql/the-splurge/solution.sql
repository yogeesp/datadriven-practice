select category,avg(total_amount)
from transactions t
inner join products p on
t.product_id = p.product_id
group by category 
order by 2 desc
limit 3
