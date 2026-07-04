use "C:\Users\muzna\Downloads\AdmitHospitalA.dta" 
dtable age pulse temp i.sex i.admit i.severe
summarize
graph box age severe
histogram age, ytitle("frequency") xtitle("Age(years)") title("Distribution of Age")
histogram pulse, ytitle("frequency") xtitle("pulse rate") title("Distribution of Pulse")
histogram temp, ytitle("frequency") xtitle("Temperature (F)") title("Distribution of Temperature")
graph bar (mean) sex (mean) admit (mean) severe
graph bar (mean) sex, ytitle("Number of patients") title("Distribution of Sex")
graph bar (mean) admit, over(severe)
graph bar (mean) admit, over(sex)
label list
logistic admit i.severe age
logistic admit i.severe age, base
logistic admit c.age#i.severe
logistic admit i.severe severe#c.age
contrast severe#c.age
dtable
summarize age
margins severe, at(age=(16(1)114))
marginsplot,title("Interaction between Age and Severity on Admission Probability")xtitle("Age (years)")ytitle("Predicted Probability of Admission")
logistic admit c.temp c.temp#c.temp
logistic admit c.temp c.temp#c.temp, base
lowess admit temp
twoway (fpfitci admit temp), ytitle("Probability of Admission") xtitle("Temperature (F)") title("Temperature vs Probability of admission")
egen temp_s= cut(temp) , group(4)
logistic admit temp_s
logistic admit i.temp_s
logistic admit i.temp_s, base
contrast temp_s
margins temp_s
marginsplot,title("Admission Probability by Temperature Groups")xtitle("Temperature Group")ytitle("Probability of Admission")
logistic admit c.temp c.temp#c.temp, base
margins, at(temp=(95(0.5)105))
marginsplot,title("Probability of Admission vs Temperature") xtitle("Temperature (F)")ytitle("Predicted Probability of Admission")
summarize temp
logistic admit c.age#i.severe c.temp c.temp#c.temp age pulse i.sex i.hospital
logistic admit c.age#i.severe c.temp c.temp#c.temp age pulse i.sex
estat summarize
estimates table
logistic admit c.age#i.severe c.temp c.temp#c.temp age pulse i.sex
estimates table
est store final
estimates stats
predict p
estat gof, group(10) table
db predict
logistic admit i.severe severe#c.age
logistic
logistic admit c.age#i.severe c.temp c.temp#c.temp age pulse i.sex
logistic
summarize age
margins sex, at(age=(15(5)115))
marginsplot, title("Predicted Probability of Admission by Age and Sex")xtitle("Age")ytitle("Predicted Probability of Admission")
margins sex, at(age=(15(15)115))
marginsplot, title("Predicted Probability of Admission by Age and Sex")xtitle("Age")ytitle("Predicted Probability of Admission")
margins sex, at(age=(15(10)115))
marginsplot, title("Predicted Probability of Admission by Age and Sex")xtitle("Age")ytitle("Predicted Probability of Admission")
logistic admit c.age#i.severe c.temp c.temp#c.temp age pulse i.sex
summarize temp
gen temp_c = temp - r(mean)
logistic admit c.age#i.severe c.temp_c c.temp_c#c.temp_c age pulse i.sex
estat gof, group(10) table
estat gof, group(15) table
estat gof, group(10) table
predict p
egen pcat = cut(p), group(10)
. egen exp = sum(p), by(pcat)
. egen obs = sum(p), by(pcat)
twoway (scatter exp obs,   msymbol(circle_hollow) msize(medlarge) ) (function y=x, range(obs) lpattern(dash) legend(
 twoway (scatter exp obs,   msymbol(circle_hollow) msize(medlarge) ) (function y=x, range(obs) lpattern(dash)), ylabel(0(50)620, grid)  xlabel(0(50)620, grid) xtitle("Observed: proportion") ytitle("Expected:average of predictions")xsize(100) ysize(100)
 twoway (scatter exp obs,   msymbol(circle_hollow) msize(medlarge) ) (function y=x, range(obs) lpattern(dash)), ylabel(0(50)620, grid)  xlabel(0(50)620, grid) xtitle("Observed: proportion") ytitle("Expected:average of predictions")xsize(100) ysize(100)
gen observed = Obs_1 / Total
gen expected = Exp_1 / Total
tab exp
tab obs
drop obs
egen obs =sum(admit), by (pcat)
 twoway (scatter exp obs,   msymbol(circle_hollow) msize(medlarge) ) (function y=x, range(obs) lpattern(dash)), ylabel(0(50)620, grid)  xlabel(0(50)620, grid) xtitle("Observed: proportion") ytitle("Expected:average of predictions")xsize(100) ysize(100)
 twoway (scatter exp obs,   msymbol(circle_hollow) msize(medlarge) ) (function y=x, range(obs) lpattern(dash)), ylabel(0(100)620, grid)  xlabel(0(100)620, grid) xtitle("Observed: proportion") ytitle("Expected:average of predictions")xsize(100) ysize(100)
calibration belt
dtable admit p, continuous(admit p)
logistic admit c.age#i.severe c.temp_c c.temp_c#c.temp_c age pulse i.sex
calibrationbelt
logistic admit c.age#i.severe c.temp_c#c.temp_c age pulse i.sex
calibrationbelt
. bsvalidation, rseed(123) graph
