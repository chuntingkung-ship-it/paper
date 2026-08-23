version 19.5
clear all
set more off
set linesize 255

* Contractual-transmission decomposition after the frozen baseline.  The two
* predeclared lines are enterprise property and motor insurance: the most
* direct channels for flood damage to buildings/inventory and vehicles.  These
* are outcome decompositions, not a substitute for the baseline outcome.

local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local proj "`root'/极端降雨与财险城市市场份额重配"
local base "`proj'/04_outputs/BOM_城市赔款支出基准回归_20260820/frozen_baseline_analysis_sample.dta"
local panel "`root'/02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local out "`proj'/04_outputs/BOM_城市赔款支出合同传导分解_20260820"
cap mkdir "`out'"
log using "`out'/city_claims_paid_contractual_channel.log", text replace

use "`panel'", clear
keep insurer_code province_name city_name_key year source_019 source_020
isid insurer_code province_name city_name_key year
tempfile line_claims
save `line_claims', replace

use "`base'", clear
isid insurer_code province_name city_name_key year
merge 1:1 insurer_code province_name city_name_key year using `line_claims', keep(master match) gen(_merge_lines)
assert _merge_lines == 3
drop _merge_lines

* A component is admissible only when its reported payment is nonnegative.
* No missing component is set to zero.
gen double asinh_enterprise_property_paid = asinh(source_019) if source_019 >= 0
gen double asinh_motor_paid = asinh(source_020) if source_020 >= 0
gen double asinh_property_motor_paid = asinh(source_019 + source_020) if source_019 >= 0 & source_020 >= 0

local controls "ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1"

quietly count if !missing(asinh_enterprise_property_paid)
display as result "Available observations for enterprise-property paid claims = " r(N)
reghdfe asinh_enterprise_property_paid rain_p99_365d L1_rain_p99 `controls' if !missing(asinh_enterprise_property_paid), ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_code)
estimates store EP

quietly count if !missing(asinh_motor_paid)
display as result "Available observations for motor paid claims = " r(N)
reghdfe asinh_motor_paid rain_p99_365d L1_rain_p99 `controls' if !missing(asinh_motor_paid), ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_code)
estimates store MOTOR

quietly count if !missing(asinh_property_motor_paid)
display as result "Available observations for property-plus-motor paid claims = " r(N)
reghdfe asinh_property_motor_paid rain_p99_365d L1_rain_p99 `controls' if !missing(asinh_property_motor_paid), ///
    absorb(insurer_city_id year) vce(cluster city_id insurer_code)
estimates store EP_MOTOR

esttab EP MOTOR EP_MOTOR using "`out'/table_3_contractual_transmission.csv", replace csv ///
    cells("b(star fmt(5)) se(par fmt(5))") ///
    keep(rain_p99_365d L1_rain_p99 ln_city_premium_lag1 ln_national_premium_lag1 capital_ratio_lag1) ///
    stats(N r2_a, labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

save "`out'/contractual_channel_analysis_sample.dta", replace
log close
exit, clear
