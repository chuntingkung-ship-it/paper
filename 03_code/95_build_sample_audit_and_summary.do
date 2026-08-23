version 19.5
clear all
set more off
set linesize 255
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/sample_audit_and_summary.log", text replace
use "`src'", clear

* Stage counts are recorded without converting missing business records into zero.
tempname ph
tempfile stages
postfile `ph' str40 stage long N using `stages', replace
count
post `ph' ("merged insurer-city-year panel") (r(N))
count if city_premium_million_rmb > 0
post `ph' ("positive city premium") (r(N))
count if !missing(L1_rain_p99)
post `ph' ("lagged ERA5 exposure") (r(N))
count if base_sample
post `ph' ("base outcome-exposure sample") (r(N))
count if full_control_sample
post `ph' ("full pre-shock-control sample") (r(N))
count if full_control_sample & !missing(city_share)
post `ph' ("full sample with city share") (r(N))
postclose `ph'
use `stages', clear
export delimited using "`out'/sample_construction_audit.csv", replace

* Write the stage registry before switching datasets; Stata's string matrix
* indexing is deliberately avoided for portability across Stata versions.
local n1 = N[1]
local n2 = N[2]
local n3 = N[3]
local n4 = N[4]
local n5 = N[5]
local n6 = N[6]
local q = char(34)
file open reg using "`out'/sample_audit_registry.json", write replace
file write reg "{" _n
file write reg `"  `q'input`q': `q'`src'`q',"' _n
file write reg `"  `q'sample_rule`q': `q'reported city business records; positive observed premium; no missing-to-zero imputation`q',"' _n
file write reg `"  `q'main_outcome`q': `q'ln company-city premium share within city-year`q',"' _n
file write reg `"  `q'main_exposure`q': `q'ERA5-Land city area-weighted P99 extreme-rain days lagged one year`q',"' _n
file write reg `"  `q'stages`q': ["' _n
file write reg `"    {`q'stage`q': `q'merged insurer-city-year panel`q', `q'N`q': `n1'},"' _n
file write reg `"    {`q'stage`q': `q'positive city premium`q', `q'N`q': `n2'},"' _n
file write reg `"    {`q'stage`q': `q'lagged ERA5 exposure`q', `q'N`q': `n3'},"' _n
file write reg `"    {`q'stage`q': `q'base outcome-exposure sample`q', `q'N`q': `n4'},"' _n
file write reg `"    {`q'stage`q': `q'full pre-shock-control sample`q', `q'N`q': `n5'},"' _n
file write reg `"    {`q'stage`q': `q'full sample with city share`q', `q'N`q': `n6'}"' _n
file write reg "  ]" _n
file write reg "}" _n
file close reg

use "`src'", clear
gen double ln_city_share = ln(city_share) if city_share > 0
gen double ln_city_premium = ln(city_premium_total) if city_premium_total > 0
gen double ln_rate_proxy = ln_premium - ln(city_premium_million_rmb / city_premium_total) if city_premium_million_rmb > 0 & city_premium_total > 0
gen byte summary_sample = full_control_sample & !missing(ln_city_share)

* Descriptive statistics for the exact preferred common-support sample.
tempname sh
tempfile summary
postfile `sh' str32 variable long N double mean sd p25 p50 p75 min max using `summary', replace
local vars "ln_city_share ln_premium ln_city_premium L1_rain_p99 rain_p99_365d asinh_claims city_hhi city_n_insurer"
foreach v of local vars {
    quietly summarize `v' if summary_sample, detail
    post `sh' ("`v'") (r(N)) (r(mean)) (r(sd)) (r(p25)) (r(p50)) (r(p75)) (r(min)) (r(max))
}
postclose `sh'
use `summary', clear
export delimited using "`out'/Table_0_summary_statistics.csv", replace
file open tex using "`out'/Table_0_summary_statistics.tex", write replace
file write tex "\\begin{tabular}{lrrrrrrrr}" _n
file write tex "\\toprule" _n
file write tex "变量 & N & 均值 & 标准差 & P25 & 中位数 & P75 & 最小值 & 最大值 \\\\" _n
file write tex "\\midrule" _n
forvalues i=1/`=_N' {
    local v "`=variable[`i']'"
    local nn : display %9.0f N[`i']
    local mm : display %9.4f mean[`i']
    local ss : display %9.4f sd[`i']
    local p25v : display %9.4f p25[`i']
    local p50v : display %9.4f p50[`i']
    local p75v : display %9.4f p75[`i']
    local mn : display %9.4f min[`i']
    local mx : display %9.4f max[`i']
    file write tex "`v' & `nn' & `mm' & `ss' & `p25v' & `p50v' & `p75v' & `mn' & `mx' \\\\" _n
}
file write tex "\\bottomrule" _n
file write tex "\\end{tabular}" _n
file close tex
log close
exit, clear
