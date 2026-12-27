#Load libraries
library(tidyverse)
library(lubridate)

#List and save all 12 files
files <- list.files(
  path = "Data/Original",
  pattern = "*.csv",
  full.names = TRUE
)

files
length(files)

# Test January file before loading all 12 months
jan <- read_csv(files[1])

nrow(jan)
ncol(jan)
glimpse(jan)
head(jan, 3)

# Combine all 12 monthly files into one table
all_data <- map_dfr(files, read_csv, show_col_types = FALSE)

nrow(all_data)
ncol(all_data)

# Check duplicates, missing values, and categories
sum(duplicated(all_data$ride_id))
colSums(is.na(all_data))
count(all_data, member_casual)
count(all_data, rideable_type)

# Calculate ride length in minutes and check invalid rides
all_data <- all_data %>%
  mutate(ride_length_min = as.numeric(difftime(ended_at, started_at, units = "mins")))

summary(all_data$ride_length_min)
sum(all_data$ride_length_min <= 0)
sum(all_data$ride_length_min > 1440)

# Check very short rides that may be test / accidental unlocks
sum(all_data$ride_length_min < 1)
sum(all_data$ride_length_min >= 1 & all_data$ride_length_min < 2)

all_data %>%
  filter(ride_length_min < 1) %>%
  count(member_casual, rideable_type)

# Create cleaned data using final ride length rule
cleaned_data <- all_data %>%
  filter(ride_length_min >= 1, ride_length_min <= 1440)

nrow(all_data)
nrow(cleaned_data)
nrow(cleaned_data) / nrow(all_data) * 100

# Add date features for analysis by day, month, and hour
cleaned_data <- cleaned_data %>%
  mutate(
    date = as.Date(started_at),
    month = month(started_at, label = TRUE, abbr = TRUE),
    day_of_week = wday(started_at, label = TRUE, abbr = TRUE, week_start = 1),
    hour = hour(started_at)
  )

glimpse(cleaned_data)

# Save cleaned data for analysis script
saveRDS(cleaned_data, "Data/Processed/cleaned_data.rds")
file.info("Data/Processed/cleaned_data.rds")$size / 1024^2