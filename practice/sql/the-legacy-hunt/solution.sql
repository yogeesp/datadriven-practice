select to_char(start_at::date, 'YYYY-MM-DD') run_date
from data_pipes
where start_at::date < '2026-05-01'
group by start_at::date
