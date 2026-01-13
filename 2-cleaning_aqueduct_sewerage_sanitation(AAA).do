
clear 	all
set 	more off

global	cdpath 	"C:\Users\edson\Downloads\Katherin EAFIT\TesisV2\Acueducto"
global	cddata	"$cdpath/Data"
global 	cdout 	"$cdpath/Figures"
global cdsh "cdpath/Shapes"

***** Start code
import excel "$cddata/PrestadoresAAA-ANTIOQUIA.xlsx", firstrow case(lower)

*Anually
gen year=year(fechainicioactividad)


*Quarterly
gen yq = qofd(fechainicioactividad)
format yq %tq

ren *,lower

tab actividad if acueducto=="SI"
tab actividad if alcantarillado=="SI"
tab actividad if aseo=="SI"

gen     cat = 1 if acueducto=="SI"
replace cat = 2 if alcantarillado=="SI"
replace cat = 3 if aseo=="SI" 

tab actividad if alcantarillado=="SI" & acueducto=="SI" & aseo=="SI"
tab actividad if alcantarillado=="SI" & acueducto=="SI"
tab actividad if alcantarillado=="SI" &  aseo=="SI"
tab actividad if acueducto=="SI" & aseo=="SI"

gen trat = actividad == "TRATAMIENTO"
gen trat_acueducto = actividad == "TRATAMIENTO" & acueducto=="SI" & alcantarillado=="NO"
gen trat_alcantarillado = actividad == "TRATAMIENTO" & alcantarillado=="SI" & acueducto=="NO"
gen tat_alc_acu = actividad == "TRATAMIENTO" & alcantarillado=="SI" & acueducto=="SI"

duplicates report prestador municipio actividad fechainicioactividad cat


gen fechafin = date(fechafinactividad , "MDY")
gen yearfin  = year(fechafin)

*Dropping if the activity last less than one year
count if fechainicioactividad==fechafin //71 obs
drop if year==yearfin //87 obs

* Dummy treatment
gen dtratamiento = actividad == "TRATAMIENTO"

