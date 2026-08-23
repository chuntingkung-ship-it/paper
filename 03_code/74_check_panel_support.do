version 19.5
clear all
set more off
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
use "`proj'/04_outputs/BOM_极端降雨与财险组合平均费率_20260819/premium_rate_baseline_analysis.dta", clear
tab year
summarize year n_ic_contract sd_lnrate_ic ln_insured_amount ln_premium ln_premium_rate
sort ic_id year
xtset ic_id year
gen L1_size=L1.ln_insured_amount
gen L2_size=L2.ln_insured_amount
gen L2_rate=L2.ln_premium_rate
gen L2_premium=L2.ln_premium
count if main_sample
count if main_sample & L2_size<.
count if main_sample & L2_size<. & L2_rate<.
count if main_sample & L2_size<. & L2_rate<. & L2_premium<.
exit, clear
