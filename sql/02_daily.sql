-- 02_daily.sql  (daily revenue using GROUP BY)
.headers on
.mode column

SELECT
  date(order_ts) AS order_date,
  SUM(COALESCE(amount, 0)) AS daily_revenue
FROM orders
WHERE status = 'PAID'
GROUP BY date(order_ts)
ORDER BY order_date;
