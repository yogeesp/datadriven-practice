with cte as (SELECT
  category,
  product_name,
  RANK() OVER (
    PARTITION BY category
    ORDER BY sum(total_amount) DESC
  ) AS rnk,
  sum(total_amount) sales
FROM transactions AS t
INNER JOIN products AS p
  ON t.product_id = p.product_id 
  group by   category,product_name
)
SELECT
  category,
  product_name,
  sales
from cte
where rnk = 1
--GROUP BY category
