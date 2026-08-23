clear all
set more off
capture noisily which boottest
if _rc {
    ssc install boottest, replace
}
capture noisily which boottest
exit, clear
