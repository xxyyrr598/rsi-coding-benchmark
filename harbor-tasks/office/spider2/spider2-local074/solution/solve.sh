#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH RECURSIVE span AS (
  SELECT MIN(date(txn_date, 'start of month')) AS m0, MAX(date(txn_date, 'start of month')) AS m1
  FROM customer_transactions
), months(m) AS (
  SELECT m0 FROM span
  UNION ALL
  SELECT date(m, '+1 month') FROM months, span WHERE m < m1
), customers AS (
  SELECT DISTINCT customer_id FROM customer_transactions
), grid AS (
  SELECT c.customer_id AS customer_id, strftime('%Y-%m', mo.m) AS mon
  FROM customers c CROSS JOIN months mo
), monthly AS (
  SELECT customer_id, strftime('%Y-%m', txn_date) AS mon, SUM(CASE WHEN txn_type = 'deposit' THEN txn_amount ELSE -txn_amount END) AS chg
  FROM customer_transactions GROUP BY 1, 2
), filled AS (
  SELECT g.customer_id, g.mon, COALESCE(m.chg, 0) AS chg
  FROM grid g LEFT JOIN monthly m ON m.customer_id = g.customer_id AND m.mon = g.mon
)
SELECT customer_id,
       mon AS MONTH,
       chg AS MONTHLY_CHANGE,
       SUM(chg) OVER (PARTITION BY customer_id ORDER BY mon) AS CUMULATIVE_BALANCE
FROM filled
WHERE 1 = 1
ORDER BY mon
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
