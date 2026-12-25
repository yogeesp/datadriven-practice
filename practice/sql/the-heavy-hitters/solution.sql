select * from
(select product_name,sum(total_amount) total_total_amount,
    rank() over (order by sum(total_amount) desc) rnk
from transactions t
inner join products p on
t.product_id = p.product_id
group by 1
)
where rnk <=10
