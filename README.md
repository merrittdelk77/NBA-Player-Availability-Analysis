# 🏀 NBA Player Availability Analysis

### Workload Management and Player Availability in the NBA

**Researcher:** Merritt Delk  
**Faculty Mentor:** Dr. Qing Wang  
**Institution:** Shepherd University  
**Program:** Summer 2026 SOARS Undergraduate Research  
**Research Period:** May–August 2026

---

## Project Overview

This undergraduate research project investigates the relationships between player workload, recovery time, scheduling, performance, and player availability during the 2025–2026 NBA regular season.

Using Python, R, and data collected through the NBA API, this project examines whether workload and scheduling variables are associated with subsequent player unavailability.

The research compares an initial sample of 20 top NBA players with 20 selected Non-Top-20 rotation players to explore whether these relationships differ across player groups.

## Research Objectives

- Develop a data collection and preprocessing pipeline using the NBA API.
- Engineer workload, recovery, and scheduling variables.
- Examine relationships between recent workload and current-game performance.
- Compare performance across player groups and back-to-back scheduling conditions.
- Investigate workload and recovery differences preceding player unavailability.
- Develop and compare logistic regression models for player unavailability.

## Tools and Technologies

| Category | Tools |
|---|---|
| Programming | Python, R |
| Data Collection | NBA API |
| Data Processing | pandas, NumPy |
| Statistical Analysis | R, RStudio |
| Data Visualization | Matplotlib, ggplot2 |
| Development | Jupyter Notebook, Google Colab |
| Version Control | GitHub |

## Research Methodology

### 1. Data Collection and Preprocessing

- Collected NBA player game logs and team schedules.
- Constructed player-level datasets.
- Merged player performance records with team schedules.
- Investigated missing observations and player availability.
- Developed a reproducible player sampling procedure.

### 2. Feature Engineering

The primary variables examined include:

- Previous-game minutes
- Rolling five-game average minutes
- Days since last played
- Team back-to-back status
- Player availability
- Points, rebounds, and assists
- Player group classification

### 3. Statistical Analysis

The statistical methods used throughout the project include:

- Descriptive statistics
- Pearson correlation analysis
- Welch's two-sample t-tests
- One-way analysis of variance (ANOVA)
- Tukey HSD post-hoc comparisons
- Simple linear regression
- Binary logistic regression
- Odds ratios and 95% confidence intervals

## Key Research Findings

### Rolling Workload and Current Playing Time

The preliminary linear regression analysis identified a positive relationship between rolling five-game workload and current-game minutes.

| Statistic | Result |
|---|---:|
| Pearson correlation | 0.612 |
| R-squared | 0.375 |
| Regression slope | 1.016 |
| P-value | < 0.001 |

Rolling workload accounted for approximately 37.5% of the observed variation in current-game minutes in this preliminary model.

![Rolling Workload Regression](figures/rolling_workload_regression.png)

The preliminary rolling average included current-game minutes, so this relationship should be interpreted descriptively rather than as an independent forecast of future playing time.

### Workload and Player Availability

Within the restructured Top-20 dataset, observations preceding player unavailability were associated with lower previous-game minutes, lower rolling workloads, and fewer days since last played.

| Variable | Became Unavailable | Remained Available |
|---|---:|---:|
| Previous-game minutes | 31.17 | 33.83 |
| Rolling five-game minutes | 32.85 | 33.92 |
| Days since last played | 1.99 | 2.58 |

![Previous Game Minutes by Availability](figures/top20_previous_minutes.png)

These findings suggest that player availability may involve more complex relationships than cumulative playing time alone.

### Logistic Regression Models

Separate binary logistic regression models were developed for the Top-20 and Non-Top-20 player groups.

The models examined four predictors of player unavailability:

- Previous-game minutes
- Rolling five-game average minutes
- Days since last played
- Team back-to-back status

| Predictor | Top-20 Odds Ratio | Non-Top-20 Odds Ratio |
|---|---:|---:|
| Previous-game minutes | 0.927 | 0.912 |
| Rolling five-game minutes | 0.990 | 1.053 |
| Days since last played | 0.670 | 0.792 |
| Team back-to-back | 0.801 | 1.474 |

Previous-game minutes were statistically significant in both models (p < 0.001). Rolling workload and back-to-back status were not independently significant at the 0.05 significance level in either model.

Days since last played were statistically significant in the Top-20 model and marginally significant in the Non-Top-20 model.

![Comparison of Availability Models](figures/availability_model_comparison.png)

The odds ratios represent associations with player unavailability after accounting for the other variables included in each model.

## Repository Structure

| Directory | Description |
|---|---|
| [python/](python/) | Data collection, preprocessing, feature engineering, and player sampling |
| [r/](r/) | Statistical analysis, hypothesis testing, regression models, and visualization |
| [figures/](figures/) | Original research visualizations |
| [presentation/](presentation/) | Final summer research presentation |

## Research Presentation

The findings from this project were presented as part of Shepherd University's Summer 2026 SOARS undergraduate research program.

[View Final Research Presentation](presentation/NBA_Workload_Research_Presentation.pdf)

## Research Limitations

- The analysis focuses on one NBA regular season.
- Player unavailability does not necessarily indicate injury.
- Repeated observations from individual players may not be statistically independent.
- The final restructured Top-20 dataset contains 18 players.
- The models were not evaluated using independent out-of-sample validation.
- Additional factors, including injury history, travel demands, and individual recovery characteristics, were not incorporated.
- Observational relationships should not be interpreted as causal effects.

## Reproducibility

The Python notebooks and R scripts document the original research workflow. Some analyses require locally generated datasets and access to the NBA API.

The reorganized code has not yet been fully validated through an end-to-end execution. Raw datasets are not currently distributed through this repository.

## Future Research

Potential extensions of this project include:

- Expanding the analysis across multiple NBA seasons.
- Incorporating injury-specific information and travel schedules.
- Investigating individualized workload and recovery patterns.
- Developing and validating predictive machine learning models.
- Accounting for repeated player-level observations through hierarchical statistical models.
- Extending workload and availability research to other professional and collegiate sports.
- Exploring applications to injury prevention in female athletes.

## Code Organization and Transparency

The original research, data collection, statistical analyses, and visualizations were completed during the Summer 2026 SOARS research program.

AI-assisted tools were subsequently used to help organize, document, and refactor the original research code for public presentation. The original research methodology and reported findings were retained.

## Acknowledgments

I would like to thank Dr. Qing Wang for her mentorship and guidance throughout this research project, as well as Shepherd University and the SOARS program for supporting undergraduate research opportunities.

## Contact

**Merritt Delk**

Applied Mathematics and Data Science  
Minor in Computer and Information Sciences  
Shepherd University | Class of 2027

- [LinkedIn](https://www.linkedin.com/in/merrittdelk/)
- [GitHub](https://github.com/merrittdelk77)
- Email: merrittdelk@gmail.com
