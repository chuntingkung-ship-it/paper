version 19.5
clear all
set more off
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local out "`proj'/04_outputs/00_replication_environment_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/stata_environment_probe.log", text replace
display as text "Stata environment probe"
display as result "Stata version: " c(stata_version)
foreach cmd in reghdfe esttab ivreg2 boottest {
    capture which `cmd'
    if _rc {
        display as error "MISSING: `cmd' rc=" _rc
    }
    else {
        display as result "AVAILABLE: `cmd' -> `r(fn)'"
    }
}
log close
exit, clear
