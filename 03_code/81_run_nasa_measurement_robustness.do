version 19.5
clear all
set more off
set linesize 255

* Independent weather-source robustness.  NASA POWER/MERRA-2 is a city-point
* measure available locally for 2008--2019; it is not used to define the
* primary ERA5-Land exposure.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
* Stata does not import gzip streams.  The source is decompressed unchanged
* into a temporary file before this script is run; raw input remains immutable.
local nasa "/private/tmp/nasa_power_city_year_rain_exposure.csv"
local out "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024"
capture log close _all
log using "`out'/nasa_measurement_robustness.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

tempfile nasa_weather
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
rename weather_city city
rename panel_year year
rename rain_p99_365d nasa_rain_p99
rename rain_p95_365d nasa_rain_p95
keep city year nasa_rain_p99 nasa_rain_p95 rain_total_mm
isid city year
egen long nasa_city_id = group(city)
xtset nasa_city_id year
gen double L1_nasa_rain_p99 = L1.nasa_rain_p99
gen double L1_nasa_rain_p95 = L1.nasa_rain_p95
keep city year L1_nasa_rain_p99 L1_nasa_rain_p95
save `nasa_weather'

use "`src'", clear
* A city label that maps to more than one province cannot enter a city-point
* robustness until its geography is unambiguous.
preserve
keep city province
duplicates drop
bys city: gen byte nprovince = _N
count if nprovince > 1
display as result "Ambiguous city-name/province mappings = " r(N)
restore
merge m:1 city year using `nasa_weather', keep(master match) gen(_merge_nasa)
tab _merge_nasa if full_control_sample, missing

local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"

gen byte nasa_sample = full_control_sample & _merge_nasa == 3 & !missing(L1_nasa_rain_p99)
count if nasa_sample
display as result "NASA common-support N = " r(N)
summarize year if nasa_sample
display as result "NASA common-support years = " r(min) " to " r(max)

eststo clear
* Same sample and controls first, then replace only the weather source.
reghdfe ln_premium L1_rain_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo E1_era5_same_support
reghdfe ln_premium L1_nasa_rain_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo N1_nasa_p99
reghdfe ln_premium L1_nasa_rain_p95 `all_controls' if nasa_sample & !missing(L1_nasa_rain_p95), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo N2_nasa_p95

esttab E1_era5_same_support N1_nasa_p99 N2_nasa_p95 using "`out'/table_4_nasa_power_measurement_robustness.csv", replace csv ///
    cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") ///
    keep(L1_rain_p99 L1_nasa_rain_p99 L1_nasa_rain_p95) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/nasa_measurement_registry.txt", write replace
foreach m in E1_era5_same_support N1_nasa_p99 N2_nasa_p95 {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) _n
    foreach v in L1_rain_p99 L1_nasa_rain_p99 L1_nasa_rain_p95 {
        capture scalar b = _b[`v']
        if !_rc file write reg "  `v' b=" %12.8f (_b[`v']) " se=" %12.8f (_se[`v']) " p=" %10.6f (2*ttail(e(df_r),abs(_b[`v']/_se[`v']))) _n
    }
}
file close reg
log close
exit, clear
