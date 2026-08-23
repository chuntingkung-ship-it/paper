version 19.5
clear all
set more off

local raw "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/02_data/raw/上市公司供应链金融指数Stata计算代码2000-2025年/上市公司供应链金融指数Stata计算代码2000-2025年"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_供应链金融指标审计_20260819"
capture mkdir "`out'"

log using "`out'/supply_chain_finance_index_audit.log", text replace

use "`raw'/供应链金融指数（已缩尾已剔除金融STPT）.dta", clear

display as text "=== DATASET DESCRIPTION ==="
describe
display as text "=== KEY UNIQUENESS ==="
isid stkcd year

display as text "=== SAMPLE COVERAGE ==="
summarize year, detail
tabulate year, missing
count
local N = r(N)
quietly levelsof stkcd, local(firms)
display as result "Rows = `N'"
egen firm_tag = tag(stkcd)
count if firm_tag
display as result "Unique firms = " r(N)
egen city_tag = tag(所属城市 所属省份)
count if city_tag & !missing(所属城市)
display as result "Unique province-city labels = " r(N)

display as text "=== INDEX DISTRIBUTION ==="
summarize 供应链金融指数 供应链金融关键词词频, detail
count if missing(供应链金融指数)
display as result "Missing index = " r(N)
count if 供应链金融关键词词频 == 0
display as result "Zero keyword count = " r(N) " / `N' = " %6.3f r(N)/`N'
tabulate year if 供应链金融关键词词频 > 0, missing

display as text "=== CITY FIELD COMPLETENESS ==="
foreach v in 所属省份 所属城市 所属省份代码 所属城市代码 行业代码 行业名称 {
    count if missing(`v')
    display as result "Missing `v' = " r(N)
}

display as text "=== FINANCIAL/ST/PT EXCLUSION AUDIT ==="
count if substr(行业代码,1,1)=="J"
display as result "Financial-industry rows remaining = " r(N)
count if regexm(证券简称,"ST|PT")
display as result "ST/PT string rows remaining = " r(N)

display as text "=== WITHIN-FIRM VARIATION ==="
bysort stkcd: egen sd_scf = sd(供应链金融指数)
egen firm_sd_tag = tag(stkcd)
summarize sd_scf if firm_sd_tag, detail
count if firm_sd_tag & sd_scf == 0
display as result "Firms with zero within-firm variation = " r(N)

preserve
generate byte scf_positive = 供应链金融关键词词频 > 0 if !missing(供应链金融关键词词频)
collapse (count) n_obs=供应链金融指数 (mean) mean_scf=供应链金融指数 share_positive=scf_positive, by(year)
save "`out'/supply_chain_finance_year_audit.dta", replace
restore

log close
