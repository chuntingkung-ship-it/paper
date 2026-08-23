version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* This is an explicitly exploratory secondary heterogeneity test added after
* the core baseline was estimated. The insured-amount baseline remains the
* no-interaction model in 63/64. Exposure is the pre-shock (2018) city-level
* SCF disclosure environment, not a mediator. It cannot support a mechanism
* claim or replace the main result.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local scfraw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/上市公司供应链金融指数Stata计算代码2000-2025年/上市公司供应链金融指数Stata计算代码2000-2025年/供应链金融指数（已缩尾已剔除金融STPT）.dta"
local panel "`proj'/04_outputs/BOM_财险单位保额费率数据闸门_20260819/premium_rate_gate_panel_2019_2024.dta"
local out "`proj'/04_outputs/BOM_极端降雨与财险保障_供应链金融预定异质性_20260819"
capture mkdir "`out'"
log using "`out'/coverage_scf_predefined_heterogeneity.log", text replace

tempfile scf2018 cityweather
use "`scfraw'", clear
keep if year==2018
rename 所属省份 province
rename 所属城市 city
rename 供应链金融指数 scf_index
rename 供应链金融关键词词频 scf_count
gen byte scf_any=scf_count>0
collapse (mean) scf_city_mean=scf_index scf_city_share=scf_any (count) n_listed_firms=scf_index, by(province city)
isid province city
summ scf_city_mean scf_city_share n_listed_firms, detail
save `scf2018'

use "`panel'", clear
isid insurer_code province city year
* construct weather lags on full balanced city series before testing.
preserve
keep city_id city year rain_p99_365d
duplicates drop
isid city_id year
xtset city_id year
gen L1_rain_p99=L.rain_p99_365d
keep city_id year L1_rain_p99
save `cityweather'
restore
merge m:1 city_id year using `cityweather', assert(match) nogen
merge m:1 province city using `scf2018', gen(_merge_scf)
tab _merge_scf, missing
gen byte scf_support=(_merge_scf==3)
* Do not impute unmatched cities. The interaction is identified on observed 2018
* listed-firm exposure only, and its coverage is reported.
keep if scf_support
drop _merge_scf
gen double ln_insured_amount=ln(insured_amount_100m) if insured_amount_100m>0
gen byte hard_valid=premium_rate>0 & premium_rate<=1 & premium_rate<.
gen byte main_sample=hard_valid & inrange(year,2020,2024) & L1_rain_p99<.
egen scf_std=std(scf_city_mean)
quietly summarize scf_city_mean, detail
scalar median_scf=r(p50)
gen byte high_scf=scf_city_mean>median_scf
count if main_sample
local N=r(N)
egen tag_city=tag(city_id) if main_sample
count if tag_city
local C=r(N)
display as result "Matched 2018-SCF heterogeneity sample: N=`N', cities=`C'"

eststo clear
* A1 is the exact no-interaction baseline on the common-SCF sample.
reghdfe ln_insured_amount L1_rain_p99 if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo A1_common_baseline
* A2/A3 are exploratory heterogeneity only; not eligible as main effects.
reghdfe ln_insured_amount c.L1_rain_p99##c.scf_std if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo A2_continuous
reghdfe ln_insured_amount c.L1_rain_p99##i.high_scf if main_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo A3_median
lincom L1_rain_p99 + 1.high_scf#c.L1_rain_p99
scalar high_scf_b = r(estimate)
scalar high_scf_se = r(se)
scalar high_scf_p = r(p)
esttab A1_common_baseline A2_continuous A3_median using "`out'/coverage_scf_predefined_heterogeneity.csv", replace csv b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) keep(L1_rain_p99 scf_std 1.high_scf c.L1_rain_p99#c.scf_std 1.high_scf#c.L1_rain_p99) stats(N r2_a)
esttab A1_common_baseline A2_continuous A3_median using "`out'/coverage_scf_predefined_heterogeneity.txt", replace b(%9.6f) se(%9.6f) star(* 0.10 ** 0.05 *** 0.01) keep(L1_rain_p99 scf_std 1.high_scf c.L1_rain_p99#c.scf_std 1.high_scf#c.L1_rain_p99) stats(N r2_a) compress nogaps
save "`out'/coverage_scf_predefined_heterogeneity_panel.dta", replace
file open registry using "`out'/exploratory_scf_heterogeneity_registry.txt", write replace
file write registry "status=exploratory_post_baseline_not_main_or_mechanism" _n
file write registry "pre_shock_measure=2018_city_mean_listed_firm_annual_report_keyword_index" _n
file write registry "scf_city_match=242_of_300_insurance_cities" _n
file write registry "low_scf_beta=" %12.8f (_b[L1_rain_p99]) _n
file write registry "high_scf_beta=" %12.8f (high_scf_b) _n
file write registry "high_scf_se=" %12.8f (high_scf_se) _n
file write registry "high_scf_p=" %12.8f (high_scf_p) _n
file close registry
log close
