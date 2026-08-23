version 19.5
clear all
set more off
log using "/private/tmp/inspect_long.log", text replace
use "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta", clear
describe
log close
exit, clear
