version 19.5
clear all
set more off
set linesize 255

local data "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/02_data/processed/全国承保相关极端降雨事件_2008_2019_v1/insurance_return_event_panel_2008_2019.dta"
local out "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_保险股波动率_20260819"
capture mkdir "`out'"

log using "`out'/insurer_volatility_garch.log", text replace

tempfile calendar picc port life

* -----------------------------------------------------------------------------
* Locked HK trading calendar and post-event windows.
* -----------------------------------------------------------------------------
use "`data'", clear
keep if market == "HK"
collapse (max) event placebo_pre1, by(date)
sort date
generate long trade_id = _n
generate byte event5 = 0
generate byte event15 = 0
generate byte placebo5 = 0

quietly levelsof trade_id if event == 1, local(event_ids)
foreach k of local event_ids {
    quietly replace event5 = 1 if inrange(trade_id, `k', `k' + 5)
    quietly replace event15 = 1 if inrange(trade_id, `k', `k' + 15)
}
quietly levelsof trade_id if placebo_pre1 == 1, local(placebo_ids)
foreach k of local placebo_ids {
    quietly replace placebo5 = 1 if inrange(trade_id, `k', `k' + 5)
}

count if event == 1
display as result "Locked HK event days = " r(N)
count if event5
display as result "Trading days covered by Event5 = " r(N)
count if event15
display as result "Trading days covered by Event15 = " r(N)
save `calendar'

* -----------------------------------------------------------------------------
* Main object: PICC Property & Casualty H share.
* -----------------------------------------------------------------------------
use "`data'", clear
keep if symbol == "hk02328"
merge 1:1 date using `calendar', nogen keep(3)
sort trade_id
tsset trade_id
count if event == 1 & !missing(return_pct)
display as result "PICC P&C nonmissing event-day returns = " r(N)
count if corporate_action == 1 & (event5 == 1 | event15 == 1)
display as result "PICC P&C corporate-action rows inside event windows = " r(N)
save `picc'

estimates clear

arch return_pct market_return_pct L.return_pct, arch(1) garch(1) het(event5) vce(robust) difficult iterate(600)
estimates store picc5
display as text "=== PICC EVENT5 COEFFICIENT LEGEND ==="
arch, coeflegend
predict double picc5_h, variance
predict double picc5_e, residuals
generate double picc5_std = picc5_e/sqrt(picc5_h)
generate double picc5_std_sq = picc5_std^2
wntestq picc5_std, lags(10)
wntestq picc5_std_sq, lags(10)

arch return_pct market_return_pct L.return_pct, arch(1) garch(1) het(event15) vce(robust) difficult iterate(600)
estimates store picc15

arch return_pct market_return_pct L.return_pct, arch(1) garch(1) het(event5) vce(robust) distribution(t) difficult iterate(600)
estimates store picc5_t

arch return_pct market_return_pct L.return_pct, arch(1) garch(1) het(placebo5) vce(robust) difficult iterate(600)
estimates store picc_placebo5

* Transparent market-model residual validation.
regress return_pct market_return_pct L.return_pct
predict double picc_abret, residuals
generate double picc_abs_abret = abs(picc_abret)
generate double picc_sq_abret = picc_abret^2
newey picc_abs_abret event5, lag(5) force
estimates store picc_abs_nw
newey picc_sq_abret event5, lag(5) force
estimates store picc_sq_nw

* -----------------------------------------------------------------------------
* Fixed-composition P&C-related H-share portfolio, 2013-2019.
* -----------------------------------------------------------------------------
use "`data'", clear
keep if inlist(symbol, "hk02328", "hk02318", "hk02601", "hk01339")
keep if date >= mdy(1,1,2013)
bysort date: egen byte port_n = total(!missing(return_pct))
bysort date: egen double port_return = mean(return_pct)
bysort date: egen double port_market = mean(market_return_pct)
bysort date: keep if _n == 1
keep if port_n == 4
keep date port_return port_market port_n
merge 1:1 date using `calendar', nogen keep(3)
sort trade_id
tsset trade_id
count if event == 1
display as result "Four-stock portfolio event days, 2013-2019 = " r(N)
save `port'

arch port_return port_market L.port_return, arch(1) garch(1) het(event5) vce(robust) difficult iterate(600)
estimates store port5
arch port_return port_market L.port_return, arch(1) garch(1) het(event15) vce(robust) difficult iterate(600)
estimates store port15

* -----------------------------------------------------------------------------
* Fixed-composition life H-share placebo portfolio, 2013-2019.
* -----------------------------------------------------------------------------
use "`data'", clear
keep if inlist(symbol, "hk02628", "hk01336")
keep if date >= mdy(1,1,2013)
bysort date: egen byte life_n = total(!missing(return_pct))
bysort date: egen double life_return = mean(return_pct)
bysort date: egen double life_market = mean(market_return_pct)
bysort date: keep if _n == 1
keep if life_n == 2
keep date life_return life_market life_n
merge 1:1 date using `calendar', nogen keep(3)
sort trade_id
tsset trade_id
count if event == 1
display as result "Life placebo portfolio event days, 2013-2019 = " r(N)
save `life'

arch life_return life_market L.life_return, arch(1) garch(1) het(event5) vce(robust) difficult iterate(600)
estimates store life5
arch life_return life_market L.life_return, arch(1) garch(1) het(event15) vce(robust) difficult iterate(600)
estimates store life15

* -----------------------------------------------------------------------------
* Tables retain the named variance equations; logs retain full diagnostics.
* -----------------------------------------------------------------------------
esttab picc5 picc15 picc5_t picc_placebo5 port5 port15 life5 life15 using "`out'/insurer_volatility_garch_table.txt", replace ///
    b(%10.5f) se(%10.5f) star(* 0.10 ** 0.05 *** 0.01) stats(N ll aic bic, fmt(%10.0f %10.2f %10.2f %10.2f)) compress nogaps

esttab picc_abs_nw picc_sq_nw using "`out'/insurer_volatility_transparent_validation.txt", replace ///
    b(%10.5f) se(%10.5f) star(* 0.10 ** 0.05 *** 0.01) stats(N r2, fmt(%10.0f %10.4f)) compress nogaps

log close
