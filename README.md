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

Averages per match:

| Era | Yellows (home / away) | Fouls (home / away) | Shots (home / away) | On target* (home / away) |
|---|---|---|---|---|
| Before | 1.40 / 1.76 | 11.44 / 12.01 | 13.55 / 10.56 | 4.76 / 3.86 |
| Covid | 1.43 / 1.44 | 11.21 / 10.68 | 12.64 / 11.36 | 4.46 / 4.02 |
| After | 1.76 / 2.03 | 10.57 / 10.94 | 14.16 / 11.71 | 4.87 / 4.12 |

Testing the home minus away gaps: the Covid-period changes in yellow cards,
fouls and shots are statistically significant (p < 0.0001), even allowing for
eight tests. None of the post-Covid changes passes that stricter threshold
(0.05 / 8), so there is no strong evidence of a lasting shift.

During the Covid restrictions, the home side's edge in shots fell by more
than half, and the usual gaps in cards and fouls closed or reversed. This is
an association, not proof that crowds caused it.

*Shots on target uses 2013-14 onwards. The average drops sharply that season
while total shots do not, which suggests a change in recording.

## Method

- Data: 26 seasons (2000-01 to 2025-26) from football-data.co.uk
- Cleaning: Python (pandas)
- Queries: SQL (SQLite)
- Chart: Power BI
- Test: two-proportion z-test in MATLAB

## Limitations

The Covid period includes a few matches with limited crowds. The test treats
matches as independent and does not account for differences between teams.
