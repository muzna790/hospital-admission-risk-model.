use "C:\Users\muzna\Downloads\PBC2026-1.dta" 
dtable age i.histology i.edema i.event i.event_type time logbili logalb
stset time, failure(event==1) id(id)
tab histology
label define hist_lbl 1 "Stage 1" 2 "Stage 2" 3 "Stage 3"
 label values hist hist_lbl
stsum
stdescribe
sts graph, by(histology) risktable ytitle("Survival probability") xtitle("Time to event") title("Kaplan-Meier Survival by Histology") legend(on)
sts test hist, logrank
stcox i.histology
estat phtest, detail
stphplot, by(hist) title("Log-Log Plot by Histological Stage")
stcoxkm, by(hist)
stcox i.hist, schoenfeld(sch_*)
gen edema_renamed = (edema == 1)
label variable edema_renamed "Edema (1=yes, 0=no)"
stcox i.hist edema_renamed logbili logalb age
estat phtest, detail
estat concordance
stset time, failure(event)
stcox i.histology edema_renamed logbili logalb age
predict csnell, csnell
predict devres, deviance
predict dfb_*, dfbeta
stset csnell, failure(event)
sts generate H = na
line H csnell, sort title("Cox-Snell Residual Plot")xtitle("Cox-Snell residual") ytitle("Cumulative hazard")
line H csnell, sort title("Cox-Snell Residual Plot")xtitle("Cox-Snell residual") ytitle("Cumulative hazard")|| function y = x, range(csnell)
scatter devres _t, yline(0)title("Deviance Residuals vs Time") xtitle("Time")ytitle("Deviance residuals")
stcox i.histology edema_renamed logbili logalb age
estimates store cox_full
stcox i.histology
estimates store cox_hist
lrtest (cox_full) (cox_hist), stats dir
stset time, failure(event==1) id(id)
stcox i.histology edema_renamed logbili logalb age
predict dfb*, dfbeta
describe dfb*
gen obs_id = _n
scatter dfb5 obs_id, yline(0)title("DFBETA for log(bilirubin)"xtitle("Observation ID")ytitle("DFBETA"))
gen max_dfb = max(abs(dfb_2), abs(dfb_3), abs(dfb4), abs(dfb5),abs(dfb_6), abs(dfb7))
 gsort -max_dfb
list id max_dfb in 1/10
gen abs_dfb5 = abs(dfb5)
gsort -abs_dfb5
list id dfb5 logbili time event in 1/10
gen outcome_new = .
gen outcome_new = .
replace outcome_new = 0 if event_type == 0
replace outcome_new = 1 if event_type == 2  
replace outcome_new = 2 if event_type == 1
stset time, failure(outcome_new==1)
stcrreg i.histology, compete(outcome_new==2)
stcurve, cif at1(histology=1)title("CIF of Transplant - Histology 1") ytitle("Cumulative incidence of transplant")xtitle("Time")
stcurve, cif at1(histology=2)title("CIF of Transplant - Histology 2")ytitle("Cumulative incidence of transplant")xtitle("Time")
stcurve, cif at1(histology=1)title("CIF of Transplant - Histology 1") ytitle("Cumulative incidence of transplant")xtitle("Time")
stcurve, cif at1(histology=3)title("CIF of Transplant - Histology 3")ytitle("Cumulative incidence of transplant")xtitle("Time")
stset time, failure(outcome_new==1)
stcompet cif = ci, compet1(2) by(histology)
ssc install stcompet
twoway (line CIF time if histology==1, sort)
stcompet CIF = ci, compet1(2) by(histology)
describe CIF time histology
sort histology time
twoway (line CIF time if histology==1, sort)
twoway (line CIF time if histology==2, sort)
twoway (line CIF time if histology==3, sort)
twoway (line CIF time if histology==1, sort) (line CIF time if histology==2, sort)(line CIF time if histology==3, sort)
stset time, failure(outcome_new==1)
stcompet CIF = ci, compet1(2) by(histology)
sort histology time
twoway (line CIF time if histology==1, sort)
