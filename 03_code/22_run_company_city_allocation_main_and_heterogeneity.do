version 19
clear all
set more off
set seed 20260818

* This file is an estimation template. It refuses to run as a formal result
* until the city-area-weighted weather gate and accounting audits are marked pass.
global PROJECT "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
global PANEL "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
global WEATHER "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/processed/ERA5_Land_城市面积加权_extreme_rain_v1/city_year_extreme_rain.dta"
global OUT "$PROJECT/04_outputs/公司城市业务配置_主回归与异质性_v1"
capture mkdir "$OUT"

confirm file "$PANEL"
confirm file "$WEATHER"
use "$PANEL", clear

* The weather file must contain one audited city-year key and the p99 measure.
merge m:1 city_name_key year using "$WEATHER", keepusing(rain_p99_city) keep(3) nogen
isid year province_name city_name_key insurer_code
assert !missing(rain_p99_city)

* Only adjacent observed spells enter the conditional next-period outcome.
keep if inrange(year, 2009, 2022) & next_year_city_record_flag == 1
assert !missing(business_next_asinh)

egen insurer_city_id = group(insurer_code city_name_key)
egen insurer_year_id = group(insurer_code year)
egen province_year_id = group(province_name year)
egen city_id = group(city_name_key)
egen insurer_id = group(insurer_code)

* Main result: direct rainfall effect, not an interaction.
reghdfe business_next_asinh rain_p99_city, absorb(insurer_city_id insurer_year_id province_year_id) vce(cluster city_id insurer_id)
estimates store main_direct_rain
estadd scalar N_clusters_city = e(N_clust1)
estadd scalar N_clusters_insurer = e(N_clust2)

* Prespecified heterogeneity only after the main specification.
capture confirm variable capital_ratio_lag1
if !_rc {
    gen double rain_x_capital = rain_p99_city * capital_ratio_lag1 if !missing(capital_ratio_lag1)
    reghdfe business_next_asinh rain_p99_city capital_ratio_lag1 rain_x_capital, ///
        absorb(insurer_city_id insurer_year_id province_year_id) vce(cluster city_id insurer_id)
    estimates store heterogeneity_capital
    estadd scalar N_clusters_city = e(N_clust1)
    estadd scalar N_clusters_insurer = e(N_clust2)
}

* Saturated pressure test: city-year FE absorbs the average rainfall effect;
* therefore this is not a replacement for the main regression.
if !_rc {
    reghdfe business_next_asinh rain_x_capital capital_ratio_lag1, ///
        absorb(insurer_city_id insurer_year_id city_id#year) vce(cluster city_id insurer_id)
    estimates store pressure_test_city_year_fe
}

esttab main_direct_rain heterogeneity_capital pressure_test_city_year_fe ///
    using "$OUT/main_and_heterogeneity.csv", replace csv b(6) se(6) ///
    keep(rain_p99_city capital_ratio_lag1 rain_x_capital) ///
    stats(N N_clusters_city N_clusters_insurer r2_a, labels("Observations" "City clusters" "Insurer clusters" "Adjusted R-squared"))

log using "$OUT/estimation.log", text replace
display "Main specification is direct Rain; interaction is heterogeneity only."
log close
