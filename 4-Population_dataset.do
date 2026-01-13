****************** Censo Nacional de Población y Vivienda **********************

clear all 

set 	more off

global	cdpath 	"C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto"
global	cddata	"$cdpath/Data"
global 	cdout 	"$cdpath/Figures"
global cdsh "cdpath/Shapes"

* PROYECCIONES CENSO DE POBLACION Y VIVIENDA 

import excel "C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto\Data\DCD-area-proypoblacion-Mun-2005-2019.xlsx", clear
drop in 1/6
drop H

rename (A B C D E F G ) (DP DPNOM DPMP COD_MPIO year area poblacion)

keep if DP=="05"
keep if year >= "2009"
destring poblacion, replace
rename poblacion Total

save "$cddata/censoproyecciones.dta", replace

************************************************************************************

* PROYECCIONES CENSO DE POBLACION Y VIVIENDA POR EDAD

import excel "C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto\Data\DCD-area-sexo-edad-proypoblacion-Mun-2005-2019.xlsx", clear

keep A B C D E F FW FX FY FZ GA

drop in 1/6

rename (A B C D E F FW FX FY FZ GA ) (DP DPNOM DPMP COD_MPIO year area total0 total1 total2 total3 total4)
keep if DP=="05"
keep if year >= "2009"
destring total0 total1 total2 total3 total4, replace
egen totalinf = rowtotal(total0 total1 total2 total3 total4)
drop total0 total1 total2 total3 total4

save "$cddata/censoproyeccionesInf.dta", replace