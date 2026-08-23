version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local nasa "`proj'/02_data/processed/NASA_POWER_城市极端降雨_1981_2025_v2/nasa_city_year_extreme_rain_1981_2025.csv"
local panel "`proj'/../02_data/processed/财险公司城市业务配置面板_v1/city_insurer_allocation_panel_preweather.dta"
local rain "`proj'/02_data/processed/ERA5_Land_城市极端降雨_1981_2024_v4/era5_land_city_year_extreme_rain_1981_2024.csv"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/paper_package.log", text replace
capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local market_controls_dynamic "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
local dynamic_controls "`relation_controls' `market_controls_dynamic' `mix_controls'"
gen byte sample = full_control_sample & !missing(ln_city_share)

* Table 1: baseline outcome, scale outcome, and physical-risk validation.
eststo clear
reghdfe ln_city_share L1_rain_p99 if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T1_share_nocontrol
reghdfe ln_city_share L1_rain_p99 `all_controls' if sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T1_share_control
reghdfe ln_premium L1_rain_p99 `all_controls' if full_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T1_premium_control
reghdfe asinh_claims rain_p99_365d `all_controls' if full_control_sample & !missing(asinh_claims), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T1_claims_current

esttab T1_share_nocontrol T1_share_control T1_premium_control T1_claims_current using "`out'/Table_1_main_results.tex", replace booktabs label ///
    mtitles("城市份额" "城市份额" "公司—城市保费" "当期赔款") ///
    cells("b(star fmt(4)) se(par fmt(4))") ///
    keep(L1_rain_p99 rain_p99_365d) ///
    stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("列(2)至列(4)加入全部冲击前两期关系、城市市场、天气历史和险种结构控制。" "列(1)至列(3)吸收公司×城市、公司×年和省份×年固定效应；标准误按城市和保险公司双向聚类。" "列(4)的当期赔款用于物理风险验证，不是基准控制。")
esttab T1_share_nocontrol T1_share_control T1_premium_control T1_claims_current using "`out'/Table_1_main_results.csv", replace csv ///
    mtitles("ln城市份额" "ln城市份额" "ln公司城市保费" "asinh赔款") cells("b(star fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_rain_p99 rain_p99_365d) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* Table 2: timing, market-boundary, and measurement discrimination.
reghdfe ln_city_share L1_rain_p99 L2_rain_p99 F1_rain_p99 `dynamic_controls' if sample & !missing(L2_rain_p99,F1_rain_p99), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T2_dynamic
preserve
* Rebuild the city-year panel from the raw insurer allocation panel exactly as
* in 87_run_city_market_full_controls.do. This keeps the market-boundary
* estimate identical in the standalone audit and in the paper table.
tempfile weather_market
import delimited using "`rain'", clear varnames(1) encoding(utf-8)
rename insurance_province province
keep province city year rain_p99_365d rain_gt50_grid_aw_365d rain_p95_365d rain_total_mm
isid province city year
egen long city_id_weather = group(province city)
xtset city_id_weather year
gen double L1_p99_market = L1.rain_p99_365d
gen double L1_prec50_market = L1.rain_gt50_grid_aw_365d
gen double L2_p99_market = L2.rain_p99_365d
gen double L2_total_market = L2.rain_total_mm
save `weather_market'
use "`panel'", clear
keep if is_non_city_row == 0 & reported_city_business_record == 1
keep if !missing(province_name, city_name_key, year)
rename province_name province
rename city_name_key city
merge m:1 province city year using `weather_market', keep(match) nogen
keep if city_premium_million_rmb > 0
egen long city_id_market = group(province city)
collapse (sum) city_premium_million_rmb city_claims_paid_million_rmb source_007 source_008 source_009 source_010 source_015 source_016, by(province city year city_id_market L1_p99_market L1_prec50_market L2_p99_market L2_total_market)
isid city_id_market year
gen double ln_city_premium = ln(city_premium_million_rmb)
gen double city_claim_ratio = city_claims_paid_million_rmb / city_premium_million_rmb if city_claims_paid_million_rmb >= 0
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    gen double share_`v' = `v' / city_premium_million_rmb if city_premium_million_rmb > 0
}
xtset city_id_market year
gen double L2_ln_city_premium = ln(L2.city_premium_million_rmb) if L2.city_premium_million_rmb > 0
gen double L2_city_claim_ratio = L2.city_claim_ratio
gen double L2_rain_p99 = L2_p99_market
gen double L2_rain_total = L2_total_market
gen double L1_rain_p99 = L1_p99_market
foreach v in source_007 source_008 source_009 source_010 source_015 source_016 {
    gen double L2_share_`v' = L2.share_`v'
}
egen long py_market = group(province year)
gen byte city_sample = !missing(ln_city_premium,L1_rain_p99,L2_ln_city_premium,L2_city_claim_ratio,L2_rain_p99,L2_rain_total,L2_share_source_007,L2_share_source_008,L2_share_source_009,L2_share_source_010,L2_share_source_015,L2_share_source_016)
reghdfe ln_city_premium L1_rain_p99 L2_ln_city_premium L2_city_claim_ratio L2_rain_p99 L2_rain_total L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016 if city_sample, absorb(city_id_market py_market) vce(cluster city_id_market)
eststo T2_city_total
restore

