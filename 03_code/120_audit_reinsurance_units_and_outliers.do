version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Measurement audit for the corrected company-year reinsurance outcome.
* This is deliberately prior to any additional estimation: a ceded-premium
* intensity outside [0,1] may reveal an Excel-unit, reporting-scope, or merge
* mismatch and cannot be repaired by winsorisation.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local root "/Users/klause/Desktop/科研任务/极端降雨与子公司退出"
local reins "`root'/02_data/raw/保险数据/各保险公司再保险业务统计表/各保险公司再保险业务统计表.xlsx"
local national "`proj'/02_data/processed/INSD_财险Stata中间层_v1/insd_property_national_2008_2023_analysis_candidate_v1.dta"
local analysis "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820/reinsurance_national_denominator_analysis.dta"
local out "`proj'/04_outputs/BOM_固定地域组合_再保险全国保费分母审计_20260820"

capture mkdir "`out'"
capture log close _all
log using "`out'/reinsurance_unit_and_outlier_audit.log", text replace

display as text "=== RAW REINSURANCE WORKBOOK: FIRST TEN ROWS (NO HEADER ASSUMPTION) ==="
import excel using "`reins'", clear allstring cellrange(A1:Z10)
list, noobs clean abbreviate(32)

display as text "=== RAW REINSURANCE WORKBOOK: IMPORTED FIELD STRUCTURE ==="
import excel using "`reins'", firstrow clear
describe, fullnames
lookfor 单位 unit 币种
capture confirm variable 单位
if !_rc {
    tab 单位, missing
    list 年份 保险公司代码 保险公司名称 单位 J in 1/30, noobs clean abbreviate(32)
}
else display as error "No imported variable named 单位. The workbook's unit must be read from its title/metadata above."

display as text "=== NATIONAL PROPERTY-PREMIUM DATASET: STRUCTURE AND VALUE LABELS ==="
use "`national'", clear
describe, fullnames
lookfor unit 单位 premium 保费 原保费
tab unit, missing
codebook premium_total_mn
summarize premium_total_mn, detail
duplicates report insurer_code year
preserve
    keep insurer_code year insurer_name unit premium_total_mn
    isid insurer_code year
    rename insurer_name national_insurer_name
    rename unit national_unit
    rename premium_total_mn raw_national_premium_mn
    tempfile national_trace
    save `national_trace'
restore

display as text "=== MERGED ANALYSIS SAMPLE: OUTSIDE-UNIT OUTLIERS ==="
use "`analysis'", clear
isid insurer_id year
count if main_sample
display as result "Main-estimation observations=" r(N)
count if main_sample & ceded_ratio_outside_unit
display as result "Outside-[0,1] ratios in main sample=" r(N)
summarize nonmandatory_ceded_premium_mn national_premium_million_rmb nonmandatory_ceded_intensity if main_sample, detail

preserve
    keep if main_sample & ceded_ratio_outside_unit
    gsort -nonmandatory_ceded_intensity insurer_code year
    list insurer_id insurer_code year nonmandatory_ceded_premium_mn national_premium_million_rmb nonmandatory_ceded_intensity reins_merge, noobs clean abbreviate(24)
    export delimited using "`out'/Table_A1_outside_unit_ratio_observations.csv", replace
restore

