version 19.5
clear all
set more off
set linesize 255
set maxvar 10000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_Stata试错_20260819"
capture mkdir "`out'"
log using "`out'/BOM_Stata试错_20260819.log", text replace

display as text "BOM Stata pilot started: " c(current_date) " " c(current_time)
display as text "Stata version: " c(version)
which reghdfe
which boottest

* ================================================================
* A. Main t -> t+1 regional business-intensity specifications
* ================================================================
use "`proj'/04_outputs/公司监管地区业务配置_ERA5_Land候选基准_v2/insurer_region_era5_land_candidate_2005_2024_v1.dta", clear

egen insurer_id = group(insurer_code)
egen region_id  = group(region)
egen ir_id      = group(insurer_id region_id)
egen iy_id      = group(insurer_id year)
sort ir_id year
by ir_id: gen y_next_asinh = asinh_premium[_n+1] if year[_n+1] == year + 1
by ir_id: gen y_next_ln    = ln_premium[_n+1] if year[_n+1] == year + 1
gen premium_growth_next = y_next_ln - ln_premium
gen year_c = year - 2014.5
gen outcome_year = year + 1 if !missing(y_next_asinh)
egen iy_next_id = group(insurer_id outcome_year)

* Main outcome: next-year asinh premium. No missing record is coded as zero.
eststo clear
reghdfe y_next_asinh Rain_p99_365d if !missing(y_next_asinh), absorb(ir_id iy_next_id) vce(cluster region_id)
eststo no_trend
display as text "--- Wild bootstrap: no trend ---"
boottest Rain_p99_365d, cluster(region_id) reps(999) seed(20260819) nograph