* DIVIPOLA
gen idmun="05002" if municipioprestación=="ABEJORRAL"
replace idmun="05004" if 	municipioprestación=="ABRIAQUI"
replace idmun="05021" if 	municipioprestación=="ALEJANDRIA"
replace idmun="05030" if	municipioprestación=="AMAGA"
replace idmun="05031" if	municipioprestación=="AMALFI"
replace idmun="05034" if	municipioprestación=="ANDES"
replace idmun="05036" if	municipioprestación=="ANGELOPOLIS"
replace idmun="05038" if	municipioprestación=="ANGOSTURA"
replace idmun="05040" if	municipioprestación=="ANORI"
replace idmun="05044" if	municipioprestación=="ANZA"
replace idmun="05045" if	municipioprestación=="APARTADO"
replace idmun="05051" if 	municipioprestación=="ARBOLETES"
replace idmun="05055" if 	municipioprestación=="ARGELIA"
replace idmun="05059" if	municipioprestación=="ARMENIA"
replace idmun="05079" if	municipioprestación=="BARBOSA"
replace idmun="05088" if	municipioprestación=="BELLO"
replace idmun="05086" if	municipioprestación=="BELMIRA"
replace idmun="05091" if	municipioprestación=="BETANIA"
replace idmun="05093" if	municipioprestación=="BETULIA"
replace idmun="05107" if	municipioprestación=="BRICENO"
replace idmun="05113" if	municipioprestación=="BURITICA"
replace idmun="05120" if	municipioprestación=="CACERES"
replace idmun="05125" if	municipioprestación=="CAICEDO"
replace idmun="05129" if	municipioprestación=="CALDAS"
replace idmun="05134" if	municipioprestación=="CAMPAMENTO"
replace idmun="05138" if	municipioprestación=="CANASGORDAS"
replace idmun="05142" if	municipioprestación=="CARACOLI"
replace idmun="05145" if	municipioprestación== "CARAMANTA"
replace idmun="05147" if	municipioprestación==	"CAREPA"
replace idmun="05150" if	municipioprestación==	"CAROLINA"
replace idmun="05154" if	municipioprestación==	"CAUCASIA"
replace idmun="05172" if	municipioprestación==	"CHIGORODO"
replace idmun="05190" if	municipioprestación== "CISNEROS"
replace idmun="05101" if	municipioprestación==	"CIUDAD BOLIVAR"
replace idmun="05197" if	municipioprestación==	"COCORNA"
replace idmun="05206" if	municipioprestación==	"CONCEPCION"
replace idmun="05209" if	municipioprestación==	"CONCORDIA"
replace idmun="05212" if	municipioprestación==	"COPACABANA"
replace idmun="05234" if	municipioprestación==	"DABEIBA"
replace idmun="05237" if	municipioprestación==	"DONMATIAS"
replace idmun="05240" if	municipioprestación==	"EBEJICO"
replace idmun="05250" if	municipioprestación==	"EL BAGRE"
replace idmun="05148" if	municipioprestación==	"EL CARMEN DE VIBORAL"
replace idmun="05697" if	municipioprestación==	"EL SANTUARIO"
replace idmun="05264" if	municipioprestación=="ENTRERRIOS"
replace idmun="05266" if	municipioprestación==	"ENVIGADO"
replace idmun="05282" if	municipioprestación==	"FREDONIA"
replace idmun="05284" if	municipioprestación==	"FRONTINO"
replace idmun="05306" if	municipioprestación==	"GIRALDO"
replace idmun="05308" if	municipioprestación==	"GIRARDOTA"
replace idmun="05310" if	municipioprestación==	"GOMEZ PLATA"
replace idmun="05313" if	municipioprestación==	"GRANADA"
replace idmun="05315" if	municipioprestación==	"GUADALUPE"
replace idmun="05318" if	municipioprestación==	"GUARNE"
replace idmun="05321" if	municipioprestación==	"GUATAPE"
replace idmun="05347" if	municipioprestación==	"HELICONIA"
replace idmun="05353" if	municipioprestación==	"HISPANIA"
replace idmun="05360" if	municipioprestación==	"ITAGUI"
replace idmun="05361" if	municipioprestación==	"ITUANGO"
replace idmun="05364" if	municipioprestación==	"JARDIN"
replace idmun="05368" if	municipioprestación==	"JERICO"
replace idmun="05376" if	municipioprestación==	"LA CEJA"
replace idmun="05380" if	municipioprestación==	"LA ESTRELLA"
replace idmun="05390" if	municipioprestación==	"LA PINTADA"
replace idmun="05400" if	municipioprestación==	"LA UNION"
replace idmun="05411" if	municipioprestación==	"LIBORINA"
replace idmun="05425" if	municipioprestación==	"MACEO"
replace idmun="05440" if	municipioprestación==	"MARINILLA"
replace idmun="05001" if	municipioprestación==	"MEDELLÍN"
replace idmun="05467" if	municipioprestación==	"MONTEBELLO"
replace idmun="05475" if	municipioprestación==	"MURINDO"
replace idmun="05480" if	municipioprestación==	"MUTATA"
replace idmun="05483" if	municipioprestación==	"NARINO"
replace idmun="05495" if	municipioprestación==	"NECHI"
replace idmun="05490" if	municipioprestación==	"NECOCLI"
replace idmun="05501" if	municipioprestación==	"OLAYA"
replace idmun="05541" if	municipioprestación==	"PENOL"
replace idmun="05543" if	municipioprestación==	"PEQUE"
replace idmun="05576" if	municipioprestación==	"PUEBLORRICO"
replace idmun="05579" if	municipioprestación==	"PUERTO BERRIO"
replace idmun="05585" if	municipioprestación==	"PUERTO NARE"
replace idmun="05591" if	municipioprestación==	"PUERTO TRIUNFO"
replace idmun="05604" if	municipioprestación==	"REMEDIOS"
replace idmun="05607" if	municipioprestación==	"RETIRO"
replace idmun="05615" if	municipioprestación==	"RIONEGRO"
replace idmun="05628" if	municipioprestación==	"SABANALARGA"
replace idmun="05631" if	municipioprestación==	"SABANETA"
replace idmun="05642" if	municipioprestación==	"SALGAR"
replace idmun="05647" if	municipioprestación==	"SAN ANDRES DE CUERQUIA"
replace idmun="05649" if	municipioprestación==	"SAN CARLOS"
replace idmun="05652" if	municipioprestación==	"SAN FRANCISCO"
replace idmun="05656" if	municipioprestación==	"SAN JERONIMO"
replace idmun="05658" if	municipioprestación==	"SAN JOSE DE LA MONTANA"
replace idmun="05659" if	municipioprestación==	"SAN JUAN DE URABA"
replace idmun="05660" if	municipioprestación==	"SAN LUIS"
replace idmun="05664" if	municipioprestación==	"SAN PEDRO DE LOS MILAGROS"
replace idmun="05665" if	municipioprestación==	"SAN PEDRO DE URABA"
replace idmun="05667" if	municipioprestación==	"SAN RAFAEL"
replace idmun="05670" if	municipioprestación==	"SAN ROQUE"
replace idmun="05674" if	municipioprestación==	"SAN VICENTE FERRER"
replace idmun="05679" if	municipioprestación==	"SANTA BARBARA"
replace idmun="05042" if	municipioprestación==	"SANTA FE DE ANTIOQUIA"
replace idmun="05686" if	municipioprestación==	"SANTA ROSA DE OSOS"
replace idmun="05690" if	municipioprestación==	"SANTO DOMINGO"
replace idmun="05736" if	municipioprestación==	"SEGOVIA"
replace idmun="05756" if	municipioprestación==	"SONSON"
replace idmun="05761" if	municipioprestación==	"SOPETRAN"
replace idmun="05789" if 	municipioprestación==	"TAMESIS"
replace idmun="05790" if 	municipioprestación== "TARAZA"
replace idmun="05792" if 	municipioprestación==	"TARSO"
replace idmun="05809" if 	municipioprestación==	"TITIRIBI"
replace idmun="05819" if 	municipioprestación==	"TOLEDO"
replace idmun="05837" if 	municipioprestación==	"TURBO"
replace idmun="05842" if 	municipioprestación==	"URAMITA"
replace idmun="05847" if 	municipioprestación==	"URRAO"
replace idmun="05854" if 	municipioprestación==	"VALDIVIA"
replace idmun="05856" if 	municipioprestación==	"VALPARAISO"
replace idmun="05858" if 	municipioprestación==	"VEGACHI"
replace idmun="05861" if 	municipioprestación==	"VENECIA"
replace idmun="05873" if 	municipioprestación==	"VIGIA DEL FUERTE"
replace idmun="05885" if 	municipioprestación==	"YALI"
replace idmun="05887" if 	municipioprestación==	"YARUMAL"
replace idmun="05890" if 	municipioprestación==	"YOLOMBO"
replace idmun="05893" if 	municipioprestación==	"YONDO"
replace idmun="05895" if 	municipioprestación==	"ZARAGOZA"

