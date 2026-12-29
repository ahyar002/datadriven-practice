with first_error as (
select 
  date(first_at) as error_date,
  count(*) as error_count
  -- first_value(count) over(
  --   partition by date(first_at)
  --   order by first_at, err_id
  -- ) as error_count_first  
from err_tracks
group by date(first_at)
-- order by date(first_at)
)
select
  error_date,
  error_count,
  lag(error_count, 1) over(
    order by error_date
  ) as prev_count,
  error_count - lag(error_count, 1) over(
    order by error_date
  ) as day_over_day_change
from first_error
order by error_date
