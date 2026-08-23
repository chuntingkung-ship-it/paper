version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/prec50_city_market_structure.log", text replace

display as text "=== EXTREME RAINFALL AND NEXT-YEAR CITY INSURANCE MARKET STRUCTURE ==="
display as text "Unit: city-year. Main outcome: forward change in premium-share HHI."

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_weather
rename rain_gt50_grid_aw_365d prec50_aw
rename rain_gt50_grid_unweighted_365d prec50_unweighted
rename rain_gt50_citymean_365d prec50_wrong_order
isid city year
egen weather_city_id = group(city)
xtset weather_city_id year
gen prec50_aw_f2 = F2.prec50_aw
keep city year province_weather prec50_aw prec50_unweighted prec50_wrong_order prec50_aw_f2
tempfile weather
save `weather'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `weather', gen(_merge_weather)
assert _merge_weather != 1
keep if _merge_weather == 3
drop _merge_weather
assert province == province_weather

* The single missing-company-code row cannot be assigned to a firm share and
* is excluded before recomputing the city denominator. It is 7.63 million in
* Xiamen in 2016 and remains documented in the data audit.
drop if missing(insurer_id)
bysort city_id year: egen identified_city_premium = total(premium_total_mn)
gen city_share = premium_total_mn / identified_city_premium if premium_total_mn > 0 & identified_city_premium > 0
gen hhi_component = city_share^2
gen entropy_component = -city_share * ln(city_share)

collapse (sum) city_hhi=hhi_component city_entropy=entropy_component ///
    (max) top1_share=city_share ///
    (count) n_insurer=insurer_id ///
    (first) prec50_aw prec50_unweighted prec50_wrong_order prec50_aw_f2, by(city_id year)

isid city_id year
assert inrange(city_hhi, 0, 1)
assert inrange(top1_share, 0, 1)
xtset city_id year
gen d_hhi_f1 = F1.city_hhi - city_hhi
gen d_top1_f1 = F1.top1_share - top1_share
gen d_entropy_f1 = F1.city_entropy - city_entropy
gen d_ninsurer_f1 = F1.n_insurer - n_insurer

gen byte sample_main = !missing(d_hhi_f1, prec50_aw)
gen byte sample_f2 = sample_main & !missing(prec50_aw_f2)
summarize city_hhi d_hhi_f1 d_top1_f1 d_entropy_f1 d_ninsurer_f1 prec50_aw if sample_main, detail

* M1: locked baseline. A negative coefficient means concentration falls in
* the year after more city grid cells experience >50mm rainfall days.
reghdfe d_hhi_f1 prec50_aw if sample_main, absorb(city_id year) vce(cluster city_id)
estimates store m1_hhi

* Alternative descriptions of the same market-structure change.
reghdfe d_top1_f1 prec50_aw if !missing(d_top1_f1, prec50_aw), absorb(city_id year) vce(cluster city_id)
estimates store m2_top1

reghdfe d_entropy_f1 prec50_aw if !missing(d_entropy_f1, prec50_aw), absorb(city_id year) vce(cluster city_id)
estimates store m3_entropy

reghdfe d_ninsurer_f1 prec50_aw if !missing(d_ninsurer_f1, prec50_aw), absorb(city_id year) vce(cluster city_id)
estimates store m4_count

* Measurement and trend checks.
reghdfe d_hhi_f1 prec50_unweighted if sample_main, absorb(city_id year) vce(cluster city_id)
estimates store r1_unweighted

reghdfe d_hhi_f1 prec50_wrong_order if sample_main, absorb(city_id year) vce(cluster city_id)
estimates store r2_wrong_order

reghdfe d_hhi_f1 prec50_aw if sample_main, absorb(city_id year city_id#c.year) vce(cluster city_id)
estimates store r3_citytrend

reghdfe d_hhi_f1 prec50_aw prec50_aw_f2 if sample_f2, absorb(city_id year) vce(cluster city_id)
estimates store f1_future2
test prec50_aw_f2

esttab m1_hhi m2_top1 m3_entropy m4_count r1_unweighted r2_wrong_order r3_citytrend f1_future2 ///
    using "`out'/table_prec50_city_market_structure.csv", replace csv b(6) se(6) ///
    keep(prec50_aw prec50_unweighted prec50_wrong_order prec50_aw_f2) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/prec50_city_market_structure_models.ster", replace
display as text "=== CITY MARKET STRUCTURE END ==="
log close
exit, clear
