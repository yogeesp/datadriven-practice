SELECT
  ym,
  avg(month_amount) over (order by ym 
      rows between 2 preceding  and current row) rolling_av
      from
  (
    SELECT
      To_char(transaction_date,'YYYY-MM') AS ym,
      SUM(total_amount) AS month_amount
    FROM transactions
    where total_amount > 0
    group by ym
  )
