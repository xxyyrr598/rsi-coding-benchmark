#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH order_cat AS (
  SELECT DISTINCT oi.order_id AS order_id, p.product_category_name AS category
  FROM olist_order_items oi
  JOIN olist_products p ON p.product_id = oi.product_id
), cat_pay AS (
  SELECT oc.category AS category, op.payment_type AS payment_type, COUNT(*) AS payment_count
  FROM olist_order_payments op
  JOIN order_cat oc ON oc.order_id = op.order_id
  GROUP BY 1, 2
), best AS (
  SELECT category, MAX(payment_count) AS top_count FROM cat_pay GROUP BY 1
)
SELECT AVG(top_count) AS avg_top_payment_count, COUNT(*) AS ncat FROM best;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
