version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Primary-outcome audit: physical exposure -> next-year non-mandatory ceded
* premium amount.  The numerator is taken from 2.1 in the annual reinsurance
* table, except where 2.1 is at least 50 times 2.4.1+2.5.1.  Because the
* latter two columns are the stated components of 2.1, such a discrepancy is
* recorded as a decimal-place data error rather than winsorised.  This rule is
* set from the reporting identity, before examining coefficients.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local in "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820/reinsurance_national_denominator_analysis.dta"
local reins "`root'/02_data/raw/保险数据/各保险公司再保险业务统计表/各保险公司再保险业务统计表.xlsx"
local out "`proj'/04_outputs/BOM_固定地域组合_再保险分出金额_一致性修正_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/corrected_ceded_amount_main.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`in'", clear
isid insurer_id year

import excel using "`reins'", firstrow clear
rename 年份 year_s
rename 保险公司代码 insurer_code
rename J ceded_total_raw_mn
rename N ceded_contract_mn
rename R ceded_facultative_mn
destring year_s ceded_total_raw_mn ceded_contract_mn ceded_facultative_mn, replace force
rename year_s year
keep insurer_code year ceded_total_raw_mn ceded_contract_mn ceded_facultative_mn
drop if missing(insurer_code, year)
bys insurer_code year: egen double raw_min=min(ceded_total_raw_mn)
bys insurer_code year: egen double raw_max=max(ceded_total_raw_mn)
gen byte raw_ceded_conflict=raw_min!=raw_max if !missing(raw_min,raw_max)
replace ceded_total_raw_mn=. if raw_ceded_conflict
bys insurer_code year: egen double contract_min=min(ceded_contract_mn)
bys insurer_code year: egen double contract_max=max(ceded_contract_mn)
gen byte contract_conflict=contract_min!=contract_max if !missing(contract_min,contract_max)
replace ceded_contract_mn=. if contract_conflict
bys insurer_code year: egen double facultative_min=min(ceded_facultative_mn)
bys insurer_code year: egen double facultative_max=max(ceded_facultative_mn)
gen byte facultative_conflict=facultative_min!=facultative_max if !missing(facultative_min,facultative_max)
replace ceded_facultative_mn=. if facultative_conflict
bys insurer_code year: keep if _n==1
isid insurer_code year
tempfile reins_clean
save `reins_clean'

use "`in'", clear
merge m:1 insurer_code year using `reins_clean', keep(master match) gen(reins_raw_merge)
assert reins_raw_merge==reins_merge if reins_merge<.

gen double ceded_component_sum_mn=ceded_contract_mn+ceded_facultative_mn if !missing(ceded_contract_mn,ceded_facultative_mn)
gen double total_to_component_ratio=ceded_total_raw_mn/ceded_component_sum_mn if ceded_total_raw_mn>0 & ceded_component_sum_mn>0
gen byte correction_from_components=total_to_component_ratio>=50 if !missing(total_to_component_ratio)
gen double ceded_total_corrected_mn=ceded_total_raw_mn
replace ceded_total_corrected_mn=ceded_component_sum_mn if correction_from_components

display as text "=== REPORTING-IDENTITY CORRECTION AUDIT ==="
count if correction_from_components
display as result "All matched rows corrected from components=" r(N)
count if correction_from_components & main_sample
display as result "Main-sample rows corrected from components=" r(N)
preserve
    keep if correction_from_components
    keep insurer_id insurer_code year ceded_total_raw_mn ceded_contract_mn ceded_facultative_mn ceded_component_sum_mn total_to_component_ratio correction_from_components main_sample
    sort insurer_code year
    list, noobs clean abbreviate(24)
    export delimited using "`out'/Table_A1_reporting_identity_corrections.csv", replace
restore

