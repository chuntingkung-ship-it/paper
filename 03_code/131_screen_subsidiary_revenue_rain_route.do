version 19.5
clear all
set more off
set linesize 255

* Route diagnostic, not a paper result: actual operating-location exposure.
* The sample excludes any parent-subsidiary-year group whose multiplicity is not one;
* no duplicate record is collapsed, and no absent accounting value is treated as zero.
local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/1522 2023-2012上市公司企业子公司地理位置及加班数据/2012～2023年上市公司子公司基本信息.dta"
local weather "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_子公司实际经营地极端降雨_路线筛选_20260820"
capture mkdir "`out'"
log using "`out'/screen.log", text replace

tempfile wx
import delimited using "`weather'", varnames(1) encoding(UTF-8) clear
capture rename insurance_province province
capture rename Rain_p99_365d rain_p99
capture rename Rain_p95_365d rain_p95
capture rename rain_p99_365d rain_p99
capture rename rain_p95_365d rain_p95
isid province city year
keep province city year rain_p99 rain_p95
save `wx'

use "`raw'", clear
keep zgsid 证券代码 年份 子公司名称 总资产 营业收入 净利润 直接持股 省 市
rename 证券代码 parent_code
rename 年份 year
rename 子公司名称 subsidiary_name
rename 总资产 subsidiary_assets
rename 营业收入 subsidiary_revenue
rename 净利润 subsidiary_net_income
rename 直接持股 direct_holding
rename 省 province
rename 市 city

bysort parent_code subsidiary_name year: gen long parent_sub_year_multiplicity = _N
keep if parent_sub_year_multiplicity == 1
isid parent_code subsidiary_name year

merge m:1 province city year using `wx'
tab _merge, missing
keep if _merge == 3
drop _merge
drop if missing(subsidiary_revenue)

egen subsidiary_id = group(parent_code subsidiary_name)
egen parent_id = group(parent_code)
egen city_id = group(province city)
egen parent_year = group(parent_id year)
egen province_year = group(province year)
isid subsidiary_id year
xtset subsidiary_id year
gen asinh_revenue = asinh(subsidiary_revenue)
gen asinh_net_income = asinh(subsidiary_net_income) if !missing(subsidiary_net_income)
gen asinh_assets = asinh(subsidiary_assets) if !missing(subsidiary_assets)
gen l_asinh_assets = L.asinh_assets
gen l_direct_holding = L.direct_holding

count
local n_outcome = r(N)
count if !missing(l_asinh_assets, l_direct_holding)
local n_main = r(N)
count if !missing(asinh_net_income, l_asinh_assets, l_direct_holding)
local n_income = r(N)
count if !missing(l_asinh_assets, l_direct_holding, rain_p95)
local n_p95 = r(N)
display as result "Unique-key, weather-matched, observed-revenue rows = `n_outcome'"
display as result "Pre-shock-control common support (revenue) = `n_main'"
display as result "Pre-shock-control common support (net income) = `n_income'"
display as result "P95 common support = `n_p95'"

* Direct-effect route screen. Parent-year FE absorb all time-varying parent conditions;
* lagged subsidiary assets and ownership are the pre-shock local controls.
reghdfe asinh_revenue c.rain_p99 c.l_asinh_assets c.l_direct_holding if !missing(l_asinh_assets, l_direct_holding), absorb(subsidiary_id parent_year province_year) vce(cluster city_id parent_id)
est store revenue_p99
reghdfe asinh_revenue c.rain_p95 c.l_asinh_assets c.l_direct_holding if !missing(l_asinh_assets, l_direct_holding), absorb(subsidiary_id parent_year province_year) vce(cluster city_id parent_id)
est store revenue_p95
reghdfe asinh_net_income c.rain_p99 c.l_asinh_assets c.l_direct_holding if !missing(asinh_net_income, l_asinh_assets, l_direct_holding), absorb(subsidiary_id parent_year province_year) vce(cluster city_id parent_id)
est store income_p99

esttab revenue_p99 revenue_p95 income_p99 using "`out'/screen_table.csv", replace csv b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01)
esttab revenue_p99 revenue_p95 income_p99 using "`out'/screen_table.txt", replace b(%9.5f) se(%9.5f) stats(N r2_a, fmt(%9.0f %9.4f)) star(* 0.10 ** 0.05 *** 0.01) compress nogaps

tempname ph
postfile `ph' str24 model str16 exposure double b se p N using "`out'/screen_registry.dta", replace
foreach m in revenue_p99 revenue_p95 income_p99 {
    estimates restore `m'
    foreach x in rain_p99 rain_p95 {
        capture scalar bb = _b[`x']
        if !_rc {
            scalar ss = _se[`x']
            scalar pp = 2*ttail(e(df_r), abs(bb/ss))
            post `ph' ("`m'") ("`x'") (bb) (ss) (pp) (e(N))
        }
    }
}
postclose `ph'
use "`out'/screen_registry.dta", clear
export delimited using "`out'/screen_registry.csv", replace

log close
