-- 05_rolling_7d.sql  (date spine + 7-day rolling sum/avg)
.headers on
.mode column

WITH RECURSIVE date_spine(d) AS (
  SELECT date('2025-12-25')
  UNION ALL
  SELECT date(d, '+1 day')
  FROM date_spine
  WHERE d < date('2025-12-28')
),
daily_rev AS (
  SELECT
    date(order_ts) AS order_date,
    SUM(COALESCE(amount, 0)) AS daily_revenue
  FROM orders
  WHERE status = 'PAID'
  GROUP BY date(order_ts)
),
daily_with_zeros AS (
  SELECT
    s.d AS order_date,
    COALESCE(r.daily_revenue, 0) AS daily_revenue
  FROM date_spine s
  LEFT JOIN daily_rev r
    ON r.order_date = s.d
)
SELECT
  order_date,
  daily_revenue,
  SUM(daily_revenue) OVER (
    ORDER BY order_date
    ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
  ) AS rolling_7d_sum,
  AVG(daily_revenue) OVER (
    ORDER BY order_date
    ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
  ) AS rolling_7d_avg
FROM daily_with_zeros
ORDER BY order_date;