gen double ln1p_ceded_amount_raw=ln(1+ceded_total_raw_mn) if ceded_total_raw_mn>=0
gen double ln1p_ceded_amount=ln(1+ceded_total_corrected_mn) if ceded_total_corrected_mn>=0
gen double asinh_ceded_amount=asinh(ceded_total_corrected_mn) if ceded_total_corrected_mn>=0

* All baseline covariates are measured two years before the outcome year.
* They are part of every reported baseline specification; company and year
* fixed effects plus company-clustered standard errors are also invariant.
local controls "L2_ln_national_premium L2_observed_city_claim_ratio L2_ln_assets L2_equity_asset_ratio"
local weather_control "L2_portfolio_p99"
gen byte amount_base_sample=main_sample
foreach v in ln1p_ceded_amount L1_portfolio_p99 `controls' `weather_control' {
    replace amount_base_sample=0 if missing(`v')
}
gen byte amount_dynamic_sample=amount_base_sample & !missing(L2_portfolio_p99)
gen byte amount_lead_sample=amount_base_sample & !missing(F1_portfolio_p99)

display as text "=== AMOUNT-OUTCOME SAMPLE ==="
count if amount_base_sample
display as result "Primary amount N=" r(N)
egen byte amount_insurer_tag=tag(insurer_id) if amount_base_sample
count if amount_insurer_tag
display as result "Primary amount insurers=" r(N)
quietly summarize year if amount_base_sample
display as result "Primary amount years=" r(min) "-" r(max)

eststo clear
reghdfe ln1p_ceded_amount_raw L1_portfolio_p99 `controls' `weather_control' if amount_base_sample & !missing(ln1p_ceded_amount_raw), absorb(insurer_id year) vce(cluster insurer_id)
eststo A1_raw_amount
reghdfe ln1p_ceded_amount L1_portfolio_p99 `controls' `weather_control' if amount_base_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo A2_corrected_amount
reghdfe asinh_ceded_amount L1_portfolio_p99 `controls' `weather_control' if amount_base_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo A3_asinh_amount
reghdfe ln1p_ceded_amount L1_portfolio_p99 F1_portfolio_p99 `controls' `weather_control' if amount_lead_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo A4_future_placebo
* The input panel begins with L1/L2 exposures.  This is a distributed-lag
* specification, not an unsupported current-and-lag model.
reghdfe ln1p_ceded_amount L1_portfolio_p99 L2_portfolio_p99 `controls' ///
    if amount_dynamic_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo A5_dynamic

esttab A1_raw_amount A2_corrected_amount A3_asinh_amount using "`out'/Table_1_corrected_ceded_amount_main.csv", replace csv ///
    mtitles("原始金额对数" "一致性修正金额对数" "一致性修正asinh") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_portfolio_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab A4_future_placebo A5_dynamic using "`out'/Table_2_corrected_ceded_amount_falsification.csv", replace csv ///
    mtitles("未来暴露安慰剂" "分布滞后") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_portfolio_p99 L2_portfolio_p99 F1_portfolio_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* Sensitivity diagnostics: no deletion is used in the baseline.  These leave-
* one-cluster/year-out runs only report whether a single insurer or year drives
* the controlled two-way-FE estimate.
tempname loo_handle
postfile `loo_handle' str12 omission str32 omitted_value double beta se pvalue N using "`out'/Table_A3_leave_one_out.dta", replace
levelsof insurer_id if amount_base_sample, local(insurers)
foreach g of local insurers {
    quietly reghdfe ln1p_ceded_amount L1_portfolio_p99 `controls' `weather_control' if amount_base_sample & insurer_id!=`g', absorb(insurer_id year) vce(cluster insurer_id)
    post `loo_handle' ("insurer") ("`g'") (_b[L1_portfolio_p99]) (_se[L1_portfolio_p99]) (2*ttail(e(df_r),abs(_b[L1_portfolio_p99]/_se[L1_portfolio_p99]))) (e(N))
}
levelsof year if amount_base_sample, local(years)
foreach yy of local years {
    quietly reghdfe ln1p_ceded_amount L1_portfolio_p99 `controls' `weather_control' if amount_base_sample & year!=`yy', absorb(insurer_id year) vce(cluster insurer_id)
    post `loo_handle' ("year") ("`yy'") (_b[L1_portfolio_p99]) (_se[L1_portfolio_p99]) (2*ttail(e(df_r),abs(_b[L1_portfolio_p99]/_se[L1_portfolio_p99]))) (e(N))
}
postclose `loo_handle'
use "`out'/Table_A3_leave_one_out.dta", clear
sort omission omitted_value
export delimited using "`out'/Table_A3_leave_one_out.csv", replace
save "`out'/Table_A3_leave_one_out.dta", replace
use "`in'", clear
merge m:1 insurer_code year using `reins_clean', keep(master match) gen(reins_raw_merge2)
assert reins_raw_merge2==reins_merge if reins_merge<.
gen double ceded_component_sum_mn=ceded_contract_mn+ceded_facultative_mn if !missing(ceded_contract_mn,ceded_facultative_mn)
gen double total_to_component_ratio=ceded_total_raw_mn/ceded_component_sum_mn if ceded_total_raw_mn>0 & ceded_component_sum_mn>0
gen byte correction_from_components=total_to_component_ratio>=50 if !missing(total_to_component_ratio)
gen double ceded_total_corrected_mn=ceded_total_raw_mn
replace ceded_total_corrected_mn=ceded_component_sum_mn if correction_from_components
gen double ln1p_ceded_amount=ln(1+ceded_total_corrected_mn) if ceded_total_corrected_mn>=0
gen double asinh_ceded_amount=asinh(ceded_total_corrected_mn) if ceded_total_corrected_mn>=0
gen byte amount_base_sample=main_sample
foreach v in ln1p_ceded_amount L1_portfolio_p99 `controls' `weather_control' {
    replace amount_base_sample=0 if missing(`v')
}
gen byte amount_dynamic_sample=amount_base_sample & !missing(L2_portfolio_p99)
gen byte amount_lead_sample=amount_base_sample & !missing(F1_portfolio_p99)

file open registry using "`out'/result_registry.txt", write replace
file write registry "Question: does an extreme-rain shock in a fixed underwriting geography raise next-year non-mandatory ceded premium amount?" _n
file write registry "Outcome: ln(1 + 2.1 non-mandatory ceded premium, million RMB). One reporting-identity correction rule is applied where 2.1 is >=50 times 2.4.1+2.5.1; no winsorisation." _n
file write registry "Formal baseline: direct L1 fixed-2007 portfolio P99 exposure + five pre-outcome controls (national premium, observed-city claims pressure, assets, equity/assets, L2 portfolio rainfall); insurer and year FE; insurer-clustered SE; no interaction in the baseline." _n
quietly count if amount_base_sample
file write registry "main_N=" %12.0f (r(N)) _n
quietly count if correction_from_components & amount_base_sample
file write registry "main_corrections=" %12.0f (r(N)) _n
foreach m in A1_raw_amount A2_corrected_amount A3_asinh_amount A4_future_placebo A5_dynamic {
    estimates restore `m'
    file write registry "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in L1_portfolio_p99 L2_portfolio_p99 F1_portfolio_p99 {
        capture scalar b=_b[`v']
        if !_rc file write registry "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file close registry

keep insurer_id insurer_code year ceded_total_raw_mn ceded_contract_mn ceded_facultative_mn ceded_component_sum_mn total_to_component_ratio correction_from_components ceded_total_corrected_mn ln1p_ceded_amount asinh_ceded_amount L1_portfolio_p99 L2_portfolio_p99 F1_portfolio_p99 `controls' amount_base_sample amount_dynamic_sample amount_lead_sample
save "`out'/corrected_ceded_amount_analysis.dta", replace

log close
exit, clear
