# Brasileirão 2024: Home-Field Advantage Analysis

## Project Overview

This project analyzes match results from the 2024 Brasileirão Série A to determine whether playing at home provides teams with a statistically significant advantage. Using R, the project compares home and away goals, match outcomes, and scoring distributions.

## Research Questions

- Do home teams score more goals on average than away teams?
- What percentage of matches result in a home win, away win, or draw?
- Is there a statistically significant home-field advantage?

## Dataset

The dataset contains completed matches from the 2024 Brasileirão Série A, including home teams, away teams, and final scores.

**Dataset file:** `Partidas_Realizadas.csv`

**Source:** Kaggle — Brasileirão 2024 Dataset

## Methodology

- Data cleaning and preparation
- Descriptive statistics
- Match outcome analysis
- Data visualization
- Paired t-test
- 95% confidence interval

## Tools and Libraries

- R
- tidyverse
- dplyr
- ggplot2
- VS Code
- Git and GitHub

## Repository Structure

- `Final.R` — R script containing the statistical analysis.
- `Partidas_Realizadas.csv` — Match dataset.
- `README.md` — Project documentation.

## Running the Project

Install the required R package:

```r
install.packages("tidyverse")
```

Run `Final.R` from the repository directory.

## Limitations

The analysis is limited to the matches available in the dataset and does not account for every factor that may influence match outcomes, such as team strength, injuries, or scheduling.

## Project Status

Currently in development.

## Author

Gabriel Acuyo
