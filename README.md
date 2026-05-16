# Statistical Analysis of Marathon Performance Across Age Groups

[![R](https://img.shields.io/badge/R-Statistical%20Analysis-blue?style=flat-square&logo=r)](https://www.r-project.org/)
[![ANOVA](https://img.shields.io/badge/Method-ANOVA%20%7C%20Post--Hoc%20Tests-green?style=flat-square)]()
[![Statistics](https://img.shields.io/badge/Focus-Inferential%20Statistics-orange?style=flat-square)]()
[![Sports Analytics](https://img.shields.io/badge/Domain-Sports%20Analytics-purple?style=flat-square)]()

## Project Overview

This project examines how age influences marathon performance using real-world finish-time data from female Berlin Marathon runners. The analysis applies descriptive statistics, one-way ANOVA, assumption testing, and post-hoc multiple comparison procedures to evaluate whether finish times differ significantly across age groups.

## Research Question

**How significantly does age influence endurance performance in marathon running?**

## Dataset

The analysis uses female Berlin Marathon finish-time data with the following key variables:

- `agegroup`: runner age category  
- `time`: marathon finish time in seconds  

Age groups include: **30, 35, 40, 45, 50, and 55**.

## Methodology

- Descriptive statistics by age group
- Distribution and group-wise finish-time analysis
- One-way ANOVA for global group comparison
- Assumption validation using Q-Q plots and Levene’s test
- Pairwise comparisons between age groups
- Bonferroni-adjusted two-sample tests
- Tukey HSD post-hoc analysis with confidence intervals

## Key Findings

- Marathon finish times differed significantly across age groups.
- The largest performance difference was observed between the 30 and 55 age groups.
- Adjacent age groups showed smaller and often less pronounced differences.
- Results suggest a gradual decline in endurance performance with increasing age.
- Multiple comparison corrections helped control false-positive findings and improved statistical reliability.

## Tools & Technologies

R, ggplot2, dplyr, car, multcomp, ANOVA, Tukey HSD, Bonferroni correction, Levene’s test, Q-Q plots, statistical inference.

## Skills Demonstrated

- Inferential statistics
- Hypothesis testing
- ANOVA modeling
- Post-hoc analysis
- Assumption checking
- Sports data analytics
- Statistical visualization
- Reproducible analysis in R

## Repository Structure

```text
marathon-performance-age-analysis/
│
├── README.md
├── LICENSE
├── .gitignore
│
├── data/
│   └── marathon_women_berlin.csv
│
├── scripts/
│   └── analysis.R
│
├── docs/
│   └── project_brief.pdf
│
├── reports/
│   └── project_summary.md
│
├── figures/
│   └── .gitkeep
│
└── outputs/
    └── .gitkeep
```

## How to Run

```bash
Rscript scripts/analysis.R
```

## Author

**Mosfiqun Nahid Hassan**  
MSc Data Science Candidate, TU Dortmund University  
Statistical Analytics • Data Science • Inferential Statistics

## License

This project is released under the MIT License.
