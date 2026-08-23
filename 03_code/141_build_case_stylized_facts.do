version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Descriptive case evidence only. Raw and processed inputs are never overwritten.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/case_stylized_facts.log", text replace

use "`src'", clear
isid ic_id year
xtset ic_id year

* Use the same ex ante insurer asset construction as the registered heterogeneity test.
preserve
bys insurer_id year: egen double insurer_assets = max(assets_million_rmb)
keep insurer_id year insurer_assets
bys insurer_id year: keep if _n == 1
isid insurer_id year
xtset insurer_id year
gen double L2_ln_assets = ln(L2.insurer_assets) if L2.insurer_assets > 0
keep insurer_id year L2_ln_assets
tempfile assets
save `assets'
restore
merge m:1 insurer_id year using `assets', assert(match) nogen
xtset ic_id year

gen double ln_city_share = ln(city_share) if city_share > 0
gen double L1_ln_city_share = L1.ln_city_share
gen double d_ln_city_share = ln_city_share - L1_ln_city_share if !missing(ln_city_share,L1_ln_city_share)
quietly summarize L2_ln_assets if full_control_sample & !missing(L1_rain_p99,d_ln_city_share), detail
scalar asset_median = r(p50)
gen byte high_assets = L2_ln_assets >= asset_median if !missing(L2_ln_assets)
label define rainbin 1 "0–1天" 2 "2天" 3 "3天" 4 "4天及以上"

* Figure A: one city-year observation, current rain and city claim ratio.
preserve
keep if !missing(city_id,year,rain_p99_365d,city_claim_ratio)
bys city_id year: keep if _n == 1
gen byte rain_bin = cond(rain_p99_365d<=1,1,cond(rain_p99_365d==2,2,cond(rain_p99_365d==3,3,4)))
collapse (mean) mean_claim_ratio=city_claim_ratio (sd) sd_claim_ratio=city_claim_ratio (count) n_city=city_id, by(rain_bin)
gen double se_claim_ratio = sd_claim_ratio/sqrt(n_city)
gen double lo_claim_ratio = mean_claim_ratio - 1.96*se_claim_ratio
gen double hi_claim_ratio = mean_claim_ratio + 1.96*se_claim_ratio
gen str1 panel = "A"
gen str40 fact = "当年城市赔款率（描述性分组均值）"
save "`out'/case_panel_a.dta", replace
export delimited using "`out'/case_panel_a.csv", replace
twoway (rcap hi_claim_ratio lo_claim_ratio rain_bin, lcolor(navy)) (connected mean_claim_ratio rain_bin, lcolor(navy) mcolor(navy) msymbol(O)), xscale(range(.85 4.15)) xlabel(1 "0–1天" 2 "2天" 3 "3天" 4 "4天及以上", labsize(small)) xtitle("城市当年极端降雨日数分组", size(small)) yscale(range(.54 .58)) ylabel(.54(.01).58, format(%4.2f) labsize(small)) ytitle("城市赔款率", size(small)) note("注：按城市—年份去重；图示为描述性统计，不是控制回归或因果效应。", size(vsmall)) legend(off) graphregion(color(white) margin(medium)) plotregion(color(white) margin(small))
graph export "`out'/Figure_A_case_city_claim_ratio.png", replace width(2400)
graph export "`out'/Figure_A_case_city_claim_ratio.pdf", replace
restore

* Figure B: raw next-year within-city share change by prior rain and asset buffer.
preserve
keep if full_control_sample & !missing(city_id,year,L1_rain_p99,d_ln_city_share,high_assets)
gen byte rain_bin = cond(L1_rain_p99<=1,1,cond(L1_rain_p99==2,2,cond(L1_rain_p99==3,3,4)))
collapse (mean) mean_change=d_ln_city_share (sd) sd_change=d_ln_city_share (count) n_obs=d_ln_city_share, by(rain_bin high_assets)
gen double se_change = sd_change/sqrt(n_obs)
gen double lo_change = mean_change - 1.96*se_change
gen double hi_change = mean_change + 1.96*se_change
gen str1 panel = "B"
gen str40 fact = "下一年度城市内保费份额变化（原始均值）"
save "`out'/case_panel_b.dta", replace
export delimited using "`out'/case_panel_b.csv", replace
twoway (connected mean_change rain_bin if high_assets==0, lcolor(maroon) mcolor(maroon) msymbol(O)) (connected mean_change rain_bin if high_assets==1, lcolor(navy) mcolor(navy) msymbol(D)), xscale(range(.85 4.15)) xlabel(1 "0–1天" 2 "2天" 3 "3天" 4 "4天及以上", labsize(small)) xtitle("上一年度极端降雨日数分组", size(small)) ytitle("下一年度 ln城市内份额变化", size(small)) yscale(range(-.085 .01)) ylabel(-.08 "-0.08" -.06 "-0.06" -.04 "-0.04" -.02 "-0.02" 0 "0.00", labsize(small)) yline(0, lcolor(gs10) lpattern(dash)) note("注：原始分组均值；低/高资产缓冲按共同支持样本中位数划分，不是异质性回归。", size(vsmall)) legend(order(1 "低资产缓冲" 2 "高资产缓冲") pos(6) rows(1) size(small) region(lstyle(none))) graphregion(color(white) margin(medium)) plotregion(color(white) margin(small))
graph export "`out'/Figure_B_case_share_change_by_assets.png", replace width(2400)
graph export "`out'/Figure_B_case_share_change_by_assets.pdf", replace
restore

* Table: one file for the two descriptive panels, with explicit non-causal role.
use "`out'/case_panel_a.dta", clear
gen str24 grouping = "当年降雨日数"
gen byte high_assets = .
gen double mean_change = .
gen double lo_change = .
gen double hi_change = .
gen long n = n_city
keep panel grouping rain_bin high_assets mean_claim_ratio lo_claim_ratio hi_claim_ratio mean_change lo_change hi_change n fact
tempfile case_a
save `case_a'
use "`out'/case_panel_b.dta", clear
gen str24 grouping = "上一年度降雨日数×资产缓冲"
gen double mean_claim_ratio = .
gen double lo_claim_ratio = .
gen double hi_claim_ratio = .
gen long n = n_obs
keep panel grouping rain_bin high_assets mean_claim_ratio lo_claim_ratio hi_claim_ratio mean_change lo_change hi_change n fact
append using `case_a'
sort panel rain_bin high_assets
export delimited using "`out'/Table_case_stylized_facts.csv", replace
save "`out'/Table_case_stylized_facts.dta", replace

file open reg using "`out'/case_stylized_facts_registry.txt", write replace
file write reg "Generated by 141_build_case_stylized_facts.do on 2026-08-20." _n
file write reg "Figure A: city-year descriptive claim ratio by current rain bins; no regression." _n
file write reg "Figure B: raw next-year share change by L1 rain bins and L2 asset median split; no regression." _n
file write reg "Intervals are descriptive 95% intervals and are not causal estimates." _n
file write reg "Input: long_premium_full_controls_analysis.dta; no input file modified." _n
file close reg
log close
exit, clear
