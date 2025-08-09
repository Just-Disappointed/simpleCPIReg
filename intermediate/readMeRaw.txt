Run CleanInterest.do first. This will get the interest rate data into a useable format 
for stata (CleanInterest.dta

Run CleanCPI.do first. It will get the CPI data into a useable format in a stata dta file


MergeIntCPI.do will merge the two prior files. Note that for a balanced dataset, the pre-2000s interest data is dropped
This MergeIntCPI.do file also has the correlations