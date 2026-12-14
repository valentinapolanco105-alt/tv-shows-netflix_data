library(readr)
library(dplyr)
library(tidytext)
library(tidyverse)
library(ggplot2)
library(haven)
library(forcats)
library(psych)
#reads the data uploaded
data <- read_delim("raw_data.csv")
#shows the dimensions of the dataset
dim(data)
#lists variable names in column
names(data)
#prints the summary statistics for each column
summary(data)


# descriptive statistics
table(data$setting)

#builds a contingency table
table(data$setting , data$production_status)
#the Chi Squared test is ran to determine if theres a statistically significant relationship between the two variables
chisq.test(data$setting , data$production_status)
