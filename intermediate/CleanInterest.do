*Clean the data for the correlations 
cd "C:\Users\USER\Documents\stata code\interest rates\raw"


**INTEREST RATES
*import data
*i started by copying the sheet i wanted into a separate excel file because 
*there was an error I didnt like 
import excel "C:\Users\USER\Documents\stata code\interest rates\raw\iinterest.xlsx", sheet("Sheet1") cellrange(A2:IA542) firstrow clear

**Data Cleaning

*keep and rename your variables
keep Month BankRatePolicyRate SavingsdepositRate monthdepositRate LendingRateReferenceRate InterestRateSpreadbaselendi TreasuryBillRate91day TreasuryBillRate182day TreasuryBillRate364day TreasuryBillRateAlltypeten InterbankMarketRateMonthlyA
ren BankRatePolicyRate PolicyR
ren SavingsdepositRate SaveDR
ren monthdepositRate mon3DR
ren LendingRateReferenceRate LendingR
ren InterestRateSpreadbaselendi Spread
ren TreasuryBillRate91day TBR91
ren TreasuryBillRate182day TBR182
ren TreasuryBillRate364day TBR364
ren TreasuryBillRateAlltypeten TBRall
ren InterbankMarketRateMonthlyA INTBRate
gen Date = mofd(Month)
format Date %tm
drop Month

*Save dtafile 
save "C:\Users\USER\Documents\stata code\interest rates\intermediate\CleanInterest.dta", replace 

