-- Task 1: Basic Queries

SELECT *
FROM player;

SELECT name, position
FROM player
WHERE team_id = 768;

SELECT *
FROM match_event;

SELECT id, player_id, location, shot_statsbomb_xg
FROM match_event
WHERE shot_statsbomb_xg > 0.25
ORDER BY shot_statsbomb_xg;

-- Task 2: Aggregate functions

SELECT DISTINCT shot_outcome
FROM match_event;

SELECT COUNT(*)
FROM match_event
WHERE shot_outcome = 'Goal';

SELECT player_id, SUM(CASE WHEN shot_outcome = 'Goal' THEN 1 ELSE 0 END) AS num_goals_scored
FROM match_event
GROUP BY player_id
ORDER BY num_goals_scored DESC
LIMIT 1;

SELECT team_id, SUM(shot_statsbomb_xg) AS total_xg
FROM match_event
GROUP BY team_id
ORDER BY total_xg DESC
LIMIT 1;

-- Task 3: JOIN Operations

SELECT t.name, m.id, m.match_id
FROM match_event m
Left JOIN team t ON m.team_id = t.team_id
WHERE t.name = 'England';

SELECT p.name AS player_name, t.name AS team_name, p.position, SUM(m.shot_statsbomb_xg) AS total_xg
FROM match_event m
JOIN team t USING(team_id)
JOIN player p USING(team_id, player_id)
GROUP BY player_name, team_name, position
HAVING SUM(shot_statsbomb_xg) IS NOT NULL
ORDER BY total_xg DESC;

-- Task 4: Subqueries and CTEs

WITH all_goals AS (
  SELECT player_id, count(*) AS goals
  FROM match_event
  WHERE shot_outcome = 'Goal'
  GROUP BY player_id
),
average_goals AS(
  SELECT avg(goals) AS avg_goals
  FROM all_goals
)
SELECT player_id, goals
FROM all_goals
WHERE goals > (
  SELECT avg_goals
  FROM average_goals
);

-- Task 5: Window Functions

SELECT sum(shot_statsbomb_xg) OVER (PARTITION BY match_id ORDER BY timestamp)
FROM match_event 
WHERE match_id = 3942819 AND type = 'Shot';









