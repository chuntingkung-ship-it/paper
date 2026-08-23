# Pending method-evolution proposal

- Project: `extreme-rain-property-insurer-reinsurance`
- Stage: `analysis`
- Evidence: `/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/BOM_固定地域组合_再保险分出金额_一致性修正_20260820/control_set_audit_registry.txt`
- Status: `pending`

## Observation
With the same 494 company-year observations and two-way fixed effects, removing a pre-outcome control block changes the direct-effect p-value from 0.083 to 0.179; no omission yields 5% significance.

## Consequence
The fully specified pre-outcome control set must remain the formal baseline; control-set deletions are diagnostic only and cannot be selected by statistical significance.

## Proposed rule
Register one theory- and timing-justified pre-outcome control set before estimation; hold the sample fixed when auditing control blocks and never promote an omitted-control column to the main result because its p-value is smaller.

## Scope
Firm panel studies of physical shocks and financial or operational responses.

## Counterexample
A revised estimand or newly verified source may justify a new registered control set, but it must replace the old contract prospectively rather than be chosen after inspecting results.

## Fresh test
On the next panel project, export a common-sample control-block audit alongside the formal all-controls baseline and verify that the manuscript table retains the registered baseline.

Approve only after reviewing the artifact and running the fresh test.
