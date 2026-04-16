# Roller Coaster Speed and Length Analysis

Statistical analysis of U.S. roller coaster speed and track length using the `635USrollercoasters` dataset. This project explores how coaster performance varies across ride categories and how structural features such as height and drop relate to top speed.

## Project Overview

This analysis examines roller coasters in the United States with a focus on two main performance measures:

- **TopSpeed**
- **Track Length (`numlength`)**

The project also compares coaster performance across important categorical variables such as:

- **Scale** (Extreme, Thrill, Family, Kiddie)
- **Type** (Steel, Wood)
- **Design** (e.g., Inverted, Sit Down, Stand Up)

In addition, relationships among numerical variables such as **Drop**, **MaxHeight**, and **Duration** are explored to understand which features are most associated with higher speed.

## Objectives

The main goals of this project were to:

1. Study the overall distribution of roller coaster top speed and track length.
2. Compare speed and length across coaster categories.
3. Examine how structural features such as height and drop relate to top speed.
4. Identify which coaster characteristics are most strongly associated with performance.

## Dataset

The dataset used in this project is:

- `635USrollercoasters.csv`

It contains both numerical and categorical variables describing roller coasters in the United States.

### Example variables used
- `TopSpeed`
- `numlength`
- `Drop`
- `MaxHeight`
- `Duration`
- `Scale`
- `Type`
- `Design`

## Methods

The analysis includes:

- Numerical summaries
- Histograms and density plots
- Panel scatter plots
- Group comparisons by category
- Correlation analysis

## Key Findings

- Both **top speed** and **track length** show wide variation and are **right-skewed**, meaning a small number of coasters have extremely large values.
- **Scale** is one of the strongest predictors of coaster performance.
  - **Extreme** coasters tend to be the fastest and longest.
  - **Family** and **Kiddie** coasters are generally slower and shorter.
- **Steel** coasters tend to have higher average top speeds than **wood** coasters.
- **TopSpeed** is strongly associated with:
  - **MaxHeight**
  - **Drop**
  - **Track Length**
- **Duration** is less strongly related to speed and height, and is more connected to ride layout and pacing.

## Files in this Repository

- `635USrollercoasters.csv` — dataset used for analysis
- `Roller Coaster Speed&length Analysis Report.pdf` — final report
- `README.md` — project overview

## Tools Used

- Statistical analysis software
- Data visualization
- Correlation analysis

## Conclusion

The results show that roller coaster performance is influenced mainly by **ride scale** and **vertical design features**. Taller coasters with larger drops tend to reach higher speeds, while ride duration reflects different design choices related to pacing and layout.

## Author

**Poonam Kunwar**  
North Carolina State University  
ST 513: Statistics for Management and Social Sciences
