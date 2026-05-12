# Source code folder

This folder contains a reproducible R analysis template for the included Excel dataset.

## Script

```text
src/reproduce_analysis.R
```

## What it does

The script loads the Excel workbook, filters the promotional-post analysis sample, creates conversion-efficiency KPIs, estimates clustered OLS models, and exports CSV tables to `outputs/`.

## Run

From the repository root:

```bash
Rscript src/reproduce_analysis.R
```

Required R packages:

```r
install.packages(c("readxl", "dplyr", "readr", "broom", "sandwich", "lmtest"))
```
