select 
extract(day from impression_time) as day_of_month, 
coalesce(sum(revenue) filter (where clicked is true) / count(distinct impression_id), 0) as revenue_per_impression, 
sum(revenue) filter (where clicked is true) / count(clicked) filter (where clicked is true)
 as revenue_per_click, 
coalesce(max(revenue) filter (where clicked is true), 0) as max_revenue
from ad_impressions
group by 1
order by 2 desc
