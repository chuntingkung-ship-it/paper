version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
capture mkdir "`out'"
log using "`out'/formal_era5_no_interaction_baseline.log", text replace

display as text "=== FORMAL ERA5-LAND: NO-INTERACTION DYNAMIC BASELINE ==="
display as text "Primary outcome: ln(claims/premium), following Born & Viscusi (2006)."
display as text "Exposure timing: current, L1, and L2 extreme-rain days; no interaction terms."
display as text "Premium income is interpreted as price x quantity, never as a rate."

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
xtset ic_id year

gen l1_ln_premium = L1.ln_premium
label var rain_p99 "P99 extreme-rain days (t)"
label var rain_p99_l1 "P99 extreme-rain days (t-1)"
label var rain_p99_l2 "P99 extreme-rain days (t-2)"
label var rain_p99_f1 "P99 extreme-rain days (t+1)"
label var rain_p99_f2 "P99 extreme-rain days (t+2)"
label var rain_p95 "P95 extreme-rain days (t)"
label var rain_p95_l1 "P95 extreme-rain days (t-1)"
label var rain_p95_l2 "P95 extreme-rain days (t-2)"

gen byte sample_p99_log = !missing(ln_loss_ratio, rain_p99, rain_p99_l1, rain_p99_l2)
gen byte sample_p99_asinh = !missing(asinh_loss_ratio, rain_p99, rain_p99_l1, rain_p99_l2)
gen byte sample_p95_log = !missing(ln_loss_ratio, rain_p95, rain_p95_l1, rain_p95_l2)
gen byte sample_lead = !missing(ln_loss_ratio, rain_p99, rain_p99_l1, rain_p99_l2, rain_p99_f1, rain_p99_f2)
gen byte sample_claims = !missing(asinh_claims, rain_p99, rain_p99_l1, rain_p99_l2)
gen byte sample_premium = !missing(ln_premium, l1_ln_premium, rain_p99, rain_p99_l1, rain_p99_l2)

count if sample_p99_log
display as result "Locked primary P99/log-loss-ratio rows before singleton removal: " r(N)
count if sample_p99_asinh
display as result "P99/asinh-loss-ratio rows before singleton removal: " r(N)
count if sample_premium
display as result "Dynamic premium-income rows before singleton removal: " r(N)

* B1: published-paper comparator for the same Chinese city-insurer-year unit.
reghdfe ln_loss_ratio rain_p99 rain_p99_l1 rain_p99_l2 if sample_p99_log, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store b1_published_fe
lincom rain_p99 + rain_p99_l1 + rain_p99_l2
test rain_p99_l1 rain_p99_l2

* B2: persistent relationship fixed effect.
reghdfe ln_loss_ratio rain_p99 rain_p99_l1 rain_p99_l2 if sample_p99_log, ///
    absorb(ic_id year) vce(cluster city_id insurer_id)
estimates store b2_pair_fe
lincom rain_p99 + rain_p99_l1 + rain_p99_l2
test rain_p99_l1 rain_p99_l2

* B3: preferred baseline. Identification is within insurer-city relationship,
* within insurer-year and within province-year.
reghdfe ln_loss_ratio rain_p99 rain_p99_l1 rain_p99_l2 if sample_p99_log, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store b3_preferred
lincom rain_p99 + rain_p99_l1 + rain_p99_l2
test rain_p99_l1 rain_p99_l2

* R1: retain zero-claim observations without an arbitrary winsorization rule.
reghdfe asinh_loss_ratio rain_p99 rain_p99_l1 rain_p99_l2 if sample_p99_asinh, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r1_asinh
lincom rain_p99 + rain_p99_l1 + rain_p99_l2

* R2: predeclared alternative extreme-rain threshold.
reghdfe ln_loss_ratio rain_p95 rain_p95_l1 rain_p95_l2 if sample_p95_log, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r2_p95
lincom rain_p95 + rain_p95_l1 + rain_p95_l2

* R3: measurement-support boundary set before looking at coefficients.
reghdfe ln_loss_ratio rain_p99 rain_p99_l1 rain_p99_l2 if sample_p99_log & high_land_support, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r3_land
lincom rain_p99 + rain_p99_l1 + rain_p99_l2

* R4: remove city-specific linear climate/outcome trends.
reghdfe ln_loss_ratio rain_p99 rain_p99_l1 rain_p99_l2 if sample_p99_log, ///
    absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
estimates store r4_citytrend
lincom rain_p99 + rain_p99_l1 + rain_p99_l2

* F1: lead falsification. Because annual extreme rainfall can be persistent,
* rejection bounds causal language rather than triggering variable shopping.
reghdfe ln_loss_ratio rain_p99 rain_p99_l1 rain_p99_l2 rain_p99_f1 rain_p99_f2 if sample_lead, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store f1_leads
test rain_p99_f1 rain_p99_f2

* D1/D2: same distributed-lag RHS decomposes the loss ratio. Claims use asinh
* to retain legitimate zero claims. Premium includes its published dynamic term.
reghdfe asinh_claims rain_p99 rain_p99_l1 rain_p99_l2 if sample_claims, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store d1_claims
lincom rain_p99 + rain_p99_l1 + rain_p99_l2

reghdfe ln_premium l1_ln_premium rain_p99 rain_p99_l1 rain_p99_l2 if sample_premium, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store d2_premium
lincom rain_p99 + rain_p99_l1 + rain_p99_l2

esttab b1_published_fe b2_pair_fe b3_preferred r1_asinh r3_land r4_citytrend f1_leads ///
    using "`out'/table_dynamic_loss_ratio.csv", replace csv b(4) se(4) ///
    keep(rain_p99 rain_p99_l1 rain_p99_l2 rain_p99_f1 rain_p99_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

esttab r2_p95 using "`out'/table_p95_robustness.csv", replace csv b(4) se(4) ///
    keep(rain_p95 rain_p95_l1 rain_p95_l2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

esttab d1_claims d2_premium using "`out'/table_claims_premium_decomposition.csv", replace csv b(4) se(4) ///
    keep(l1_ln_premium rain_p99 rain_p99_l1 rain_p99_l2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/formal_era5_no_interaction_models.ster", replace
display as text "Saved all no-interaction baseline artifacts."
display as text "=== BASELINE END ==="
log close
exit, clear
