#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH per_employee AS (
  SELECT employeeid AS EMPLOYEE_ID,
         COUNT(*) AS total_orders,
         SUM(CASE WHEN shippeddate IS NOT NULL AND requireddate IS NOT NULL AND shippeddate >= requireddate THEN 1 ELSE 0 END) AS late_orders
  FROM orders

  GROUP BY 1
  HAVING COUNT(*) > 50
)
SELECT EMPLOYEE_ID,
       late_orders AS LATE_ORDERS,
       ROUND(100.0 * late_orders / total_orders, 6) AS LATE_ORDER_PERCENTAGE
FROM per_employee
ORDER BY LATE_ORDER_PERCENTAGE DESC
LIMIT 3;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
