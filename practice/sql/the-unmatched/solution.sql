select 'inner_join', count(*)
from users t1
inner join ad_impressions t2 on t1.user_id = t2.user_id

union all

select 'left_join', count(*)
from users t1
left join ad_impressions t2 on t1.user_id = t2.user_id

union all
  
select 'full_outer_join', count(*)
from users t1
full outer join ad_impressions t2 on t1.user_id = t2.user_id
