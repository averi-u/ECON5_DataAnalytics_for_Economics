#######################################

#  Lab 7 

#######################################

# clear environment 
rm(list=ls())

# load packages
library(tidyverse)

########################

# Part 1:loops 

########################

# create an object named sum that is equal to zero 
sum <- 0

# create a vector named vec that contains the elements 1,10,20
vec <- c(1, 10, 20)

# write a loop that iterates over the elements in vec
# within each loop, replace the object sum 
# to sum plus the element of the vector
for (i in vec) {
  sum <- sum + i
}
print(sum)

########################

# Part 2: Exploring Time Spent on Videogames and TV

#######################

rm(list=ls())

# change working directory 
setwd("/Users/zhizhenyu/code/ECON5/lab7")

# load data as a "tibble"
df <- df <- read_csv("lab7_data.csv")


# create a tibble named subset
# this data frame should be restricted to individuals between the ages 21 and 30 inclusive
# additionally, select on the variables survey_year, computer, games, tv, and sex

# For a similar code in the textbook, look toward the end of section 7.6:
# https://daarnolducsd.github.io/ep5book/the-rug-rat-race.html#the-pipe-operator

subset <- df %>%
  filter(age >= 21 & age <= 30) %>%
  select(survey_year, computer, games, tv, sex)
print(subset)
# Using mutate, Add a variable named comp_or_games = computer + games to your dataset 
# This will be equal to an individual's total amount of time on the computer or playing games in a week
library(dplyr)

df <- df %>%
  mutate(comp_or_games = computer + games)
# Using group_by and summarize, create a new tibble named avg_tech
# that contains for each year, the average value of comp_or_games for 
# these individuals aged 21 to 30. Additionally, make sure
# the new data frame computes this separately for each value of the variable sex

avg_tech <- df %>%
  filter(age >= 21 & age <= 30) %>%
  group_by(survey_year, sex) %>%
  summarize(avg_comp_or_games = mean(comp_or_games, na.rm = TRUE))



print(avg_tech, n = Inf)

##########################
# Bonus if time
##########################

# Instead of avg_tech, compute averages of tv over time
