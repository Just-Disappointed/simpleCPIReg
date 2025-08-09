
cd "C:\Users\USER\Documents\stata code\interest rates\raw"

***
import excel "C:\Users\USER\Documents\stata code\interest rates\raw\InflationRates(3).xlsx", ///
sheet("InflationRates") firstrow clear



***Cleaning 

*month variable is a string so I made it numeric
*i think i can remake this in a function

*get rid of blanks 
replace Month = ustrtrim(Month)

gen month = .
replace month = 1 if Month =="Jan"
replace month = 2 if Month =="Feb"
replace month = 3 if Month =="Mar"
replace month = 4 if Month == "Apr"
replace month = 5 if Month == "May"
replace month = 6 if Month == "June"
replace month = 6 if Month == "Jun"
replace month = 7 if Month == "Jul" | Month == "July"
replace month = 8 if Month == "Aug"
replace month = 9 if Month == "Sep" | Month == "Sept"
replace month = 10 if Month == "Oct"
replace month = 11 if Month == "Nov"
replace month = 12 if Month == "Dec"

gen Date = ym(Year, month)
format Date %tm
drop Month


*save
save "C:\Users\USER\Documents\stata code\interest rates\intermediate\CleanCPI.dta", replace 


