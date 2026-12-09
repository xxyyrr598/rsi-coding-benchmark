#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH delivered AS (
  SELECT o.order_id, c.customer_city AS city
  FROM olist_orders o
  JOIN olist_customers c ON c.customer_id = o.customer_id
  WHERE o.order_status = 'delivered'
), pay AS (
  SELECT order_id, SUM(payment_value) AS amount
  FROM olist_order_payments GROUP BY 1
), per_city AS (
  SELECT d.city,
         SUM(COALESCE(p.amount, 0)) AS total_payment,
         COUNT(DISTINCT d.order_id) AS delivered_order_count
  FROM delivered d LEFT JOIN pay p ON p.order_id = d.order_id
  GROUP BY 1
), lowest AS (SELECT * FROM per_city ORDER BY total_payment ASC LIMIT 5)
SELECT AVG(TOTAL_PAYMENT) AS "AVG(TOTAL_PAYMENT)",
       AVG(DELIVERED_ORDER_COUNT) AS "AVG(DELIVERED_ORDER_COUNT)"
FROM lowest;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
