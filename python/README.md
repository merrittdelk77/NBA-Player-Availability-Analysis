# Python research workflow

Run notebooks from the `python/` directory in order, using Python 3 and Jupyter. Install dependencies with `python -m pip install nba_api pandas numpy jupyter`. CSV outputs go into `../data/`. Use a separate working copy to avoid overwriting historical datasets.

| Notebook | Purpose |
|---|---|
| 01 | Top-20 game logs and exploratory features |
| 02 | Original team schedule merge |
| 03 | Non-Top-20 sampling and performance data |
| 04 | Prior-workload availability restructure |

These notebooks are a curated version of the original research notebook. Exploratory display cells, redundant exports and Colab-only commands were removed. Original statistical definitions were retained. Code cells were syntax-checked, but live NBA API execution and exact output reproduction have not been tested. Historical exports may differ from fresh API responses.

## Methodological notes
- The original Top-20 rolling average includes the current game; do not interpret its regression as out-of-sample prediction.
- The Non-Top-20 performance rolling average is lagged; rest-day definitions also differ between the initial cohorts.
- Notebook 04 computes strictly prior workload using up to five previous appearances and calendar days since last played.
- The recovered restructured Top-20 dataset contains 18 players; the reason for the missing two has not been established.
- Exact generation code for the recovered Non-Top-20 cleaned availability CSV is absent from the supplied Python notebook.
- Data redistribution permissions have not been established; no CSV files are included.
