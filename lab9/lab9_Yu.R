#####################################

# Lab 9 

#####################################

# clear environment
rm(list=ls())

# set working directory
setwd("/Users/zhizhenyu/code/ECON5/lab9")

# load required libraries for this lab
library(tidyverse)

# load ANES dataset
anes <- read_csv("lab9_anes.csv")

# Information on dataset
# This dataset is the American National Election Survey
# We discussed this survey in Week 5. It is a survey on issues related to politics
# and elections. The survey asks many "feeling thermometer" questions. 
# Here is a description of feeling thermometers 
# https://electionstudies.org/wp-content/uploads/2018/03/2007ANES_Gallup_QuestionComparisons.pdf
# Basically, a higher value of a feeling thermometer means the respondent 
# feels warmly towards that person or group. We are going to study the relationship 
# between age and feelings toward the police. The variable "police_ft" in the dataset 
# is a variable the holds "Feeling Thermometer" which corresponds to how individuals
# feel toward the police.


###########################################################################
#  The Relationship between Feeling Thermometer for Police and Age
###########################################################################

####
# Q1 Create a scatter plot using ggplot2 with the Feeling Thermometer for Police on the 
# Vertical Axis and Age on the Horizontal axis
###
library(ggplot2)
library(dplyr)

ggplot(anes, aes(x = age, y = police_ft)) +
  geom_point(alpha = 0.5) + 
  labs(title = "Feeling thermometer for Police vs. Age",
       x = "Age",
       y = "Feeling thermometer for police") +
  theme_minimal()

#####
## Q2 Is the relationship at all clear to you?
####
## A: yeah but there are some noises.

####
## Q3 use group_by and summarize to create a dataframe
## that contains the average value of police feeling thermometer
## by each age in the data. Name this new data frame police_by_age
####

police_by_age <- anes %>%
  group_by(age) %>%
  summarize(avg_police_ft = mean(police_ft, na.rm = TRUE))

#####
# Q4 Using the police_by_age dataframe created above,
# Create a scatter plot using ggplot2 with the Average Feeling Thermometer on the 
# Vertical Axis and Age on the Horizontal axis.
###

ggplot(police_by_age, aes(x = age, y = avg_police_ft)) +
  geom_point(color = "blue") +
  labs(title = "Average feeling Thermometer for police vs. Age",
       x = "Age",
       y = "Average feeling thermometer for Police") +
  theme_minimal()

#####
## Q5 Is the relationship clearer to you now?
####
## A: yeah since the noise is reduced now. 


#####
# Q6 Estimate a Regression with Police Feeling Thermometer 
# as the dependent variable and age as the independent variable. 
# Use the original dataframe "anes" to estimate this regression
####

model <- lm(police_ft ~ age, data = anes)
summary(model)

####
## Q7: Interpret the magnitude of the slope coefficient
###
## A: The slope coefficient tells us how the Feeling Thermometer for Police changes 
##    with age. The graph's scatter plot indicates a positive estimator,  meaning
## older individuals tend to have warmer 
##    feelings toward the police. 

####
## Q8: (Bonus/Optional)
## Create a scatterplot from the police_by_age data frame, just as in Q4,
## but add a line of best fit to the scatter plot
###





