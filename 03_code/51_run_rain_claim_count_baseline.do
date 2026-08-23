version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/rain_claim_count_baseline.log", text replace

display as text "=== CITY-INSURER CLAIM-COUNT BASELINE: NO INTERACTION, NO EXIT ==="

* Formal grid-first city rainfall and 1981-2010 normals.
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

* Audited unique city-insurer-year claim-count fields.
use "`root'/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta", clear
keep year insurer_code city_name_key city_claims_cases_10k city_claims_paid_million_rmb
rename city_name_key city
isid insurer_code city year
tempfile cases
save `cases'

* Formal analysis population and identifiers.
use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge 1:1 insurer_code city year using `cases', gen(_merge_cases)
count if _merge_cases == 1
local unmatched_cases = r(N)
display as result "formal rows unmatched to claim-count source = " `unmatched_cases'
assert `unmatched_cases' <= 25
list year insurer_code city premium_total_mn if _merge_cases == 1, noobs abbreviate(24)
keep if _merge_cases == 3
drop _merge_cases

* Merge the formal weather contract.
merge m:1 city year using `weather', gen(_merge_weather_v4)
assert _merge_weather_v4 != 1
keep if _merge_weather_v4 == 3
drop _merge_weather_v4

count if city_claims_cases_10k < 0 & !missing(city_claims_cases_10k)
display as result "negative claim-count rows in formal population = " r(N)
gen double asinh_claim_cases = asinh(city_claims_cases_10k) if city_claims_cases_10k >= 0
gen double paid_per_case_100rmb = city_claims_paid_million_rmb / city_claims_cases_10k ///
    if city_claims_paid_million_rmb >= 0 & city_claims_cases_10k > 0
gen double asinh_paid_per_case = asinh(paid_per_case_100rmb)

xtset ic_id year
gen double lag_ln_premium = L1.ln_premium
gen double prec50_anomaly_f2 = F2.prec50_anomaly
gen byte sample_main = !missing(asinh_claim_cases, prec50_anomaly, lag_ln_premium)
gen byte sample_severity = sample_main & !missing(asinh_paid_per_case)
gen byte sample_future = sample_main & !missing(prec50_anomaly_f2)

display as text "=== DATA GATE ==="
count if sample_main
display as result "main company-city-year N = " r(N)
egen byte tag_city = tag(city_id) if sample_main
count if tag_city == 1
display as result "main cities = " r(N)
egen byte tag_insurer = tag(insurer_id) if sample_main
count if tag_insurer == 1
display as result "main insurers = " r(N)
drop tag_city tag_insurer
summarize year city_claims_cases_10k asinh_claim_cases paid_per_case_100rmb ///
    prec50_anomaly p99_anomaly lag_ln_premium if sample_main, detail

* B1 published fixed-effect architecture, no interaction.
reghdfe asinh_claim_cases prec50_anomaly lag_ln_premium if sample_main, ///
    absorb(city_id insurer_id year) vce(cluster city_id)
estimates store b1_published

* B2 Ding-Li inference sensitivity: city and year clustering.
reghdfe asinh_claim_cases prec50_anomaly lag_ln_premium if sample_main, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store b2_twocluster

* B3 strict within-relation and within-company-year design.
reghdfe asinh_claim_cases prec50_anomaly lag_ln_premium if sample_main, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id)
estimates store b3_strict

* Severity decomposition.
reghdfe asinh_paid_per_case prec50_anomaly lag_ln_premium if sample_severity, ///
    absorb(city_id insurer_id year) vce(cluster city_id)
estimates store m1_severity_published
reghdfe asinh_paid_per_case prec50_anomaly lag_ln_premium if sample_severity, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id)
estimates store m2_severity_strict

* Measurement and trend robustness.
reghdfe asinh_claim_cases p99_anomaly lag_ln_premium if sample_main, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id)
estimates store r1_p99
reghdfe asinh_claim_cases prec50_anomaly lag_ln_premium if sample_main, ///
    absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id)
estimates store r2_citytrend

* Future rainfall falsification.
reghdfe asinh_claim_cases prec50_anomaly prec50_anomaly_f2 lag_ln_premium if sample_future, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id)
estimates store f1_future2
test prec50_anomaly_f2

esttab b1_published b2_twocluster b3_strict m1_severity_published m2_severity_strict r1_p99 r2_citytrend f1_future2 ///
    using "`out'/table_rain_claim_count_baseline.csv", replace csv b(7) se(7) ///
    keep(prec50_anomaly p99_anomaly prec50_anomaly_f2 lag_ln_premium) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

save "`out'/rain_claim_count_analysis_panel.dta", replace
estimates save "`out'/rain_claim_count_models.ster", replace
display as text "=== CLAIM-COUNT BASELINE END ==="
log close
exit, clear
