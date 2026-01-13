****************** Dofile Resultados Tesis ********************

clear all 

set 	more off

global	cdpath 	"C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto"
global	cddata	"$cdpath/Data"
global 	cdout 	"C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto\Data\IRCA(indice de riesgo de calidad de agua)\Figures_originals"
global cdsh "cdpath/Shapes"

*use "$cddata/Base_utilizacionCantidad_v310.dta", clear 
use "$cddata/Base_utilizacionCantidad_v410.dta", clear 

destring COD_MPIO, replace
destring year, replace

global id COD_MPIO
global t year
global y utilizacion_pc
global y2 mortalidad_pc 
global y3 mortalidad_inf_pc
global x dtrat


sort COD_MPIO tiene_trata_acu
by COD_MPIO: egen min_year = min(cond(tiene_trata == 1, year, .))

gen K = year-min_year 

gen D = K>=0 & min_year!=. 

gen gvar = cond(min_year==., 0, min_year) // group variable as required for the csdid command

save "$cddata/Base_stata.dta", replace

drop if min_year==2009

drop if min_year==2010 


**** Callaway SantAnna Utilizacion Total per capita

*intervalos de 90

preserve 
clear
loc obs=1
set obs 1
gen var = "Tm1"
gen t = -1 
gen coef = 0
gen stderr = 0
save "$cddata/cero.dta", replace
restore

************************************************************************************
********************************** MORTALIDAD **************************************
************************************************************************************


******************************** MORTALIDAD GENERAL ********************************
 
* sin asinr
csdid mortalidad_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression1", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression1.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 8)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)8, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_mortalidad_totpordiezmil.png", replace 
				
	restore 
	
/******************************** MORTALIDAD CAP 1  ********************************
	
* sin asinr
csdid mort_cap1_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression01", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression01.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 8)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)8, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_mortalidad_cap1pordiezmil.png", replace 
				
	restore  */
	
******************************** MORTALIDAD CAP 11  ********************************	

csdid mort_cap11_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/8) level(90)
regsave using "dynamic_cs_regression02", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression02.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_mortalidad_cap11pordiezmil.png", replace 
				
	restore 

/*

******************************** MORTALIDAD INFANTIL TOTAL  ********************************
	
* sin asinr
csdid mort_tot_inf, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression022", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression022.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 8)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)8, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				*qui graph export "$cdout/Grafica tesis V5/RCS5_mortalidad_cap11pordiezmil.png", replace 
				
	restore 
	

*********************************** MORTALIDAD INFANTIL cap 11  **************************************
csdid mort_cap11_inf, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression023", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression023.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 8)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)8, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				*qui graph export "$cdout/Grafica tesis V5/RCS5_mortalidad_cap11pordiezmil.png", replace 
				
	restore 
*/
	
	
************************************************************************************
************************************* RIPS *****************************************
************************************************************************************
	
	
	
****************************** RIPS TOTAL *******************************************
* sin asinr
csdid rips_tot_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression3", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression3.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_RIPSTotal_pordiezmil.png", replace 
	restore 

****************************** RIPS CAP11 *******************************************	
* sin asinr
csdid rips_cap11_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression0", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression0.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_RIPScap11pordiezmil.png", replace 
	restore 	
	
	
****************************** RIPS ANEMIA *******************************************	

* sin asinr
csdid rips_anemia_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression4", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression4.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_RIPSAnemiapordiezmil.png", replace 
	restore

****************************** RIPS HEPATITIS *******************************************	

* sin asinr
csdid rips_hepat_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression5", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression5.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_RIPSHepatpordiezmil.png", replace 
	restore
	

	
	
/******************************* RIPS FIEBRE TIFOIDEA ***********************************************	
	
csdid rips_fietifoidea_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression14", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression14.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_RIPSfietifoideapordiezmil.png", replace 
	restore	
	
************************** RIPS SALMONELLA ******************************************

csdid rips_salmonella_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression15", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression15.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_RIPSsalmonelapordiezmil.png", replace 
	restore	


***************************** RIPS SHIGELLA ************************************************

csdid rips_shigella_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression16", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression16.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_RIPSshigellapordiezmil.png", replace 
	restore	
	*/

***************************** RIPS ECOLI ************************************************
	
csdid rips_ecoli_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression17", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression17.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_RIPSecolipordiezmil.png", replace 
	restore	

	
/***************************** RIPS DISENTERIA ************************************************
	
csdid rips_disenteria_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression18", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression18.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_RIPSdisenteriapordiezmil.png", replace 
	restore	*/
	
***************************** RIPS DIARREA ************************************************
	