* Trace the outliers back to the raw reporting table.  The merge uses code and
* year only, so a match must be one-to-one and the raw numerator must coincide.
preserve
    keep if main_sample & ceded_ratio_outside_unit
    keep insurer_code year nonmandatory_ceded_premium_mn national_premium_million_rmb nonmandatory_ceded_intensity
    tempfile outliers
    save `outliers'
restore

import excel using "`reins'", firstrow clear
rename 年份 year_s
rename 保险公司代码 insurer_code
rename J raw_nonmandatory_ceded_premium
rename N raw_contract_ceded_premium
rename R raw_facultative_ceded_premium
rename 分保费收入 raw_nonmandatory_assumed_premium
destring year_s raw_nonmandatory_ceded_premium, replace force
destring raw_contract_ceded_premium raw_facultative_ceded_premium raw_nonmandatory_assumed_premium, replace force
rename year_s year
keep insurer_code year 保险公司名称 raw_nonmandatory_ceded_premium raw_contract_ceded_premium raw_facultative_ceded_premium raw_nonmandatory_assumed_premium
drop if missing(insurer_code, year)
duplicates tag insurer_code year, gen(raw_duplicate)
gen double raw_component_sum_all=raw_contract_ceded_premium+raw_facultative_ceded_premium if !missing(raw_contract_ceded_premium,raw_facultative_ceded_premium)
gen double raw_component_gap_all=raw_nonmandatory_ceded_premium-raw_component_sum_all if !missing(raw_component_sum_all)
gen byte raw_component_mismatch=abs(raw_component_gap_all)>0.01 if !missing(raw_component_gap_all)
count if raw_component_mismatch
display as result "All raw rows where 2.1 differs from 2.4.1 + 2.5.1 by >0.01=" r(N)
preserve
    keep if raw_component_mismatch
    gen double raw_component_abs_gap=abs(raw_component_gap_all)
    gsort -raw_component_abs_gap
    list insurer_code 保险公司名称 year raw_nonmandatory_ceded_premium raw_contract_ceded_premium raw_facultative_ceded_premium raw_component_gap_all, noobs clean abbreviate(30)
    export delimited using "`out'/Table_A3_nonmandatory_component_mismatches.csv", replace
restore
merge m:1 insurer_code year using `outliers', keep(match) nogen
merge m:1 insurer_code year using `national_trace', keep(match) nogen
gen double raw_component_sum=raw_contract_ceded_premium+raw_facultative_ceded_premium if !missing(raw_contract_ceded_premium,raw_facultative_ceded_premium)
gen double raw_component_gap=raw_nonmandatory_ceded_premium-raw_component_sum if !missing(raw_component_sum)
gen double raw_component_gap_share=raw_component_gap/raw_nonmandatory_ceded_premium if raw_nonmandatory_ceded_premium!=0 & !missing(raw_component_gap)
gen double gross_direct_assumed_mn=raw_national_premium_mn+raw_nonmandatory_assumed_premium if raw_national_premium_mn>0 & raw_nonmandatory_assumed_premium>=0
gen double ceded_to_gross_da=raw_nonmandatory_ceded_premium/gross_direct_assumed_mn if gross_direct_assumed_mn>0
gsort -nonmandatory_ceded_intensity insurer_code year
display as text "=== RAW-NUMERATOR TRACE FOR OUTLIERS ==="
list insurer_code 保险公司名称 national_insurer_name year national_unit raw_nonmandatory_ceded_premium raw_contract_ceded_premium raw_facultative_ceded_premium raw_nonmandatory_assumed_premium raw_component_gap raw_duplicate raw_national_premium_mn gross_direct_assumed_mn ceded_to_gross_da nonmandatory_ceded_intensity, noobs clean abbreviate(30)
export delimited using "`out'/Table_A2_outlier_raw_numerator_trace.csv", replace

file open memo using "`out'/unit_outlier_audit_registry.txt", write replace
file write memo "Purpose: audit the measurement validity of non-mandatory ceded premium / national property premium before interpretation." _n
file write memo "Raw reinsurance workbook: `reins'" _n
file write memo "National-premium dataset: `national'" _n
use "`analysis'", clear
quietly count if main_sample
file write memo "Main estimation observations=" %12.0f (r(N)) _n
quietly count if main_sample & ceded_ratio_outside_unit
file write memo "Outside-[0,1] ratios=" %12.0f (r(N)) _n
quietly summarize nonmandatory_ceded_intensity if main_sample, detail
file write memo "Ratio p99=" %12.6f (r(p99)) " max=" %12.6f (r(max)) _n
file write memo "Decision rule: no bounded-ratio estimator or substantive ceded-intensity claim is admissible until the raw workbook unit and reporting scope are reconciled with the national-premium denominator." _n
file close memo

log close
exit, clear
