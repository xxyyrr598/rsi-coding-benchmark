#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH order_cat AS (
  SELECT DISTINCT oi.order_id AS order_id, p.product_category_name AS category
  FROM olist_order_items oi JOIN olist_products p ON p.product_id = oi.product_id
), cat_pay AS (
  SELECT oc.category AS category, op.payment_type AS payment_type, COUNT(*) AS cnt
  FROM olist_order_payments op JOIN order_cat oc ON oc.order_id = op.order_id
  GROUP BY 1, 2
), ranked AS (
  SELECT category, payment_type, cnt,
         ROW_NUMBER() OVER (PARTITION BY category ORDER BY cnt DESC, payment_type) AS rn
  FROM cat_pay
)
SELECT category AS product_category_name, payment_type AS payment_type, cnt AS payment_count
FROM ranked WHERE rn = 1 ORDER BY cnt DESC, category LIMIT 3;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
