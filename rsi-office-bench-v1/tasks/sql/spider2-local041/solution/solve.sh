#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
SELECT ROUND(100.0 * SUM(CASE WHEN health = 'Good' THEN 1 ELSE 0 END) / COUNT(*), 4) AS PCT_GOOD
FROM trees
WHERE boroname = 'Bronx';
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
