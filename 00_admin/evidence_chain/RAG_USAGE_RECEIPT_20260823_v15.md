# RAG_USAGE_RECEIPT

- Task: `manuscript_review` + `result_presentation` + `empirical_table` + `title_design`
- Review mode: substantive (not submission hardening)
- Scope/language: full manuscript / Chinese writing with English evidence-only pool
- Preflight: PASS
- Preflight details: Schema-23 corpus and Chroma are synchronized (`corpus_records=944532`, `collection_count=944532`, `missing_ids=0`); the project full-paper citation refresh is `DRAFT_ALLOWED`; target map and synthesis were completed from the current manuscript and inspected local MinerU evidence. The 2026-08-23 manuscript-review wrapper additionally produced diagnostic packs with coverage warnings, which are recorded as a workflow limitation rather than silently treated as evidence. A project-local evidence gate, rather than the wrapper's incomplete generic template, licenses this bounded editorial revision.
- Target manuscript map: `/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/00_admin/evidence_chain/TARGET_MANUSCRIPT_MAP_20260823_v15.md`
- Authority synthesis: `/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/00_admin/evidence_chain/AUTHORITY_PAPER_SYNTHESIS_20260823_v15.md`
- Preflight summary: `/Users/klause/Library/Application Support/mineru_workflow/outputs/agent_preflight/manuscript_review_20260823_143803_summary.md` (dry-run diagnostic) and latest substantive run output under the same directory when complete.
- Evidence packs actually read: project `05_manuscript/00_evidence_ledger.md`; project `00_admin/snapshots/20260821_1335_pre_curated_intro_cards/`; `verified_cross_journal_close_reading_v2_20260821_authority_full_paper_close_reading.md`; MinerU sidecars listed in the synthesis table.
- Channels used: body, table, formula, figure, reference (table/formula context used for publication-presentation and model boundaries; figure context used for the two descriptive figures).
- Authority papers inspected: 10 source groups; Chinese and English pools kept separate by writing/evidence role.
- Retrieval roles used: `substantive_evidence` for climate/insurance constructs; `paradigm_anchor` for direct-term baseline, heterogeneity and further-analysis organization; `method_anchor` for lag/FE/placebo/table notation; `style_anchor` for Chinese introduction, result prose, titles and conclusion rhythm.
- Fallback tiers: Tier 1 for insurance/climate substantive evidence; Tier 2–3 only for empirical architecture and method/style; Tier 4 only for target-journal presentation.
- Writing/evidence decisions: compress the introduction around market expansion versus within-city reallocation; shorten conceptual literature review; keep Table 3 as the main market-boundary evidence; rename Table 4 as further evidence; elevate asset heterogeneity; keep future-weather placebo and cross-source weather as robustness, not IV.
- Limitations: the current paper does not claim contract-level pricing, customer renewal, reinsurance, or a single capital mechanism; no new IV or model is added.
