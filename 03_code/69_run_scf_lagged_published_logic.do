version 19.5
clear all
set more off
set linesize 255

local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/上市公司供应链金融指数Stata计算代码2000-2025年/上市公司供应链金融指数Stata计算代码2000-2025年"
local weather "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_极端降雨与供应链金融_20260819"
capture mkdir "`out'"
log using "`out'/scf_lagged_published_logic.log", text replace

tempfile wx
import delimited using "`weather'", varnames(1) encoding(UTF-8) clear
capture rename Rain_p99_365d rain_p99
capture rename Rain_p95_365d rain_p95
capture rename rain_p99_365d rain_p99
capture rename rain_p95_365d rain_p95
rename insurance_province province
isid province city year
egen wx_city_id = group(province city)
xtset wx_city_id year
gen rain_p99_l1 = L.rain_p99
gen rain_p99_l2 = L2.rain_p99
gen rain_p99_f1 = F.rain_p99
keep province city year rain_p99 rain_p95 rain_p99_l1 rain_p99_l2 rain_p99_f1
save `wx'

use "`raw'/供应链金融指数（已缩尾已剔除金融STPT）.dta", clear
keep if inrange(year, 2011, 2023)
rename 供应链金融指数 lnscf
rename 供应链金融关键词词频 scf_count
rename 所属省份 province
rename 所属城市 city
rename 行业代码 industry_code
gen byte scf_any = scf_count > 0 if !missing(scf_count)
gen str3 industry3 = substr(industry_code,1,3)
isid stkcd year
merge m:1 province city year using `wx'
tab _merge, missing
keep if _merge==3
drop _merge
egen firm_id = group(stkcd)
egen city_id = group(province city)
egen prov_year = group(province year)
egen ind_year = group(industry3 year)
egen firm_tag = tag(firm_id)
egen city_tag = tag(city_id)
xtset firm_id year
assert !missing(lnscf, scf_count, scf_any, rain_p99_l1, firm_id, city_id)
count
local N = r(N)
count if firm_tag
local F = r(N)
count if city_tag
local C = r(N)
display as result "Lagged sample: N=`N', firms=`F', cities=`C'"
summ lnscf scf_count scf_any rain_p99_l1 rain_p99_l2 rain_p99_f1, detail

estimates clear
* Published-paper logic: lagged shock, firm FE, year FE, city-specific trend.
reghdfe lnscf c.rain_p99_l1, absorb(firm_id year city_id#c.year) vce(cluster city_id)
est store m1_lag_citytrend
* Strict competing FE: province-year and industry-year.
reghdfe lnscf c.rain_p99_l1, absorb(firm_id prov_year ind_year) vce(cluster city_id)
est store m2_lag_strict
* Year-cluster sensitivity (few year clusters; diagnostic only).
reghdfe lnscf c.rain_p99_l1, absorb(firm_id year city_id#c.year) vce(cluster year)
est store m3_lag_yearcl
* Extensive margin and positive-intensive margin.
reghdfe scf_any c.rain_p99_l1, absorb(firm_id year city_id#c.year) vce(cluster city_id)
est store m4_any_lag
reghdfe lnscf c.rain_p99_l1 if scf_count>0, absorb(firm_id year city_id#c.year) vce(cluster city_id)
est store m5_positive_lag
* Count outcome with PPML is kept out of this bounded pilot: the full
* firm-year-city-trend FE separation route did not converge in the first run.
* The nonnegative count outcome remains an explicitly uncompleted robustness branch.
* Pre-trend/placebo: next-year rain must not explain current disclosure.
reghdfe lnscf c.rain_p99_f1, absorb(firm_id year city_id#c.year) vce(cluster city_id)
est store m7_lead_placebo
* Dynamic distributed lags, no interaction.
reghdfe lnscf c.rain_p99_l1 c.rain_p99_l2 c.rain_p99, absorb(firm_id year city_id#c.year) vce(cluster city_id)
est store m8_dynamic

esttab m1_lag_citytrend m2_lag_strict m3_lag_yearcl m4_any_lag m5_positive_lag m7_lead_placebo m8_dynamic using "`out'/scf_lagged_published_logic_table.csv", replace csv b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01)
esttab m1_lag_citytrend m2_lag_strict m3_lag_yearcl m4_any_lag m5_positive_lag m7_lead_placebo m8_dynamic using "`out'/scf_lagged_published_logic_table.txt", replace b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01) compress nogaps

tempname ph
postfile `ph' str28 model str20 term double b se p N using "`out'/scf_lagged_published_logic_coefficients.dta", replace
foreach m in m1_lag_citytrend m2_lag_strict m3_lag_yearcl m4_any_lag m5_positive_lag m7_lead_placebo m8_dynamic {
    capture estimates restore `m'
    if _rc==0 {
        foreach x in rain_p99_l1 rain_p99_l2 rain_p99 rain_p99_f1 {
            capture scalar bb=_b[`x']
            if _rc==0 {
                scalar ss=_se[`x']
                scalar pp=2*ttail(e(df_r),abs(bb/ss))
                post `ph' ("`m'") ("`x'") (bb) (ss) (pp) (e(N))
            }
        }
    }
}
postclose `ph'
log close
