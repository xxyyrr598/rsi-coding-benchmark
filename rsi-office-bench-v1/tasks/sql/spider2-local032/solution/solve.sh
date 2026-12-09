#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH delivered AS (
  SELECT o.order_id AS order_id, o.customer_id AS customer_id
  FROM olist_orders o WHERE o.order_status = 'delivered'
), items AS (
  SELECT oi.seller_id AS seller_id, oi.order_id AS order_id,
         oi.price AS price, oi.freight_value AS freight_value
  FROM olist_order_items oi JOIN delivered d ON d.order_id = oi.order_id
), profit AS (
  SELECT seller_id, SUM(price - freight_value) AS v FROM items GROUP BY 1
  ORDER BY v DESC LIMIT 1
), custs AS (
  SELECT i.seller_id AS seller_id, COUNT(DISTINCT c.customer_unique_id) AS v
  FROM items i JOIN delivered d ON d.order_id = i.order_id
  JOIN olist_customers c ON c.customer_id = d.customer_id
  GROUP BY 1 ORDER BY v DESC LIMIT 1
), orders_n AS (
  SELECT seller_id, COUNT(DISTINCT order_id) AS v FROM items GROUP BY 1
  ORDER BY v DESC LIMIT 1
), stars AS (
  SELECT i.seller_id AS seller_id, COUNT(DISTINCT r.review_id) AS v
  FROM items i JOIN olist_order_reviews r ON r.order_id = i.order_id
  WHERE r.review_score = 5 GROUP BY 1 ORDER BY v DESC LIMIT 1
)
SELECT 'Highest profit' AS achievement, seller_id, v AS value FROM profit
UNION ALL
SELECT 'Most distinct customers', seller_id, v FROM custs
UNION ALL
SELECT 'Most distinct orders', seller_id, v FROM orders_n
UNION ALL
SELECT 'Most five-star reviews', seller_id, v FROM stars;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
