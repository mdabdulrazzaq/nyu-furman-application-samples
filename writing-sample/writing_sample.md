# Data-Driven Housing Policy: A Reproducible Approach to Neighborhood Insights

**Author:** Mohammad Abdul Razzaq  
**Length:** ~2 pages

## Abstract
This writing sample outlines a reproducible workflow to support evidence-based housing policy using exploratory data analysis (EDA), data cleaning, and geospatial mapping. The workflow is intentionally transparent and auditable, demonstrating how to transform raw, messy data into actionable neighborhood insights for policymakers.

## Introduction
Housing stability is critical to neighborhood health, yet data describing housing outcomes is often fragmented across agencies and formats. A practical analysis pipeline must therefore emphasize: (1) data cleaning and documentation, (2) exploratory analysis to identify risks and disparities, and (3) geospatial visualization to communicate patterns to non-technical stakeholders.

## Methods
**Data integration and cleaning.** The workflow standardizes column names, handles missingness explicitly, and generates derived metrics such as rent burden and eviction rate. Where spatial context is required, records are geocoded or joined to neighborhood geometries using consistent identifiers. All transformations are scripted for reproducibility.

**Exploratory analysis.** Summary statistics and distributional plots characterize neighborhood variation. Correlation analysis helps form hypotheses (e.g., relationships between rent burden and eviction).

**Mapping.** Choropleth maps enable intuitive communication of neighborhood-level patterns. Visualizations are produced with `sf` and `ggplot2`, which integrate directly with tidy tabular data.

## Results (Illustrative)
Using a synthetic but realistic grid covering New York City’s extent, neighborhoods with higher rent burden (≥50% of income spent on rent) exhibit elevated eviction risk. Summary statistics quantify effect sizes and highlight spatial clusters for further investigation. While synthetic here, the same code applies to real datasets (e.g., NYC Open Data, ACS).

## Discussion
- **Policy relevance.** The results support targeted interventions such as legal aid expansion and rental assistance in high-risk neighborhoods.
- **Reproducibility.** Every step is scripted, producing deterministic outputs (`.csv` and `.png`) suitable for peer review and archival.
- **Limitations.** Ecological inference should be complemented with microdata and qualitative context. Causality cannot be established from cross-sectional correlations alone.
- **Next steps.** Incorporate time series, link to building-level data, and evaluate policy counterfactuals.

## Conclusion
A disciplined data pipeline—cleaning, EDA, and geospatial mapping—helps translate complex housing data into actionable policy insights. The included R code demonstrates this approach in a minimal, fully reproducible form.

*Keywords: housing policy, neighborhoods, eviction, rent burden, mapping, reproducibility*

## Research Paper
https://ieeexplore.ieee.org/document/9537264