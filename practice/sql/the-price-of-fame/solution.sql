select category,product_name,price
from
(select category,product_name,price,
rank() over (partition by category order by price desc nulls last) rnk  
from products
)
where rnk =1
