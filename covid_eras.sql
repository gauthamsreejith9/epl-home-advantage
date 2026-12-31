SELECT CASE
         WHEN period = 'Covid restrictions' THEN '2. Covid'
         WHEN match_date < '2020-06-01' THEN '1. Before'
         ELSE '3. After'
       END AS era,
       COUNT(*) AS matches,
       ROUND(100.0 * AVG(result = 'H'), 1) AS home_win_pct,
       ROUND(100.0 * AVG(result = 'A'), 1) AS away_win_pct
FROM matches
GROUP BY era
ORDER BY era;