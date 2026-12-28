# Case\_study\_1\_Google\_Data\_Analytics

Member vs casual rider analysis of 5.4M Cyclistic trips in 2025 using R and Power BI

\# Cyclistic Bike-Share 2025: Member vs Casual Riders



Analysis of 5,400,008 cleaned Cyclistic / Divvy trips from January to December 2025, comparing annual members and casual riders to support casual-to-member conversion strategy.



\## Key Findings

\- Members: 3,484,202 rides (64.5%), mean ride 12.2 minutes, median 8.74 minutes

\- Casual riders: 1,915,806 rides (35.5%), mean ride 19.9 minutes, median 11.9 minutes

\- Members peak on weekdays with 8am and 5pm commute peaks, top stations downtown

\- Casual riders peak Saturday, longest Sunday, summer and lakefront tourist stations

\- Both groups prefer electric bikes, casual 65.1% and member 63.4%



\## Tools

RStudio (tidyverse, lubridate, ggplot2), Power BI, Excel summary tables



\## Project Structure

\- `Scripts/01\_cleaning.R` - combine 12 monthly CSVs, data quality checks, cleaning rule 1 to 1440 minutes, 97.24% rides kept

\- `Scripts/02\_analysis.R` - member vs casual summaries by day, hour, month, bike type, top stations

\- `Scripts/03\_plots.R` - 6 publication-ready ggplot visualizations
- `Scripts/04_statistical_analysis.R` - t-test, chi-square, ANOVA, correlation, linear and logistic regression with effect sizes

\- `Data/Processed/` - summary CSV tables used for Power BI dashboard

\- `Outputs/Visualizations/` - plot PNGs

\- `Outputs/Reports/` - full report

## Statistical Analysis
- Welch t-test: casual rides longer by 7.73 min, t = 252.23, p < .001, Cohen's d = 0.27
- Chi-square: casual weekend 37.2% vs member 23.4%, X2 = 116,386, p < .001, Cramer's V = 0.147
- Two-way ANOVA: user type, day, and interaction all p < .001, eta-squared user = 0.016
- Correlation: daily rides vs casual share r = 0.758, daily rides vs mean ride length r = 0.730, both p < .001
- Linear regression: member -7.42 min, weekend +2.63 min, electric -6.46 min, R2 = 0.030
- Logistic regression: weekend ride OR = 0.54 for being member, 46% lower odds

Effect sizes are reported with p-values because with 5.4M rides significance alone does not show practical importance. Full table: `Outputs/Reports/statistical_analysis_summary.md`

\## Data Note

Raw Divvy CSV files (1.1 GB) and cleaned RDS file (196 MB) are not included in this repository due to size. Summary tables are included so results and dashboard can be reproduced from aggregated data.



\## Recommendations

Weekend membership offer, May-September seasonal pass, lakefront tourist partnerships, and targeting frequent casual riders whose behavior already resembles members.

