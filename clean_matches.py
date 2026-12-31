"""Combine season CSVs (0001.csv ... 2526.csv) into epl_matches.csv.
Run from the folder holding the files: python clean_matches.py"""
import csv, glob, re
import pandas as pd

COLS = {"Date": "match_date", "HomeTeam": "home_team", "AwayTeam": "away_team",
        "FTHG": "home_goals", "FTAG": "away_goals", "FTR": "result",
        "HS": "home_shots", "AS": "away_shots",
        "HST": "home_shots_target", "AST": "away_shots_target",
        "HF": "home_fouls", "AF": "away_fouls",
        "HC": "home_corners", "AC": "away_corners",
        "HY": "home_yellows", "AY": "away_yellows",
        "HR": "home_reds", "AR": "away_reds"}

frames = []
for path in sorted(f for f in glob.glob("*.csv") if re.fullmatch(r"\d{4}\.csv", f)):
    with open(path, encoding="utf-8-sig", errors="replace", newline="") as fh:
        rows = list(csv.reader(fh))
    head = rows[0]
    # some seasons have extra betting fields on a few rows: trim/pad to header
    body = [(r + [""] * len(head))[:len(head)] for r in rows[1:]]
    df = pd.DataFrame(body, columns=head)[list(COLS)].rename(columns=COLS)
    df = df[df.home_team.str.strip() != ""].copy()
    code = path[:4]
    df.insert(0, "season", f"20{code[:2]}-{code[2:]}")
    fmt = "%d/%m/%Y" if len(df.match_date.iloc[0]) == 10 else "%d/%m/%y"
    df["match_date"] = pd.to_datetime(df.match_date, format=fmt)
    frames.append(df)

m = pd.concat(frames, ignore_index=True)
for c in list(COLS.values())[3:]:
    if c != "result":
        m[c] = pd.to_numeric(m[c]).astype(int)

# restart in June 2020 to end of 2020-21: closed doors or limited crowds
covid = m.match_date.between("2020-06-17", "2021-05-23")
m["period"] = "Normal crowds"
m.loc[covid, "period"] = "Covid restrictions"
m["home_points"] = m.result.map({"H": 3, "D": 1, "A": 0})
m["away_points"] = m.result.map({"A": 3, "D": 1, "H": 0})

assert (m.groupby("season").size() == 380).all()
m.to_csv("epl_matches.csv", index=False, date_format="%Y-%m-%d")
