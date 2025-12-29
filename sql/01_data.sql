-- 01_data.sql  (creates tables + inserts sample data)
.headers on
.mode column

-- Start clean so you can run this file again anytime
DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
  order_id INTEGER,
  customer_id TEXT,
  order_ts TEXT,
  amount REAL,
  status TEXT
);

INSERT INTO orders VALUES
(1,'A','2025-12-25 10:00:00',100,'PAID'),
(2,'B','2025-12-25 11:00:00',200,'PAID'),
(3,'A','2025-12-26 09:00:00',150,'PAID'),
(4,'B','2025-12-26 12:00:00', 50,'CANCELED'),
(5,'C','2025-12-26 15:00:00', NULL,'PAID');

-- Optional: show raw data to confirm
SELECT order_id, customer_id, order_ts, amount, status
FROM orders
ORDER BY order_ts;
