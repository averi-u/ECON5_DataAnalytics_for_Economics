# Week 6 Part 1

# clear environment 
rm(list=ls())

################
# Part 1: The Basics
################

# Using R as a calculator
5+3
5*3
5^2
log(5)

# If you are unsure about what a function does, you 
# can type ?functionname to open a help file
?log(5)

# calculate hypotenuse of triangle with side one = 4, side two =5
sqrt(5^2+4^2)

#############
# Part 2: Objects
#############

# create an object(s) that stores graduation date 
graduationdate <- 2010

graduationdate = 2014


#Calculate the number of years since graduation
2022 - graduationdate

#Record school
school <- "UCSD"

#Get object type
class(graduationdate)
class(school)

#Create a vector of graduation dates
#c: concatenate
graduationdate <- c(2010,2009,2015,2001)

#Calculate years since graduation
2022 - graduationdate
yearsincegraduation <- 2022 - graduationdate


#Create a vector of income
income = c(65, 70, 20, 100)

#Create a vector of raises 
raise = c(5, 10, 3, 20)

#Calculate current income for each person 
income + raise

#Create a vector of schools
school <- c("UCSD", "UCB", "UCLA", "UCR")
newvec <- c(graduationdate,school)
#Combining these two vectors forces the dates to be strings
# A vector cannot contain data of two different types


#Calculate maximum graduation year
max(graduationdate)
min(graduationdate)

#the number of elements it contains
length(graduationdate)

#Can't calculate the mean of school
#because it is a character vector
mean(school)


#################
# Part 3: The working directory and loading data
#################
#Go to Session --> Set Working Directory --> Choose Directory

# set working directory 
setwd("/Users/yinlin/Desktop/Econ5_Winter25/Week5")


# display the current working directory 
getwd()

# read in csv file 
resume <- read.csv("resume.csv")

# get some basic statistics about the data frame 

# variable names
names(resume)

# number of observations
nrow(resume)

# number of variables
ncol(resume)

# both number of observations and number of variables
dim(resume)

# Summary of different variables in the dataset
summary(resume)

# Look at first 6 observations
head(resume)

# Look at last 6 observations
tail(resume)

# Referencing a variable
# In R, you can have multiple data frames
# Therefore, when you reference a variable you need to reference
# BOTH the data frame and the variable name 

# how to extract a particular variable
# use $
resume$call

# Look at first 3 observations, particulary first name. 
head(resume$firstname, 3)

# Take mean of the variable "call" in the resume dataframe
mean(resume$call)

# Composition of race in data frame (similar to tab in Stata)
table(resume$race)

table(resume$sex)

# Saving objects 

# Export a dataframe as a csv file 
write.csv(resume, file = "resume.csv")

# Export a dataframe as a RData file
save(resume, file = "resume.RData")

