version 19
clear all
set more off
set seed 20260818

global PROJECT "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
global DATA "$PROJECT/02_data/processed/财险公司省级业务配置面板_2005_2024_v3/insurer_province_year_panel_2005_2024_v1.dta"
global OUT "$PROJECT/04_outputs/公司省级业务配置_p99基准_v3"
capture mkdir "$OUT"

log using "$OUT/stata_baseline.log", text replace
use "$DATA", clear

isid year province_name insurer_code
assert inrange(year, 2005, 2024)
assert !missing(Rain_p99_365d)
encode province_name, gen(province_id)
encode insurer_province, gen(insurer_province_id)
encode insurer_year, gen(insurer_year_id)

gen byte sample_dynamic_core = !missing(asinh_premium, Rain_p99_365d, Rain_p99_365d_lag1, ///
    ln_gdp_lag2, ln_population_lag2, ln_private_cars_lag2, fixed_asset_investment_gdp_lag2)
gen byte sample_dynamic_market = sample_dynamic_core & !missing(ins_penetration_lag2, province_market_hhi_lag2, insurer_count_positive_lag2)
gen byte sample_current_core = !missing(asinh_premium, Rain_p99_365d, ///
    ln_gdp_lag1, ln_population_lag1, ln_private_cars_lag1, fixed_asset_investment_gdp_lag1)

count if sample_dynamic_core
assert r(N) >= 10000
quietly levelsof province_id if sample_dynamic_core, local(provinces)
local nclusters : word count `provinces'
assert `nclusters' == 31

tempname results
postfile `results' str40 specification str28 outcome ///
    double b_current se_current p_current b_lag se_lag p_lag b_joint se_joint p_joint ///
    double wild_p_current wild_p_lag wild_p_joint N clusters using "$OUT/p99_baseline_results.dta", replace
global RESULTS_HANDLE `results'

capture program drop collect_dynamic
program define collect_dynamic
    syntax, Spec(string) Outcome(string) Sample(varname) [Controls(varlist)]
    tempvar effective_sample
    quietly reghdfe `outcome' Rain_p99_365d Rain_p99_365d_lag1 `controls' if `sample', ///
        absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
    estimates store `spec'
    gen byte `effective_sample' = e(sample)
    local bc = _b[Rain_p99_365d]
    local sec = _se[Rain_p99_365d]
    local pc = 2 * ttail(e(df_r), abs(`bc'/`sec'))
    local bl = _b[Rain_p99_365d_lag1]
    local sel = _se[Rain_p99_365d_lag1]
    local pl = 2 * ttail(e(df_r), abs(`bl'/`sel'))
    quietly lincom Rain_p99_365d + Rain_p99_365d_lag1
    local bj = r(estimate)
    local sej = r(se)
    local pj = r(p)
    local N = e(N)
    quietly levelsof province_id if e(sample), local(cl)
    local G : word count `cl'
    quietly areg `outcome' Rain_p99_365d Rain_p99_365d_lag1 `controls' i.insurer_year_id if `effective_sample', ///
        absorb(insurer_province_id) vce(cluster province_id)
    quietly boottest Rain_p99_365d = 0, cluster(province_id) reps(9999) seed(20260818) nograph
    local wpc = r(p)
    quietly boottest Rain_p99_365d_lag1 = 0, cluster(province_id) reps(9999) seed(20260818) nograph
    local wpl = r(p)
    quietly boottest Rain_p99_365d + Rain_p99_365d_lag1 = 0, cluster(province_id) reps(9999) seed(20260818) nograph
    local wpj = r(p)
    post $RESULTS_HANDLE ("`spec'") ("`outcome'") (`bc') (`sec') (`pc') (`bl') (`sel') (`pl') (`bj') (`sej') (`pj') (`wpc') (`wpl') (`wpj') (`N') (`G')
    estimates restore `spec'
end

collect_dynamic, spec(dynamic_no_controls) outcome(asinh_premium) sample(sample_dynamic_core)
collect_dynamic, spec(dynamic_core_controls) outcome(asinh_premium) sample(sample_dynamic_core) ///
    controls(ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2)
collect_dynamic, spec(dynamic_market_controls) outcome(asinh_premium) sample(sample_dynamic_market) ///
    controls(ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2 ///
             ins_penetration_lag2 province_market_hhi_lag2 insurer_count_positive_lag2)

gen byte sample_log_core = sample_dynamic_core & !missing(ln_premium_nonnegative)
collect_dynamic, spec(dynamic_logpremium_core) outcome(ln_premium_nonnegative) sample(sample_log_core) ///
    controls(ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2)
collect_dynamic, spec(dynamic_share_core) outcome(within_insurer_province_share) sample(sample_dynamic_core) ///
    controls(ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2)

tempvar current_effective_sample
quietly reghdfe asinh_premium Rain_p99_365d ln_gdp_lag1 ln_population_lag1 ln_private_cars_lag1 ///
    fixed_asset_investment_gdp_lag1 if sample_current_core, ///
    absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store current_core_controls
gen byte `current_effective_sample' = e(sample)
local bc = _b[Rain_p99_365d]
local sec = _se[Rain_p99_365d]
local pc = 2 * ttail(e(df_r), abs(`bc'/`sec'))
local N = e(N)
quietly levelsof province_id if e(sample), local(cl)
local G : word count `cl'
quietly areg asinh_premium Rain_p99_365d ln_gdp_lag1 ln_population_lag1 ln_private_cars_lag1 ///
    fixed_asset_investment_gdp_lag1 i.insurer_year_id if `current_effective_sample', ///
    absorb(insurer_province_id) vce(cluster province_id)
quietly boottest Rain_p99_365d = 0, cluster(province_id) reps(9999) seed(20260818) nograph
local wpc = r(p)
post $RESULTS_HANDLE ("current_core_controls") ("asinh_premium") (`bc') (`sec') (`pc') (.) (.) (.) (.) (.) (.) (`wpc') (.) (.) (`N') (`G')
estimates restore current_core_controls

postclose `results'

esttab dynamic_no_controls dynamic_core_controls dynamic_market_controls dynamic_logpremium_core dynamic_share_core current_core_controls ///
    using "$OUT/p99_baseline_table.csv", replace csv b(6) se(6) ///
    keep(Rain_p99_365d Rain_p99_365d_lag1 ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2 ///
         ins_penetration_lag2 province_market_hhi_lag2 insurer_count_positive_lag2 ln_gdp_lag1 ln_population_lag1 ln_private_cars_lag1 fixed_asset_investment_gdp_lag1) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared")) star(* 0.10 ** 0.05 *** 0.01)

use "$OUT/p99_baseline_results.dta", clear
export delimited using "$OUT/p99_baseline_results.csv", replace
list, clean noobs
log close
exit, clear
