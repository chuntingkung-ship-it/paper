version 19.5
log using "/tmp/check_iv.log", text replace
capture which ivreghdfe
display "ivreghdfe_rc=" _rc
which ivreghdfe
capture which ivreg2
display "ivreg2_rc=" _rc
capture which ranktest
display "ranktest_rc=" _rc
exit, clear
