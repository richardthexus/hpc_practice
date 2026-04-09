

install.packages("tidyverse", repos="https://muug.ca/mirror/cran/")
install.packages("ggplot2", repos="https://muug.ca/mirror/cran/")
install.packages("lmtest", repos="https://muug.ca/mirror/cran/")
library(tidyverse)
library(ggplot2)
library(lmtest)

mydata <- read_csv("./accel_data.csv")

print(glimpse(mydata))

print(summarize(mydata))

print(mean(mydata$z_axis))
print(mean(mydata$x_axis))
print(mean(mydata$y_axis))
print(mean(mydata$height))
print(mean(mydata$weight))
print(mean(mydata$age))

age_histo <- ggplot(mydata, aes(age)) + 
  geom_histogram() 
plot(age_histo)

height_boxplot <- ggplot(mydata, aes(height)) + 
  geom_boxplot() +
  coord_flip()  
plot(height_boxplot)

weight_boxplot <- ggplot(mydata, aes(weight)) + 
  geom_boxplot() + 
  coord_flip()  
plot(height_boxplot)

model <- lm(age ~ weight + height + x_axis + y_axis + z_axis, data = mydata)

summary(model)

session_info()
