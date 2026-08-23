version 19.5
clear all
set more off
capture log close _all
log using "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_报案到达率PPML_20260819/install_ppmlhdfe.log", text replace
ssc install ppmlhdfe, replace
which ppmlhdfe
ppmlhdfe, version
log close
exit, clear
