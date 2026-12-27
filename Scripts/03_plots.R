# Cyclistic plots: rides by day of week
library(tidyverse)

summary_day <- read_csv("Data/Processed/summary_day.csv")
summary_day$day_of_week <- factor(summary_day$day_of_week,
                                  levels = c("Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"),
                                  ordered = TRUE)

# Plot 1: Rides by day of week
p_day <- ggplot(summary_day, aes(x = day_of_week, y = rides, fill = member_casual)) +
  geom_col(position = "dodge") +
  scale_fill_manual(values = c("casual" = "#F28E2B", "member" = "#2A9D8F")) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "Members ride on weekdays, casual riders peak on Saturday",
    x = "Day of week",
    y = "Rides",
    fill = "User type"
  ) +
  theme_minimal(base_size = 13)

p_day

ggsave("Outputs/Visualizations/01_rides_by_day.png", p_day, width = 10, height = 6, dpi = 300)


# Plot 2: Rides by hour of day
summary_hour <- read_csv("Data/Processed/summary_hour.csv")

p_hour <- ggplot(summary_hour, aes(x = hour, y = rides, color = member_casual)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2) +
  scale_color_manual(values = c("casual" = "#F28E2B", "member" = "#2A9D8F")) +
  scale_x_continuous(breaks = seq(0, 23, by = 2)) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "Members show 8am and 5pm commute peaks, casual riders do not",
    x = "Hour of day (0 = midnight, 17 = 5pm)",
    y = "Rides",
    color = "User type"
  ) +
  theme_minimal(base_size = 13)

p_hour

ggsave("Outputs/Visualizations/02_rides_by_hour.png", p_hour, width = 10, height = 6, dpi = 300)

# Plot 3: Rides by month
summary_month <- read_csv("Data/Processed/summary_month.csv")
summary_month$month <- factor(summary_month$month,
                              levels = c("Jan", "Feb", "Mar", "Apr", "May", "Jun",
                                         "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"),
                              ordered = TRUE)

p_month <- ggplot(summary_month, aes(x = month, y = rides, color = member_casual, group = member_casual)) +
  geom_line(linewidth = 1.2) +
  geom_point(size = 2) +
  scale_color_manual(values = c("casual" = "#F28E2B", "member" = "#2A9D8F")) +
  scale_y_continuous(labels = scales::comma) +
  labs(
    title = "Casual riders disappear in winter, members ride all year",
    x = "Month (2025)",
    y = "Rides",
    color = "User type"
  ) +
  theme_minimal(base_size = 13)

p_month

ggsave("Outputs/Visualizations/03_rides_by_month.png", p_month, width = 10, height = 6, dpi = 300)


# Plot 4: Average ride length by day of week
p_length_day <- ggplot(summary_day, aes(x = day_of_week, y = mean_ride_min, fill = member_casual)) +
  geom_col(position = "dodge") +
  scale_fill_manual(values = c("casual" = "#F28E2B", "member" = "#2A9D8F")) +
  labs(
    title = "Casual rides are longer every day, longest on Sunday",
    x = "Day of week",
    y = "Mean ride length (minutes)",
    fill = "User type"
  ) +
  theme_minimal(base_size = 13)

p_length_day

ggsave("Outputs/Visualizations/04_mean_ride_length_by_day.png", p_length_day, width = 10, height = 6, dpi = 300)


# Plot 5: Bike type share by user type
summary_bike <- read_csv("Data/Processed/summary_bike.csv")

p_bike <- ggplot(summary_bike, aes(x = member_casual, y = share_pct, fill = rideable_type)) +
  geom_col(position = "dodge") +
  scale_fill_manual(values = c("classic_bike" = "#6C757D", "electric_bike" = "#4361EE")) +
  scale_y_continuous(limits = c(0, 75), labels = function(x) paste0(x, "%")) +
  labs(
    title = "Both groups prefer electric bikes, difference is small",
    x = "User type",
    y = "Share of rides",
    fill = "Bike type"
  ) +
  theme_minimal(base_size = 13)

p_bike

ggsave("Outputs/Visualizations/05_bike_type_share.png", p_bike, width = 10, height = 6, dpi = 300)


# Plot 6: Top 10 start stations by user type
summary_station <- read_csv("Data/Processed/summary_station.csv")

p_station <- ggplot(summary_station, aes(x = rides, y = reorder(start_station_name, rides), fill = member_casual)) +
  geom_col() +
  facet_wrap(~ member_casual, scales = "free_y") +
  scale_fill_manual(values = c("casual" = "#F28E2B", "member" = "#2A9D8F")) +
  scale_x_continuous(labels = scales::comma) +
  labs(
    title = "Casual top stations are lakefront, member top stations are downtown",
    x = "Rides starting at station",
    y = NULL,
    fill = "User type"
  ) +
  theme_minimal(base_size = 12) +
  theme(legend.position = "none")

p_station

ggsave("Outputs/Visualizations/06_top_stations.png", p_station, width = 12, height = 7, dpi = 300)