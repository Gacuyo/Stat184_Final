
# Home-Field Advantage in the 2024 Brasileirão Série A

**Author:** Gabriel Acuyo  
**Course:** STAT 184  
**Semester:** Fall 2026

## Research Question

Do home teams score significantly more goals than away teams in the 2024 Brasileirão Série A?

## Data Source

- Dataset: [Brasileirao 2024](https://www.kaggle.com/datasets/davidantonioteixeira/brasileirao-2024)
- Creator: David Antonio Teixeira
- Platform: Kaggle
- File: Partidas_Realizadas.csv
- License: Pending verification

The original dataset contains 290 observations. After removing seven matches with missing scores, 283 matches remain for analysis.

## Analysis Plan

1. Import the CSV dataset into R.
2. Rename relevant Portuguese columns to English.
3. Remove matches with missing scores.
4. Calculate goal differences and match outcomes.
5. Calculate descriptive statistics for home and away teams.
6. Compare home wins, away wins, and draws.
7. Conduct a paired t-test and calculate a 95% confidence interval.
8. Create visualizations and interpret the results.
9. Discuss limitations and draw a conclusion.

## How to Render

Install R and Quarto. Install the required R packages:

```r
install.packages(c("tidyverse", "knitr", "rmarkdown"))
```

From the repository's top folder, run:

```bash
quarto render report.qmd --to all
```

Alternatively, open report.qmd in RStudio, restart the R session, and click Render.

## Repository Files

| File | Description |
|---|---|
| Final.R | Original statistical analysis script |
| Partidas_Realizadas.csv | Original dataset |
| report.qmd | Reproducible Quarto report |
| report.html | Rendered HTML report |
| report.docx | Rendered Word report |
| README.md | Project overview and instructions |

## Results

Home teams scored an average of 1.406 goals per match, compared to 0.996 goals for away teams. The paired t-test provided statistically significant evidence of a home-field scoring advantage.

## Final Report

- [HTML Report](report.html)
- [Word Report](report.docx)

## References

- [R Documentation](https://www.r-project.org/)
- [Tidyverse Documentation](https://www.tidyverse.org/)
- [ggplot2 Documentation](https://ggplot2.tidyverse.org/)
- [Quarto Documentation](https://quarto.org/)
