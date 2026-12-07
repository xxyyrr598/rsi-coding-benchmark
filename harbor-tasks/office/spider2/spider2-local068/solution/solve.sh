#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH monthly AS (
  SELECT CAST(strftime('%Y', insert_date) AS INTEGER) AS y,
         CAST(strftime('%m', insert_date) AS INTEGER) AS mon,
         COUNT(*) AS n
  FROM cities
  WHERE CAST(strftime('%m', insert_date) AS INTEGER) IN (4, 5, 6)
    AND CAST(strftime('%Y', insert_date) AS INTEGER) BETWEEN 2021 AND 2023
  GROUP BY 1, 2
), cumulative AS (
  SELECT y, mon, n, SUM(n) OVER (PARTITION BY mon ORDER BY y) AS run
  FROM monthly
), with_growth AS (
  SELECT y, mon, n, run,
         ROUND(100.0 * (n - LAG(n) OVER (PARTITION BY mon ORDER BY y))
               / LAG(n) OVER (PARTITION BY mon ORDER BY y), 6) AS m_yoy,
         ROUND(100.0 * (run - LAG(run) OVER (PARTITION BY mon ORDER BY y))
               / LAG(run) OVER (PARTITION BY mon ORDER BY y), 6) AS r_yoy
  FROM cumulative
)
SELECT y AS year, mon AS month, n AS monthly_total, run AS running_total,
       m_yoy AS monthly_total_yoy_growth, r_yoy AS running_total_yoy_growth
FROM with_growth
WHERE y IN (2022, 2023)
ORDER BY y, mon;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
