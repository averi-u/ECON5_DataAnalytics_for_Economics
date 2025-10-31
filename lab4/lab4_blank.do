* Lab 4

* In this lab we will continue to explore the
* data from Muralidharan, Singh, and Ganimian (2019)
* as well as the data from the world bank on GDP and Life Expectancy

* Where you see XX, you need to delete XX and replace with the relevant code
* Also make sure to write in answers (as comments) to any questions in the do-file.

*********
* Part 1: Workflow 
*********

* 1. change working directory to location of data 
cd /Users/zhizhenyu/code/ECON5/lab4

* 2. load mindspark_data
use mindspark_data.dta, clear
**********
* Part 2: Average Test Scores
**********

* 0. run the lines of code below to set scheme to plotplainblind
* This will change the overall look of your figures
ssc install blindschemes
set scheme plotplainblind

* 1. Create a bar graph that shows the average baseline 
* math score for treated and control students 
* make sure to have proper titles/labels
graph bar (mean) per_math1, over(treat) ///
    title("Average math Scores by  group") ///
    ytitle("Average Math Score") ///
    bar(1, color(blue)) bar(2, color(red))

* 2. Create a bar graph that shows the average endline 
* math score for treated and control students 
* make sure to have proper titles/labels
graph bar (mean) per_math2, over(treat) ///
    title("Average ndline math ScoresGroup") ///
    ytitle("Average Math Score") ///
    bar(1, color(blue)) bar(2, color(red))
	
*********
* Part 3: Regression 
*********

* 1. Estimate a regression in which the Y-variable (dependent variable/outcome)
* is math score at baseline while the X-variable (independent variable/explanatory) is ses_index
reg per_math1 ses_index

* 2. Report and Interpret the slope coefficient below
* A:

* 3. What is the predicted test score for an individual with ses index = 0.5
* A: 0.324

* 4. What is the difference in predicted test scores for an individual with 
* ses index =0.5 vs. ses index =-0.5?
* A:0.012

* 5. Construct a single figure that shows both (1) a scatter plot of the relationship between score at baseline and ses index and (2) the linear regression line of best fit
twoway (scatter per_math1 ses_index) (lfit per_math1 ses_index), ///
       title("Baseline Math Scores vs. SES Index") ///
       xtitle("SES Index") ///
       ytitle("Baseline Math Score")

	
*********
* Part 4: Bonus/Optional: Conditional Regressions
*********

* Run conditional regressions to see if the relationship 
* between baseline math scores and ses index varies for male vs. female students
* and by above-median age vs. below median age students.

* female vs. male


* by age (this will take a few steps) 





	
	