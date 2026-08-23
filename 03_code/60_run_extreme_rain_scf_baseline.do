version 19.5
clear all
set more off
set linesize 255

local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/上市公司供应链金融指数Stata计算代码2000-2025年/上市公司供应链金融指数Stata计算代码2000-2025年"
local weather "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_极端降雨与供应链金融_20260819"
capture mkdir "`out'"

log using "`out'/extreme_rain_scf_baseline.log", text replace

tempfile wx merged

* -----------------------------------------------------------------------------
* Formal ERA5-Land city-year weather, with dynamics constructed before merging.
* -----------------------------------------------------------------------------
import delimited using "`weather'", varnames(1) encoding(UTF-8) clear
capture rename Rain_p99_365d rain_p99
capture rename Rain_p95_365d rain_p95
capture rename rain_p99_365d rain_p99
capture rename rain_p95_365d rain_p95
rename insurance_province province
isid province city year
egen wx_city_id = group(province city)
xtset wx_city_id year
generate rain_p99_l1 = L.rain_p99
generate rain_p99_f1 = F.rain_p99
keep province city year rain_p99 rain_p95 rain_p99_l1 rain_p99_f1
save `wx'

* -----------------------------------------------------------------------------
* User-supplied annual-report supply-chain-finance index.
* -----------------------------------------------------------------------------
use "`raw'/供应链金融指数（已缩尾已剔除金融STPT）.dta", clear
keep if inrange(year, 2011, 2023)
rename 供应链金融指数 lnscf
rename 供应链金融关键词词频 scf_count
rename 所属省份 province
rename 所属城市 city
rename 行业代码 industry_code
rename 行业名称 industry_name
generate byte scf_any = scf_count > 0 if !missing(scf_count)
generate str3 industry3 = substr(industry_code, 1, 3)
isid stkcd year

count
local N_pre = r(N)
merge m:1 province city year using `wx'
tabulate _merge, missing
count if _merge == 3
local N_match = r(N)
display as result "Weather match rate = " %6.3f (`N_match'/`N_pre') " (`N_match'/`N_pre')"
keep if _merge == 3
drop _merge

egen firm_id = group(stkcd)
egen city_id = group(province city)
egen prov_year = group(province year)
egen ind_year = group(industry3 year)
egen city_tag = tag(city_id)
egen firm_tag = tag(firm_id)
count
local N_final = r(N)
count if city_tag
local C_final = r(N)
count if firm_tag
local F_final = r(N)
display as result "Final rows = `N_final'; cities = `C_final'; firms = `F_final'"

isid firm_id year
assert !missing(lnscf, scf_count, rain_p99, rain_p95, city_id, firm_id, prov_year, ind_year)
summarize lnscf scf_count scf_any rain_p99 rain_p95, detail

* Treatment variation after fixed-effect group construction.
bysort city_id: egen sd_rain_city = sd(rain_p99)
summarize sd_rain_city if city_tag, detail
count if city_tag & sd_rain_city == 0
display as result "Cities with zero time variation in P99 days = " r(N)

save `merged'
save "`out'/firm_city_extreme_rain_scf_2011_2023.dta", replace

* -----------------------------------------------------------------------------
* Locked baseline sequence. No interaction terms.
* -----------------------------------------------------------------------------
estimates clear

reghdfe lnscf c.rain_p99, absorb(firm_id year) vce(cluster city_id year)
estimates store b1_simple

reghdfe lnscf c.rain_p99, absorb(firm_id prov_year ind_year) vce(cluster city_id year)
estimates store b2_strict

* Sensitivity requested because only 13 year clusters make some two-way VCVs singular.
* This does not replace the pre-registered two-way-clustered main column.
reghdfe lnscf c.rain_p99, absorb(firm_id prov_year ind_year) vce(cluster city_id)
estimates store b2_citycl

reghdfe lnscf c.rain_p95, absorb(firm_id prov_year ind_year) vce(cluster city_id year)
estimates store b3_p95

reghdfe scf_any c.rain_p99, absorb(firm_id prov_year ind_year) vce(cluster city_id year)
estimates store b4_any

reghdfe scf_any c.rain_p99, absorb(firm_id prov_year ind_year) vce(cluster city_id)
estimates store b4_any_citycl

capture noisily ppmlhdfe scf_count c.rain_p99, absorb(firm_id prov_year ind_year) cluster(city_id year) d
if _rc == 0 estimates store b5_ppml

reghdfe lnscf c.rain_p99 c.rain_p99_l1 c.rain_p99_f1, absorb(firm_id prov_year ind_year) vce(cluster city_id year)
estimates store b6_dynamic

reghdfe lnscf c.rain_p99, absorb(firm_id prov_year ind_year city_id#c.year) vce(cluster city_id year)
estimates store b7_citytrend

preserve
drop if inlist(province, "北京市", "上海市", "天津市", "重庆市")
reghdfe lnscf c.rain_p99, absorb(firm_id prov_year ind_year) vce(cluster city_id year)
estimates store b8_nomuni
restore

esttab b1_simple b2_strict b2_citycl b3_p95 b4_any b4_any_citycl b5_ppml b6_dynamic b7_citytrend b8_nomuni using "`out'/extreme_rain_scf_baseline_table.txt", replace ///
    b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f) labels("Observations" "Adjusted R2")) ///
    star(* 0.10 ** 0.05 *** 0.01) compress nogaps

esttab b1_simple b2_strict b2_citycl b3_p95 b4_any b4_any_citycl b5_ppml b6_dynamic b7_citytrend b8_nomuni using "`out'/extreme_rain_scf_baseline_table.csv", replace csv ///
    b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01)

* Coefficient audit with exact model labels.
tempname posth
postfile `posth' str24 model str24 term double b se p N using "`out'/extreme_rain_scf_coefficient_audit.dta", replace
foreach m in b1_simple b2_strict b2_citycl b3_p95 b4_any b4_any_citycl b5_ppml b6_dynamic b7_citytrend b8_nomuni {
    capture estimates restore `m'
    if _rc == 0 {
        foreach x in rain_p99 rain_p95 rain_p99_l1 rain_p99_f1 {
            capture scalar bx = _b[`x']
            if _rc == 0 {
                scalar sx = _se[`x']
                scalar px = 2*ttail(e(df_r), abs(bx/sx))
                post `posth' ("`m'") ("`x'") (bx) (sx) (px) (e(N))
            }
        }
    }
}
postclose `posth'

log close
