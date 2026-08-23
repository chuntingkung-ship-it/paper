version 19
clear all
set more off
set seed 20260818

global PROJECT "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
global DATA "$PROJECT/02_data/processed/财险公司省级业务配置面板_2005_2024_v3/insurer_province_year_panel_2005_2024_v1.dta"
global OUT "$PROJECT/04_outputs/公司省级业务配置_p99控制变量诊断_v1"
capture mkdir "$OUT"
log using "$OUT/stata_controls_diagnostic.log", text replace
use "$DATA", clear
isid year province_name insurer_code
encode province_name, gen(province_id)
encode insurer_province, gen(insurer_province_id)
encode insurer_year, gen(insurer_year_id)

gen byte sample_core = !missing(asinh_premium, Rain_p99_365d, Rain_p99_365d_lag1, ///
    ln_gdp_lag2, ln_population_lag2, ln_private_cars_lag2, fixed_asset_investment_gdp_lag2)
gen byte sample_market = sample_core & !missing(ins_penetration_lag2, province_market_hhi_lag2, insurer_count_positive_lag2)

display "=== DATA AUDIT ==="
count
summarize asinh_premium ln_premium_nonnegative within_insurer_province_share premium Rain_p99_365d Rain_p99_365d_lag1, detail
count if premium < 0
count if premium == 0
count if missing(premium)
count if within_insurer_province_share == 0
display "=== YEARLY OBSERVATIONS ==="
tab year, missing
display "=== NESTED SPECS: SAME EFFECTIVE SAMPLE ==="
quietly reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 if sample_core, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store no_controls
quietly reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 ln_gdp_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store gdp
quietly reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 ln_population_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store population
quietly reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 ln_private_cars_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store cars
quietly reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 fixed_asset_investment_gdp_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store fai
quietly reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store core
quietly reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2 ins_penetration_lag2 province_market_hhi_lag2 insurer_count_positive_lag2 if sample_market, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
estimates store market
esttab no_controls gdp population cars fai core market using "$OUT/nested_specs.csv", replace csv b(6) se(6) keep(Rain_p99_365d Rain_p99_365d_lag1 ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2 ins_penetration_lag2 province_market_hhi_lag2 insurer_count_positive_lag2) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

display "=== FIXED-EFFECT RESIDUAL VARIATION ==="
quietly reghdfe Rain_p99_365d if sample_core, absorb(insurer_province_id insurer_year_id) resid
summarize _reghdfe_resid
display "Rain_p99_365d FE-residual SD = " %12.8f r(sd) "; min = " %12.8f r(min) "; max = " %12.8f r(max)
drop _reghdfe_resid
quietly reghdfe Rain_p99_365d_lag1 if sample_core, absorb(insurer_province_id insurer_year_id) resid
summarize _reghdfe_resid
display "Rain_p99_365d_lag1 FE-residual SD = " %12.8f r(sd) "; min = " %12.8f r(min) "; max = " %12.8f r(max)
drop _reghdfe_resid
quietly reghdfe asinh_premium if sample_core, absorb(insurer_province_id insurer_year_id) resid
summarize _reghdfe_resid
display "asinh_premium FE-residual SD = " %12.8f r(sd) "; min = " %12.8f r(min) "; max = " %12.8f r(max)
drop _reghdfe_resid

log close
exit, clear
