# 🏀 NBA Player Availability Analysis

**Summer Research (SOARS Program) – Shepherd University**  
**Researcher:** Merritt Delk  
**Faculty Mentor:** Dr. Qing Wang

---

## Project Overview

This project investigates how player workload influences playing time and availability in the National Basketball Association (NBA). Using Python, R, and the NBA API, I collected, cleaned, and analyzed player-game data to evaluate whether recent workload, rest, and scheduling variables are associated with future player availability and current-game performance.

This research was completed as part of Shepherd University's Summer Opportunities for Academic Research (SOARS) Program.

---

## Research Question

**How do recent workload, rest, and back-to-back scheduling influence NBA player availability and playing time?**

---

## Objectives

- Build a reproducible NBA data pipeline using the NBA API
- Engineer workload and recovery variables from player game logs
- Evaluate differences between available and unavailable players
- Develop statistical models to identify significant predictors of player availability
- Compare findings between Top-20 NBA players and a Non-Top-20 player sample

---

## Data

Data were collected using the official NBA API and included player game logs from the 2024–2025 NBA season.

### Variables Included

- Current Game Minutes
- Previous Game Minutes
- Rolling 5-Game Average Minutes
- Rest Days Since Previous Game
- Team Back-to-Back Status
- Player Availability
- Points
- Rebounds
- Assists
- Steals
- Blocks
- Turnovers

---

## Methods

### Data Collection
- Python
- NBA API
- Pandas
- NumPy

### Statistical Analysis
- Logistic Regression
- Linear Regression
- Pearson Correlation
- One-Way ANOVA
- Welch Two-Sample t-tests

### Visualization
- Matplotlib
- ggplot2
- Forest Plots
- Scatterplots
- Bar Charts

---

## Key Findings

### Playing Time

- Rolling 5-game workload showed a strong positive relationship with current-game playing time.
- Linear regression explained approximately **37.5%** of the variation in current-game minutes.
- Players averaging more minutes over their previous five games generally played more minutes in their next game.

### Player Availability

Across both Top-20 and Non-Top-20 player groups:

- Previous-game minutes consistently emerged as the strongest predictor of player availability.
- Rolling 5-game workload was not a statistically significant predictor after controlling for previous-game workload.
- Additional recovery days were associated with improved player availability.
- Team back-to-back status was not an independent predictor of player availability.

---

## Repository Structure

```
NBA-Player-Availability-Analysis/

README.md

python/
    NBA_Workload_Analysis.ipynb

r/
    Statistical_Analysis.R

figures/

presentation/

```

---

## Technologies Used

- Python
- R
- Jupyter Notebook
- Google Colab
- RStudio
- Pandas
- NumPy
- Matplotlib
- ggplot2
- NBA API

---

## Future Work

Potential extensions of this project include:

- Expanding the analysis across multiple NBA seasons
- Incorporating player tracking data
- Evaluating travel distance and schedule density
- Developing predictive risk models for future player availability
- Building an interactive dashboard for workload visualization

---

## Acknowledgements

I would like to thank **Dr. Qing Wang** for her mentorship throughout this project and Shepherd University's **SOARS Summer Research Program** for providing the opportunity to conduct this research.

---

## Contact

**Merritt Delk**

LinkedIn:
https://linkedin.com/in/merrittdelk

GitHub:
https://github.com/merrittdelk77
