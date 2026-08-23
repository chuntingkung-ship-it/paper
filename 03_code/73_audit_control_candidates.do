version 19.5
clear all
set more off
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
use "`proj'/04_outputs/BOM_极端降雨与财险组合平均费率_20260819/premium_rate_baseline_analysis.dta", clear
describe
ds
foreach v of varlist _all {
    capture confirm numeric variable `v'
    if !_rc quietly summarize `v', detail
}
save "`proj'/04_outputs/control_audit_snapshot.dta", replace
exit, clear
