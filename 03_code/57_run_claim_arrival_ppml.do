version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_报案到达率PPML_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/claim_arrival_ppml.log", text replace

capture which ppmlhdfe
if _rc {
    display as error "ppmlhdfe is required but not installed"
    exit 499
}

* Formal grid-first weather through 2024.
import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename rain_gt50_grid_aw_365d prec50_aw
egen weather_city_id = group(city)
bysort weather_city_id: egen prec50_normal_8110 = mean(cond(inrange(year, 1981, 2010), prec50_aw, .))
bysort weather_city_id: egen p99_normal_8110 = mean(cond(inrange(year, 1981, 2010), rain_p99_365d, .))
gen double prec50_anomaly = prec50_aw - prec50_normal_8110
gen double p99_anomaly = rain_p99_365d - p99_normal_8110
keep city year prec50_anomaly p99_anomaly
isid city year
tempfile weather
save `weather'

* City insurer data; missing observations and invalid amounts remain missing.
use "`proj'/02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta", clear
keep if is_subtotal_or_total == 0
rename city city_raw
clonevar city = city_raw

merge m:1 city year using `weather', gen(_merge_weather)
count if inrange(year, 2019, 2024) & _merge_weather == 1
display as result "2019-2024 source rows unmatched to formal weather = " r(N)
keep if _merge_weather == 3
drop _merge_weather
drop if missing(insurer_code)

* Several insurer codes report parallel city sub-units (e.g. branch and
* shipping center). Aggregate to the contracted insurer-province-city-year
* unit while preserving all-missing fields as missing rather than zero.
collapse (sum) claim_cases_10k insured_amount_100m premium_total_mn claims_total_mn ///
    (count) n_claim_cases=claim_cases_10k n_insured_amount=insured_amount_100m ///
    n_premium=premium_total_mn n_claims_paid=claims_total_mn, ///
    by(insurer_code province city year prec50_anomaly p99_anomaly)
replace claim_cases_10k = . if n_claim_cases == 0
replace insured_amount_100m = . if n_insured_amount == 0
replace premium_total_mn = . if n_premium == 0
replace claims_total_mn = . if n_claims_paid == 0

egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_code province city)
egen iy_id = group(insurer_code year)
egen py_id = group(province year)
isid insurer_code city year
xtset ic_id year

gen double lag_insured_amount_100m = L1.insured_amount_100m
gen double lead_prec50_anomaly = F1.prec50_anomaly
gen byte sample_main = inrange(year, 2020, 2024) & ///
    claim_cases_10k >= 0 & claim_cases_10k < . & ///
    lag_insured_amount_100m > 0 & lag_insured_amount_100m < . & ///
    prec50_anomaly < .
gen byte sample_future = sample_main & lead_prec50_anomaly < .
gen byte sample_current_exposure = inrange(year, 2020, 2024) & ///
    claim_cases_10k >= 0 & claim_cases_10k < . & ///
    insured_amount_100m > 0 & insured_amount_100m < . & ///
    prec50_anomaly < .

display as text "=== DATA GATE ==="
count if sample_main
display as result "main N = " r(N)
egen byte tag_city = tag(city_id) if sample_main
count if tag_city == 1
display as result "main cities = " r(N)
egen byte tag_insurer = tag(insurer_id) if sample_main
count if tag_insurer == 1
display as result "main insurers = " r(N)
drop tag_city tag_insurer
tab year if sample_main
summ claim_cases_10k lag_insured_amount_100m prec50_anomaly p99_anomaly if sample_main, detail

* B1: locked no-interaction count model with lagged insured exposure.
ppmlhdfe claim_cases_10k prec50_anomaly if sample_main, ///
    exposure(lag_insured_amount_100m) absorb(ic_id iy_id py_id) ///
    vce(cluster city_id) d
estimates store b1_ppml_prec50
nlcom 100*(exp(_b[prec50_anomaly])-1)

* B2: ex-ante P99 measurement alternative.
ppmlhdfe claim_cases_10k p99_anomaly if sample_main, ///
    exposure(lag_insured_amount_100m) absorb(ic_id iy_id py_id) ///
    vce(cluster city_id) d
estimates store b2_ppml_p99

* B3: contemporaneous exposure only as a measurement sensitivity.
ppmlhdfe claim_cases_10k prec50_anomaly if sample_current_exposure, ///
    exposure(insured_amount_100m) absorb(ic_id iy_id py_id) ///
    vce(cluster city_id) d
estimates store b3_current_exposure

* F1: future-rain placebo in the available window.
ppmlhdfe claim_cases_10k prec50_anomaly lead_prec50_anomaly if sample_future, ///
    exposure(lag_insured_amount_100m) absorb(ic_id iy_id py_id) ///
    vce(cluster city_id) d
estimates store f1_future
test lead_prec50_anomaly

esttab b1_ppml_prec50 b2_ppml_p99 b3_current_exposure f1_future ///
    using "`out'/table_claim_arrival_ppml.csv", replace csv b(7) se(7) ///
    keep(prec50_anomaly p99_anomaly lead_prec50_anomaly) ///
    stats(N, fmt(0) labels("Observations")) star(* 0.10 ** 0.05 *** 0.01)

save "`out'/claim_arrival_ppml_analysis_panel.dta", replace
estimates save "`out'/claim_arrival_ppml_models.ster", replace
log close
exit, clear
