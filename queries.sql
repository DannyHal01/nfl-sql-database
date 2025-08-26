-- Top 5 QBs by Passing Yards
SELECT p.first_name, p.last_name, SUM(ps.passing_yards) AS total_passing_yards
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE p.position = 'QB'
GROUP BY p.player_id
ORDER BY total_passing_yards DESC
LIMIT 5;

-- Top WRs by Average Receiving Yards
SELECT p.first_name, p.last_name, ROUND(AVG(ps.receiving_yards),2) AS avg_receiving_yards
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
WHERE p.position = 'WR'
GROUP BY p.player_id
ORDER BY avg_receiving_yards DESC;

-- Team Win Percentage
SELECT t.team_name,
       SUM(CASE WHEN (g.home_team_id = t.team_id AND g.home_score > g.away_score) 
                 OR (g.away_team_id = t.team_id AND g.away_score > g.home_score) 
                 THEN 1 ELSE 0 END) AS wins,
       COUNT(*) AS games_played,
       ROUND(SUM(CASE WHEN (g.home_team_id = t.team_id AND g.home_score > g.away_score) 
                       OR (g.away_team_id = t.team_id AND g.away_score > g.home_score) 
                       THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS win_percentage
FROM Games g
JOIN Teams t ON t.team_id IN (g.home_team_id, g.away_team_id)
GROUP BY t.team_id, t.team_name
ORDER BY win_percentage DESC;

-- Most Touchdowns
SELECT p.first_name, p.last_name, SUM(ps.touchdowns) AS total_tds
FROM Player_Stats ps
JOIN Players p ON ps.player_id = p.player_id
GROUP BY p.player_id
ORDER BY total_tds DESC
LIMIT 5;
