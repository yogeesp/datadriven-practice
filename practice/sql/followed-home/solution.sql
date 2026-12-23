SELECT date_trunc('month',impression_time) revenue_month,
sum(revenue) total_revenue,
max(revenue),
avg(revenue)
from ad_impressions
where ad_campaign ilike '%retarget%'
group by revenue_month
order by  total_revenue desc nulls last
limit 1
