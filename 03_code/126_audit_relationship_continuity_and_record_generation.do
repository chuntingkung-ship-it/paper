version 19.5
clear all
set more off
set linesize 255

* Purpose: audit whether the long company-city premium/share associations are
* driven by discontinuous reported records. This is a design diagnostic, not
* a search for a preferred main result. It keeps the full pre-shock controls,
* FE, and two-way clustering used in the long-panel specification wherever
* the outcome is at the company-city level.
local proj "/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配"
local src "`proj'/04_outputs/BOM_长期主回归_预定控制_2005_2024/long_premium_full_controls_analysis.dta"
local out "`proj'/04_outputs/BOM_关系连续性与记录生成审计_20260820"
capture mkdir "`out'"
capture log close _all
log using "`out'/continuity_and_record_generation.log", text replace

capture which reghdfe
if _rc exit 499
capture which esttab
if _rc exit 499

use "`src'", clear
isid insurer_code province city year
xtset ic_id year

* Exact adjacent-year evidence. A reported record is not treated as a zero
* when it is absent; transition regressions below are labelled as reporting/
* business-record diagnostics rather than entry or exit estimates.
gen double L1_ln_premium_audit = L1.ln_premium
gen double F1_ln_premium_audit = F1.ln_premium
gen byte contiguous_3yr = full_control_sample & !missing(L2_ln_premium, L1_ln_premium_audit, ln_premium)
gen byte contiguous_4yr = contiguous_3yr & !missing(F1_ln_premium_audit)
gen byte current_after_gap = full_control_sample & missing(L1_ln_premium_audit) & year > 2005
gen byte next_record_missing = full_control_sample & missing(F1_ln_premium_audit) & year < 2024

gen double D_ln_premium_audit = D.ln_premium
gen double ln_city_share_audit = ln(city_share) if city_share > 0
gen double D_ln_city_share_audit = D.ln_city_share_audit

local controls "L2_ln_premium L2_rel_claim_ratio L2_ln_city_premium L2_city_hhi L2_ln_city_n_insurer L2_city_claim_ratio L2_rain_p99 L2_rain_total L2_share_source_007 L2_share_source_008 L2_share_source_009 L2_share_source_010 L2_share_source_015 L2_share_source_016"

display as text "=== CONTINUITY AUDIT GATES ==="
count if full_control_sample
display as result "Full-control observations = " r(N)
count if contiguous_3yr
display as result "Observed in t-2, t-1 and t = " r(N)
count if contiguous_4yr
display as result "Observed in t-2 through t+1 = " r(N)
count if current_after_gap
display as result "Current observed record after a missing t-1 record = " r(N)
count if next_record_missing
display as result "Current observed record without an observed t+1 record = " r(N)

eststo clear
* Exact replication anchor.
reghdfe ln_premium L1_rain_p99 `controls' if full_control_sample, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo P1_all_records
* Main selection diagnostic: existing relationship is observed in consecutive
* years before the current outcome.
reghdfe ln_premium L1_rain_p99 `controls' if contiguous_3yr, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo P2_contiguous3
* Post-outcome survival condition is deliberately only a diagnostic; it is
* not admissible as a main-specification restriction.
reghdfe ln_premium L1_rain_p99 `controls' if contiguous_4yr, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo P3_contiguous4
* Growth outcome: a transparent alternative estimand for continuously
* reported relations. Pair FE difference out; outcome-year firm/province FE
* and the same pre-shock control vector remain.
reghdfe D_ln_premium_audit L1_rain_p99 `controls' if contiguous_3yr & !missing(D_ln_premium_audit), absorb(iy_id py_id) vce(cluster city_id insurer_id)
eststo P4_growth_contiguous3
* Share outcome is carried solely to test whether the prior share result has
* the same record-continuity sensitivity.
reghdfe ln_city_share_audit L1_rain_p99 `controls' if contiguous_3yr & !missing(ln_city_share_audit), absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo P5_share_contiguous3

* Record-transition diagnostics. They do not estimate legal entry or exit:
* absence can reflect reporting, aggregation, or a genuine business change.
reghdfe current_after_gap L1_rain_p99 `controls' if full_control_sample & year > 2007, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R1_current_after_gap
reghdfe next_record_missing L1_rain_p99 `controls' if full_control_sample & year < 2024, absorb(ic_id iy_id py_id) vce(cluster city_id insurer_id)
eststo R2_next_record_missing

* City-level reported-firm-count diagnostic; no company-city controls are
* used after collapse because they are not well-defined city covariates.
preserve
    keep city_id province year city_n_insurer L1_rain_p99 L2_ln_city_premium L2_city_hhi L2_city_claim_ratio L2_rain_p99 L2_rain_total
    bys city_id year: keep if _n == 1
    isid city_id year
    gen double ln_reported_insurers = ln(city_n_insurer) if city_n_insurer > 0
    egen long py_id_city = group(province year)
    reghdfe ln_reported_insurers L1_rain_p99 L2_ln_city_premium L2_city_hhi L2_city_claim_ratio L2_rain_p99 L2_rain_total if !missing(ln_reported_insurers,L1_rain_p99,L2_ln_city_premium,L2_city_hhi,L2_city_claim_ratio,L2_rain_p99,L2_rain_total), absorb(city_id py_id_city) vce(cluster city_id)
    eststo R3_reported_insurer_count
restore

esttab P1_all_records P2_contiguous3 P3_contiguous4 P4_growth_contiguous3 P5_share_contiguous3 using "`out'/Table_A_continuity_outcomes.csv", replace csv ///
    cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(L1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))
esttab R1_current_after_gap R2_next_record_missing R3_reported_insurer_count using "`out'/Table_B_record_generation_diagnostics.csv", replace csv ///
    cells("b(fmt(6)) se(fmt(6)) p(fmt(6))") keep(L1_rain_p99) stats(N r2_a, labels("Observations" "Adjusted R-squared"))

file open reg using "`out'/continuity_registry.txt", write replace
file write reg "Purpose: record-continuity and record-generation audit; no result is promoted to a main regression here." _n
file write reg "Company-city controls: full t-2 pre-shock set; FE=company-city, company-year, province-year; SE=city+insurer." _n
file write reg "Adjacent-year status treats no observed record as missing, never as a zero outcome." _n
foreach m in P1_all_records P2_contiguous3 P3_contiguous4 P4_growth_contiguous3 P5_share_contiguous3 R1_current_after_gap R2_next_record_missing R3_reported_insurer_count {
    estimates restore `m'
    file write reg "`m' N=" %12.0f (e(N)) " r2a=" %10.6f (e(r2_a)) _n
    capture scalar bb = _b[L1_rain_p99]
    if !_rc file write reg "  L1_rain_p99 b=" %12.8f (_b[L1_rain_p99]) " se=" %12.8f (_se[L1_rain_p99]) " p=" %10.6f (2*ttail(e(df_r),abs(_b[L1_rain_p99]/_se[L1_rain_p99]))) _n
}
file close reg

save "`out'/continuity_audit_analysis.dta", replace
log close
exit, clear
