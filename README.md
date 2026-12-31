# epl-home-advantage
# Is home advantage fading in the Premier League?

Home advantage almost vanished during the Covid restrictions. Home win rates
since then are 2.2 points lower than before, but the gap is not statistically
significant (p = 0.076).

![Home and away win rates by season](chart.png)

| Era                | Matches | Home wins | Away wins |
|--------------------|---------|-----------|-----------|
| Before June 2020   | 7,508   | 46.4%     | 28.3%     |
| Covid restrictions | 472     | 39.6%     | 38.6%     |
| 2021-22 onwards    | 1,900   | 44.2%     | 31.9%     |

## Method
- Data: 26 seasons (2000-01 to 2025-26) from football-data.co.uk
- Cleaning: Python (pandas)
- Queries: SQL (SQLite)
- Chart: Power BI
- Test: two-proportion z-test in MATLAB

## Limitations
The Covid period includes a few matches with limited crowds. The test treats
matches as independent and does not account for differences between teams.
