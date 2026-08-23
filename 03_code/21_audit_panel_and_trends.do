version 19
clear all
set more off
global PROJECT "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
global DATA "$PROJECT/02_data/processed/财险公司省级业务配置面板_2005_2024_v3/insurer_province_year_panel_2005_2024_v1.dta"
global OUT "$PROJECT/04_outputs/公司省级业务配置_p99控制变量诊断_v1"
log using "$OUT/panel_structure_and_trends.log", text replace
use "$DATA", clear
isid year province_name insurer_code
encode province_name, gen(province_id)
encode insurer_province, gen(insurer_province_id)
encode insurer_year, gen(insurer_year_id)
egen pair_id = group(insurer_code province_name)
bys pair_id: egen pair_years = count(year)
bys pair_id: egen pair_min_year = min(year)
bys pair_id: egen pair_max_year = max(year)
display "=== OBSERVED PANEL STRUCTURE ==="
count
quietly distinct pair_id
display "observed insurer-province pairs = " r(ndistinct)
tab pair_years
count if pair_years == 1
count if pair_years >= 5
count if pair_years >= 10
count if pair_years == 20
display "=== REPORTED PAIR RECORDS BY YEAR ==="
tab year
display "=== CORE MODEL WITH PROVINCE TRENDS ==="
gen byte sample_core = !missing(asinh_premium, Rain_p99_365d, Rain_p99_365d_lag1, ln_gdp_lag2, ln_population_lag2, ln_private_cars_lag2, fixed_asset_investment_gdp_lag2)
reghdfe asinh_premium Rain_p99_365d Rain_p99_365d_lag1 ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2 if sample_core, absorb(insurer_province_id insurer_year_id province_id#c.year) vce(cluster province_id)
display "=== FUTURE-SHOCK PLACEBO (same controls) ==="
preserve
keep province_id year Rain_p99_365d
duplicates drop
xtset province_id year
gen Rain_p99_365d_lead1 = F.Rain_p99_365d
save "$OUT/rain_lead_temp.dta", replace
restore
merge m:1 province_id year using "$OUT/rain_lead_temp.dta", nogen keep(master match)
erase "$OUT/rain_lead_temp.dta"
gen byte sample_placebo = sample_core & !missing(Rain_p99_365d_lead1)
reghdfe asinh_premium Rain_p99_365d_lead1 Rain_p99_365d Rain_p99_365d_lag1 ln_gdp_lag2 ln_population_lag2 ln_private_cars_lag2 fixed_asset_investment_gdp_lag2 if sample_placebo, absorb(insurer_province_id insurer_year_id) vce(cluster province_id)
log close
exit, clear
