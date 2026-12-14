# Data Documentation

## Data Source

Data were collected from the 2025–2026 NBA regular season using the Python nba_api package, which provides access to NBA statistical endpoints.

- Player game logs
- Team game schedules
- Player identifiers
- Game-level performance statistics

## Research Datasets

The following datasets were used during the original research project.

| Dataset | Rows | Columns |
|---|---:|---:|
| NBA_Workload_Availability_Master_Dataset_06_05_26.csv | 1,638 | 18 |
| non_top20_analysis.csv | 1,381 | 13 |
| availability_restructured.csv | 1,475 | 23 |
| non_top20_availability_clean.csv | 1,467 | 25 |
| Non_Top20_Rotation_Player_Sample.csv | 20 | 4 |

## Dataset Descriptions

- **Top-20 Master Dataset:** Player performance, team schedules, workload metrics, and availability observations.
- **Non-Top-20 Analysis:** Game-level performance and workload data for selected rotation players.
- **Restructured Availability:** Top-20 observations with prior-workload and recovery variables.
- **Non-Top-20 Cleaned Availability:** Restructured observations used in the Non-Top-20 logistic regression model.
- **Rotation Player Sample:** Documentation of the selected Non-Top-20 players.

## Key Variables

| Variable | Description |
|---|---|
| PLAYER_NAME | NBA player name |
| GAME_DATE | Date of scheduled game |
| GAME_ID | Unique NBA game identifier |
| MIN | Minutes played |
| PTS | Points scored |
| REB | Rebounds |
| AST | Assists |
| PREV_GAME_MIN | Minutes played in the previous appearance |
| ROLLING_5_MIN | Rolling average of playing time |
| REST_DAYS_SINCE_PLAYED | Calendar days since the player's previous appearance |
| TEAM_BACK_TO_BACK | Team back-to-back scheduling indicator |
| AVAILABILITY | Whether the player appeared in the scheduled game |
| FIRST_MISSED_GAME | First missed game in an absence sequence |
| PLAYER_GROUP | Top-20 or Non-Top-20 classification |

## Data Processing

Data preprocessing included:

- Merging player game logs with team schedules
- Handling missing observations
- Engineering workload and recovery variables
- Identifying player availability
- Restructuring consecutive missed-game observations
- Selecting comparison players using eligibility criteria

## Data Availability

Raw datasets are not publicly distributed in this repository pending confirmation of applicable data redistribution permissions.

The Python notebooks document the original data collection and preprocessing workflow. Exact reproduction of all historical datasets has not yet been established.

The exact generation code for the final Non-Top-20 cleaned availability dataset was not recovered from the original Python notebook.

## Methodological Notes

The preliminary Top-20 rolling average included current-game minutes. The later restructured availability analysis used prior appearances.

The final restructured Top-20 dataset contains 18 players.

Player unavailability does not necessarily indicate injury. Findings should be interpreted as observational associations.

## Source

- NBA Statistics: https://www.nba.com/stats
- NBA API: https://github.com/swar/nba_api
