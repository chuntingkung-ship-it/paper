version 19.5
clear all
set more off
set linesize 255

* Diagnostic only: determine whether NASA/ERA5 disagreement arises from keys,
* coverage, or genuinely different annual extreme-rain signals. No outcomes.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local era5 "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local nasa "/private/tmp/nasa_power_city_year_rain_exposure.csv"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture log close _all
log using "`out'/era5_nasa_measurement_alignment_audit.log", text replace

* ERA5-Land key: province-city-year. NASA's city point data lack province.
import delimited using "`era5'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_p99_365d rain_p95_365d rain_total_mm
rename rain_p99_365d era5_p99
rename rain_p95_365d era5_p95
rename rain_total_mm era5_total
isid province city year
bys city: egen n_province = nvals(province)
gen byte unambiguous_city = n_province == 1
tempfile era5
save `era5'

* The temp CSV is an unchanged decompression of the immutable NASA .gz file.
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
rename weather_city city
rename panel_year year
rename rain_p99_365d nasa_p99
rename rain_p95_365d nasa_p95
rename rain_total_mm nasa_total
keep city year nasa_p99 nasa_p95 nasa_total
isid city year
tempfile nasa
save `nasa'

use `era5', clear
merge m:1 city year using `nasa', gen(_merge_nasa)
gen byte aligned = unambiguous_city & _merge_nasa == 3 & inrange(year, 2009, 2019)

* One row per city-year prevents insurer counts from weighting correlations.
preserve
keep if aligned
isid province city year
egen long city_id = group(province city)
xtset city_id year
foreach v in era5_p99 era5_p95 era5_total nasa_p99 nasa_p95 nasa_total {
    gen double within_`v' = `v' - L.`v'
}
display as text "=== ALIGNED CITY-YEAR SAMPLE ==="
count
display as result "Aligned city-years = " r(N)
egen byte tag_city = tag(city_id)
count if tag_city
display as result "Aligned cities = " r(N)
summarize year
display as result "Year range = " r(min) " to " r(max)
display as text "=== LEVEL CORRELATIONS ==="
pwcorr era5_p99 nasa_p99 era5_p95 nasa_p95 era5_total nasa_total, sig obs
display as text "=== YEAR-TO-YEAR-CHANGE CORRELATIONS ==="
pwcorr within_era5_p99 within_nasa_p99 within_era5_p95 within_nasa_p95 within_era5_total within_nasa_total, sig obs
gen byte era5_p99_event = era5_p99 > 0
gen byte nasa_p99_event = nasa_p99 > 0
tab era5_p99_event nasa_p99_event, missing
gen byte p99_agree = era5_p99_event == nasa_p99_event
summarize p99_agree
collapse (mean) era5_p99 nasa_p99 era5_p95 nasa_p95 era5_total nasa_total, by(year)
display as text "=== ANNUAL CROSS-SOURCE CORRELATIONS ==="
pwcorr era5_p99 nasa_p99 era5_p95 nasa_p95 era5_total nasa_total, sig obs
export delimited using "`out'/era5_nasa_cityyear_alignment.csv", replace
restore

* Full-universe audit makes the city-name ambiguity and match restriction visible.
preserve
keep province city year unambiguous_city _merge_nasa aligned
collapse (count) era5_cityyears=year (sum) nasa_matched=aligned, by(unambiguous_city _merge_nasa)
export delimited using "`out'/era5_nasa_key_coverage_audit.csv", replace
restore

file open reg using "`out'/era5_nasa_measurement_alignment_registry.txt", write replace
file write reg "Purpose: source-alignment diagnostic; no outcome regression." _n
file write reg "ERA5 key: province-city-year; NASA key: city-year." _n
file write reg "Aligned requires one province per city label, NASA match, 2009-2019." _n
file close reg
log close
exit, clear
