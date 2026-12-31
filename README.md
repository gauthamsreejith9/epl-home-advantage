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

## What changed along with home advantage?

Home minus away, average per match:

| Stat | Before | Covid | After |
|---|---|---|---|
| Yellow cards | -0.36 | -0.01 | -0.27 |
| Fouls | -0.57 | +0.53 | -0.37 |
| Shots | +2.99 | +1.28 | +2.45 |
| Shots on target (2013-14 onwards) | +0.90 | +0.44 | +0.75 |

During the Covid restrictions, the home side's edge in shots fell by more
than half, and the usual referee-related gaps in cards and fouls closed or
reversed. This is an association, not proof that crowds caused it.

Average shots on target drops sharply in 2013-14 while total shots do not,
which suggests a change in recording, so that row uses later seasons only.

## Method

- Data: 26 seasons (2000-01 to 2025-26) from football-data.co.uk
- Cleaning: Python (pandas)
- Queries: SQL (SQLite)
- Chart: Power BI
- Test: two-proportion z-test in MATLAB

## Limitations

The Covid period includes a few matches with limited crowds. The test treats
matches as independent and does not account for differences between teams.
