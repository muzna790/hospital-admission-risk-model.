use "C:\Users\muzna\Downloads\laptop2026-1.dta" 
gen fail = crash==1
stset time, failure(fail)
dtable time crash laptop type cost fail
stset time, failure(fail) id(id)
stsum
stdescribe
stcox laptop type i.cost
estat phtest, detail
stphplot, by(type) title("Log-Log Survival Plot by Computer Type")legend(label(1 "Non-Mac") label(2 "Mac"))
sts graph, by(type) risktable xtitle("Time to event")ytitle("Survival probability")title("Kaplan-Meier Survival Curves by Computer Type")
    
stcox laptop type i.cost
 sts test type, logrank
gen lntime = log(time)
gen type_time = type * lntime
stcox laptop type i.cost type_time
summ time, detail
gen after10 = time > 10
gen type_before = type * (time <= 10)
gen type_after  = type * (time > 10)
stcox laptop i.cost type_before type_after
test type_before = type_after
estat ic
range t 1 50 100
gen lntime = log(time)
gen type_time = type*lntime
stcox laptop type i.cost type_time
matrix list e(b)
gen hr = exp(_b[type] + _b[type_time]*log(t))
twoway line hr t,title("Hazard Ratio for Mac vs Non-Mac over Time")ytitle("Hazard Ratio")xtitle("Time (weeks)")
range t 5 50 100
twoway line hr t,yscale(log)title("Hazard Ratio for Mac vs Non-Mac over Time (log scale)")                              ytitle("Hazard Ratio (log scale)")xtitle("Time (weeks)")
label list
label drop price
label define cost_lbl 1 "Under 1000 Euro"2 "1000 to 2000 Euro" 3 "Over 2000 Euro"
label values price cost_lbl
label values cost_lbl
label values cost cost_lbl
tab cost

stset time, failure(fail)
dtable time i.crash i.laptop type cost fail
dtable time i.crash i.laptop i.type cost fail
dtable time i.crash i.laptop i.type cost i.fail
stset time, failure(fail) id(id)
stsum
stdescribe
stcox laptop type i.cost
estat phtest, detail
stphplot, by(type) title("Log-Log Survival Plot by Computer Type")legend(label(1 "Non-Mac") label(2 "Mac"))
sts graph, by(type) risktable xtitle("Time to event")ytitle("Survival probability")title("Kaplan-Meier Survival Curves by Computer Type")
stcox laptop type i.cost
 sts test type, logrank
gen lntime = log(time)
stcox laptop type i.cost type_time
summ time, detail
gen after10 = time > 10
gen type_before = type * (time <= 10)
gen type_after  = type * (time > 10)
stcox laptop i.cost type_before type_after
test type_before = type_after
estat ic
stcox laptop type i.cost type_time
estat ic
capture drop type_before type_after
gen type_before = type * (time <= 24)
gen type_after  = type * (time > 24)
stcox laptop i.cost type_before type_after
test type_before = type_after
estat ic
stcox laptop type i.cost type_time
estat ic

stcox laptop type i.cost type_time
estimates store option_a

range t 2 74.8 100

gen logHR = 11.673 + (-3.475 * log(t))

gen HR = exp(logHR)

twoway line HR t, title("Hazard Ratio for Mac vs Non-Mac Over Time")ytitle("Hazard Ratio (Mac vs Non-Mac)")      xtitle("Time (weeks)")