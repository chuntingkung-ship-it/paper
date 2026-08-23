version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/insurer_portfolio_risk_adjustment.log", text replace

display as text "=== INSURER-YEAR PORTFOLIO RISK ADJUSTMENT, NO INTERACTION ==="

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_weather
rename rain_gt50_grid_aw_365d prec50_aw
isid city year
egen weather_city_id = group(city)
bysort weather_city_id: egen prec50_normal_8110 = mean(cond(inrange(year, 1981, 2010), prec50_aw, .))
gen prec50_anomaly = prec50_aw - prec50_normal_8110
keep city year province_weather prec50_aw prec50_normal_8110 prec50_anomaly
tempfile weather
save `weather'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `weather', gen(_merge_weather)
assert _merge_weather != 1
keep if _merge_weather == 3
drop _merge_weather
assert province == province_weather
drop if missing(insurer_id)

* Current observed portfolio shares. No absent city record is created or set
* to zero; shares are computed only over each insurer's observed positive
* city records in that year.
bysort insurer_id year: egen insurer_premium_total = total(premium_total_mn)
gen double allocation_share = premium_total_mn / insurer_premium_total if premium_total_mn > 0 & insurer_premium_total > 0
bysort insurer_id year: egen allocation_sum = total(allocation_share)
assert abs(allocation_sum - 1) < 1e-5

* The shock is weighted by t-1 observed allocations. At t, the sum of
* available lagged shares measures how much of the prior network is still
* observed. Require at least 90% and renormalize only over that matched prior
* network; missing pairs remain missing, never zero.
xtset ic_id year
gen lag_allocation_share = L1.allocation_share
bysort insurer_id year: egen lag_network_coverage = total(lag_allocation_share)
gen lag_matched_weight = lag_allocation_share / lag_network_coverage if lag_network_coverage >= 0.90 & !missing(lag_allocation_share)
gen shock_contribution = lag_matched_weight * prec50_anomaly if !missing(lag_matched_weight)
bysort insurer_id year: egen shock_exposure = total(shock_contribution)

* Current portfolio's structural rainfall risk and concentration.
gen risk_contribution = allocation_share * prec50_normal_8110
gen hhi_contribution = allocation_share^2
bysort insurer_id year: egen portfolio_structural_risk = total(risk_contribution)
bysort insurer_id year: egen portfolio_hhi = total(hhi_contribution)
bysort insurer_id year: egen portfolio_cities = count(city_id)

keep insurer_id year shock_exposure lag_network_coverage portfolio_structural_risk portfolio_hhi portfolio_cities
bysort insurer_id year: keep if _n == 1
isid insurer_id year
xtset insurer_id year
gen d_risk_f1 = F1.portfolio_structural_risk - portfolio_structural_risk
gen d_hhi_f1 = F1.portfolio_hhi - portfolio_hhi
gen d_cities_f1 = F1.portfolio_cities - portfolio_cities
gen shock_exposure_f2 = F2.shock_exposure

gen byte sample_main = !missing(d_risk_f1, shock_exposure) & lag_network_coverage >= 0.90
gen byte sample_f2 = sample_main & !missing(shock_exposure_f2)
summarize shock_exposure lag_network_coverage portfolio_structural_risk d_risk_f1 d_hhi_f1 d_cities_f1 if sample_main, detail

* P1: insurer and year fixed effects, clustered by insurer and year.
reghdfe d_risk_f1 shock_exposure if sample_main, absorb(insurer_id year) vce(cluster insurer_id year)
estimates store p1_risk_twocluster

* P2: insurer-clustered inference avoids relying on only eleven outcome years.
reghdfe d_risk_f1 shock_exposure if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store p2_risk_insurercluster

* Portfolio concentration and breadth describe how any risk reduction occurs.
reghdfe d_hhi_f1 shock_exposure if sample_main & !missing(d_hhi_f1), absorb(insurer_id year) vce(cluster insurer_id)
estimates store m1_hhi

reghdfe d_cities_f1 shock_exposure if sample_main & !missing(d_cities_f1), absorb(insurer_id year) vce(cluster insurer_id)
estimates store m2_cities

* Mean-reversion check conditions on the current structural-risk level.
reghdfe d_risk_f1 shock_exposure portfolio_structural_risk if sample_main, absorb(insurer_id year) vce(cluster insurer_id)
estimates store r1_level_control

* Stricter matched-network coverage.
reghdfe d_risk_f1 shock_exposure if sample_main & lag_network_coverage >= 0.98, absorb(insurer_id year) vce(cluster insurer_id)
estimates store r2_coverage98

* A shock two years in the future occurs after the portfolio outcome window.
reghdfe d_risk_f1 shock_exposure shock_exposure_f2 if sample_f2, absorb(insurer_id year) vce(cluster insurer_id)
estimates store f1_future2
test shock_exposure_f2

esttab p1_risk_twocluster p2_risk_insurercluster m1_hhi m2_cities r1_level_control r2_coverage98 f1_future2 ///
    using "`out'/table_insurer_portfolio_risk_adjustment.csv", replace csv b(6) se(6) ///
    keep(shock_exposure portfolio_structural_risk shock_exposure_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/insurer_portfolio_risk_adjustment_models.ster", replace
display as text "=== INSURER PORTFOLIO RISK ADJUSTMENT END ==="
log close
exit, clear
