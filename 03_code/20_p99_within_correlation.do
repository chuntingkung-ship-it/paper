version 19
clear all
set more off
global PROJECT "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
global DATA "$PROJECT/02_data/processed/财险公司省级业务配置面板_2005_2024_v3/insurer_province_year_panel_2005_2024_v1.dta"
global OUT "$PROJECT/04_outputs/公司省级业务配置_p99控制变量诊断_v1"
log using "$OUT/within_correlation.log", text replace
use "$DATA", clear
encode province_name, gen(province_id)
encode insurer_province, gen(insurer_province_id)
encode insurer_year, gen(insurer_year_id)
gen byte sample_core = !missing(asinh_premium, Rain_p99_365d, Rain_p99_365d_lag1, ln_gdp_lag2, ln_population_lag2, ln_private_cars_lag2, fixed_asset_investment_gdp_lag2)
quietly reghdfe Rain_p99_365d if sample_core, absorb(insurer_province_id insurer_year_id) resid
rename _reghdfe_resid r_rain
quietly reghdfe Rain_p99_365d_lag1 if sample_core, absorb(insurer_province_id insurer_year_id) resid
rename _reghdfe_resid r_lagrain
quietly reghdfe ln_gdp_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) resid
rename _reghdfe_resid r_gdp
quietly reghdfe ln_population_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) resid
rename _reghdfe_resid r_population
quietly reghdfe ln_private_cars_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) resid
rename _reghdfe_resid r_cars
quietly reghdfe fixed_asset_investment_gdp_lag2 if sample_core, absorb(insurer_province_id insurer_year_id) resid
rename _reghdfe_resid r_fai
display "=== WITHIN-FE CORRELATIONS ==="
pwcorr r_rain r_lagrain r_gdp r_population r_cars r_fai, sig obs
display "=== WITHIN-FE SD ==="
summarize r_rain r_lagrain r_gdp r_population r_cars r_fai
log close
exit, clear
