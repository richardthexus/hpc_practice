

install.packages("tidyverse", repos="https://muug.ca/mirror/cran/")
install.packages("moderndive", repos="https://muug.ca/mirror/cran/")
install.packages("ggplot2", repos="https://muug.ca/mirror/cran/")

library(tidyverse)
library(ggplot2)
library(moderndive)

mydata <- read_csv("./accel_data.csv")


age_model <- lm(age ~ age + x_axis + y_axis + z_axis + height + weight, data = mydata)

print(get_regression_table(age_model))
print(get_regression_summaries(age_model))

age_model_points <- get_regression_points(age_model)
age_model_points

# Code to visualize distribution of residuals:
ggplot(age_model_points, aes(x = residual)) +
  geom_histogram(bins = 20) +
  labs(x = "Residual", y = "Count")