* Week 2 Part 2 Code

* change directory to data folder 
*  
* 
* 
cd "/Users/yinlin/Desktop/Econ5_Winter25/Week2"

* load college mobility data 
use college_mobility.dta, replace

* to figure out what variables are in the dataset, use describe
describe 

* to look at the raw data, use browse
* 
browse

* to generate basic summary statistics, use summarize 
* 
summarize count


* generate the variable mobility_rate
* 
gen mobility_rate = par_q1*kq5_cond_parq1

* it is often helpful to label variables after they have been created 
label var mobility_rate "Mobility Rate of Institution"

* summarize mobility rate 
summarize mobility_rate

* generate a binary variable
* 
* generate a california indicator 
* 
* 
gen CA = (state=="CA")


* Make comparison
* mobility rate for the entire sample
sum mobility_rate par_q1 kq5_cond_parq1

* mobility rate for CA
* 
sum mobility_rate par_q1 kq5_cond_parq1 if CA==1 

* mobility rate of UCSD
sum mobility_rate par_q1 kq5_cond_parq1 if name == "University Of California, San Diego" 


* Make comparsion more convenient by using histogram

* Histogram for mobility rate
histogram mobility_rate
* 

* Histogram for mobility_rate with fraction of observations as y-axis
histogram mobility_rate, frac

* Interpreting the Histrogram:
*
*
*

* Histogram with appropriate titles and added features
histogram mobility_rate, frac color(blue%40) ///
	title("Histogram of Mobility Rates Across U.S. Colleges") ///
	xtitle("Intergenerational Mobility Rates") /// 
	ytitle("Fraction of Observations") ///
	xline(0.048, lcolor(black) lp(dash)) ///
	text(0.2 0.055 "UCSD") ///
	graphregion(fcolor(white))
	
	
	
	
	