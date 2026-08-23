version 19.5
clear all
set more off
set linesize 255
set maxvar 30000

* Candidate-route gate only.  This follows the published insurer post-disaster
* capital-adjustment literature in its outcome, rather than relabeling the
* reinsurance outcome.  It is a direct lagged exposure model with insurer and
* year fixed effects; no interaction belongs in its baseline.

local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/BOM_固定地域组合_极端降雨与资本缓冲候选路线_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/fixed_portfolio_capital_candidate.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear
keep insurer_id city_id year city_premium_million_rmb city_claims_paid_million_rmb ///
    rain_p99_365d L1_rain_p95 assets_million_rmb equity_million_rmb capital_ratio_equity_assets
isid insurer_id city_id year

* Fixed pre-shock underwriting geography: observed 2007 positive city premiums.
tempfile weights weather firm
preserve
    keep if year==2007 & city_premium_million_rmb>0 & !missing(city_premium_million_rmb)
    bys insurer_id: egen double total_base=total(city_premium_million_rmb)
    gen double w2007=city_premium_million_rmb/total_base
    keep insurer_id city_id w2007
    isid insurer_id city_id
    bys insurer_id: egen double wsum=total(w2007)
    assert abs(wsum-1)<1e-10
    drop wsum
    save `weights'
restore
preserve
    keep city_id year rain_p99_365d L1_rain_p95
    bys city_id year: keep if _n==1
    isid city_id year
    save `weather'
restore
use `weights', clear
joinby city_id using `weather'
gen double wp99=w2007*rain_p99_365d
gen double wp95=w2007*L1_rain_p95
collapse (sum) port_p99=wp99 port_p95_lagged=wp95, by(insurer_id year)
isid insurer_id year
xtset insurer_id year
gen double L1_port_p99=L1.port_p99
gen double L2_port_p99=L2.port_p99
gen double F1_port_p99=F1.port_p99
* p95 already is weather lagged one year in the upstream file.
gen double L1_port_p95=port_p95_lagged
tempfile exposure
save `exposure'

use "`src'", clear
keep insurer_id city_id year city_premium_million_rmb city_claims_paid_million_rmb ///
    assets_million_rmb equity_million_rmb capital_ratio_equity_assets
isid insurer_id city_id year
bys insurer_id year: egen double premium=total(city_premium_million_rmb)
bys insurer_id year: egen double claims=total(city_claims_paid_million_rmb)
bys insurer_id year: egen double assets=max(assets_million_rmb)
bys insurer_id year: egen double equity=max(equity_million_rmb)
bys insurer_id year: egen double capital_ratio=max(capital_ratio_equity_assets)
bys insurer_id year: keep if _n==1
isid insurer_id year
gen double claim_ratio=claims/premium if claims>=0 & premium>0
xtset insurer_id year
gen double L2_ln_premium=ln(L2.premium) if L2.premium>0
gen double L2_claim_ratio=L2.claim_ratio
gen double L2_ln_assets=ln(L2.assets) if L2.assets>0
gen double L2_capital_ratio=L2.capital_ratio
merge 1:1 insurer_id year using `exposure', keep(match) nogen

* Capital ratios outside (0,1] indicate a non-comparable accounting record;
* log equity/assets is reported only where both financial entries are positive.
gen byte valid_capital=inrange(capital_ratio,0,1) & !missing(capital_ratio)
gen double ln_equity_assets=ln(equity/assets) if equity>0 & assets>0
local controls "L2_ln_premium L2_claim_ratio L2_ln_assets L2_capital_ratio L2_port_p99"
gen byte main_sample=valid_capital & !missing(L1_port_p99)
foreach x of local controls {
    replace main_sample=0 if missing(`x')
}
gen byte p95_sample=main_sample & !missing(L1_port_p95)
gen byte dynamic_sample=main_sample & !missing(F1_port_p99)

egen byte tag=tag(insurer_id) if main_sample
count if main_sample
local Nmain=r(N)
count if tag
local Gmain=r(N)
quietly summarize year if main_sample
local ymin=r(min)
local ymax=r(max)

eststo clear
reghdfe capital_ratio L1_port_p99 if valid_capital & !missing(L1_port_p99), absorb(insurer_id year) vce(cluster insurer_id)
eststo K1_uncontrolled
reghdfe capital_ratio L1_port_p99 `controls' if main_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo K2_main
reghdfe ln_equity_assets L1_port_p99 `controls' if main_sample & !missing(ln_equity_assets), absorb(insurer_id year) vce(cluster insurer_id)
eststo K3_log_equity_assets
reghdfe capital_ratio L1_port_p95 `controls' if p95_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo K4_p95
reghdfe capital_ratio L1_port_p99 F1_port_p99 `controls' if dynamic_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo K5_future_placebo
reghdfe capital_ratio port_p99 L1_port_p99 L2_port_p99 L2_ln_premium L2_claim_ratio L2_ln_assets L2_capital_ratio if main_sample, absorb(insurer_id year) vce(cluster insurer_id)
eststo K6_dynamic

esttab K1_uncontrolled K2_main K3_log_equity_assets using "`out'/Table_1_capital_candidate_main.csv", replace csv ///
    mtitles("无控制" "资本比率主回归" "权益资产比对数") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") keep(L1_port_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab K4_p95 K5_future_placebo K6_dynamic using "`out'/Table_2_capital_candidate_checks.csv", replace csv ///
    mtitles("P95替代" "未来暴露安慰剂" "当期-滞后动态") ///
    cells("b(fmt(6)) se(par fmt(6)) p(fmt(6))") ///
    keep(port_p99 L1_port_p99 L2_port_p99 L1_port_p95 F1_port_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/result_registry.txt", write replace
file write reg "Candidate question only: after extreme rain in a fixed pre-shock underwriting geography, does an insurer alter its equity/assets capital buffer in the next year?" _n
file write reg "Main model: direct L1 portfolio P99 term; insurer and year FE; insurer-clustered SE; no interaction; t-2 controls predate the shock." _n
file write reg "Main sample N=" %10.0f (`Nmain') " insurers=" %8.0f (`Gmain') " years=" %6.0f (`ymin') "-" %6.0f (`ymax') _n
foreach m in K1_uncontrolled K2_main K3_log_equity_assets K4_p95 K5_future_placebo K6_dynamic {
    estimates restore `m'
    file write reg "`m' N=" %10.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    foreach x in port_p99 L1_port_p99 L2_port_p99 L1_port_p95 F1_port_p99 {
       capture scalar coef=_b[`x']
       if !_rc file write reg " `x' b=" %11.7f (_b[`x']) " se=" %11.7f (_se[`x']) " p=" %9.6f (2*ttail(e(df_r),abs(_b[`x']/_se[`x']))) _n
    }
}
file write reg "Gate: this route advances only if the direct lagged coefficient has an economically coherent direction and survives the non-interaction checks; it must not be selected merely because one transformed outcome is significant." _n
file close reg

log close
exit, clear
