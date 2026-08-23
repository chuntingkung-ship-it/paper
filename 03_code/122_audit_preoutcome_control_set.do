version 19.5
clear all
set more off
set linesize 255

* Control-set audit for the corrected ceded-amount route.
* This is not a specification search: every regression has insurer and year
* FE, insurer-clustered SE, and at least four pre-outcome controls.  The
* formal baseline has all five registered controls.  The remaining columns
* identify which conceptual control block changes the direct-effect estimate.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local in "`proj'/04_outputs/BOM_固定地域组合_再保险分出金额_一致性修正_20260820/corrected_ceded_amount_analysis.dta"
local out "`proj'/04_outputs/BOM_固定地域组合_再保险分出金额_一致性修正_20260820"
capture log close _all
log using "`out'/preoutcome_control_set_audit.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`in'", clear
isid insurer_id year
assert amount_base_sample==0 | amount_base_sample==1
local y "ln1p_ceded_amount"
local x "L1_portfolio_p99"
local core "L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio L2_portfolio_p99"

* Keep the same admissible sample across columns, so coefficient movements do
* not come from missing data.  All controls are measured at t-2.
gen byte common_sample=amount_base_sample
foreach v in `y' `x' `core' {
    replace common_sample=0 if missing(`v')
}
count if common_sample
assert r(N)==494

eststo clear
reghdfe `y' `x' `core' if common_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo C1_formal_all
reghdfe `y' `x' L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio L2_portfolio_p99 if common_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo C2_drop_scale
reghdfe `y' `x' L2_ln_national_premium L2_ln_assets L2_equity_asset_ratio L2_portfolio_p99 if common_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo C3_drop_claims
reghdfe `y' `x' L2_ln_national_premium L2_observed_city_claim_ratio L2_portfolio_p99 if common_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo C4_drop_balance_sheet
reghdfe `y' `x' L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio if common_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo C5_drop_prior_weather

esttab C1_formal_all C2_drop_scale C3_drop_claims C4_drop_balance_sheet C5_drop_prior_weather using "`out'/Table_A4_preoutcome_control_set_audit.csv", replace csv ///
    mtitles("正式全控制" "去规模" "去赔付压力" "去资产资本" "去前期天气") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(`x') ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open registry using "`out'/control_set_audit_registry.txt", write replace
file write registry "Purpose: pre-outcome control-set sensitivity audit, not a significance search." _n
file write registry "Common sample=494. All columns: insurer FE + year FE + insurer clustered SE." _n
file write registry "C1 is the formal baseline and includes all five t-2 controls." _n
foreach m in C1_formal_all C2_drop_scale C3_drop_claims C4_drop_balance_sheet C5_drop_prior_weather {
    estimates restore `m'
    file write registry "`m' b=" %12.8f (_b[`x']) " se=" %12.8f (_se[`x']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`x']/_se[`x']))) " N=" %12.0f (e(N)) _n
}
file close registry
log close
exit, clear
