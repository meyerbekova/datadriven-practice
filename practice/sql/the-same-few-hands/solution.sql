select 
  channel_risk, 
  sum(amount) as total_sales, 
  count(distinct merchant_id) unique_merchants
from payments
group by 1
