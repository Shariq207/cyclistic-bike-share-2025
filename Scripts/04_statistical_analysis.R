# Statistical analysis: member vs casual ride length
library(tidyverse)

cleaned_data <- readRDS("Data/Processed/cleaned_data.rds")

# Welch t-test for ride length by user type
t_test_result <- t.test(ride_length_min ~ member_casual, data = cleaned_data)
t_test_result

# Group SD and sample size for Cohen's d
group_stats <- cleaned_data %>%
  group_by(member_casual) %>%
  summarise(
    n = n(),
    mean_ride = mean(ride_length_min),
    sd_ride = sd(ride_length_min),
    .groups = "drop"
  )

group_stats

# Pooled SD and Cohen's d
sd_casual <- group_stats$sd_ride[group_stats$member_casual == "casual"]
sd_member <- group_stats$sd_ride[group_stats$member_casual == "member"]
n_casual <- group_stats$n[group_stats$member_casual == "casual"]
n_member <- group_stats$n[group_stats$member_casual == "member"]

pooled_sd <- sqrt(((n_casual - 1) * sd_casual^2 + (n_member - 1) * sd_member^2) / (n_casual + n_member - 2))
cohens_d <- (19.90637 - 12.17984) / pooled_sd

pooled_sd
cohens_d

# Create weekend variable
cleaned_data <- cleaned_data %>%
  mutate(is_weekend = day_of_week %in% c("Sat", "Sun"))

# Contingency table: user type by weekend
weekend_table <- table(cleaned_data$member_casual, cleaned_data$is_weekend)
weekend_table

# Proportions within user type
prop.table(weekend_table, margin = 1) * 100

# Chi-square test of independence
chisq_result <- chisq.test(weekend_table)
chisq_result

# Chi-square without Yates correction, and Cramer's V
chisq_result <- chisq.test(weekend_table, correct = FALSE)
chisq_result
chisq_result$expected

cramers_v <- sqrt(chisq_result$statistic / sum(weekend_table))
cramers_v


# Two-way ANOVA: ride length by user type and day of week
anova_model <- lm(ride_length_min ~ member_casual * day_of_week, data = cleaned_data)
anova_result <- anova(anova_model)
anova_result

ss_total <- sum(anova_result$`Sum Sq`)
eta_squared <- anova_result$`Sum Sq` / ss_total
eta_squared

# Daily summary for correlation analysis
daily_summary <- cleaned_data %>%
  mutate(ride_date = as.Date(started_at)) %>%
  group_by(ride_date) %>%
  summarise(
    total_rides = n(),
    casual_share = mean(member_casual == "casual") * 100,
    mean_ride_min = mean(ride_length_min),
    .groups = "drop"
  )

head(daily_summary)

# Pearson correlation tests
cor.test(daily_summary$total_rides, daily_summary$casual_share)
cor.test(daily_summary$total_rides, daily_summary$mean_ride_min)


# Filter daily summary to 2025 only and rerun correlations
daily_summary <- daily_summary %>%
  filter(ride_date >= as.Date("2025-01-01"), ride_date <= as.Date("2025-12-31"))

nrow(daily_summary)

cor.test(daily_summary$total_rides, daily_summary$casual_share)
cor.test(daily_summary$total_rides, daily_summary$mean_ride_min)

#Regression
cleaned_data <- cleaned_data %>%
  mutate(month_num = match(month, c("Jan", "Feb", "Mar", "Apr", "May", "Jun",
                                    "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")))

regression_model <- lm(ride_length_min ~ member_casual + is_weekend + hour + month_num + rideable_type,
                       data = cleaned_data)

summary(regression_model)

# Logistic regression predicting member vs casual
cleaned_data <- cleaned_data %>%
  mutate(
    is_member = ifelse(member_casual == "member", 1, 0),
    is_electric = ifelse(rideable_type == "electric_bike", 1, 0)
  )

logistic_model <- glm(is_member ~ ride_length_min + is_weekend + hour + is_electric,
                      data = cleaned_data, family = binomial)

summary(logistic_model)

# Odds ratios
exp(coef(logistic_model))

# Scatter plot
p_correlation <- ggplot(daily_summary, aes(x = total_rides, y = casual_share)) +
  geom_point(alpha = 0.6, color = "#4361EE", size = 2.5) +
  geom_smooth(method = "lm", se = TRUE, color = "#F28E2B", linewidth = 1.2) +
  scale_x_continuous(labels = scales::comma) +
  labs(
    title = "Busier Days Are Casual Days",
    subtitle = "Daily rides vs casual share, r = 0.758, p < .001, n = 365 days",
    x = "Total rides per day",
    y = "Casual share (%)"
  ) +
  theme_minimal(base_size = 16) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(size = 14, color = "grey40"),
    axis.title = element_text(face = "bold")
  )

p_correlation

ggsave("Outputs/Visualizations/07_daily_rides_casual_share_correlation.png",
       p_correlation, width = 1280, height = 769, units = "px", dpi = 150)


# Coefficient plot data from linear regression
coef_data <- tibble(
  predictor = c("Member vs Casual", "Weekend vs Weekday", "Electric vs Classic"),
  estimate = c(-7.42, 2.63, -6.46),
  se = c(0.026, 0.028, 0.026)
) %>%
  mutate(
    lower = estimate - 1.96 * se,
    upper = estimate + 1.96 * se
  )

p_coef <- ggplot(coef_data, aes(x = estimate, y = reorder(predictor, estimate))) +
  geom_vline(xintercept = 0, linetype = "dashed", color = "grey50") +
  geom_pointrange(aes(xmin = lower, xmax = upper), color = "#4361EE", size = 1.2, linewidth = 1.2) +
  labs(
    title = "What Changes Ride Length?",
    subtitle = "Linear regression coefficients, minutes, 95% CI, all p < .001, R2 = 0.030",
    x = "Effect on ride length (minutes)",
    y = NULL
  ) +
  theme_minimal(base_size = 16) +
  theme(
    plot.title = element_text(face = "bold", size = 20),
    plot.subtitle = element_text(size = 14, color = "grey40"),
    axis.title = element_text(face = "bold")
  )

p_coef

ggsave("Outputs/Visualizations/08_regression_coefficients.png",
       p_coef, width = 1280, height = 769, units = "px", dpi = 150)