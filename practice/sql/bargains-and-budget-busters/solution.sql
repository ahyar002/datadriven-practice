with stack as (
select 
  cost_id as id,
  svc_name,
  region,
  amount,
  acct_id,
  bill_date
from cloud_costs 
where amount is not null

union all
  
select 
  alloc_id as id,
  svc_name,
  region,
  amount,
  acct_id,
  period as bill_date
from cost_allocs 
where amount is not null
)
select distinct
  region,
  first_value(svc_name) over(
    partition by region
    order by amount desc
  ) as most_expensive,
  first_value(svc_name) over(
    partition by region
    order by amount
  ) as cheapest
from stack
