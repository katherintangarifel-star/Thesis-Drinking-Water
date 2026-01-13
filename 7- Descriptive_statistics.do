********************** ESTADÍSTICA DESCRIPTIVA ********************************

clear all 

set 	more off

global	cdpath 	"C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto"
global	cddata	"$cdpath/Data"
global 	cdout 	"$cdpath/Figures"
global cdsh "cdpath/Shapes"

use "$cddata/Base_utilizacionCantidad_v310.dta", clear 

destring COD_MPIO, replace
destring year, replace

**** Descriptive statistics ****

global gen "dtrat poblacion"
global mort	"mortalidad_pc mort_cap11_pc "
global rips "rips_tot_pc rips_cap11_pc rips_anemia_pc rips_hepat_pc rips_fietifoidea_pc rips_salmonella_pc rips_shigella_pc rips_ecoli_pc rips_disenteria_pc rips_diarrea_pc" 
global uti 	"utilizacion_total_pc utilizacion_cap9_pc utilizacion_anemia_pc utilizacion_hepatitis_pc utilizacion_fietifoidea_pc utilizacion_salmonella_pc utilizacion_shigella_pc utilizacion_ecoli_pc utilizacion_disenteria_pc utilizacion_diarrea_pc"



mat 	a = J(26,5,.)
count if year == 2009
mat 	a[1,1] = r(N)
count if year == 2019
mat 	a[2,1] = r(N)
count if year == 2009
mat 	a[3,1] = r(N)
count if year == 2019
mat 	a[4,1] = r(N)

count if mortalidad_pc != .
mat		a[5,1] = r(N)
count if mort_cap11_pc != .
mat		a[6,1] = r(N)

count if rips_tot_pc !=.
mat		a[7,1] = r(N)
count if rips_cap11_pc !=.
mat		a[8,1] = r(N)
count if rips_anemia_pc !=.
mat		a[9,1] = r(N)
count if rips_hepat_pc !=.
mat		a[10,1] = r(N)
count if rips_fietifoidea_pc !=.
mat		a[11,1] = r(N)
count if rips_salmonella_pc !=.
mat		a[12,1] = r(N)
count if rips_shigella_pc !=.
mat		a[13,1] = r(N)
count if rips_ecoli_pc !=.
mat		a[14,1] = r(N)
count if rips_disenteria_pc !=.
mat		a[15,1] = r(N)
count if rips_diarrea_pc !=.
mat		a[16,1] = r(N)

count if utilizacion_total_pc !=.
mat		a[17,1] = r(N)
count if utilizacion_cap9_pc !=.
mat		a[18,1] = r(N)
count if utilizacion_anemia_pc !=.
mat		a[19,1] = r(N)
count if utilizacion_hepatitis_pc !=.
mat		a[20,1] = r(N)
count if utilizacion_fietifoidea_pc !=.
mat		a[21,1] = r(N)
count if utilizacion_salmonella_pc !=.
mat		a[22,1] = r(N)
count if utilizacion_shigella_pc !=.
mat		a[23,1] = r(N)
count if utilizacion_ecoli_pc !=.
mat		a[24,1] = r(N)
count if utilizacion_disenteria_pc !=.
mat		a[25,1] = r(N)
count if utilizacion_diarrea_pc !=.
mat		a[26,1] = r(N)



local 	i = 1
foreach v in $gen {
    
	di 	in red "`v'"
	sum 	`v' if year == 2009, d
	mat 	a[`i',2] = r(mean)
	mat 	a[`i',3] = r(sd)
	mat 	a[`i',4] = r(min)
	mat 	a[`i',5] = r(max)
	
	di 	in red "`v'"
	sum 	`v' if year == 2019, d
	mat 	a[`i'+1,2] = r(mean)
	mat 	a[`i'+1,3] = r(sd)
	mat 	a[`i'+1,4] = r(min)
	mat 	a[`i'+1,5] = r(max)
	
	local 	i = `i'+2
}



local 	i = 5
foreach v in $mort $rips  $uti{
    
	di 	in red "`v'"
	sum 	`v', d
	mat 	a[`i',2] = r(mean)
	mat 	a[`i',3] = r(sd)
	mat 	a[`i',4] = r(min)
	mat 	a[`i',5] = r(max)	

	local 	i = `i'+1
}

mat rownames a = "dtrat2009" "dtrat2019" "poblacion2009" "poblacion2019" $mort $rips  $uti
mat list 	a

xml_tab a, save("$cdout/descstatsV2") replace
