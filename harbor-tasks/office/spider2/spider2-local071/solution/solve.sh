#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH days AS (
  SELECT UPPER(country_code_2) AS cc, date(insert_date) AS day
  FROM cities
  WHERE date(insert_date) >= '2022-06-01' AND date(insert_date) < '2022-07-01'
  GROUP BY 1, 2
), grouped AS (
  SELECT cc, day, julianday(day) - ROW_NUMBER() OVER (PARTITION BY cc ORDER BY day) AS grp
  FROM days
), runs AS (
  SELECT cc, grp, COUNT(*) AS streak FROM grouped GROUP BY cc, grp
)
SELECT LOWER(cc) AS country_code_2
FROM runs
WHERE streak = (SELECT MAX(streak) FROM runs)
GROUP BY 1;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