reghdfe y_next_asinh Rain_p99_365d if !missing(y_next_asinh), absorb(ir_id iy_next_id i.region_id#c.year_c) vce(cluster region_id)
eststo trend
display as text "--- Wild bootstrap: region trends ---"
boottest Rain_p99_365d, cluster(region_id) reps(999) seed(20260819) nograph

* boottest cannot post-estimate reghdfe with multiple absorbed sets. This
* equivalent representation absorbs only insurer-region FE and expands
* insurer-year FE explicitly, allowing a genuine wild-bootstrap diagnostic.
reghdfe y_next_asinh Rain_p99_365d i.iy_next_id i.region_id#c.year_c if !missing(y_next_asinh), absorb(ir_id) vce(cluster region_id)
eststo trend_explicit_iy
display as text "--- Wild bootstrap: explicit insurer-year FE ---"
boottest Rain_p99_365d, cluster(region_id) reps(999) seed(20260819) nograph

* Dynamic specification: current and one-year lagged rainfall.
reghdfe y_next_asinh Rain_p99_365d Rain_p99_365d_lag1 if !missing(y_next_asinh, Rain_p99_365d_lag1), absorb(ir_id iy_next_id i.region_id#c.year_c) vce(cluster region_id)
eststo current_lag
display as text "--- Wild bootstrap: current and lagged P99 ---"
boottest Rain_p99_365d Rain_p99_365d_lag1, cluster(region_id) reps(999) seed(20260819) nograph

* Threshold and outcome sensitivity.
reghdfe y_next_asinh Rain_p95_365d if !missing(y_next_asinh), absorb(ir_id iy_next_id i.region_id#c.year_c) vce(cluster region_id)
eststo p95
reghdfe premium_growth_next Rain_p99_365d if !missing(premium_growth_next), absorb(ir_id iy_next_id i.region_id#c.year_c) vce(cluster region_id)
eststo growth
reghdfe y_next_ln Rain_p99_365d if !missing(y_next_ln), absorb(ir_id iy_next_id i.region_id#c.year_c) vce(cluster region_id)
eststo ln_next

esttab no_trend trend trend_explicit_iy current_lag p95 growth ln_next using "`out'/regional_business_intensity_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM pilot: regional business intensity") nonotes compress

* ================================================================
* A2. Allocation-share outcome: premium in region / firm's observed network
* ================================================================
use "`proj'/04_outputs/公司监管地区业务配置_ERA5_Land候选基准_v2/insurer_region_era5_land_candidate_2005_2024_v1.dta", clear
egen insurer_id = group(insurer_code)
egen region_id  = group(region)
egen ir_id      = group(insurer_id region_id)
egen iy_id      = group(insurer_id year)
sort ir_id year
bys insurer_id year: egen firm_observed_premium = total(premium_total_mn)
gen allocation_share = premium_total_mn / firm_observed_premium if firm_observed_premium > 0
gen ln_allocation_share = ln(allocation_share) if allocation_share > 0
gen year_c = year - 2014.5
sort ir_id year
by ir_id: gen alloc_next = allocation_share[_n+1] if year[_n+1] == year + 1
by ir_id: gen ln_alloc_next = ln_allocation_share[_n+1] if year[_n+1] == year + 1 & allocation_share[_n+1] > 0
by ir_id: gen alloc_change_next = alloc_next - allocation_share if year[_n+1] == year + 1
gen outcome_year = year + 1 if !missing(ln_alloc_next)
egen iy_next_id = group(insurer_id outcome_year)

reghdfe ln_alloc_next Rain_p99_365d if !missing(ln_alloc_next), absorb(ir_id iy_next_id i.region_id#c.year_c) vce(cluster region_id)
eststo alloc_ln
display as text "--- Wild bootstrap: next-year observed-network allocation share ---"
reghdfe ln_alloc_next Rain_p99_365d i.iy_next_id i.region_id#c.year_c if !missing(ln_alloc_next), absorb(ir_id) vce(cluster region_id)
boottest Rain_p99_365d, cluster(region_id) reps(999) seed(20260819) nograph
eststo alloc_ln_explicit

reghdfe alloc_change_next Rain_p99_365d i.iy_next_id i.region_id#c.year_c if !missing(alloc_change_next), absorb(ir_id) vce(cluster region_id)
eststo alloc_change
display as text "Allocation-share outcome is an observed-network share; denominator coverage remains a gate."
esttab alloc_ln alloc_ln_explicit alloc_change using "`out'/allocation_share_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM pilot: allocation share") nonotes compress

* ================================================================
* A3. Region aggregate fallback: observed market business intensity
* ================================================================
preserve
use "`proj'/04_outputs/公司监管地区业务配置_ERA5_Land候选基准_v2/insurer_region_era5_land_candidate_2005_2024_v1.dta", clear
egen region_id = group(region)
collapse (sum) premium_total_mn (mean) Rain_p99_365d Rain_p95_365d, by(region_id region year)
sort region_id year
gen ln_region_premium = ln(premium_total_mn) if premium_total_mn > 0
by region_id: gen ln_region_premium_next = ln_region_premium[_n+1] if year[_n+1] == year + 1
gen year_c = year - 2014.5
reghdfe ln_region_premium_next Rain_p99_365d if !missing(ln_region_premium_next), absorb(region_id year i.region_id#c.year_c) vce(cluster region_id)
eststo region_aggregate_next
display as text "--- Wild bootstrap: region aggregate next-year observed premium ---"
boottest Rain_p99_365d, cluster(region_id) reps(999) seed(20260819) nograph
reghdfe ln_region_premium Rain_p99_365d, absorb(region_id year i.region_id#c.year_c) vce(cluster region_id)
eststo region_aggregate_current
esttab region_aggregate_next region_aggregate_current using "`out'/region_aggregate_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM pilot: region aggregate") nonotes compress
restore

* ================================================================
* A4. FE-sensitivity audit: locate the source of the earlier lagged signal
* ================================================================
use "`proj'/04_outputs/公司监管地区业务配置_ERA5_Land候选基准_v2/insurer_region_era5_land_candidate_2005_2024_v1.dta", clear
egen insurer_id = group(insurer_code)
egen region_id  = group(region)
egen ir_id      = group(insurer_id region_id)
egen iy_id      = group(insurer_id year)
sort ir_id year
by ir_id: gen y_next_asinh = asinh_premium[_n+1] if year[_n+1] == year + 1
gen outcome_year = year + 1 if !missing(y_next_asinh)
egen iy_next_id = group(insurer_id outcome_year)
gen year_c = year - 2014.5
* Old-style FE: insurer-year + region FE, without insurer-region FE.
reghdfe y_next_asinh Rain_p99_365d if !missing(y_next_asinh), absorb(iy_next_id region_id) vce(cluster region_id)
eststo old_fe_next
reghdfe y_next_asinh Rain_p99_365d Rain_p99_365d_lag1 if !missing(y_next_asinh, Rain_p99_365d_lag1), absorb(iy_next_id region_id) vce(cluster region_id)
eststo old_fe_current_lag
* Same-year outcome with current and lagged rain reproduces the earlier timing.
reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1, absorb(iy_id region_id) vce(cluster region_id)
eststo old_fe_sameyear_lag
esttab old_fe_next old_fe_current_lag old_fe_sameyear_lag using "`out'/fe_sensitivity_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM pilot: FE sensitivity") nonotes compress

* ================================================================
* B. Capital-buffer heterogeneity (explicitly audited pilot sample)
* ================================================================
use "`proj'/04_outputs/公司监管地区业务配置_资本异质性pilot_v1/capital_merge_audit.dta", clear
egen region_id = group(region)
* The Python audit flags ratio > 1 as accounting-support violations.
gen cap_valid = !missing(cap_ratio) & cap_ratio <= 1 & cap_ratio >= -.5
sum cap_ratio if !missing(cap_ratio)
count if cap_invalid_high == 1
display as text "Capital rows with equity/assets > 1 (excluded by explicit support rule): " r(N)
sum cap_ratio if cap_valid
gen cap_c = cap_ratio - r(mean) if cap_valid
gen rain_cap = Rain_p99_365d * cap_c if cap_valid
egen insurer_id = group(insurer_code)
egen ir_id = group(insurer_id region_id)
egen iy_id = group(insurer_id year)
gen outcome_year = year + 1 if !missing(y_next_asinh)
egen iy_next_id = group(insurer_id outcome_year)
gen year_c = year - 2014.5

reghdfe y_next_asinh Rain_p99_365d rain_cap if cap_valid & !missing(y_next_asinh), absorb(ir_id iy_next_id i.region_id#c.year_c) vce(cluster region_id)
eststo cap_heterogeneity
display as text "--- Wild bootstrap: capital heterogeneity ---"
boottest Rain_p99_365d rain_cap if cap_valid & !missing(y_next_asinh), cluster(region_id) reps(999) seed(20260819) nograph
esttab cap_heterogeneity using "`out'/capital_heterogeneity_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM pilot: capital-buffer heterogeneity") nonotes compress

* ================================================================
* C. Province claims-pressure validation with ERA5-Land weather
* ================================================================
use "`proj'/04_outputs/省级财险赔付压力_BOM_ERA5_pilot_v1/claim_pressure_pilot_era5_sample.dta", clear
egen province_id = group(province)
gen year_c = year - 2016
gen pressure_asinh = asinh(claim_pressure_lag_premium)
eststo clear
reghdfe claim_pressure_lag_premium Rain_p99_365d, absorb(province_id year i.province_id#c.year_c) vce(cluster province_id)
eststo claims_p99
display as text "--- Wild bootstrap: claims pressure P99 ---"
boottest Rain_p99_365d, cluster(province_id) reps(999) seed(20260819) nograph

reghdfe pressure_asinh Rain_p99_365d, absorb(province_id year i.province_id#c.year_c) vce(cluster province_id)
eststo claims_asinh
reghdfe claim_pressure_lag_premium Rain_p95_365d, absorb(province_id year i.province_id#c.year_c) vce(cluster province_id)
eststo claims_p95
reghdfe claim_pressure_lag_premium Rain_p99_lead1, absorb(province_id year i.province_id#c.year_c) vce(cluster province_id)
eststo claims_placebo
esttab claims_p99 claims_asinh claims_p95 claims_placebo using "`out'/claims_pressure_stata_table.rtf", replace se star(* 0.10 ** 0.05 *** 0.01) stats(N r2_a, labels("N" "Adj. R2")) title("Stata BOM pilot: claims pressure") nonotes compress

display as text "BOM Stata pilot completed. All results remain diagnostic until source and construct gates pass."
log close
exit, clear
