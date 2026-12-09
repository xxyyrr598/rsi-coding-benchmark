#!/bin/bash
# Reference solution derived from the task's expected result set.
set -euo pipefail
mkdir -p /workspace
cat > /workspace/solution.sql <<'SPIDER2_SQL'
WITH conceded_runs AS (
  SELECT b.bowler AS player_id, SUM(s.runs_scored) AS runs
  FROM ball_by_ball b
  JOIN batsman_scored s
    ON s.match_id = b.match_id AND s.over_id = b.over_id
   AND s.ball_id = b.ball_id AND s.innings_no = b.innings_no
  GROUP BY 1
), conceded_extras AS (
  SELECT b.bowler AS player_id, SUM(e.extra_runs) AS runs
  FROM ball_by_ball b
  JOIN extra_runs e
    ON e.match_id = b.match_id AND e.over_id = b.over_id
   AND e.ball_id = b.ball_id AND e.innings_no = b.innings_no
  WHERE e.extra_type NOT IN ('bye', 'legbye')
  GROUP BY 1
), wickets AS (
  SELECT b.bowler AS player_id, COUNT(*) AS n
  FROM ball_by_ball b
  JOIN wicket_taken w
    ON w.match_id = b.match_id AND w.over_id = b.over_id
   AND w.ball_id = b.ball_id AND w.innings_no = b.innings_no
  WHERE w.kind_out NOT IN ('run out', 'retired hurt', 'obstructing the field')
  GROUP BY 1
)
SELECT p.player_id AS bowler_id,
       p.player_name AS bowler_name,
       ROUND((COALESCE(cr.runs, 0) + COALESCE(ce.runs, 0)) * 1.0 / w.n, 2) AS bowling_average
FROM wickets w
LEFT JOIN conceded_runs cr ON cr.player_id = w.player_id
LEFT JOIN conceded_extras ce ON ce.player_id = w.player_id
JOIN player p ON p.player_id = w.player_id
ORDER BY bowling_average ASC, w.n DESC
LIMIT 1;
SPIDER2_SQL
echo "wrote /workspace/solution.sql"
