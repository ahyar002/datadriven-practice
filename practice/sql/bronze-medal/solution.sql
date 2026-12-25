select amount
from cloud_costs
group by amount
order by 1 desc
limit 3
