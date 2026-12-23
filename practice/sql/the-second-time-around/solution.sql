select 
  user_id, 
  total_amount, 
  transaction_date from (
select 
  user_id, 
  total_amount, 
  transaction_date, 
  row_number() over (partition by user_id order by transaction_date) as rn
from transactions
) t 
where rn = 2
