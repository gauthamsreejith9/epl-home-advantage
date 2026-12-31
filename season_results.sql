SELECT season,
       ROUND(100.0 * AVG(result = 'H'), 1) AS home_win_pct,
       ROUND(100.0 * AVG(result = 'A'), 1) AS away_win_pct
FROM matches
GROUP BY season
ORDER BY season;