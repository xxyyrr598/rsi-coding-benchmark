#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH spent AS (
  SELECT o.customerid AS customerid,
         SUM(od.unitprice * od.quantity) AS total_spent
  FROM orders o
  JOIN order_details od ON od.orderid = o.orderid
  WHERE o.orderdate >= '1998-01-01' AND o.orderdate < '1999-01-01'
  GROUP BY 1
), buckets AS (
  SELECT g.groupname AS groupname, COUNT(*) AS cnt
  FROM spent s
  JOIN customergroupthreshold g
    ON s.total_spent >= g.rangebottom AND s.total_spent <= g.rangetop
  GROUP BY 1
)
SELECT groupname, cnt AS CUSTOMER_COUNT,
       ROUND(100.0 * cnt / (SELECT COUNT(*) FROM spent), 2) AS PERCENTAGE
FROM buckets;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
