-- Task 1: Final Comprehensive Queries
SELECT DISTINCT pass_outcome
FROM match_event;

SELECT *
FROM match_event;


WITH all_goals AS (
  SELECT  player_id, 
          COUNT(*) AS goals
  FROM match_event
  WHERE shot_outcome = 'Goal'
  GROUP BY player_id
), 
all_passes AS (
  SELECT  player_id, 
          COUNT(*) AS total_passes, 
          SUM(CASE WHEN pass_outcome IS NULL THEN 1 ELSE 0 END) AS succesful_passes
  FROM match_event
  WHERE type = 'Pass'
  GROUP BY player_id
),
passing_accuracy AS (
  SELECT  player_id, 
          total_passes, 
          succesful_passes, 
          (succesful_passes::FLOAT / NULLIF(total_passes, 0)) * 100 AS pass_accuracy
  FROM all_passes
),
xg AS (
  SELECT player_id, SUM(shot_statsbomb_xg) AS total_xg
  FROM match_event
  GROUP BY player_id
  HAVING SUM(shot_statsbomb_xg) IS NOT NULL
)
SELECT  p.name AS player_name, 
        t.name AS team_name, 
        p.position,
        COALESCE(ag.goals, 0) AS goals,
        ROUND(pa.pass_accuracy::NUMERIC, 2) AS pass_accuracy,
        ROUND(COALESCE(xg.total_xg, 0)::NUMERIC, 2) AS total_xg,
        (
          CASE 
            WHEN COALESCE(ag.goals, 0) >= 3 THEN 10 
            WHEN COALESCE(ag.goals, 0) BETWEEN 1 AND 2 THEN 5 
            ELSE 0 
          END +
          CASE 
            WHEN pa.pass_accuracy > 90 THEN 9
            WHEN pa.pass_accuracy BETWEEN 80 AND 90 THEN 6
            WHEN pa.pass_accuracy BETWEEN 70 AND 79.99 THEN 3
            ELSE 0 
          END +
          CASE 
            WHEN COALESCE(xg.total_xg, 0) >= 3 THEN 10
            WHEN COALESCE(xg.total_xg, 0) BETWEEN 1 AND 2.99 THEN 5
            ELSE 0 
          END
        ) AS player_rating
FROM player p
JOIN team t USING(team_id)
LEFT JOIN all_goals ag ON p.player_id = ag.player_id
LEFT JOIN passing_accuracy pa ON p.player_id = pa.player_id
LEFT JOIN xg ON p.player_id = xg.player_id
ORDER BY player_rating DESC, goals DESC, total_xg DESC, pass_accuracy DESC;









