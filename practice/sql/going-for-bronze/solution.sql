with cte as (SELECT
  user_id,
  sum(total_amount) total_spend
  from transactions
  group by user_id)

,rnking as (select user_id,total_spend,
  DENSE_RANK() OVER (
    ORDER BY total_spend desc
  ) rnk
from cte)

select user_id,total_spend
from rnking
where rnk = 3
