-- Teams
INSERT INTO Teams (team_name, city)
VALUES ('Eagles', 'Philadelphia'),
       ('Cowboys', 'Dallas'),
       ('Giants', 'New York');

-- Players
INSERT INTO Players (first_name, last_name, team_id, position)
VALUES ('Jalen', 'Hurts', 1, 'QB'),
       ('A.J.', 'Brown', 1, 'WR'),
       ('Dak', 'Prescott', 2, 'QB'),
       ('CeeDee', 'Lamb', 2, 'WR'),
       ('Daniel', 'Jones', 3, 'QB'),
       ('Saquon', 'Barkley', 3, 'RB');

-- Games
INSERT INTO Games (game_date, home_team_id, away_team_id, home_score, away_score)
VALUES ('2025-09-07', 1, 2, 27, 24),
       ('2025-09-14', 2, 3, 21, 17),
       ('2025-09-21', 3, 1, 14, 31);

-- Player Stats
INSERT INTO Player_Stats (game_id, player_id, passing_yards, rushing_yards, receiving_yards, touchdowns, interceptions)
VALUES
(1, 1, 245, 40, 0, 2, 1),
(1, 2, 0, 0, 110, 1, 0),
(1, 3, 310, 20, 0, 2, 2),
(1, 4, 0, 0, 95, 1, 0),
(2, 3, 280, 15, 0, 2, 1),
(2, 4, 0, 0, 120, 1, 0),
(2, 5, 190, 25, 0, 1, 1),
(2, 6, 0, 75, 0, 1, 0),
(3, 5, 210, 15, 0, 1, 2),
(3, 6, 0, 85, 0, 1, 0),
(3, 1, 270, 35, 0, 3, 0),
(3, 2, 0, 0, 130, 1, 0);
