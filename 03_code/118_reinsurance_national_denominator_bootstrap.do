version 19.5
clear all
set more off
set linesize 255

* Inference audit for the corrected national-premium denominator main model.
* Expanded insurer/year dummy OLS is algebraically identical to two-way FE.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820/reinsurance_national_denominator_analysis.dta"
local out "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820"
capture log close _all
log using "`out'/national_denominator_bootstrap.log", text replace

capture which boottest
if _rc exit 499

use "`src'", clear
* The analyst file carries main variables; rebuild the exact controls from
* their stored names is intentionally impossible if omitted.  Reload the
* source design script's saved variables by retaining its own merge-free
* analysis dataset after adding controls in the correction script.
capture confirm variable L2_ln_national_premium
if _rc exit 498

local controls "L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio L2_portfolio_p99"
reg asinh_ceded_intensity L1_portfolio_p99 `controls' i.insurer_id i.year if main_sample, vce(cluster insurer_id)

file open reg using "`out'/national_denominator_bootstrap_registry.txt", write replace
file write reg "Expanded insurer/year dummy OLS exactly re-estimates the corrected main sample and specification." _n
file write reg "OLS b=" %12.8f (_b[L1_portfolio_p99]) " se=" %12.8f (_se[L1_portfolio_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_portfolio_p99]/_se[L1_portfolio_p99]))) " N=" %12.0f (e(N)) _n
boottest L1_portfolio_p99, cluster(insurer_id) reps(9999) seed(20260820) weight(webb)
file write reg "Webb wild-bootstrap p=" %10.6f (r(p)) " reps=" %9.0f (r(reps)) _n
file close reg

log close
exit, clear
