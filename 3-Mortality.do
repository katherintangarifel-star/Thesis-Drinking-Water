clear 	all
set 	more off

global	cdpath 	"C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto"
global	cddata	"$cdpath/Data"
global 	cdout 	"$cdpath/Figures"
global cdsh "cdpath/Shapes"

* Start code 
use "$cddata/Mortalidad/Individual_deaths_database.dta", clear

gen qdate = qofd(dofm(date))
format qdate %tq 

gen COD_DPTO = substr(cod_mpio, 1, 2)
keep if COD_DPTO == "05"
sort date
keep if year > 2008 & year < 2020

drop if death_type == "1 - FETAL"

gen edad = age if time_unit== "Años"
replace edad = age/12 if time_unit== "Meses"
replace edad = age/365 if time_unit== "Días"
replace edad = age/8760 if time_unit== "Horas"
replace edad = age/525600 if time_unit== "Minutos"
replace edad = . if edad > 5 & age_group_5_year == "De 0 a 04 años"

gen edad_years = round(edad)

gen gru_edad = "1" if edad_years>=0 & edad_years<=5 | age_group_5_year=="De 0 a 04 años"
replace gru_edad = "2" if edad_years>5 & edad_years<=11 
replace gru_edad = "3" if edad_years>11 & edad_years<=18
replace gru_edad = "4" if edad_years>18 & edad_years<=26
replace gru_edad = "5" if edad_years>26 & edad_years<=59

replace gru_edad = "6" if edad_years>=60 & edad_years < 150	| age_group_5_year== "De 60 a 64 años"  | age_group_5_year== "De 65 a 69 años" |age_group_5_year== "De 70 a 74 años"|age_group_5_year== "De 75 a 79 años" |  age_group_5_year== "De 80 años o más"

replace gru_edad = "7" if edad_years ==. | edad_years == 327 | edad_years==328

tostring year, replace
gen cant = 1

preserve

collapse (sum) cant, by(gru_edad cod_mpio year )
rename cod_mpio COD_MPIO

merge m:1 COD_MPIO using "$cddata/Mortalidad/Antmap.dta"
keep if _merge == 2 | _merge == 3
drop _merge


rename cant mort_tot

sort COD_MPIO year gru_edad

save "$cddata/MortTotGroupInd.dta", replace

restore


************* DROPPING DEATHS CAUSED BY ASSAULTS *******************************

preserve

table ICD_diag if substr( ICD_diag, 1,3) == "Y09"
drop if substr( ICD_diag, 1,3) == "Y09"

collapse (sum) cant, by(gru_edad cod_mpio year )
rename cod_mpio COD_MPIO

merge m:1 COD_MPIO using "$cddata/Mortalidad/Antmap.dta"
keep if _merge == 2 | _merge == 3
drop _merge

rename cant mort_sin_homi
sort COD_MPIO year  gru_edad

*gen id_mun_y = COD_MPIO + year + gru_edad

save "$cddata/MortSinHomicidioGroupInd.dta", replace

restore

******************* SELECTING DISEASES FROM CHAPTER 1 ICD V10 ********************
preserve

keep if substr( ICD_diag, 1,1) == "A" | substr( ICD_diag, 1,1) == "B" | substr(ICD_chapter,1,3) == "C01"

collapse (sum) cant, by(gru_edad cod_mpio year )
rename cod_mpio COD_MPIO

merge m:1 COD_MPIO using "$cddata/Mortalidad/Antmap.dta"
keep if _merge == 3
drop _merge


rename cant mort_cap1
sort COD_MPIO year  gru_edad

save "$cddata/MortCap1.dta", replace

restore



******************* SELECTING DISEASES FROM CHAPTER 11 ICD V10 ********************
preserve

keep if substr( ICD_diag, 1,1) == "K" | substr(ICD_chapter,1,3) == "C11"

collapse (sum) cant, by(gru_edad cod_mpio year )
rename cod_mpio COD_MPIO

merge m:1 COD_MPIO using "$cddata/Mortalidad/Antmap.dta"
keep if _merge == 3
drop _merge


rename cant mort_cap11
sort COD_MPIO year  gru_edad

save "$cddata/MortCap11.dta", replace

restore



******************* SELECTING GASTROINTESTINAL DISEASES FROM THE ICD V10 ********************

*A00 A01 A02 A03 A04 A08 A06   A070 A071 A072 A079 A08 A09 /* ENFERMEDADES GASTROINTESTINALES BACTERIANOS */
* A75 A80 A90 A91 A92 /* ENFERMEDADES GASTROINTESTINALES BACTERIANOS */
* B15 B50 B51 B52 B53 B54 //Malaria o Paludismo, dengue, chikungunya
* T56 T57 /*INTOXICACION POR METALES*/
* E40 E41 E42 E43 E44 E45 E46 E50 - E64 /* DESNUTRICION*/
* D50 D51 D52 D53 D54 D55 D56 //anemias nutricionales
* Z582  B172 B340 B341 B970 B971 B962  K591 A481 K529  
preserve

