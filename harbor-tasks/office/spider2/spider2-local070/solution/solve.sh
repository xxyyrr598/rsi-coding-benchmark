#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH per_day AS (
  SELECT date(insert_date) AS day,
         UPPER(SUBSTR(city_name, 1, 1)) || LOWER(SUBSTR(city_name, 2)) AS city_name,
         city_id
  FROM cities
  WHERE UPPER(country_code_2) = 'CN'
    AND date(insert_date) >= '2021-07-01' AND date(insert_date) < '2021-08-01'
), one_per_day AS (
  SELECT day, MIN(city_id) AS city_id FROM per_day GROUP BY day
), named AS (
  SELECT p.day AS day, p.city_name AS city_name_any
  FROM per_day p JOIN one_per_day o ON o.day = p.day AND o.city_id = p.city_id
), grouped AS (
  SELECT day, city_name_any, julianday(day) - ROW_NUMBER() OVER (ORDER BY day) AS grp
  FROM named
), runs AS (
  SELECT grp, COUNT(*) AS streak_length, MIN(day) AS start_day, MAX(day) AS end_day
  FROM grouped GROUP BY grp
), bounds AS (
  SELECT MIN(streak_length) AS shortest, MAX(streak_length) AS longest FROM runs
)
SELECT g.day AS most_consecutive_dates, g.city_name_any AS city_name
FROM grouped g
JOIN runs r ON r.grp = g.grp
CROSS JOIN bounds b
WHERE r.streak_length IN (b.shortest, b.longest)
ORDER BY g.day;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
