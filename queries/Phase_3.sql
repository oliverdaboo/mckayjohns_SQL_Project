-- Task 1: Stored Procedures

SELECT *
FROM match_event;

CREATE or REPLACE PROCEDURE insert_match_event(p_id VARCHAR(255), 
    p_match_id INT, 
    p_team_id INT, 
    p_player_id INT, 
    p_timestamp VARCHAR(100),
    p_period INT, 
    p_minute INT, 
    p_second INT, 
    p_location VARCHAR(100), 
    p_pass_end_location VARCHAR(100), 
    p_pass_outcome VARCHAR(50), 
    p_shot_outcome VARCHAR(50), 
    p_shot_statsbomb_xg FLOAT, 
    p_type VARCHAR(50))
LANGUAGE plpgsql
AS $$
BEGIN
      INSERT INTO match_event (id, match_id, team_id, player_id, timestamp, period, minute, second, location, pass_end_location, pass_outcome, shot_outcome, shot_statsbomb_xg, type) VALUES (id, match_id, team_id, player_id, timestamp, period, minute, second, location, pass_end_location, pass_outcome, shot_outcome, shot_statsbomb_xg, type);

      UPDATE team
      SET total_xg = (
        SELECT SUM(p_shot_statsbomb_xg)
        FROM match_event m
        WHERE team_id = t.team_id
      )
      WHERE team_id = p_team_id;
END $$;

CALL insert_match_event()









