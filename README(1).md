# Data Science Job Market Analysis

Salary trends in data careers (2020–2023), using **SQL** for cleaning and **R** for exploratory analysis, hypothesis testing and regression.

**[View the full report](https://m-taheri-um-ac.github.io/data-science-job-market-analysis/Data_Science_Job_Market_Analysis.html)**

## Dataset

- Source: [Jobs and Salaries in Data Science](https://www.kaggle.com/datasets/hummaamqaasim/jobs-in-data) (Kaggle)
- Raw records: 9,355 | After removing identical rows: 5,341

## Key Findings

| Question | Result |
|---|---|
| Does experience level affect salary? | Yes (p < 0.001) |
| Highest-paying job category | Machine Learning and AI (+$47,865 vs. BI and Visualization) |
| Does company location matter? | US companies pay about $45,000 more, other factors equal |
| Does work setting matter? | In-person pays more than hybrid; remote vs. hybrid is not conclusive after controlling for location |
| Variance explained by the final model | 32.4% (Adjusted R²) |

## Methodology

1. SQL: remove identical rows with `ROW_NUMBER()`, validate values.
2. R: exploratory analysis and assumption checks.
3. Welch's ANOVA and Kruskal-Wallis.
4. Nested linear regression models, adding job category and then US location.
5. Sensitivity check with and without duplicate removal.

## Files

- `Self_Project.sql` – cleaning script
- `jobs_raw.csv` – raw data
- `jobs_clean.csv` – cleaned data
- `Data_Science_Job_Market_Analysis.Rmd` / `.html` – report

## Limitations

- No record ID, so some removed rows may be real observations.
- No adjustment for inflation or year; location is US vs. non-US only.
- Results are associations, not causal effects.

## Author

Mahdi Taheri