keep if substr( ICD_diag, 1,3) == "A00" | substr( ICD_diag, 1,3) == "A01" | substr( ICD_diag, 1,3) == "A02"| substr( ICD_diag, 1,3) == "A03" | substr( ICD_diag, 1,3) == "A04" | substr( ICD_diag, 1,3) == "A06"| substr( ICD_diag, 1,4) == "A070"| substr( ICD_diag, 1,4) == "A071"| substr( ICD_diag, 1,4) == "A072"| substr( ICD_diag, 1,4) == "A079"| substr(ICD_diag, 1,3) == "A08" | substr( ICD_diag, 1,3) == "A09" | substr( ICD_diag, 1,3) == "A75" | substr( ICD_diag, 1,3) == "A80" | substr( ICD_diag, 1,3) == "A90" | substr( ICD_diag, 1,3) == "A91" | substr( ICD_diag, 1,3) == "A92" | substr( ICD_diag, 1,3) == "B15" | substr( ICD_diag, 1,3) == "B50" | substr( ICD_diag, 1,3) == "B51" | substr( ICD_diag, 1,3) == "B52" | substr( ICD_diag, 1,3) == "B53" | substr( ICD_diag, 1,3) == "B54" | substr( ICD_diag, 1,3) == "T56" | substr( ICD_diag, 1,3) == "T57" | substr( ICD_diag, 1,2) == "E4"  | substr( ICD_diag, 1,2) == "E5"  | substr( ICD_diag, 1,3) == "E60" | substr( ICD_diag, 1,3) == "E61" | substr( ICD_diag, 1,3) == "E62" | substr( ICD_diag, 1,3) == "E64" | substr( ICD_diag, 1,3) == "D50" | substr( ICD_diag, 1,3) == "D51" | substr( ICD_diag, 1,3) == "D52" | substr( ICD_diag, 1,3) == "D53" | substr( ICD_diag, 1,4) == "Z582"| substr( ICD_diag, 1,4) == "B172"| substr( ICD_diag, 1,4) == "K591"| substr( ICD_diag, 1,4) == "B340"| substr( ICD_diag, 1,4) == "B341"| substr( ICD_diag, 1,4) == "B970"| substr( ICD_diag, 1,4) == "B971"| substr( ICD_diag, 1,4) == "B962"| substr( ICD_diag, 1,4) == "A481"| substr( ICD_diag, 1,4) == "K529"

collapse (sum) cant, by(gru_edad cod_mpio year )
rename cod_mpio COD_MPIO

merge m:1 COD_MPIO using "$cddata/Mortalidad/Antmap.dta"
keep if _merge == 3
drop _merge

rename cant mort_gastro
sort COD_MPIO year  gru_edad

save "$cddata/MortGastroIllGroupInd.dta", replace

restore

* MEGING THE 3 DATASETS

use "$cddata/MortTotGroupInd.dta", clear

merge 1:1 COD_MPIO year gru_edad using "$cddata/MortSinHomicidioGroupInd.dta"
drop _merge

merge 1:1 COD_MPIO year gru_edad using "$cddata/MortGastroIllGroupInd.dta"
drop _merge

merge 1:1 COD_MPIO year gru_edad using "$cddata/MortCap1.dta"
drop _merge

merge 1:1 COD_MPIO year gru_edad using "$cddata/MortCap11.dta"
drop _merge

drop OBJECTID COD_ZONA COD_SUBREG REGION SUBREGION ZONA TERRIT_CAR Shape__Are Shape__Len id 

order MPIO_NOMBR COD_MPIO year gru_edad mort_tot mort_sin_homi mort_gastro

save "$cddata/MortGroupInd5.dta", replace

****** BALANCING THE PANEL 

use "$cddata/MortGroupInd5.dta", clear

collapse (sum) mort_tot , by(MPIO_NOMBR COD_MPIO year)
drop mort_tot

gen COD_MPIO_des = COD_MPIO
destring COD_MPIO_des, replace
destring year, replace

xtset COD_MPIO_des year

expand 7
sort COD_MPIO_des year

gen gru_edad = mod((_n - 1), 7) + 1

* VERIFY THE BALANCING PANEL
tostring  year gru_edad, replace
gen year_gru = year + gru_edad
destring year_gru, replace 
xtset COD_MPIO_des year_gru
drop year_gru COD_MPIO_des
gen temp= 0

save "$cddata/panelbalance.dta", replace

use "$cddata/panelbalance.dta", clear
merge 1:1 COD_MPIO year gru_edad using "$cddata/MortGroupInd5.dta"
drop temp _merge

foreach x in mort_tot mort_sin_homi mort_gastro mort_cap1 mort_cap11 {
replace `x' = 0 if `x' == .	
}

save "$cddata/Base_Grupos_tipos_Mortalidad.dta", replace

use "$cddata/Base_Grupos_tipos_Mortalidad.dta", clear

keep if gru_edad == "1"

collapse (sum) mort_cap11, by(year)
destring year, replace
twoway (line mort_cap11 year), ///
       xtitle("Año") ytitle("Mortalidad") ///
       title("Evolución de la Mortalidad por Año")
