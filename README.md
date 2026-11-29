# BI02105-Regression-Analysis

**Student:** Patricia Febrada  
**Course:** BI02105 – Biostatistics  
**Assessment:** Formative Assessment 12: Regression Analysis (30 Points)  
**Topics:** Correlation, Linear Transformation Invariance, Simple Linear Regression, ANOVA Sum-of-Squares Decomposition, and Residual Diagnostics in R

## Project Overview & Objectives
This repository contains the R script, R Markdown report, and rendered output for **Formative Assessment 12** using two built-in base R datasets (`trees` and `women`) with no external files or packages required:
- **Part I (`trees`, $n = 31$):** Examines variable roles, scatter plot with OLS line, Pearson's $r$ (built-in and standardized average product), invariance under metric unit conversion ($\text{in} \to \text{cm}$, $\text{ft}^3 \to \text{L}$), OLS parameter estimation, centroid pass-through, $R^2$, slope hypothesis testing, and 95% confidence vs. prediction intervals.
- **Part II (`women`, $n = 15$):** Fits a linear model of weight on height, decomposes total sum of squares via ANOVA ($SS_{\text{Total}} = SS_{\text{Regression}} + SS_{\text{Error}}$), and evaluates linearity and normality assumptions using Residuals vs. Fitted and Normal Q-Q plots.

## Repository Structure
- `README.md` — Project overview and reproduction instructions
- `BI02105_Regression_Analysis.R` — Commented, executable R script for all tasks
- `BI02105_Regression_Analysis.Rmd` — R Markdown source file combining code chunks and interpretations
- `BI02105_Regression_Analysis.html` (or `.pdf`) — Knitted report displaying code, tables, and plots

## How to Reproduce
1. Clone or download this repository and open `BI02105_Regression_Analysis.Rmd` (or `BI02105_Regression_Analysis.R`) in RStudio.
2. Ensure base R datasets `trees` and `women` are loaded (`data(trees)` and `data(women)`).
3. Run all code chunks or click **Knit** in RStudio to reproduce the tables, plots, and `.html`/`.pdf` report.
