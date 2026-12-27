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

\- `Data/Processed/` - summary CSV tables used for Power BI dashboard

\- `Outputs/Visualizations/` - plot PNGs

\- `Outputs/Reports/` - full report



\## Data Note

Raw Divvy CSV files (1.1 GB) and cleaned RDS file (196 MB) are not included in this repository due to size. Summary tables are included so results and dashboard can be reproduced from aggregated data.



\## Recommendations

Weekend membership offer, May-September seasonal pass, lakefront tourist partnerships, and targeting frequent casual riders whose behavior already resembles members.

