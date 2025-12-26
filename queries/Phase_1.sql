-- Task 2: Data Entry

CREATE TABLE team(
  team_id INT PRIMARY KEY,
  team VARCHAR(255)
);

CREATE TABLE player(
  player_id int PRIMARY KEY,
  player VARCHAR(255),
  position VARCHAR(150),
  team_id INT,
  FOREIGN KEY (team_id) REFERENCES team(team_id)
);

CREATE TABLE match_event(
  id VARCHAR(255) PRIMARY KEY,
  match_id INT,
  team_id INT,
  player_id INT,
  timestamp VARCHAR(100),
  period INT,
  minute INT,
  second INT,
  location VARCHAR(25),
  pass_end_location VARCHAR(25),
  pass_outcome VARCHAR(50),
  shot_outcome VARCHAR(50),
  shot_statsbomb_xg FLOAT,
  type VARCHAR(150),
  FOREIGN KEY (team_id) REFERENCES team(team_id),
  FOREIGN KEY (player_id) REFERENCES player(player_id)
);

INSERT INTO team (team_id, team)
SELECT team_id, team 
FROM team_temp;

SELECT *
FROM player;

INSERT INTO player (player_id, player, position, team_id)
SELECT player_id, player, position, team_id
FROM player_temp;

INSERT INTO match_event(
  id,
  match_id,
  team_id,
  player_id,
  timestamp,
  period,
  minute,
  second,
  location,
  pass_end_location,
  pass_outcome,
  shot_outcome,
  shot_statsbomb_xg, 
  type)
SELECT id,
  match_id,
  team_id,
  player_id,
  timestamp,
  period,
  minute,
  second,
  location,
  pass_end_location,
  pass_outcome,
  shot_outcome,
  shot_statsbomb_xg, 
  type
FROM match_events_temp;

-- Task 3: Create a new column

ALTER TABLE team 
ADD COLUMN total_xg FLOAT DEFAULT NULL;

-- Task 4: Rename a column

ALTER TABLE team
RENAME COLUMN team TO name;

ALTER TABLE player
RENAME COLUMN player TO name;




