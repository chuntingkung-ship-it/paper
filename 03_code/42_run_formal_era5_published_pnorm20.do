version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/BOM_无交乘基准_20260819"
log using "`out'/formal_era5_published_pnorm20.log", text replace

display as text "=== DING & LI 20-YEAR PRECIPITATION NORMAL, NO INTERACTION ==="
display as text "PNORM20 is the trailing 20-year mean of annual total precipitation."

import delimited using "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv", ///
    clear varnames(1) encoding(UTF-8)
rename insurance_province province_pnorm
isid city year
egen weather_city_id = group(city)
xtset weather_city_id year
gen pnorm20 = rain_total_mm
forvalues k = 1/19 {
    replace pnorm20 = pnorm20 + L`k'.rain_total_mm
}
replace pnorm20 = . if missing(L19.rain_total_mm)
replace pnorm20 = pnorm20 / 20
gen pnorm20_f1 = F1.pnorm20
gen pnorm20_f2 = F2.pnorm20
gen d_pnorm20 = D.pnorm20
keep city year province_pnorm pnorm20 pnorm20_f1 pnorm20_f2 d_pnorm20
tempfile pnorm
save `pnorm'

use "`out'/formal_era5_dynamic_analysis_panel.dta", clear
merge m:1 city year using `pnorm', gen(_merge_pnorm)
tab _merge_pnorm
assert _merge_pnorm != 1
keep if _merge_pnorm == 3
drop _merge_pnorm
assert province == province_pnorm

gen loss_ratio_pct = 100 * loss_ratio
gen byte sample_raw = !missing(loss_ratio_pct, pnorm20) & loss_ratio_pct > 0
_pctile loss_ratio_pct if sample_raw, p(1 99)
scalar payrat_p1 = r(r1)
scalar payrat_p99 = r(r2)
gen payrat_w = loss_ratio_pct if sample_raw
replace payrat_w = payrat_p1 if payrat_w < payrat_p1 & sample_raw
replace payrat_w = payrat_p99 if payrat_w > payrat_p99 & sample_raw

summarize pnorm20 d_pnorm20 loss_ratio_pct payrat_w if sample_raw, detail

* L1: exact published fixed-effect structure and level outcome.
reghdfe loss_ratio_pct pnorm20 if sample_raw, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store l1_published_raw

* L2: transparent tail diagnostic because the retrieved article text does
* not document a winsorization rule even though its reported support is tight.
reghdfe payrat_w pnorm20 if sample_raw, ///
    absorb(city_id insurer_id year) vce(cluster city_id year)
estimates store l2_published_winsor

* L3-L4: preferred local fixed effects, with and without tail treatment.
reghdfe loss_ratio_pct pnorm20 if sample_raw, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store l3_strict_raw

reghdfe payrat_w pnorm20 if sample_raw, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store l4_strict_winsor

* Functional-form and spatial-support checks.
reghdfe ln_loss_ratio pnorm20 if sample_raw & !missing(ln_loss_ratio), ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r1_log

reghdfe asinh_loss_ratio pnorm20 if sample_raw & !missing(asinh_loss_ratio), ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r2_asinh

reghdfe payrat_w pnorm20 if sample_raw & high_land_support, ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r3_land

reghdfe payrat_w pnorm20 if sample_raw, ///
    absorb(ic_id iy_id py_id city_id#c.year) vce(cluster city_id insurer_id)
estimates store r4_citytrend

* Because a moving normal is persistent by construction, future levels are
* not a valid placebo. The first change is reported as a separate estimand.
reghdfe payrat_w d_pnorm20 if sample_raw & !missing(d_pnorm20), ///
    absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
estimates store r5_change

esttab l1_published_raw l2_published_winsor l3_strict_raw l4_strict_winsor ///
    r1_log r2_asinh r3_land r4_citytrend r5_change ///
    using "`out'/table_published_pnorm20.csv", replace csv b(5) se(5) ///
    keep(pnorm20 d_pnorm20) ///
    stats(N r2_a, fmt(0 4) labels("Observations" "Adjusted R-squared")) ///
    star(* 0.10 ** 0.05 *** 0.01)

estimates save "`out'/formal_era5_published_pnorm20_models.ster", replace
display as text "=== PNORM20 END ==="
log close
exit, clear
