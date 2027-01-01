with error_space as (
  select 
      nspace, 
      sum(case when status in ('Error', 'CrashLoopBackOff') then 1 else 0 end) as num
  from k8s_pods
  group by nspace
)
select *
from error_space
where num > 12

--where status in ('Error', 'CrashLoopBackOff')
