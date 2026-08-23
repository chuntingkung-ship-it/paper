version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Authoritative estimation entrypoint.  It intentionally imports the audited
* ERA5-Land city panel rather than reusing the diagnostic NASA/MERRA variables
* embedded in the business file.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local data "`proj'/02_data/processed/公司城市财险业务配置_route_diagnostic_v1/insurer_city_premium_rain_route_diagnostic_2008_2019_v1.dta"
local rain "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v2"
local out "`proj'/04_outputs/BOM_Stata正式ERA5_20260819"
capture mkdir "`out'"
log using "`out'/final_era5_city_reallocation.log", text replace

* 1. Import and assert the weather data contract.
import delimited using "`rain'/era5_land_city_year_extreme_rain_1981_2024.csv", clear varnames(1) encoding(utf-8)
isid insurance_province city year
assert inrange(year, 1981, 2024)
assert rain_p99_365d >= 0 & rain_p95_365d >= rain_p99_365d
rename insurance_province province
keep province city year rain_p99_365d rain_p95_365d rain_total_mm mean_daily_precip_mm
tempfile rainpanel
save `rainpanel'

import delimited using "`rain'/era5_land_city_land_support_audit.csv", clear varnames(1) encoding(utf-8)
isid insurance_province city
rename insurance_province province
keep province city min_land_support max_land_support temporal_range_min temporal_range_max
assert min_land_support > 0
assert temporal_range_min == 0 & temporal_range_max == 0
tempfile landsupport
save `landsupport'

* 2. Merge the authoritative weather panel to the observed (not zero-filled)
* insurer-city business records.  A failed merge is a hard stop.
use "`data'", clear
drop Rain_p99_365d Rain_p95_365d rain_total_mm
* The source audit records one aggregate "other" row with no insurer code;
* it cannot enter a company-city estimand and is removed before key assertion.
drop if missing(insurer_code)
isid insurer_code province city year
merge m:1 province city year using `rainpanel'
assert _merge != 1
keep if _merge == 3
drop _merge
merge m:1 province city using `landsupport'
assert _merge != 1
keep if _merge == 3
drop _merge
assert !missing(rain_p99_365d, rain_p95_365d, min_land_support)

