**

clear all
cd "C:\Users\USER\Documents\stata code\interest rates\final"



*merge CPI and Interest 
use "C:\Users\USER\Documents\stata code\interest rates\intermediate\CleanInterest.dta"
merge 1:1 Date using "C:\Users\USER\Documents\stata code\interest rates\intermediate\CleanCPI.dta"



*Okay, now we have a rough merged dataset


*now for CPI correlations 

*clean
ren OverallInflation HeadInf
ren FoodInflation FoodInf
ren NonFoodInflation NFoodInf

drop if FoodInf == . | HeadInf == . | NFoodInf == .
drop if PolicyR == .
*gen time=_n
label var HeadInf "Headline Inflation"
label var PolicyR "Policy Rate"
label var FoodInf "Food Inflation"
label var NFoodInf "Non-Food Inflation"



tsset Date





*make the graphs 

cor HeadInf L.PolicyR
*0.35
tsline HeadInf L.PolicyR, title("Lagged Policy Rate and Inflation") bgcolor(white) plotregion(color(white)) graphregion(color(white))
graph save HeadInfPol, replace 


cor FoodInf L.PolicyR
*0.18
tsline FoodInf L.PolicyR, title("Lagged Policy Rate and Food Inflation") bgcolor(white) plotregion(color(white)) graphregion(color(white))
graph save FoodInfPol, replace


cor NFoodInf L.PolicyR
*0.48
tsline NFoodInf L.PolicyR, title("Lagged Policy Rate and Nonfood Inflation") bgcolor(white) plotregion(color(white)) graphregion(color(white))
graph save NfoodInfPol, replace

graph combine HeadInfPol.gph FoodInfPol.gph NfoodInfPol.gph

