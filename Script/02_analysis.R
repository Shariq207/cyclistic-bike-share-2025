summary_user

# Cyclistic analysis: member vs casual summary
library(tidyverse)
library(lubridate)

cleaned_data <- readRDS("Data/Processed/cleaned_data.rds")

# Summary by user type
summary_user <- cleaned_data %>%
  group_by(member_casual) %>%
  summarise(
    rides = n(),
    mean_ride_min = mean(ride_length_min),
    median_ride_min = median(ride_length_min),
    .groups = "drop"
  ) %>%
  mutate(share_pct = rides / sum(rides) * 100)

summary_user

# Rides and average ride length by day of week
summary_day <- cleaned_data %>%
  group_by(member_casual, day_of_week) %>%
  summarise(
    rides = n(),
    mean_ride_min = mean(ride_length_min),
    .groups = "drop"
  )

summary_day

# Rides by hour of day
summary_hour <- cleaned_data %>%
  group_by(member_casual, hour) %>%
  summarise(
    rides = n(),
    .groups = "drop"
  )

print(summary_hour, n = 48)

# Rides and average ride length by month
summary_month <- cleaned_data %>%
  group_by(member_casual, month) %>%
  summarise(
    rides = n(),
    mean_ride_min = mean(ride_length_min),
    .groups = "drop"
  )

print(summary_month, n = 24)

# Bike type share within each user group
summary_bike <- cleaned_data %>%
  group_by(member_casual, rideable_type) %>%
  summarise(
    rides = n(),
    .groups = "drop"
  ) %>%
  group_by(member_casual) %>%
  mutate(share_pct = rides / sum(rides) * 100) %>%
  ungroup()

summary_bike

# Top 10 start stations per user type, missing stations excluded
summary_station <- cleaned_data %>%
  filter(!is.na(start_station_name)) %>%
  group_by(member_casual, start_station_name) %>%
  summarise(
    rides = n(),
    .groups = "drop"
  ) %>%
  group_by(member_casual) %>%
  slice_max(rides, n = 10) %>%
  arrange(member_casual, desc(rides)) %>%
  ungroup()

print(summary_station, n = 20)

# Save summary tables
write_csv(summary_user, "Data/Processed/summary_user.csv")
write_csv(summary_day, "Data/Processed/summary_day.csv")
write_csv(summary_hour, "Data/Processed/summary_hour.csv")
write_csv(summary_month, "Data/Processed/summary_month.csv")
write_csv(summary_bike, "Data/Processed/summary_bike.csv")
write_csv(summary_station, "Data/Processed/summary_station.csv")

list.files("Data/Processed")

# Add sort columns for Power BI day and month order
summary_day <- summary_day %>% 
  mutate(day_sort = match(day_of_week, c("Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun")))

summary_month <- summary_month %>%
  mutate(month_sort = match(month, c("Jan", "Feb", "Mar", "Apr", "May", "Jun",
                                     "Jul", "Aug", "Sep", "Oct", "Nov", "Dec")))

write_csv(summary_day, "Data/Processed/summary_day.csv")
write_csv(summary_month, "Data/Processed/summary_month.csv")

head(summary_day)