* 3. Units, outcomes and predetermined observed-network allocation.
egen insurer_id = group(insurer_code)
egen city_id = group(province city)
egen ic_id = group(insurer_id city_id)
sort ic_id year
assert premium_total_mn > 0
gen ln_premium = ln(premium_total_mn)
by ic_id: gen next_ln_premium = ln_premium[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_ln_premium = ln_premium[_n-1] if year[_n-1] == year - 1
by ic_id: gen next_lnshare = ln_city_premium_share[_n+1] if year[_n+1] == year + 1
by ic_id: gen lag_lnshare = ln_city_premium_share[_n-1] if year[_n-1] == year - 1
by ic_id: gen lag_cityshare = city_premium_share[_n-1] if year[_n-1] == year - 1
gen delta_lnprem = next_ln_premium - lag_ln_premium if !missing(next_ln_premium, lag_ln_premium)
gen delta_lnshare = next_lnshare - lag_lnshare if !missing(next_lnshare, lag_lnshare)
gen next_year = year + 1 if !missing(next_ln_premium)
egen iy_next_id = group(insurer_id next_year)
egen iy_id = group(insurer_id year)
egen py_id = group(province year)

bys insurer_id year: egen firm_premium_observed = total(premium_total_mn)
gen allocation = premium_total_mn / firm_premium_observed if firm_premium_observed > 0
sort ic_id year
by ic_id: gen lag_allocation = allocation[_n-1] if year[_n-1] == year - 1
gen ln_lag_allocation = ln(lag_allocation) if lag_allocation > 0
sum ln_lag_allocation if !missing(delta_lnprem), meanonly
gen ln_lag_allocation_c = ln_lag_allocation - r(mean)

* Claims are a downstream validation/mechanism, never a baseline control.
gen claim_ratio = claims_total_mn / premium_total_mn if premium_total_mn > 0 & claims_total_mn >= 0
gen asinh_claim_ratio = asinh(claim_ratio) if !missing(claim_ratio)
by ic_id: gen next_claim_ratio = claims_total_mn[_n+1] / premium_total_mn[_n+1] if year[_n+1] == year + 1 & premium_total_mn[_n+1] > 0 & claims_total_mn[_n+1] >= 0
gen asinh_next_claim_ratio = asinh(next_claim_ratio) if !missing(next_claim_ratio)

* 4. City-specific persistent-risk signals.  The treatment period is t and
* two preceding calendar years; future weather is retained only as a serial-
* dependence diagnostic, not claimed as a causal placebo.
preserve
keep city_id year rain_p99_365d rain_p95_365d
bys city_id year: keep if _n == 1
isid city_id year
sort city_id year
by city_id: gen p99_lag1 = rain_p99_365d[_n-1] if year[_n-1] == year - 1
by city_id: gen p99_lag2 = rain_p99_365d[_n-2] if year[_n-2] == year - 2
by city_id: gen p95_lag1 = rain_p95_365d[_n-1] if year[_n-1] == year - 1
by city_id: gen p95_lag2 = rain_p95_365d[_n-2] if year[_n-2] == year - 2
by city_id: gen p99_lead1 = rain_p99_365d[_n+1] if year[_n+1] == year + 1
by city_id: gen p99_lead2 = rain_p99_365d[_n+2] if year[_n+2] == year + 2
by city_id: gen p99_lead3 = rain_p99_365d[_n+3] if year[_n+3] == year + 3
egen p99_ma3 = rowmean(rain_p99_365d p99_lag1 p99_lag2)
egen p95_ma3 = rowmean(rain_p95_365d p95_lag1 p95_lag2)
egen future_p99_ma3 = rowmean(p99_lead1 p99_lead2 p99_lead3)
gen risk_complete = !missing(rain_p99_365d, p99_lag1, p99_lag2, rain_p95_365d, p95_lag1, p95_lag2)
gen future_complete = !missing(p99_lead1, p99_lead2, p99_lead3)
keep city_id year p99_ma3 p95_ma3 future_p99_ma3 risk_complete future_complete
tempfile persistentrisk
save `persistentrisk'
restore
merge m:1 city_id year using `persistentrisk'
assert _merge == 3
drop _merge
gen p99_x_allocation = p99_ma3 * ln_lag_allocation_c
gen p95_x_allocation = p95_ma3 * ln_lag_allocation_c
gen future_p99_x_allocation = future_p99_ma3 * ln_lag_allocation_c
gen year_c = year - 2013.5
gen high_land_support = min_land_support >= .75

* 5. Main result and pre-specified complements.  Absorbed insurer-year and
* province-year effects rule out insurer-wide and province-wide business
* shocks; insurer-city effects use only within-relationship adjustment.
eststo clear
reghdfe delta_lnprem p99_ma3 p99_x_allocation if risk_complete & !missing(delta_lnprem, p99_x_allocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo main_p99_premium

reghdfe delta_lnprem p95_ma3 p95_x_allocation if risk_complete & !missing(delta_lnprem, p95_x_allocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo alt_p95_premium

reghdfe delta_lnprem p99_ma3 p99_x_allocation if risk_complete & high_land_support & !missing(delta_lnprem, p99_x_allocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo highland_p99_premium

* Predetermined concentration screen: a relationship that already accounts
* for over half of observed city premium at t-1 is mechanically unlike the
* marginal reallocation relation targeted by the main design.
reghdfe delta_lnprem p99_ma3 p99_x_allocation if risk_complete & lag_cityshare <= .5 & !missing(delta_lnprem, p99_x_allocation, lag_cityshare), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo nondominant_p99_premium

reghdfe delta_lnprem p99_ma3 p99_x_allocation if risk_complete & !missing(delta_lnprem, p99_x_allocation), absorb(ic_id iy_next_id py_id city_id#c.year_c) vce(cluster city_id insurer_id)
eststo citytrend_p99_premium

reghdfe delta_lnshare p99_ma3 p99_x_allocation if risk_complete & !missing(delta_lnshare, p99_x_allocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo share_p99

* Mechanism/validation: claims are not included in the preceding regressions.
reghdfe asinh_claim_ratio p99_ma3 p99_x_allocation if risk_complete & !missing(asinh_claim_ratio, p99_x_allocation), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo claims_current_p99

reghdfe asinh_next_claim_ratio p99_ma3 p99_x_allocation if risk_complete & !missing(asinh_next_claim_ratio, p99_x_allocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo claims_next_p99

* Serial-dependence diagnostic.  A material association here prevents a claim
* that the t signal is an isolated, externally timed annual shock.
reghdfe delta_lnprem future_p99_ma3 future_p99_x_allocation if future_complete & !missing(delta_lnprem, future_p99_x_allocation), absorb(ic_id iy_next_id py_id) vce(cluster city_id insurer_id)
eststo future_signal_diagnostic

esttab main_p99_premium alt_p95_premium highland_p99_premium nondominant_p99_premium citytrend_p99_premium share_p99 claims_current_p99 claims_next_p99 future_signal_diagnostic using "`out'/final_era5_city_reallocation_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("ERA5-Land persistent rainfall signal, reallocation, and claims") nonotes compress
esttab main_p99_premium alt_p95_premium highland_p99_premium nondominant_p99_premium citytrend_p99_premium share_p99 claims_current_p99 claims_next_p99 future_signal_diagnostic using "`out'/final_era5_city_reallocation_coefficients.csv", replace csv cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(p99_x_allocation p95_x_allocation future_p99_x_allocation)

save "`out'/final_era5_city_reallocation_analysis_sample.dta", replace
display as text "Authoritative ERA5-Land city reallocation workflow completed."
log close
exit, clear
