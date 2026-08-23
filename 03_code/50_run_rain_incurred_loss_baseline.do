version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/rain_incurred_loss_baseline.log", text replace

display as text "=== INCURRED-LOSS BASELINE: NO INTERACTION, NO EXIT ==="

* Reuse the audited firm-year exposure embedded in the product-mix pilot.
use "`out'/rain_product_mix_analysis_panel.dta", clear
keep insurer_id insurer_code year shock_prec50 shock_p99 lag_network_coverage
isid insurer_id year
tempfile exposure
save `exposure'

* Clean standardized national insurer financial inputs. The Stata field map
* records source_009 as outstanding-claim reserve and source_016 as the P&L
* expense for additions to outstanding-claim reserves.
use "`root'/02_data/processed/财险公司城市业务配置面板_v1/property_insurer_year_inputs.dta", clear
rename source_004 national_outstanding_claims
rename source_008 unearned_premium_reserve
rename source_009 outstanding_claim_reserve
rename source_011 nonstat_ceded_premium
rename source_012 nonstat_recovered_claims
rename source_016 pl_claim_reserve_expense
isid insurer_code year
merge 1:1 insurer_code year using `exposure', gen(_merge_exposure)
tab year _merge_exposure
keep if _merge_exposure == 3
drop _merge_exposure
isid insurer_id year

gen double incurred_loss_ratio_raw = ///
    (pl_claims_paid_million_rmb + pl_claim_reserve_expense) / earned_premium_million_rmb ///
    if earned_premium_million_rmb > 0 & !missing(pl_claims_paid_million_rmb, pl_claim_reserve_expense)
gen double paid_loss_ratio_raw = pl_claims_paid_million_rmb / earned_premium_million_rmb ///
    if earned_premium_million_rmb > 0 & !missing(pl_claims_paid_million_rmb)
gen double reserve_accrual_ratio_raw = pl_claim_reserve_expense / earned_premium_million_rmb ///
    if earned_premium_million_rmb > 0 & !missing(pl_claim_reserve_expense)
gen double asinh_incurred_loss_ratio = asinh(incurred_loss_ratio_raw)

gen byte base_eligible = !missing(incurred_loss_ratio_raw, shock_prec50) & lag_network_coverage >= 0.90
count if base_eligible
display as result "pre-winsor eligible N = " r(N)
summarize incurred_loss_ratio_raw paid_loss_ratio_raw reserve_accrual_ratio_raw if base_eligible, detail

* Locked two-sided 1/99 winsorization in the final eligible sample.
foreach v in incurred_loss_ratio_raw paid_loss_ratio_raw reserve_accrual_ratio_raw {
    quietly summarize `v' if base_eligible, detail
    scalar __p1 = r(p1)
    scalar __p99 = r(p99)
    gen double `v'_w = `v'
    replace `v'_w = scalar(__p1) if `v'_w < scalar(__p1) & base_eligible
    replace `v'_w = scalar(__p99) if `v'_w > scalar(__p99) & base_eligible
}

xtset insurer_id year
gen double shock_prec50_l1 = L1.shock_prec50
gen double shock_prec50_l2 = L2.shock_prec50
gen double shock_prec50_f2 = F2.shock_prec50
gen byte sample_main = base_eligible
gen byte sample_98 = sample_main & lag_network_coverage >= 0.98
gen byte sample_dynamic = sample_main & !missing(shock_prec50_l1, shock_prec50_l2)
gen byte sample_future = sample_main & !missing(shock_prec50_f2)

display as text "=== DATA GATE ==="
count if sample_main
display as result "main insurer-year N = " r(N)
egen byte tag_insurer = tag(insurer_id) if sample_main
count if tag_insurer == 1
display as result "main insurers = " r(N)
egen byte tag_year = tag(year) if sample_main
count if tag_year == 1
display as result "main years = " r(N)
drop tag_insurer tag_year
summarize year lag_network_coverage shock_prec50 shock_p99 incurred_loss_ratio_raw incurred_loss_ratio_raw_w ///
    asinh_incurred_loss_ratio if sample_main, detail

* B1 locked baseline.
reghdfe incurred_loss_ratio_raw_w shock_prec50 if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store b1_main_w

* Measurement robustness, not alternative outcomes selected for significance.
reghdfe incurred_loss_ratio_raw shock_prec50 if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store b2_raw
reghdfe asinh_incurred_loss_ratio shock_prec50 if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store b3_asinh

* Accounting decomposition.
reghdfe paid_loss_ratio_raw_w shock_prec50 if sample_main & !missing(paid_loss_ratio_raw_w), absorb(insurer_id year) vce(cluster insurer_id)
estimates store m1_paid
reghdfe reserve_accrual_ratio_raw_w shock_prec50 if sample_main & !missing(reserve_accrual_ratio_raw_w), absorb(insurer_id year) vce(cluster insurer_id)
estimates store m2_reserve

* Published distributed-lag logic from Born and Viscusi (2006).
reghdfe incurred_loss_ratio_raw_w shock_prec50 shock_prec50_l1 shock_prec50_l2 if sample_dynamic, ///
    absorb(insurer_id year) vce(cluster insurer_id)
estimates store d1_lags
test shock_prec50 shock_prec50_l1 shock_prec50_l2

* Pre-specified robustness and falsification.
reghdfe incurred_loss_ratio_raw_w shock_prec50 if sample_98, absorb(insurer_id year) vce(cluster insurer_id)
estimates store r1_coverage98
reghdfe incurred_loss_ratio_raw_w shock_p99 if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store r2_p99
reghdfe incurred_loss_ratio_raw_w shock_prec50 if sample_main, absorb(insurer_id year insurer_id#c.year) vce(cluster insurer_id)
estimates store r3_firmtrend
reghdfe incurred_loss_ratio_raw_w shock_prec50 shock_prec50_f2 if sample_future, absorb(insurer_id year) vce(cluster insurer_id)
estimates store f1_future2
test shock_prec50_f2

esttab b1_main_w b2_raw b3_asinh m1_paid m2_reserve d1_lags r1_coverage98 r2_p99 r3_firmtrend f1_future2 ///
    using "`out'/table_rain_incurred_loss_baseline.csv", replace csv b(7) se(7) ///
    keep(shock_prec50 shock_prec50_l1 shock_prec50_l2 shock_p99 shock_prec50_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

save "`out'/rain_incurred_loss_analysis_panel.dta", replace
estimates save "`out'/rain_incurred_loss_models.ster", replace
display as text "=== INCURRED-LOSS BASELINE END ==="
log close
exit, clear
