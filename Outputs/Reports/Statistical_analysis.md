## Statistical Analysis Results

| Test | Question | Result | Effect Size | Interpretation |
|---|---|---|---|---|
| Welch t-test | Ride length casual vs member | t = 252.23, df = 2,492,074, p < .001, mean difference = 7.73 min, 95% CI [7.67, 7.79] | Cohen's d = 0.27 | Casual rides significantly longer, small-to-medium effect |
| Chi-square | User type vs weekend riding | X2 = 116,386, df = 1, p < .001, casual weekend 37.2%, member 23.4% | Cramer's V = 0.147 | User type associated with weekend riding, small-to-medium association |
| Two-way ANOVA | Ride length by user type and day | User F = 89,508.8, Day F = 1,849.4, Interaction F = 705.8, all p < .001 | Eta-squared user = 0.016, day = 0.002, interaction = 0.001 | All effects significant, user type explains 1.6% variance |
| Correlation | Daily rides vs casual share | r = 0.758, df = 363, p < .001 | r2 = 0.575 | Busier days strongly associated with higher casual share |
| Correlation | Daily rides vs mean ride length | r = 0.730, df = 363, p < .001 | r2 = 0.533 | Busier days strongly associated with longer rides |
| Linear regression | Predict ride length | Member -7.42 min, Weekend +2.63 min, Electric -6.46 min, all p < .001 | R2 = 0.030 | Model significant, explains 3.0% variance in individual ride length |
| Logistic regression | Predict member vs casual | Weekend OR = 0.54, Ride length OR = 0.977 per min, Electric OR = 0.81, all p < .001 | Odds ratios | Weekend ride 46% lower odds of being member |

### Assumptions and Limitations
Ride length is right-skewed with large variability (pooled SD = 28.75 min). Welch t-test was used because variances differ between groups. With 5.4 million rides, statistical significance is expected even for small effects, therefore effect sizes (Cohen's d, Cramer's V, eta-squared, R2, odds ratios) are reported alongside p-values to assess practical importance. Association tests do not prove causation.