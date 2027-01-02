select 
  hour(log_timestamp) as horu_of_day,
  avg(response_time_ms) as avg_response_time
from server_logs
group by hour(log_timestamp)