tempfile nw
import delimited using "`nasa'", clear varnames(1) encoding(utf-8)
keep province city year nasa_p99 nasa_p95
isid province city year
egen long nasa_city = group(province city)
xtset nasa_city year
gen double L1_nasa_p99 = L1.nasa_p99
gen double L1_nasa_p95 = L1.nasa_p95
keep province city year L1_nasa_p99 L1_nasa_p95
save `nw'
use "`src'", clear
merge m:1 province city year using `nw', gen(_merge_nasa)
gen double ln_city_share = ln(city_share) if city_share > 0
local relation_controls "L2_ln_premium L2_rel_claim_ratio"
local market_controls "L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total"
local mix_controls "L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"
local all_controls "`relation_controls' `market_controls' `mix_controls'"
gen byte nasa_sample = full_control_sample & _merge_nasa == 3 & !missing(ln_city_share,L1_nasa_p99)
reghdfe ln_city_share L1_nasa_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T2_nasa_p99
reghdfe ln_city_share L1_nasa_p95 `all_controls' if nasa_sample & !missing(L1_nasa_p95), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T2_nasa_p95
reghdfe ln_city_share L1_rain_p99 L1_nasa_p99 `all_controls' if nasa_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo T2_both_sources

esttab T2_dynamic T2_city_total T2_nasa_p99 T2_nasa_p95 T2_both_sources using "`out'/Table_2_discriminating_tests.tex", replace booktabs label ///
    mtitles("动态份额" "城市总保费" "NASA P99份额" "NASA P95份额" "双天气源份额") ///
    cells("b(star fmt(4)) se(par fmt(4))") ///
    keep(L1_rain_p99 L2_rain_p99 F1_rain_p99 L1_nasa_p99 L1_nasa_p95) ///
    stats(N r2_a, labels("观测值" "调整后 R²") fmt(0 4)) ///
    addnotes("所有控制变量均在冲击之前；没有在任何基准或稳健性回归中加入交乘主效应。" "城市总保费列以城市×年为观察单位、城市和省份×年固定效应、城市聚类。" "NASA POWER/MERRA-2为城市中心点测度；ERA5-Land为城市面内面积加权测度。")
esttab T2_dynamic T2_city_total T2_nasa_p99 T2_nasa_p95 T2_both_sources using "`out'/Table_2_discriminating_tests.csv", replace csv ///
    cells("b(star fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_rain_p99 L2_rain_p99 F1_rain_p99 L1_nasa_p99 L1_nasa_p95) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

* Figure 1: coefficient comparison is generated only from models above.
tempname posth
tempfile coefdata
postfile `posth' str30 measure double b se lo hi using `coefdata', replace
estimates restore T1_share_control
post `posth' ("ERA5-Land P99") (_b[L1_rain_p99]) (_se[L1_rain_p99]) (_b[L1_rain_p99]-1.96*_se[L1_rain_p99]) (_b[L1_rain_p99]+1.96*_se[L1_rain_p99])
estimates restore T2_nasa_p99
post `posth' ("NASA POWER P99") (_b[L1_nasa_p99]) (_se[L1_nasa_p99]) (_b[L1_nasa_p99]-1.96*_se[L1_nasa_p99]) (_b[L1_nasa_p99]+1.96*_se[L1_nasa_p99])
estimates restore T2_nasa_p95
post `posth' ("NASA POWER P95") (_b[L1_nasa_p95]) (_se[L1_nasa_p95]) (_b[L1_nasa_p95]-1.96*_se[L1_nasa_p95]) (_b[L1_nasa_p95]+1.96*_se[L1_nasa_p95])
postclose `posth'
use `coefdata', clear
gen order = _n
label define measurelbl 1 "ERA5-Land P99" 2 "NASA POWER P99" 3 "NASA POWER P95"
label values order measurelbl
sort order
twoway (rcap hi lo order, horizontal lcolor(navy)) (scatter order b, msymbol(D) mcolor(navy)), ///
    xline(0, lcolor(gs8) lpattern(dash)) yscale(reverse) ylabel(1/3, valuelabel angle(0) noticks) ///
    xtitle("对城市内公司保费份额的估计系数（95%置信区间）") ytitle("") ///
    title("图1  极端降雨与财险公司城市市场份额") legend(off) graphregion(color(white)) plotregion(color(white))
graph export "`out'/Figure_1_weather_measurement_coefficients.png", replace width(2200)
graph export "`out'/Figure_1_weather_measurement_coefficients.pdf", replace
save "`out'/Figure_1_weather_measurement_coefficients_data.dta", replace
export delimited using "`out'/Figure_1_weather_measurement_coefficients_data.csv", replace

file open reg using "`out'/paper_package_registry.txt", write replace
file write reg "Table 1 and Table 2 regenerated from 94_build_paper_tables_and_figure.do." _n
file write reg "Primary outcome: ln(company-city premium share within city-year)." _n
file write reg "Primary exposure: ERA5-Land city area-weighted P99 extreme-rain days lagged one year." _n
estimates restore T1_share_control
file write reg "Primary estimate (Table 1 col. 2): beta=" %10.6f (_b[L1_rain_p99]) " se=" %10.6f (_se[L1_rain_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) " N=" %12.0f (e(N)) _n
estimates restore T2_city_total
file write reg "City-market boundary (Table 2 col. 2): beta=" %10.6f (_b[L1_rain_p99]) " se=" %10.6f (_se[L1_rain_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) " N=" %12.0f (e(N)) _n
estimates restore T2_nasa_p99
file write reg "NASA P99 check (Table 2 col. 3): beta=" %10.6f (_b[L1_nasa_p99]) " se=" %10.6f (_se[L1_nasa_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_nasa_p99]/_se[L1_nasa_p99]))) " N=" %12.0f (e(N)) _n
file write reg "QA: raw data immutable; regression inputs are 79_run_long_premium_full_controls.do analysis dataset and 84 NASA comparison panel." _n
file close reg
log close
exit, clear
