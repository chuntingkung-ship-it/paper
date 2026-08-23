version 19.5
clear all
set more off
set linesize 255

* Candidate-route screen only.  Each row is a reported insurer-province-city-year
* observation.  No missing product entry is interpreted as a zero product share.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local raw "`proj'/02_data/processed/INSD_财险Stata中间层_v1/insd_property_city_2005_2024_analysis_candidate_v1.dta"
local weather "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/BOM_城市险种组合_路线筛选_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/product_portfolio_screen.log", text replace

* Physical exposure source; retain both pre-declared threshold definitions.
tempfile wx
import delimited using "`weather'", clear varnames(1) encoding(UTF-8)
rename insurance_province province
* import delimited normalizes CSV headers to lower case in this Stata build.
rename rain_p99_365d rain_p99
rename rain_p95_365d rain_p95
isid province city year
keep province city year rain_p99 rain_p95
save `wx'

use "`raw'", clear
keep insurer_code insurer_name province city year premium_total_mn claims_total_mn ///
    premium_corp_property_mn premium_motor_mn premium_cargo_mn premium_engineering_mn ///
    premium_agriculture_mn premium_liability_mn premium_credit_guarantee_mn ///
    claims_corp_property_mn claims_motor_mn claims_cargo_mn claims_engineering_mn ///
    claims_agriculture_mn claims_liability_mn claims_credit_guarantee_mn

* A row without a complete company-city-year key cannot identify a local
* portfolio decision.  Exclude it explicitly; do not recode or aggregate it.
count if missing(insurer_code, province, city, year)
local missing_key_rows = r(N)
drop if missing(insurer_code, province, city, year)

* A duplicated company-city-year group has conflicting source fields in the
* audited INSD layer.  Exclude the whole group rather than collapse it.
bysort insurer_code province city year: gen long key_multiplicity = _N
count
local raw_rows = r(N)
count if key_multiplicity > 1
local duplicate_rows = r(N)
keep if key_multiplicity == 1
isid insurer_code province city year

merge m:1 province city year using `wx'
tab _merge, missing
keep if _merge == 3
drop _merge

egen insurer_id = group(insurer_code)
egen city_id = group(province city)
egen ic_id = group(insurer_code province city)
egen insurer_year = group(insurer_id year)
egen province_year = group(province year)
xtset ic_id year

* Shares are defined only when numerator and denominator are reported and the
* total premium is positive.  A reported zero numerator remains an economic zero.
local lines "corp_property motor cargo engineering agriculture liability credit_guarantee"
foreach l of local lines {
    gen double share_`l' = premium_`l'_mn / premium_total_mn ///
        if premium_total_mn > 0 & premium_`l'_mn >= 0 & !missing(premium_`l'_mn)
    gen double line_lossratio_`l' = claims_`l'_mn / premium_`l'_mn ///
        if premium_`l'_mn > 0 & claims_`l'_mn >= 0 & !missing(claims_`l'_mn)
    gen double l_share_`l' = L.share_`l'
}
gen double ln_total_premium = ln(premium_total_mn) if premium_total_mn > 0
gen double l_ln_total_premium = L.ln_total_premium
gen double total_lossratio = claims_total_mn / premium_total_mn ///
    if premium_total_mn > 0 & claims_total_mn >= 0 & !missing(claims_total_mn)
gen double l_total_lossratio = L.total_lossratio
gen double l_rain_p99 = L.rain_p99
gen double l_rain_p95 = L.rain_p95

display as text "=== CITY PRODUCT-PORTFOLIO SCREEN ==="
display as result "raw detailed rows = `raw_rows'"
display as result "rows excluded for duplicate company-city-year key = `duplicate_rows'"
display as result "rows excluded for incomplete company-city-year key = `missing_key_rows'"
count
display as result "unique-key weather-matched rows = " r(N)

tempname ph
postfile `ph' str20 outcome str15 exposure double b se p N using "`out'/screen_registry.dta", replace

* A common direct-effect architecture across seven product lines.  The candidate
* question concerns next-year local portfolio adjustment after realised rainfall,
* so controls are all observed before the weather shock.
foreach l of local lines {
    quietly count if !missing(share_`l', l_share_`l', l_ln_total_premium, l_total_lossratio, l_rain_p99)
    display as result "`l' P99 common support = " r(N)
    reghdfe share_`l' c.l_rain_p99 c.l_share_`l' c.l_ln_total_premium c.l_total_lossratio ///
        if !missing(share_`l', l_share_`l', l_ln_total_premium, l_total_lossratio, l_rain_p99), ///
        absorb(ic_id insurer_year province_year) vce(cluster city_id insurer_id)
    estimates store `l'_p99
    scalar bb = _b[l_rain_p99]
    scalar ss = _se[l_rain_p99]
    scalar pp = 2*ttail(e(df_r), abs(bb/ss))
    post `ph' ("`l'") ("lag_p99") (bb) (ss) (pp) (e(N))

    reghdfe share_`l' c.l_rain_p95 c.l_share_`l' c.l_ln_total_premium c.l_total_lossratio ///
        if !missing(share_`l', l_share_`l', l_ln_total_premium, l_total_lossratio, l_rain_p95), ///
        absorb(ic_id insurer_year province_year) vce(cluster city_id insurer_id)
    estimates store `l'_p95
    scalar bb = _b[l_rain_p95]
    scalar ss = _se[l_rain_p95]
    scalar pp = 2*ttail(e(df_r), abs(bb/ss))
    post `ph' ("`l'") ("lag_p95") (bb) (ss) (pp) (e(N))
}
postclose `ph'

esttab corp_property_p99 motor_p99 cargo_p99 engineering_p99 agriculture_p99 liability_p99 credit_guarantee_p99 ///
    using "`out'/screen_table_lag_p99.csv", replace csv b(%9.5f) se(%9.5f) ///
    keep(l_rain_p99 l_share_* l_ln_total_premium l_total_lossratio) ///
    stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01)
use "`out'/screen_registry.dta", clear
export delimited using "`out'/screen_registry.csv", replace
log close
exit, clear
