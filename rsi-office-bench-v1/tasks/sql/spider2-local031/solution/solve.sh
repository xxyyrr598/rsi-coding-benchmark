#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH per_month AS (
  SELECT CAST(strftime('%Y', order_delivered_customer_date) AS INTEGER) AS y,
         CAST(strftime('%m', order_delivered_customer_date) AS INTEGER) AS m,
         COUNT(*) AS n
  FROM olist_orders
  WHERE order_status = 'delivered' AND order_delivered_customer_date IS NOT NULL
  GROUP BY 1, 2
), yearly AS (
  SELECT y, SUM(n) AS total FROM per_month GROUP BY 1
), target AS (
  SELECT y FROM yearly WHERE y IN (2016, 2017, 2018) ORDER BY total ASC LIMIT 1
)
SELECT MAX(n) AS HIGHEST_MONTHLY_VOLUME
FROM per_month WHERE y = (SELECT y FROM target);
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
