# NYU Furman Center – Application Samples (Mohammad Abdul Razzaq)

This repository contains three components tailored to the **Graduate Student Researcher – Data (Fall 2025)** role at the NYU Furman Center:

1. **Cover Letter** – `cover-letter/CL-GSRDP.pdf` 
2. **Writing Sample (1–3 pages)** – `writing-sample/writing_sample.md` (+ PDF)
3. **Code Sample (R, preferred)** – `code-samples/R/nyc_housing_analysis.R`

The R code is **self-contained** (no external datasets) and demonstrates:
- Data cleaning & feature engineering
- Exploratory data analysis (EDA)
- **Spatial analysis and mapping** with `sf` and `ggplot2`
- Reproducible outputs saved in `code-samples/R/output/`

## Quick Start (R)

```r
# Run from repo root
setwd("code-samples/R")
source("nyc_housing_analysis.R")
```

Outputs:
- `output/eviction_rate_map.png`
- `output/summary_stats.csv`
- `output/eda_plots.png`

> The script will attempt to install any missing packages (`sf`, `ggplot2`, `dplyr`, `readr`, `tibble`) automatically.

## Structure

```
nyu-furman-application-samples/
├── README.md
├── LICENSE
├── .gitignore
├── cover-letter/
│   ├── cover_letter.md
│   └── cover_letter.pdf
├── writing-sample/
│   ├── writing_sample.md
│   └── writing_sample.pdf
└── code-samples/
    └── R/
        ├── nyc_housing_analysis.R
        └── output/           # generated artifacts
```

## Contact

**Mohammad Abdul Razzaq**  
Brooklyn, NY | +1 (347) 865-3393 | am15213@nyu.edu  
LinkedIn: www.linkedin.com/in/mohammadabdulrazzaq/
