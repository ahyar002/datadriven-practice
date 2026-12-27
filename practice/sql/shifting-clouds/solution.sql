select 
  svc_name,
  bill_date,
  amount,
  amount - lag(amount, 1) over(
    partition by svc_name
    order by bill_date, cost_id
  ) as price_change
from cloud_costs