sort municipioprestación year

* Region
gen zona = 4 if  zonadeprestación== "SIN DATOS"
replace     zona = 1 if zonadeprestación=="Urbano" | (zonadeprestación=="SIN DATOS" & regexm(orden,"PRESTADOR AREA O ZONA URBANA")==1)
replace zona = 2 if zonadeprestación=="Rural" | (zonadeprestación=="SIN DATOS" & regexm(orden,"PRESTADOR EN AREA RURAL")==1)
replace zona = 3 if zonadeprestación=="Urbano y Rural"


lab def zona 1 "Urbana" 2 "Rural" 3 "Urbana y Rural" 4 "sin datos", replace
lab values zona zona

ren alcantarillado alcantari
foreach var in acueducto alcantari aseo {

	gen  tiene_`var' = (`var'=="SI")
	gen  tiene_`var'_urban  =  `var'=="SI" & (zona==1 | zona==3)
	gen  tiene_`var'_rural  =  `var'=="SI" & (zona==2 | zona==3)
	egen num_act_`var' = sum(tiene_`var'), by(municipio year)
}

* number of service providers 
unique nit, by (municipioprestación year) gen(n_pres)
egen n_prestadores = max(n_pres), by(municipioprestación year)

* Variables by activity
encode actividad, gen(activi)
forvalues i=1/22 {
	local lab_act: label (activi) `i'
	di "`lab_act'"
	gen tiene_act`i' = (activi==`i')
	gen tiene_act`i'_acu = (activi==`i') & acueducto == "SI"
	gen tiene_act`i'_urban =  activi==`i' & (zona==1 | zona==3)
	gen tiene_act`i'_rural =  activi==`i' & (zona==2 | zona==3)
	gen tiene_act`i'_acu_urban = activi==`i' & (zona==1 | zona==3) & acueducto == "SI"
	gen tiene_act`i'_acu_rural = activi==`i' & (zona==2 | zona==3) & acueducto == "SI"
	egen num_act`i'  = sum(tiene_act`i'), by(municipio year)
	
	lab var tiene_act`i' "Tiene `lab'"
	lab var num_act`i' "Número de `lab' por municipio año"
}

* Collapsing the base at the municipality-year level
collapse (max) tiene_* num_act* n_prestadores (firstnm) municipio=municipioprestación,by(idmun year)

sum year

* Balnacing panel 
destring idmun, replace
xtset idmun year 
tsfill, full 

* cleaning the variables
local variables acueducto alcantari aseo acueducto_urb alcantari_urb aseo_urb acueducto_rur alcantari_rur aseo_rur 
foreach var in `variables' {
gen  year_c = year if tiene_`var'==1 
egen year_crea = min(year_c), by(idmun)

ren     tiene_`var' crea_`var'
gen     tiene_`var' = 1 if year_crea<=year
replace tiene_`var' = 0 if tiene_`var'==.

drop year_c year_crea

}

forvalues i=1/22 {
	
	gen  year_c = year if tiene_act`i'==1 
	egen year_crea = min(year_c), by(idmun)
	
	ren tiene_act`i' crea_act`i'
	gen     tiene_act`i' = 1 if year_crea<=year
	replace tiene_act`i' = 0 if tiene_act`i'==.

	drop year_c year_crea

	egen tot_act`i' = sum(num_act`i'), by(idmun)
	label var tot_act`i' "Suma de actividades de act`i'"
}

ren *_act20* *_trata*

foreach var in trata_urb trata_rur trata_acu_urban trata_acu_rural trata_acu {
gen  year_c = year if tiene_`var'==1 
egen year_crea = min(year_c), by(idmun)

ren     tiene_`var' crea_`var'
gen     tiene_`var' = 1 if year_crea<=year
replace tiene_`var' = 0 if tiene_`var'==.

drop year_c year_crea

}

save "$main\Data\Panel_AAA_municipios_1949-2023.dta", replace

* Water treatment plants
keep year idmun tiene_trata_urb tiene_trata tot_trata tiene_trata_acu_urban tiene_trata_acu_rural tiene_trata_acu
keep if year >=2009 & year <= 2019
 
save "$main\Data\Panel_trat_municipios_2009-2019.dta", replace




