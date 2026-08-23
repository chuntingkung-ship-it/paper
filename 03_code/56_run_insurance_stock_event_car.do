version 19.5
clear all
set more off
set linesize 255

global ROOT "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
global DATA "$ROOT/02_data/processed/全国承保相关极端降雨事件_2008_2019_v1/insurance_return_event_panel_2008_2019.dta"
global MAP  "$ROOT/02_data/processed/全国承保相关极端降雨事件_2008_2019_v1/event_trading_window_map_m5_p5.dta"
global OUT  "$ROOT/04_outputs/BOM_保险股事件研究_20260819"

capture mkdir "$OUT"
capture log close _all
log using "$OUT/insurance_stock_event_car.log", text replace name(car)

use "$DATA", clear
isid symbol date
levelsof symbol if role != "market", local(stocks)

tempname handle
tempfile posted
postfile `handle' str12 symbol str22 security_name str15 role str2 market ///
    double mean_car01 se_car01 p_car01 psign_car01 n_car01 ///
    mean_carm12 se_carm12 p_carm12 psign_carm12 n_carm12 using `posted', replace

foreach s of local stocks {
    use "$DATA", clear
    keep if symbol == "`s'"
    sort date
    local nm = security_name[1]
    local rl = role[1]
    local mk = market[1]

    * Published-event-study market model; corporate-action and IPO-first-day
    * returns remain missing and are excluded automatically.
    quietly regress return_pct market_return_pct if event == 0
    quietly predict double abnormal_return, residuals
    keep symbol market date abnormal_return
    drop if abnormal_return >= .
    joinby market date using "$MAP"

    gen double ar01 = abnormal_return if inrange(relative_trading_day, 0, 1)
    gen double arm12 = abnormal_return if inrange(relative_trading_day, -1, 2)
    collapse (sum) car01=ar01 carm12=arm12 ///
        (count) n01=ar01 nm12=arm12, by(event_id)

    quietly summarize car01 if n01 == 2
    local n1 = r(N)
    local m1 = r(mean)
    local s1 = r(sd) / sqrt(r(N))
    local p1 = 2 * ttail(r(N) - 1, abs(`m1' / `s1'))
    quietly signrank car01 = 0 if n01 == 2
    local ps1 = r(p)

    quietly summarize carm12 if nm12 == 4
    local n2 = r(N)
    local m2 = r(mean)
    local s2 = r(sd) / sqrt(r(N))
    local p2 = 2 * ttail(r(N) - 1, abs(`m2' / `s2'))
    quietly signrank carm12 = 0 if nm12 == 4
    local ps2 = r(p)

    post `handle' ("`s'") ("`nm'") ("`rl'") ("`mk'") ///
        (`m1') (`s1') (`p1') (`ps1') (`n1') ///
        (`m2') (`s2') (`p2') (`ps2') (`n2')
}
postclose `handle'

use `posted', clear
sort role market symbol
format mean_car01 se_car01 mean_carm12 se_carm12 %9.4f
format p_car01 psign_car01 p_carm12 psign_carm12 %8.4f
list, noobs abbreviate(24) separator(0)
export delimited using "$OUT/insurance_stock_event_car_results.csv", replace
save "$OUT/insurance_stock_event_car_results.dta", replace

di as text "=== Locked main security: PICC P&C H (hk02328) ==="
list symbol security_name mean_car01 se_car01 p_car01 psign_car01 ///
    mean_carm12 se_carm12 p_carm12 psign_carm12 n_car01 n_carm12 ///
    if symbol == "hk02328", noobs

log close car
exit, clear
