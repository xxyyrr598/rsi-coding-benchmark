#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH per_ball AS (
  SELECT b.striker AS player_id, b.match_id, s.runs_scored
  FROM ball_by_ball b
  JOIN batsman_scored s
    ON s.match_id = b.match_id AND s.over_id = b.over_id
   AND s.ball_id = b.ball_id AND s.innings_no = b.innings_no
), per_match AS (
  SELECT player_id, match_id, SUM(runs_scored) AS match_runs
  FROM per_ball GROUP BY 1, 2
), qualified AS (
  SELECT DISTINCT player_id FROM per_match WHERE match_runs > 50
)
SELECT AVG(t.total_runs) AS avg_total_runs
FROM (SELECT player_id, SUM(match_runs) AS total_runs FROM per_match GROUP BY 1) t
WHERE t.player_id IN (SELECT player_id FROM qualified);
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
