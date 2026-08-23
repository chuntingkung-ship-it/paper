version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_财险单位保额费率数据闸门_20260819/premium_rate_gate_panel_2019_2024.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险组合平均费率_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/premium_rate_baseline.log", text replace

capture which reghdfe
if _rc {
    display as error "reghdfe is required"
    exit 499
}
capture which esttab
if _rc {
    display as error "esttab is required"
    exit 499
}

use "`src'", clear
isid insurer_code province city year

* Hard validity screen fixed before estimation: annual premium cannot exceed insured amount.
gen byte hard_valid = premium_rate > 0 & premium_rate <= 1 & premium_rate < .
count if premium_rate > 1 & premium_rate < .
display as result "hard-invalid Rate>1 rows = " r(N)

gen double ln_premium = ln(premium_total_mn) if premium_total_mn > 0
gen double ln_insured_amount = ln(insured_amount_100m) if insured_amount_100m > 0

* Build city-year weather lags independently of insurer-city observation continuity.
tempfile cityweather
preserve
keep city_id city year rain_p99_365d rain_p95_365d rain_gt50_grid_aw_365d
duplicates drop
isid city_id year
xtset city_id year
gen double L1_rain_p99 = L1.rain_p99_365d
gen double L2_rain_p99 = L2.rain_p99_365d
gen double F1_rain_p99 = F1.rain_p99_365d
gen double L1_rain_p95 = L1.rain_p95_365d
keep city_id year L1_rain_p99 L2_rain_p99 F1_rain_p99 L1_rain_p95
save `cityweather'
restore
merge m:1 city_id year using `cityweather', assert(match) nogen

gen byte main_sample = hard_valid & inrange(year, 2020, 2024) & L1_rain_p99 < .

display as text "=== PRE-ESTIMATION GATE ==="
count if main_sample
display as result "main candidate rows = " r(N)
egen tag_city_main = tag(city_id) if main_sample
egen tag_insurer_main = tag(insurer_id) if main_sample
egen tag_ic_main = tag(ic_id) if main_sample
count if tag_city_main == 1
display as result "main cities = " r(N)
count if tag_insurer_main == 1
display as result "main insurers = " r(N)
count if tag_ic_main == 1
display as result "main insurer-city relationships = " r(N)

quietly reghdfe ln_premium_rate if main_sample, absorb(ic_id iy_id py_id) residuals(y_resid)
summarize y_resid if e(sample), detail
display as result "main FE-residual outcome SD = " %12.8f r(sd)
quietly reghdfe L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) residuals(x_resid)
summarize x_resid if e(sample), detail
display as result "main FE-residual exposure SD = " %12.8f r(sd)
drop y_resid x_resid

eststo clear

* B1: locked no-interaction baseline.
reghdfe ln_premium_rate L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo B1
estadd local PairFE "Yes"
estadd local InsurerYearFE "Yes"
estadd local ProvinceYearFE "Yes"
estadd local CityInsurerCluster "Yes"
scalar beta_B1 = _b[L1_rain_p99]
scalar se_B1 = _se[L1_rain_p99]
scalar p_B1 = 2*ttail(e(df_r), abs(_b[L1_rain_p99]/_se[L1_rain_p99]))
scalar N_B1 = e(N)

* B2-B3: numerator-denominator decomposition under the identical specification.
reghdfe ln_premium L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo B2
estadd local PairFE "Yes"
estadd local InsurerYearFE "Yes"
estadd local ProvinceYearFE "Yes"
estadd local CityInsurerCluster "Yes"

reghdfe ln_insured_amount L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo B3
estadd local PairFE "Yes"
estadd local InsurerYearFE "Yes"
estadd local ProvinceYearFE "Yes"
estadd local CityInsurerCluster "Yes"

* B4: direct year-to-year adjustment for continuously observed insurer-city pairs.
xtset ic_id year
gen double D_ln_premium_rate = D.ln_premium_rate
gen byte change_sample = main_sample & D_ln_premium_rate < . & L.ln_premium_rate < . & L.hard_valid == 1
reghdfe D_ln_premium_rate L1_rain_p99 if change_sample, absorb(iy_id py_id) vce(cluster city_id insurer_id)
eststo B4
estadd local PairFE "Differenced"
estadd local InsurerYearFE "Yes"
estadd local ProvinceYearFE "Yes"
estadd local CityInsurerCluster "Yes"

* B5: dynamic timing. This is diagnostic and cannot replace B1.
reghdfe ln_premium_rate rain_p99_365d L1_rain_p99 L2_rain_p99 if hard_valid & inrange(year, 2021, 2024), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo B5
estadd local PairFE "Yes"
estadd local InsurerYearFE "Yes"
estadd local ProvinceYearFE "Yes"
estadd local CityInsurerCluster "Yes"

* B6: P95 robustness only; it cannot rescue a failed P99 baseline.
reghdfe ln_premium_rate L1_rain_p95 if hard_valid & inrange(year, 2020, 2024) & L1_rain_p95 < ., absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo B6
estadd local PairFE "Yes"
estadd local InsurerYearFE "Yes"
estadd local ProvinceYearFE "Yes"
estadd local CityInsurerCluster "Yes"

esttab B1 B2 B3 B4 B5 B6 using "`out'/premium_rate_baseline.rtf", replace ///
    b(%9.5f) se(%9.5f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99 rain_p99_365d L2_rain_p99 L1_rain_p95) ///
    stats(N r2_a PairFE InsurerYearFE ProvinceYearFE CityInsurerCluster, ///
    labels("Observations" "Adjusted R-squared" "Insurer-city FE" "Insurer-year FE" "Province-year FE" "Two-way cluster"))

esttab B1 B2 B3 B4 B5 B6 using "`out'/premium_rate_baseline.csv", replace csv ///
    b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) ///
    keep(L1_rain_p99 rain_p99_365d L2_rain_p99 L1_rain_p95) ///
    stats(N r2_a PairFE InsurerYearFE ProvinceYearFE CityInsurerCluster)

file open reg using "`out'/baseline_result_registry.txt", write replace
file write reg "B1_beta_L1_P99=" %12.8f (beta_B1) _n
file write reg "B1_se_L1_P99=" %12.8f (se_B1) _n
file write reg "B1_p_L1_P99=" %12.8f (p_B1) _n
file write reg "B1_N=" %12.0f (N_B1) _n
file close reg

save "`out'/premium_rate_baseline_analysis.dta", replace
log close
exit, clear
