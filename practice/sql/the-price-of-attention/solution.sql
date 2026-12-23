select ad_campaign,sum(revenue)
from ad_impressions
group by ad_campaign
