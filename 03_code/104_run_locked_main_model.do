version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Locked research route: extreme rainfall and within-city insurer allocation.
* The main estimand is the change in an existing insurer-city relationship's
* share of the city market in t, after rainfall in t-1.  No interaction is
* used in the baseline.  The specification is a literature-consistent
* extension of insurer-state/city panels: pair FE absorb the incumbent
* relationship, insurer-year FE absorb insurer-wide annual shocks, and
* province-year FE absorb province-wide annual shocks while preserving
* identifying variation across cities within a province.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/BOM_锁定主模型_公司城市业务配置_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/locked_main_model.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
gen double ln_city_premium = ln(city_premium_total) if city_premium_total > 0

local controls "L2_ln_premium L2_rel_claim_ratio L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
gen byte main_sample = full_control_sample & !missing(ln_city_share,L1_rain_p99)
gen byte premium_sample = full_control_sample & !missing(ln_premium,L1_rain_p99)
gen byte city_sample = full_control_sample & !missing(ln_city_premium,L1_rain_p99)

eststo clear
* Main: relative local allocation, not an interaction model.
reghdfe ln_city_share L1_rain_p99 `controls' if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo main_share

* Same exposure and FE, absolute company-city business volume.
reghdfe ln_premium L1_rain_p99 `controls' if premium_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo abs_premium

* Aggregate city market boundary: the shock should not be interpreted as
* market-wide expansion when the main result is reallocation.
reghdfe ln_city_premium L1_rain_p99 L2_ln_city_premium L2_city_claim_ratio L2_rain_p99 L2_rain_total L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016 if city_sample, absorb(city_id py_id) vce(cluster city_id)
eststo city_total

* Pre-declared measurement/timing checks, still without interactions.
reghdfe ln_city_share L1_rain_p95 `controls' if main_sample & !missing(L1_rain_p95), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo p95_share
reghdfe ln_city_share L1_rain_p99 F1_rain_p99 `controls' if main_sample & !missing(F1_rain_p99), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo future_placebo

esttab main_share abs_premium city_total p95_share future_placebo using "`out'/Table_locked_main_model.csv", replace csv ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 L1_rain_p95 F1_rain_p99) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/locked_main_model_registry.txt", write replace
file write reg "Main estimand: ln(city share) for observed insurer-city relationship; exposure=L1_rain_p99; no interaction." _n
file write reg "FE: insurer-city, insurer-year, province-year; SE: two-way city and insurer clustering." _n
foreach m in main_share abs_premium city_total p95_share future_placebo {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach v in L1_rain_p99 L1_rain_p95 F1_rain_p99 {
        capture scalar bb = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file write reg "Model-choice rule: outcome follows the research question (within-city allocation); significance is reported, not used to alter the pre-specified form." _n
file close reg
log close
exit, clear
