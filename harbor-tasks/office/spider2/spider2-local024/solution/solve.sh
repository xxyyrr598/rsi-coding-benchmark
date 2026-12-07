#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH match_runs AS (
  SELECT b.striker AS player_id, b.match_id, SUM(s.runs_scored) AS runs
  FROM ball_by_ball b
  JOIN batsman_scored s
    ON s.match_id = b.match_id AND s.over_id = b.over_id
   AND s.ball_id = b.ball_id AND s.innings_no = b.innings_no
  GROUP BY 1, 2
), per_player AS (
  SELECT pm.player_id,
         SUM(COALESCE(mr.runs, 0)) * 1.0 / COUNT(*) AS avg_runs_per_match
  FROM player_match pm
  LEFT JOIN match_runs mr
    ON mr.player_id = pm.player_id AND mr.match_id = pm.match_id
  GROUP BY 1
)
SELECT p.country_name AS country_name,
       AVG(pp.avg_runs_per_match) AS country_batting_average
FROM per_player pp
JOIN player p ON p.player_id = pp.player_id
GROUP BY 1
ORDER BY country_batting_average DESC
LIMIT 5;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
