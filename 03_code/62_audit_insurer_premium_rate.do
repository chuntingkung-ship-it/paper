version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local src "`proj'/02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta"
local weather "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_财险单位保额费率数据闸门_20260819"
capture mkdir "`out'"
capture log close _all
log using "`out'/premium_rate_data_gate.log", text replace

tempfile weather_dta
import delimited using "`weather'", clear varnames(1) encoding(UTF-8)
keep city year rain_p99_365d rain_p95_365d rain_gt50_grid_aw_365d
isid city year
save `weather_dta'

display as text "=== SOURCE CONTRACT ==="
use "`src'", clear
describe insurer_code province city year premium_total_mn insured_amount_100m is_subtotal_or_total
codebook premium_total_mn insured_amount_100m
count
display as result "source rows = " r(N)
duplicates report insurer_code province city year is_subtotal_or_total
tab year, missing

display as text "=== NON-TOTAL CITY RECORD AUDIT ==="
keep if is_subtotal_or_total == 0
drop if missing(insurer_code)
count
display as result "non-total, identified-insurer rows = " r(N)

gen byte premium_valid_raw = premium_total_mn > 0 & premium_total_mn < .
gen byte amount_valid_raw = insured_amount_100m > 0 & insured_amount_100m < .
gen byte pair_valid_raw = premium_valid_raw & amount_valid_raw
collapse (sum) premium_total_mn insured_amount_100m claims_total_mn claim_cases_10k ///
    (count) n_premium=premium_total_mn n_amount=insured_amount_100m ///
    n_claims=claims_total_mn n_cases=claim_cases_10k ///
    (max) source_pair_valid=pair_valid_raw, ///
    by(insurer_code province city year)
replace premium_total_mn = . if n_premium == 0
replace insured_amount_100m = . if n_amount == 0
replace claims_total_mn = . if n_claims == 0
replace claim_cases_10k = . if n_cases == 0
isid insurer_code province city year

gen byte premium_positive = premium_total_mn > 0 & premium_total_mn < .
gen byte amount_positive = insured_amount_100m > 0 & insured_amount_100m < .
gen byte rate_valid = premium_positive & amount_positive
gen double premium_rate = premium_total_mn / (insured_amount_100m * 100) if rate_valid
gen double premium_rate_bp = premium_rate * 10000 if rate_valid
gen double ln_premium_rate = ln(premium_rate) if premium_rate > 0 & premium_rate < .

preserve
gen byte one = 1
collapse (sum) rows=one premium_positive amount_positive rate_valid ///
    (p1) rate_bp_p1=premium_rate_bp (p5) rate_bp_p5=premium_rate_bp ///
    (p50) rate_bp_p50=premium_rate_bp (p95) rate_bp_p95=premium_rate_bp ///
    (p99) rate_bp_p99=premium_rate_bp, by(year)
gen double pair_coverage = rate_valid / rows
order year rows premium_positive amount_positive rate_valid pair_coverage rate_bp_p1 rate_bp_p5 rate_bp_p50 rate_bp_p95 rate_bp_p99
list, noobs abbreviate(24)
save "`out'/premium_rate_year_gate.dta", replace
export delimited using "`out'/premium_rate_year_gate.csv", replace
restore

display as text "=== RATE DISTRIBUTION AND SUSPICIOUS VALUES ==="
summ premium_total_mn insured_amount_100m premium_rate_bp ln_premium_rate if rate_valid, detail
count if rate_valid & premium_rate_bp <= 0
display as result "nonpositive rate rows = " r(N)
count if rate_valid & premium_rate_bp > 10000
display as result "rate above 100 percent rows = " r(N)
count if rate_valid & premium_rate_bp > 5000
display as result "rate above 50 percent rows = " r(N)

display as text "=== FORMAL WEATHER MERGE AND 2019-2024 FE GATE ==="
rename city city_raw
clonevar city = city_raw
merge m:1 city year using `weather_dta', keepusing(rain_p99_365d rain_p95_365d rain_gt50_grid_aw_365d) gen(_merge_weather)
tab _merge_weather if inrange(year, 2019, 2024), missing
gen byte sample_contract = inrange(year, 2019, 2024) & rate_valid & _merge_weather == 3
count if sample_contract
display as result "contract sample rows = " r(N)

egen insurer_id = group(insurer_code)
egen city_id = group(city)
egen ic_id = group(insurer_code province city)
egen iy_id = group(insurer_code year)
egen py_id = group(province year)
egen tag_insurer = tag(insurer_id) if sample_contract
egen tag_city = tag(city_id) if sample_contract
egen tag_ic = tag(ic_id) if sample_contract
count if tag_insurer == 1
display as result "contract insurers = " r(N)
count if tag_city == 1
display as result "contract cities = " r(N)
count if tag_ic == 1
display as result "contract insurer-city relationships = " r(N)
tab year if sample_contract

bysort ic_id: egen n_ic_contract = total(sample_contract)
bysort ic_id: egen sd_lnrate_ic = sd(cond(sample_contract, ln_premium_rate, .))
egen tag_ic_contract = tag(ic_id) if sample_contract
count if tag_ic_contract == 1 & n_ic_contract >= 2
display as result "relationships with at least 2 usable years = " r(N)
count if tag_ic_contract == 1 & n_ic_contract >= 3
display as result "relationships with at least 3 usable years = " r(N)
count if tag_ic_contract == 1 & n_ic_contract >= 2 & sd_lnrate_ic > 0 & sd_lnrate_ic < .
display as result "relationships with within-rate variation = " r(N)
summ n_ic_contract sd_lnrate_ic if tag_ic_contract == 1, detail

* Outcome residual variation under the proposed no-interaction FE structure.
capture which reghdfe
if _rc == 0 {
    quietly reghdfe ln_premium_rate if sample_contract, absorb(ic_id iy_id py_id) residuals(rate_fe_resid)
    summarize rate_fe_resid if e(sample), detail
    display as result "FE-residual outcome SD = " %12.8f r(sd)
    quietly reghdfe rain_p99_365d if sample_contract, absorb(ic_id iy_id py_id) residuals(rain_fe_resid)
    summarize rain_fe_resid if e(sample), detail
    display as result "FE-residual P99 SD = " %12.8f r(sd)
}

keep if sample_contract
keep insurer_code province city year premium_total_mn insured_amount_100m premium_rate premium_rate_bp ln_premium_rate ///
    rain_p99_365d rain_p95_365d rain_gt50_grid_aw_365d insurer_id city_id ic_id iy_id py_id n_ic_contract sd_lnrate_ic
isid insurer_code province city year
save "`out'/premium_rate_gate_panel_2019_2024.dta", replace

log close
exit, clear
