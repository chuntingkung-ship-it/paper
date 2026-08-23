version 19.5
clear all
set more off
set linesize 255

global ROOT "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
global DATA "$ROOT/02_data/processed/全国承保相关极端降雨事件_2008_2019_v1/insurance_return_event_panel_2008_2019.dta"
global OUT  "$ROOT/04_outputs/BOM_保险股事件研究_20260819"

capture mkdir "$OUT"
capture log close _all
log using "$OUT/insurance_stock_event_baseline.log", text replace name(main)

use "$DATA", clear
format date %tdCCYY-NN-DD
isid symbol date
assert inrange(event, 0, 1)
assert inrange(placebo_pre1, 0, 1)
bysort symbol (date): gen byte first_security_day = (_n == 1)
assert corporate_action == 1 | first_security_day == 1 if return_pct >= . & role != "market"
assert market_return_pct < . if role != "market"

di as text "=== Sample and event audit ==="
tab symbol role
tab market event
summ return_pct market_return_pct

tempname handle
tempfile posted
postfile `handle' str12 symbol str22 security_name str15 role str2 market ///
    double b_event se_event p_event b_placebo se_placebo p_placebo ///
    ar_event_mean ar_event_se ar_event_p n_total n_events using `posted', replace

levelsof symbol if role != "market", local(stocks)
foreach s of local stocks {
    preserve
        keep if symbol == "`s'"
        sort date
        gen long trading_day = _n
        tsset trading_day

        quietly count if event == 1 & return_pct < . & market_return_pct < .
        local ne = r(N)
        quietly count if return_pct < . & market_return_pct < .
        local nt = r(N)
        local nm = security_name[1]
        local rl = role[1]
        local mk = market[1]

        quietly newey return_pct market_return_pct event, lag(5) force
        local be = _b[event]
        local see = _se[event]
        local pe = 2 * ttail(e(df_r), abs(`be' / `see'))

        quietly newey return_pct market_return_pct placebo_pre1, lag(5) force
        local bp = _b[placebo_pre1]
        local sep = _se[placebo_pre1]
        local pp = 2 * ttail(e(df_r), abs(`bp' / `sep'))

        quietly regress return_pct market_return_pct if event == 0
        quietly predict double abnormal_return, residuals
        quietly summarize abnormal_return if event == 1
        local arm = r(mean)
        local arse = r(sd) / sqrt(r(N))
        local arp = 2 * ttail(r(N) - 1, abs(`arm' / `arse'))

        post `handle' ("`s'") ("`nm'") ("`rl'") ("`mk'") ///
            (`be') (`see') (`pe') (`bp') (`sep') (`pp') ///
            (`arm') (`arse') (`arp') (`nt') (`ne')
    restore
}
postclose `handle'

use `posted', clear
sort role market symbol
format b_event se_event b_placebo se_placebo ar_event_mean ar_event_se %9.4f
format p_event p_placebo ar_event_p %8.4f
list, noobs abbreviate(24) separator(0)
export delimited using "$OUT/insurance_stock_event_baseline_results.csv", replace
save "$OUT/insurance_stock_event_baseline_results.dta", replace

di as text "=== Locked main security: PICC P&C H (hk02328) ==="
list symbol security_name b_event se_event p_event ar_event_mean ar_event_p ///
    b_placebo p_placebo n_events if symbol == "hk02328", noobs

log close main
exit, clear
