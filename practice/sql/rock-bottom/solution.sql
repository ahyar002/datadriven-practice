with min_time as (
  select svc_name, min(uptime) as min_uptime 
  from svc_health
  where uptime is not null
  group by svc_name
)
, ranked as (
  select *, dense_rank() over(order by min_uptime) as rn
  from min_time
)
select svc_name, min_uptime
from ranked
where rn <=10
order by min_uptime