csdid rips_diarrea_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression19", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression19.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_RIPSdiarreapordiezmil.png", replace 
	restore	
	
	
***************************** RIPS Metales toxicos ************************************************
	
csdid rips_metalestox, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression19", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression19.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_RIPSmetaltoxicopordiezmil.png", replace 
	restore	
	
	
/***************************** RIPS MOSQUITOS ************************************************	

csdid rips_mosquitos_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression20", replace ci level(90) ///
	addlabel(type, "NT+ET")
	
	preserve 
		use "dynamic_cs_regression20.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_RIPSmosquitospordiezmil.png", replace 
	restore	
	
	*/
	
	
************************************************************************************
********************************** UTILIZACION *************************************
************************************************************************************

	
****************************** UTILIZACION GENERAL *****************************************	
	
* sin asinr
csdid utilizacion_total_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression9", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression9.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationTotpc.png", replace 
			
	restore 
	

****************************** UTILIZACION CAP9 *****************************************	
	
* sin asinr
csdid utilizacion_cap9_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression06", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression06.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationCap9pc.png", replace 
	restore 
	


/****************************** UTILIZACION GASTRO *****************************************	
	
* sin asinr
csdid utilizacion_gastro_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression6", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression6.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationGastropc.png", replace 
	restore */
	
****************************** UTILIZACION ANEMIA *****************************************

* sin asinr
csdid utilizacion_anemia_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression7", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression7.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationAnemiapc.png", replace 
	restore 
	
****************************** UTILIZACION HEPATITIS *****************************************
	
* sin asinr
csdid utilizacion_hepatitis_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression8", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression8.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationHepatitisPC.png", replace 
	restore 

/****************************** UTILIZACION SALMONELLA *****************************************
	
* sin asinr
csdid utilizacion_salmonella_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression81", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression81.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_utilizationSalmonellaPC.png", replace 
	restore */

****************************** UTILIZACION ECOLI *****************************************
	
* sin asinr
csdid utilizacion_ecoli_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression82", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression82.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationEcoliPC.png", replace 
	restore 


****************************** UTILIZACION DIARREA *****************************************
	
* sin asinr
csdid utilizacion_diarrea_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression83", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression83.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4,7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationDiarreaPC.png", replace 
	restore 

/****************************** UTILIZACION DISENTERIA *****************************************
	
* sin asinr
csdid utilizacion_disenteria_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression84", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression84.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4,7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_utilizationDisenteriaPC.png", replace 
	restore 	

****************************** UTILIZACION FIEBRE TIFOIDEA *****************************************
	
* sin asinr
csdid utilizacion_fietifoidea_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression85", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression85.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_utilizationFietifoideaPC.png", replace 
	restore 	


****************************** UTILIZACION Shigella *****************************************
	
* sin asinr
csdid utilizacion_shigella_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression87", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression87.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/RCS5_utilizationShigellaPC.png", replace 
	restore 	
	
	
	
	
****************************** UTILIZACION MOSQUITO *****************************************
	
* sin asinr
csdid utilizacion_mosquitos_pc, ivar(COD_MPIO) time(year) gvar(gvar) notyet long2 method(dripw ) agg(event)
estat event, estore(cs)  revent(-6/10) level(90)
regsave using "dynamic_cs_regression86", replace ci level(90) ///
	addlabel(type, "NT+ET")
			
 	* Figure 
	
	preserve 
		use "dynamic_cs_regression86.dta", clear 
		
		keep if type == "NT+ET"
		destring var , gen(t) i("T" "m" "p") force 
		replace t = -t if regexm(var, "m")
		keep if inrange(t, -4, 7)
		append using "$cddata/cero.dta"
		sort t
		gen ub = coef + (1.64*stderr)
		gen lb = coef - (1.64*stderr)
			
		rename coef estimate 

		qui tw	(sc	estimate t, msymbol(o) mcolor(black) msize(small)) ///
				(rcap 	ub lb t,lc(black)) ///
				,legend(off rows(1) order(1 "C&S") ///
				pos(3) ring(0) size(vsmall) region(lcolor(white))) xline(-0.5,lp(-)lc(red)) ///
				yline(0,lp(-)lc(gs10)) ytitle("Coefficient") xtitle("Years since treatment") ///
				graphr(c(white)lc(white)) plotregion(fcolor(white)lc(white))  ///
				ylabel(#6, angle(0) grid glp(dot) glc(black*0.2) labc(black) labs(small) ) ///
				xlabel(-4(1)7, grid glp(dot) glc(black*0.2) labc(black) labs(small) )   
				
				qui graph export "$cdout/Grafica tesis V5/RCS5_utilizationMosquitosPC.png", replace 
	restore 	*/
