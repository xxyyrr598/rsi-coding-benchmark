#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH monthly AS (
  SELECT p.customer_id AS customer_id,
         strftime('%Y-%m', p.payment_date) AS ym,
         SUM(p.amount) AS total
  FROM payment p
  GROUP BY 1, 2
), deltas AS (
  SELECT customer_id, ym,
         total - LAG(total) OVER (PARTITION BY customer_id ORDER BY ym) AS chg
  FROM monthly
)
SELECT c.first_name || ' ' || c.last_name AS CUSTOMER_FULL_NAME
FROM deltas d
JOIN customer c ON c.customer_id = d.customer_id
WHERE d.chg IS NOT NULL
GROUP BY d.customer_id
ORDER BY AVG(ABS(d.chg)) DESC
LIMIT 1;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
