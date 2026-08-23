# MinerU Evidence Pack

- Query: insurance climate risk claims pricing reinsurance capital geographic diversification business distribution heterogeneity mechanism
- Generated: 2026-08-20T15:53:24
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: full_paper_reference_system_candidate
- Total hits: 65
- Unique sources: 53
- Unique titles: 50
- Unique journals: 19
- Source diversity: 0.815
- High-authority source share: 0.925
- Year range: 1989-2089
- Recent 5y share: 0.292
- Recent 10y share: 0.738
- Top-5 source share: 0.215
- Channel counts: body=28, reference=16, table=10, formula=8, figure=3
- Document languages: en=54, zh=9, mixed=2
- Record languages: en=58, mixed=6, zh=1
- Authority tiers: top_journal=51, zh_core=9, peer_reviewed_unknown=3, field_leading=1, non_journal_source=1
- Source use roles: en_style_anchor=53, mixed_check=6, en_evidence=5, zh_style_anchor=1
- Citation support types: method_precedent=18, frontier_lineage=16, citation_cluster=8, claim_support=7, literature_stream=7, none=7
- Translated secondary text hits: 0
- Full-paper gate failures: none
- Draft gate: DRAFT_ALLOWED
- Required readiness: section_or_chapter_pack
- Allowed use: full paper reference-system planning after claim-level citation checks
- Required next step: build a citation ledger and verify claim-citation matches before drafting
- Warnings: none

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: not_required_by_gate
- Action: SUPPLEMENT_NOT_REQUIRED_BY_GATE: local evidence passes the requested coverage gate; still build a citation ledger before full-paper drafting.
- Reasons: local evidence meets the configured gate
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. Valuing the global mortality consequences of climate change accounting for adaptation costs and benefits

- Channel: body
- Page: 30
- Distance: strict_cache_score:23.145
- Section role: results
- Section role primary: results
- Section role secondary: 
- Section role tags: ["results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.298
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.268
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.268
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.178
- Document structure tags: ["data", "model", "framework", "results", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.857
- Document genre tags: ["research_article", "method_article"]
- Document language: en
- Record language: en
- Publication: The Quarterly Journal of Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: data_description
- Content role primary: data_description
- Content role secondary: empirical_result
- Content role tags: ["data_description", "empirical_result", "heterogeneity_analysis", "robustness_check", "descriptive_pattern"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "empirical_finding"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_data_description_context
- Formula context role: formula_regression_model_context
- Empirical context role: data_description
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "translation_syntax_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: empirical_finding
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 2015-2022
- Citation span: 2015;2022
- Topic: mortality
- Topic tags: ["mortality", "change", "climate", "vii", "iv"]
- Attachment: 5AS6NKAP
- Parent attachment: 
- Record ID: 24fcd8c4a2da-body-00045
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5AS6NKAP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5AS6NKAP/Carleton et al. 2022 - Valuing the global mortality consequences of climate change accounting for adaptation costs and bene.pdf

Inline formula LaTeX preview:

````latex
$\sim$; $35^{\circ}$
````

````text
Title: Valuing the global mortality consequences of climate change accounting for adaptation costs and benefits
Channel: body
Page: 30
Section role: results
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Quarterly Journal of Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: data_description
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: research_content_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: empirical_finding
Logic progression: moderate
Citation support type: claim_support
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: VALUING THE GLOBAL MORTALITY CONSEQUENCES OF CLIMATE CHANGE ACCOUNTING FOR ADAPTATION COSTS AND BENEFITS* > V.C. Results: the Mortality Effects of Climate Change

The resulting calculation is computationally intensive, requiring $\sim$ 94,000 hours of CPU time across all scenarios. When reporting projected effects in any given year, we show summary statist
````

### 2. Global pricing of carbon-transition risk

- Channel: body
- Page: 28
- Distance: strict_cache_score:20.145
- Section role: results
- Section role primary: results
- Section role secondary: other
- Section role tags: ["results", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.507
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.524
- Document family tertiary: conceptual
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.524
- Paper shape tertiary: conceptual
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.3
- Document structure tags: ["data", "results", "framework", "related_work", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "commentary"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: method_procedure
- Content role tags: ["model_setup", "method_procedure", "measurement_design", "data_description", "estimation_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "empirical_finding"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_data_description_context
- Formula context role: formula_regression_model_context
- Empirical context role: data_description
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 1997-2021
- Citation span: 1997;2021
- Topic: carbon
- Topic tags: ["carbon", "emissions", "transition", "risk", "premium"]
- Attachment: 362R3IGB
- Parent attachment: 
- Record ID: 57f723a12d22-body-00040
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/362R3IGB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/362R3IGB/Bolton et al. 2023 - Global pricing of carbon-transition risk.pdf

Inline formula LaTeX preview:

````latex
$^{[11]}$
````

````text
Title: Global pricing of carbon-transition risk
Channel: body
Page: 28
Section role: results
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: fixed_effect
Design risk: measurement_validity_needed
Contribution role: model_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: Global Pricing of Carbon-Transition Risk > IV. Results

Our analysis of carbon-transition risk centers on two different cross-sectional regression models relating individual companies' stock returns to carbon emissions. Rather than a factor-based model, we take a firm characteristic-based approach along the lines of Daniel and Titman (1997). This approach is particularly well suited given the rich cross-secti
````

### 3. International tests of a five-factor asset pricing model

- Channel: body
- Page: 6
- Distance: strict_cache_score:20.145
- Section role: other
- Section role primary: other
- Section role secondary: intro
- Section role tags: ["other", "intro"]
- Research paradigm: mixed
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.269
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.355
- Document family tertiary: conceptual
- Document family quaternary: empirical
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.355
- Paper shape tertiary: conceptual
- Paper shape quaternary: empirical
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: theory
- Document structure confidence: 0.25
- Document structure tags: ["model", "theory", "framework", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.444
- Document genre tags: ["research_article", "theory_article", "working_paper"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: method_procedure
- Content role tags: ["model_setup", "method_procedure", "research_question", "literature_gap", "background_context"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "research_motivation", "research_gap", "model_setup"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "draft_intro", "position_research_gap"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: realistic_problem
- Logic progression: fragmented
- Citation support type: citation_cluster
- Citation year range: 2009-2022
- Citation span: 2009;2017;2020;2022
- Topic: market
- Topic tags: ["market", "economy", "first", "best", "inline"]
- Attachment: 67G2ZJ6B
- Parent attachment: 
- Record ID: 951a315b7301-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/67G2ZJ6B/rag_pack
- Zotero file: /Users/klause/Zotero/storage/67G2ZJ6B/Fama et al. 2017 - International tests of a five-factor asset pricing model.pdf

Inline formula LaTeX preview:

````latex
$S_{t}$; $\zeta_{t} > 0$; $Y_{t}$; $K_{t}$
````

````text
Title: International tests of a five-factor asset pricing model
Channel: body
Page: 6
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: realistic_problem
Logic progression: fragmented
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: WELFARE CONSEQUENCES OF SUSTAINABLE FINANCE > 2.2 Weather Disaster (Jump) Shocks

Our paper differs from the two sector model of Eberly and Wang (2009), where investors' preferences for portfolio diversification is the key force. Our paper builds on Hong, Wang and Yang (2022), who model the regional-level mitigation of weather disasters, and the optimal capital tax to stimulate the first-best level of flow spending for preparedness. Our paper contributes to the emerging climate-finance literature on the role of the financial system in addressing global warming (see Hong, Ka
````

### 4. Going underwater? Flood risk belief heterogeneity and coastal home price dynamics

- Channel: body
- Page: 15
- Distance: strict_cache_score:19.645
- Section role: results
- Section role primary: results
- Section role secondary: 
- Section role tags: ["results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.318
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.318
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.333
- Document structure tags: ["model", "results", "related_work", "conclusion", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: theory_argument
- Content role tags: ["literature_map", "theory_argument", "model_setup", "data_description", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "empirical_finding", "table_style", "literature_synthesis"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_heterogeneity", "interpret_results"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_heterogeneity_context
- Formula context role: formula_regression_model_context
- Empirical context role: heterogeneity
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "model_contribution", "research_content_contribution", "data_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk", "translation_syntax_risk"]
- Paragraph function: literature_positioning
- Logic progression: list_like
- Citation support type: method_precedent
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: flood
- Topic tags: ["flood", "going", "risk", "beliefs", "main"]
- Attachment: NMZK24MN
- Parent attachment: 
- Record ID: 7819ac26c521-body-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NMZK24MN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NMZK24MN/Bakkensen et al. 2022 - Going underwater Flood risk belief heterogeneity and coastal home price dynamics.pdf

Inline formula LaTeX preview:

````latex
$20\%$; $24.8\%$
````

````text
Title: Going underwater? Flood risk belief heterogeneity and coastal home price dynamics
Channel: body
Page: 15
Section role: results
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: literature_map
Evidence role: model_specification
Agent use: design_regression_model
Design risk: translation_style_risk
Contribution role: frontier_map
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: list_like
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_heterogeneity_context
Formula context role: formula_regression_model_context
Empirical context role: heterogeneity
Section path: Going Underwater? Flood Risk Belief Heterogeneity and Coastal Home Price Dynamics > 2 Main survey results

Before proceeding, we highlight several survey quality checks, which are described in further detail in the Internet Appendix. In order to test whether survey respondents are providing sensible responses or simply randomizing, we compare their answers to available external benchmarks. First, we compare homeowners' stated guesses of their homes' current mar
````

### 5. Which investors matter for equity valuations and expected returns?

- Channel: body
- Page: 13
- Distance: strict_cache_score:19.645
- Section role: other
- Section role primary: other
- Section role secondary: data
- Section role tags: ["other", "data"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.371
- Document family: mixed
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.319
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.319
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.233
- Document structure tags: ["data", "model", "assumptions", "estimation", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "method_article", "working_paper"]
- Document language: en
- Record language: en
- Publication: Review of Economic Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: assumption_setup
- Content role tags: ["concept_definition", "assumption_setup", "model_setup", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_model_specification_context
- Formula context role: none
- Empirical context role: model_specification
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "measurement_contribution", "data_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: thin_paragraph_risk
- Quality risk tags: ["thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk", "translation_syntax_risk", "undefined_indicator_risk"]
- Paragraph function: model_setup
- Logic progression: fragmented
- Citation support type: method_precedent
- Citation year range: 2000-2020
- Citation span: 2000;2019;2020
- Topic: equity
- Topic tags: ["equity", "characteristics", "prices", "demand", "asset"]
- Attachment: YX56SXJS
- Parent attachment: 
- Record ID: 807217b15b0b-body-00024
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YX56SXJS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YX56SXJS/Koijen et al. 2024 - Which investors matter for equity valuations and expected returns.pdf

````text
Title: Which investors matter for equity valuations and expected returns?
Channel: body
Page: 13
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Design risk: measurement_validity_needed
Contribution role: model_contribution
Quality risk: thin_paragraph_risk
Paragraph function: model_setup
Logic progression: fragmented
Citation support type: method_precedent
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: WHICH INVESTORS MATTER FOR EQUITY VALUATIONS AND EXPECTED RETURNS? > 1. Institutional equity holdings

These counterfactuals also have implications for the wealth distribution. Investors with different initial portfolios have different capital gains when equity prices change. For example, investors with an initial tilt toward greener stocks have higher capital gains than those with an initial tilt toward browner stocks. Depending on the particular investors who are affected, such shifts in the wealth distribution could affect financial stability. Thus, the framework has
````

### 6. Which investors matter for equity valuations and expected returns?

- Channel: body
- Page: 28
- Distance: strict_cache_score:19.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.371
- Document family: mixed
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.319
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.319
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.233
- Document structure tags: ["data", "model", "assumptions", "estimation", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "method_article", "working_paper"]
- Document language: en
- Record language: en
- Publication: Review of Economic Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: theory_comparison
- Content role primary: theory_comparison
- Content role secondary: theory_argument
- Content role tags: ["theory_comparison", "theory_argument", "measurement_design", "estimation_design", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "theory_comparison", "theory_framing", "measurement_design"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "compare_theories", "build_theory"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: research_perspective_contribution
- Contribution role tags: ["research_perspective_contribution", "research_content_contribution", "identification_contribution", "measurement_contribution", "theory_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "thin_paragraph_risk", "fragmented_paragraph_risk"]
- Paragraph function: data_method
- Logic progression: fragmented
- Citation support type: citation_cluster
- Citation year range: 2007-2016
- Citation span: 2007;2016
- Topic: equity
- Topic tags: ["equity", "characteristics", "prices", "demand", "asset"]
- Attachment: YX56SXJS
- Parent attachment: 
- Record ID: 807217b15b0b-body-00054
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YX56SXJS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YX56SXJS/Koijen et al. 2024 - Which investors matter for equity valuations and expected returns.pdf

Inline formula LaTeX preview:

````latex
$P_{t}^{C}(n)$; $E_{t}(n)$; $A_{t}(n)$; $\pi$
````

````text
Title: Which investors matter for equity valuations and expected returns?
Channel: body
Page: 28
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: theory_comparison
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: panel
Design risk: measurement_validity_needed
Contribution role: research_perspective_contribution
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: fragmented
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: WHICH INVESTORS MATTER FOR EQUITY VALUATIONS AND EXPECTED RETURNS? > 3. Impact on price informativeness

Panel A of Figure 5 is a scatter plot that compares the wealth distribution in 2007.Q4 and 2016.Q4. Both axes are in units of log wealth shares. Above the 45-degree line are investors whose wealth share increased from 2007.Q4 and 2016.Q4. These investors are more passive on average and would have a lower wealth share in the counterfactual market.

Panel B of Figure 5 is a scatter plot of t
````

### 7. The risk-adjusted carbon price

- Channel: body
- Page: 7
- Distance: strict_cache_score:19.645
- Section role: other
- Section role primary: other
- Section role secondary: model
- Section role tags: ["other", "model"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.435
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.369
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.369
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: derivation
- Document structure confidence: 0.19
- Document structure tags: ["appendix", "derivation", "model", "references", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.833
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: empirical_result
- Content role tags: ["model_setup", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "empirical_finding", "contribution_boundary"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "explain_formula", "interpret_results"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: risk
- Topic tags: ["risk", "carbon", "scc", "climate", "damage"]
- Attachment: 4XI8I635
- Parent attachment: 
- Record ID: 83f4ada6fce8-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4XI8I635/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4XI8I635/Van den Bremer et al. 2021 - The risk-adjusted carbon price.pdf

Inline formula LaTeX preview:

````latex
$\Theta$; $(\partial D(s)/\partial T(s))(\partial T(s)/\partial S(s))=\Theta C(s)$
````

````text
Title: The risk-adjusted carbon price
Channel: body
Page: 7
Section role: other
Document structure: appendix
Document genre: research_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Model family: game_theory
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: claim_citation_mismatch
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: The risk-adjusted carbon price > March 2019

Inline formula LaTeX: $\Theta$; $(\partial D(s)/\partial T(s))(\partial T(s)/\partial S(s))=\Theta C(s)$

Generalizing (2) to recursive preferences, we find that precaution about uncertain growth outcomes implies a lower discount rate and a higher optimal SCC, whilst a risk-insurance term increases the discount rate and curbs the SCC. If intergenerational inequality aversion exceeds one, the discount rate is adjusted downwards and the SCC upwards with riskier growth prospects. The upward correction to the SCC to allow for temperature uncerta
````

### 8. Macro‐Finance Decoupling: Robust Evaluations of Macro Asset Pricing Models

- Channel: body
- Page: 14
- Distance: strict_cache_score:19.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.294
- Document family: mixed
- Document family primary: theory
- Document family secondary: theory
- Document family confidence: 0.377
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: theory
- Paper shape confidence: 0.377
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: theory
- Document structure primary: theory
- Document structure secondary: appendix
- Document structure confidence: 0.261
- Document structure tags: ["theory", "appendix", "conclusion", "data", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.571
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: Econometrica
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: model_setup
- Content role tags: ["theory_argument", "model_setup", "data_description", "empirical_result", "mechanism_explanation"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "theory_framing", "model_setup", "data_source"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "build_theory", "explain_formula"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "research_content_contribution", "identification_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "translation_syntax_risk", "mechanical_rewrite_risk"]
- Paragraph function: mechanism_logic
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2012-2018
- Citation span: 2012;2013;2017;2018
- Topic: models
- Topic tags: ["models", "macro", "finance", "decoupling", "robust"]
- Attachment: R7MN9QS8
- Parent attachment: 
- Record ID: 91bb1ff3930c-body-00041
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/R7MN9QS8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/R7MN9QS8/Cheng et al. Macro‐Finance Decoupling Robust Evaluations of Macro Asset Pricing Models.pdf

Inline formula LaTeX preview:

````latex
$\Delta c_{t} \equiv \ln(C_{t}/C_{t-1})$; $C_{t}$; $\zeta_{t}$; $g_{c}$; $\zeta_{t}=0$; $\varepsilon_{c,t}$
````

````text
Title: Macro‐Finance Decoupling: Robust Evaluations of Macro Asset Pricing Models
Channel: body
Page: 14
Section role: other
Document structure: theory
Document genre: research_article
Document language: en
Record language: en
Publication: Econometrica
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: theory_argument
Evidence role: model_specification
Agent use: design_regression_model
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: mechanism_logic
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: MACRO-FINANCE DECOUPLING: ROBUST EVALUATIONS OF MACRO ASSET PRICING MODELS > EMPIRICAL APPLICATION

## 5. EMPIRICAL APPLICATION

In this section, we consider a full-blown time-varying rare-disaster risk model similar to that of Wachter (2013), a significant extension of the static rare-disaster risk model in Section 2. The model is extended in a few crucial aspects: (i) the probability of rare disasters is time varying; (ii) the representative agent has a recursive Epstein–Zin–Weil preference;

(iii) the government bill
````

### 9. Do investors care about carbon risk?

- Channel: body
- Page: 5
- Distance: strict_cache_score:19.145
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.63
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.517
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.517
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.306
- Document structure tags: ["data", "results", "framework", "abstract", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: data_description
- Content role tags: ["model_setup", "data_description", "measurement_design", "variable_definition"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_model_specification_context
- Formula context role: none
- Empirical context role: model_specification
- Model family: none
- Identification family: none
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "measurement_contribution", "data_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2016-2019
- Citation span: 2016;2019
- Topic: carbon
- Topic tags: ["carbon", "risk", "regressions", "do", "investors"]
- Attachment: E6Y2A5YV
- Parent attachment: 
- Record ID: 38c04a65bab6-body-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/E6Y2A5YV/rag_pack
- Zotero file: /Users/klause/Zotero/storage/E6Y2A5YV/Bolton et al. 2021 - Do investors care about carbon risk.pdf

````text
Title: Do investors care about carbon risk?
Channel: body
Page: 5
Section role: data
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Variable role: treatment_variable
Design risk: measurement_validity_needed
Contribution role: model_contribution
Quality risk: translation_syntax_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: Do investors care about carbon risk?☆ > 1. Data on corporate carbon emissions

In some sectors, like automobile manufacturing, by far the most important component of their emissions is the aggregation of all their scope 3 emissions. The Greenhouse Gas Protocol distinguishes between 15 different categories of scope 3 emissions, including purchased goods and services, capital goods, upstream & downstream transportation and distribution, waste generated in operations, business travel, employee commuting, processing & use of sold products, and end-of-life treatment of sold
````

### 10. Do investors care about carbon risk?

- Channel: body
- Page: 5
- Distance: strict_cache_score:19.145
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.607
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.461
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.461
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.407
- Document structure tags: ["data", "results", "assumptions", "conclusion", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.882
- Document genre tags: ["research_article", "commentary"]
- Document language: mixed
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: exclude_for_english_writing
- Style transfer: evidence_only_for_zh
- Style anchor eligible: False
- Evidence only for Chinese writing: True
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: en_evidence
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: data_description
- Content role tags: ["model_setup", "data_description", "measurement_design", "variable_definition"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_model_specification_context
- Formula context role: none
- Empirical context role: model_specification
- Model family: none
- Identification family: none
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "measurement_contribution", "data_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2016-2019
- Citation span: 2016;2019
- Topic: emissions
- Topic tags: ["emissions", "carbon", "returns", "stock", "risk"]
- Attachment: IXW7Q8XA
- Parent attachment: 
- Record ID: 4239c9ac2a40-body-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IXW7Q8XA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IXW7Q8XA/Bolton et al. 2021 - Do investors care about carbon risk.pdf

````text
Title: Do investors care about carbon risk?
Channel: body
Page: 5
Section role: data
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Variable role: treatment_variable
Design risk: measurement_validity_needed
Contribution role: model_contribution
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: 投资者关心碳风险吗？☆ > 1. 企业碳排放数据

In some sectors, like automobile manufacturing, by far the most important component of their emissions is the aggregation of all their scope 3 emissions. The Greenhouse Gas Protocol distinguishes between 15 different categories of scope 3 emissions, including purchased goods and services, capital goods, upstream & downstream transportation and distribution, waste generated in operations, business travel, employee commuting, processing & use of sold products, and end-of-life treatment of sold products. $^{9}$ According to CDP's 2016 Climate Change Report, most scope 3 emissi
````

### 11. Market expectations of a warming climate

- Channel: body
- Page: 11
- Distance: strict_cache_score:18.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.722
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.447
- Document family tertiary: review
- Document family quaternary: application
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.447
- Paper shape tertiary: review
- Paper shape quaternary: application
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.279
- Document structure tags: ["data", "abstract", "conclusion", "intro", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: data_description
- Content role tags: ["model_setup", "data_description", "empirical_result", "heterogeneity_analysis", "descriptive_pattern"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "data_source", "data_variable_definition"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "explain_formula", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "data_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2001-2020
- Citation span: 2001;2020
- Topic: trends
- Topic tags: ["trends", "climate", "weather", "term", "prices"]
- Attachment: H8WK8NQV
- Parent attachment: 
- Record ID: 054b21453cd7-body-00036
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H8WK8NQV/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H8WK8NQV/Schlenker et al. 2021 - Market expectations of a warming climate.pdf

Inline formula LaTeX preview:

````latex
$\beta_{am}$; $\beta$; $\widehat{\beta_{am}^{f}}$; $\widehat{\beta_{am}^{s}}$; $\beta_{am}^{4.5}$; $\widehat{\beta_{am}^{8.5}}$; $\alpha_{0}$; $\alpha_{s}, \alpha_{4.5}$; $\alpha_{8.5}$
````

````text
Title: Market expectations of a warming climate
Channel: body
Page: 11
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: translation_syntax_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: Market expectations of a warming climate $^{☆}$ Inline formula LaTeX: $^{☆}$ > 2.3. Comparing spatial and temporal heterogeneity

Intuitively, if traders rely mostly on recent observed trends, we would expect that airports and/or contract months that show larger than average warming in the station-level data between November 2001 and March 2020 would also have larger than average annual changes in futures prices as well. On the other hand, if market participants mostly respond to climate model projections, we would observe the distribution of time trends to more closely align with what is observed
````

### 12. Valuing the global mortality consequences of climate change accounting for adaptation costs and benefits

- Channel: body
- Page: 31
- Distance: strict_cache_score:18.145
- Section role: results
- Section role primary: results
- Section role secondary: 
- Section role tags: ["results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.298
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.268
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.268
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.178
- Document structure tags: ["data", "model", "framework", "results", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.857
- Document genre tags: ["research_article", "method_article"]
- Document language: en
- Record language: en
- Publication: The Quarterly Journal of Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: theory_comparison
- Content role tags: ["concept_definition", "theory_comparison", "model_setup", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "empirical_finding"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_data_description_context
- Formula context role: formula_regression_model_context
- Empirical context role: data_description
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_perspective_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2000-2018
- Citation span: 2000;2018
- Topic: mortality
- Topic tags: ["mortality", "change", "climate", "vii", "iv"]
- Attachment: 5AS6NKAP
- Parent attachment: 
- Record ID: 24fcd8c4a2da-body-00047
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5AS6NKAP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5AS6NKAP/Carleton et al. 2022 - Valuing the global mortality consequences of climate change accounting for adaptation costs and bene.pdf

Inline formula LaTeX preview:

````latex
$(2')$; $(2a')$; $(2b')$; $(3')$
````

````text
Title: Valuing the global mortality consequences of climate change accounting for adaptation costs and benefits
Channel: body
Page: 31
Section role: results
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Quarterly Journal of Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Design risk: measurement_validity_needed
Contribution role: model_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: VALUING THE GLOBAL MORTALITY CONSEQUENCES OF CLIMATE CHANGE ACCOUNTING FOR ADAPTATION COSTS AND BENEFITS* > V.C. Results: the Mortality Effects of Climate Change

although there is substantial heterogeneity across the planet. The effect in locations without mortality data is 11.7 deaths per 100,000, versus 7.8 in the sample of countries for which mortality data are available, largely driven by the fact that the sample wit
````

### 13. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: body
- Page: 13
- Distance: strict_cache_score:18.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: measurement_design
- Content role tags: ["model_setup", "measurement_design", "data_description", "measurement_validation", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "measurement_design", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "explain_formula", "build_measurement_index"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: measurement_precedent
- Citation year range: 2009-2019
- Citation span: 2009;2019
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-body-00028
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

Inline formula LaTeX preview:

````latex
$RateWedge_{s}$
````

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: body
Page: 13
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: model_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: The Journal of Finance® > Table I Summary Statistics

Filing-Based Regulatory Friction Measure. We now describe the construction of our filing-based regulatory friction measure and its relationship with regulatory pricing rules in more detail. We start by computing RateWedge for insurer i in state s at time t as

Figure 1 shows that a large fraction of filings have RateWedge < 1 with the median RateWedge at 0.5. These results indicate that in many cases insurers likely fell short of meeting the actuarial goals for the state. We ne
````

### 14. The Impact of Supervision on Bank Performance

- Channel: body
- Page: 10
- Distance: strict_cache_score:17.645
- Section role: identification
- Section role primary: assumptions
- Section role secondary: identification
- Section role tags: ["assumptions", "identification"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.588
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.54
- Document family tertiary: application
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.54
- Paper shape tertiary: application
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.243
- Document structure tags: ["data", "results", "appendix", "framework", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: assumption_setup
- Content role tags: ["empirical_result", "assumption_setup", "hypothesis_development", "model_setup", "identification_logic"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "theoretical_assumption", "identification_strategy"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_theory_assumptions", "write_identification"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_model_specification_context
- Formula context role: none
- Empirical context role: model_specification
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "research_content_contribution", "identification_contribution", "theory_contribution"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 1999-2016
- Citation span: 1999;2016
- Topic: supervisory
- Topic tags: ["supervisory", "risk", "supervision", "banks", "attention"]
- Attachment: DUAKAVU4
- Parent attachment: 
- Record ID: 4493ad066e28-body-00015
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DUAKAVU4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DUAKAVU4/HIRTLE et al. 2020 - The Impact of Supervision on Bank Performance.pdf

````text
Title: The Impact of Supervision on Bank Performance
Channel: body
Page: 10
Section role: identification
Section role primary: assumptions
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: model_specification
Agent use: design_regression_model
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: mechanism_contribution
Quality risk: translation_syntax_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: literature_stream
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: The Impact of Supervision on Bank Performance > II. Identification Strategy

Alternatively, however, performance at more intensely supervised banks could be better than at banks less closely supervised, especially on a risk-adjusted basis. For instance, investments in superior technology and information systems might enable business managers to make better risk-return decisions or identify operational inefficiencies. Tarullo (2016) argues that supervisory expectations from the Federal Reserve's Comprehensive Capital Analy
````

### 15. How Valuable Is Financial Flexibility when Revenue Stops? Evidence from the COVID-19 Crisis

- Channel: body
- Page: 31
- Distance: strict_cache_score:17.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.556
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.593
- Document family tertiary: review
- Document family quaternary: policy
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.593
- Paper shape tertiary: review
- Paper shape quaternary: policy
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.351
- Document structure tags: ["data", "results", "abstract", "conclusion", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: estimation_design
- Content role tags: ["hypothesis_development", "estimation_design", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "theory_framing", "research_gap", "estimation_strategy"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "build_theory", "write_mechanism", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_model_specification_context
- Formula context role: none
- Empirical context role: model_specification
- Model family: did
- Identification family: did
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "research_content_contribution", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 2013-2016
- Citation span: 2013;2014;2016
- Topic: flexibility
- Topic tags: ["flexibility", "financial", "returns", "measures", "stock"]
- Attachment: GJXG96N5
- Parent attachment: 
- Record ID: e94ebd34dbfc-body-00052
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GJXG96N5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GJXG96N5/Fahlenbrach et al. 2021 - How Valuable Is Financial Flexibility when Revenue Stops Evidence from the COVID-19 Crisis.pdf

````text
Title: How Valuable Is Financial Flexibility when Revenue Stops? Evidence from the COVID-19 Crisis
Channel: body
Page: 31
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: hypothesis_development
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: control_variable
Design risk: parallel_trends_needed
Contribution role: mechanism_contribution
Quality risk: translation_syntax_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: claim_support
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: HOW VALUABLE IS FINANCIAL FLEXIBILITY WHEN REVENUE STOPS? EVIDENCE FROM THE COVID-19 CRISIS > a. Payouts and financial flexibility.

A concern with our approach is that we control for industry. Our approach effectively measures whether stock returns differ because of payout rates within industries. It turns out that the results would not be much different if we did not control for industries. Though we do not tabulate the results, we re-estimate Table 7 without in
````

### 16. Valuing the global mortality consequences of climate change accounting for adaptation costs and benefits

- Channel: body
- Page: 19
- Distance: strict_cache_score:17.145
- Section role: model
- Section role primary: model
- Section role secondary: 
- Section role tags: ["model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.298
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.268
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.268
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.178
- Document structure tags: ["data", "model", "framework", "results", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.857
- Document genre tags: ["research_article", "method_article"]
- Document language: en
- Record language: en
- Publication: The Quarterly Journal of Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: assumption_setup
- Content role tags: ["concept_definition", "assumption_setup", "model_setup", "algorithm_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "theory_framing", "background_context"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "explain_formula", "build_theory"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable", "fixed_effect"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "identification_contribution", "data_contribution", "method_contribution", "theory_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2015-2016
- Citation span: 2015;2016
- Topic: mortality
- Topic tags: ["mortality", "change", "climate", "vii", "iv"]
- Attachment: 5AS6NKAP
- Parent attachment: 
- Record ID: 24fcd8c4a2da-body-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5AS6NKAP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5AS6NKAP/Carleton et al. 2022 - Valuing the global mortality consequences of climate change accounting for adaptation costs and bene.pdf

Inline formula LaTeX preview:

````latex
$T_{it}$; $\alpha_{ai}$; $\delta_{act}$; $g_{a}(\cdot)$; $\log(GDPpc)$
````

````text
Title: Valuing the global mortality consequences of climate change accounting for adaptation costs and benefits
Channel: body
Page: 19
Section role: model
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Quarterly Journal of Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: treatment_variable
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: VALUING THE GLOBAL MORTALITY CONSEQUENCES OF CLIMATE CHANGE ACCOUNTING FOR ADAPTATION COSTS AND BENEFITS* > IV.A. Empirical Model

The effect of weather realizations $T_{it}$ on mortality is identified from the plausibly random year-to-year variation in temperature in a geographic unit. Specifically, the age × ADM2 fixed effects $\alpha_{ai}$ ensure that we isolate within-location year-to-year variation in temperature
````

### 17. Is There a Replication Crisis in Finance?

- Channel: body
- Page: 38
- Distance: strict_cache_score:16.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.473
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.346
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.346
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: estimation
- Document structure primary: estimation
- Document structure secondary: model
- Document structure confidence: 0.182
- Document structure tags: ["estimation", "model", "data", "results", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: benchmark
- Document genre confidence: 0.25
- Document genre tags: ["research_article", "benchmark", "policy_report", "theory_article", "tutorial"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_comparison", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "research_gap", "theory_framing", "background_context"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "position_research_gap", "draft_intro"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_perspective_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: literature_gap
- Logic progression: fragmented
- Citation support type: claim_support
- Citation year range: 2020-2020
- Citation span: 2020
- Topic: factors
- Topic tags: ["factors", "factor", "our", "bayesian", "replication"]
- Attachment: AI67Q2QM
- Parent attachment: 
- Record ID: 128eaa4ad430-body-00070
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AI67Q2QM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AI67Q2QM/JENSEN et al. 2023 - Is There a Replication Crisis in Finance.pdf

Inline formula LaTeX preview:

````latex
$^{®}$
````

````text
Title: Is There a Replication Crisis in Finance?
Channel: body
Page: 38
Section role: other
Document structure: estimation
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: panel
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: sample_only_contribution_risk
Paragraph function: literature_gap
Logic progression: fragmented
Citation support type: claim_support
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: The Journal of Finance $^{®}$ Inline formula LaTeX: $^{®}$ > D.2. Controlling for Other Themes

## D.1. By Region and By Size

We next consider which factors are most economically important across global regions and across stock size groups. In Panel A of Figure 12, we construct factors using only stocks in the five size subsamples presented earlier in Figure 5, namely, mega, large, small, micro, and nano stock samples. For each sample, we calculate cluster-level alphas as the equal-weighte
````

### 18. Going underwater? Flood risk belief heterogeneity and coastal home price dynamics

- Channel: body
- Page: 33
- Distance: strict_cache_score:16.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.318
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.318
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.333
- Document structure tags: ["model", "results", "related_work", "conclusion", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: assumption_setup
- Content role tags: ["literature_map", "assumption_setup", "benchmark_evaluation", "estimation_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "literature_synthesis", "survey_taxonomy", "review_synthesis"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_literature_review", "map_literature_taxonomy"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_model_specification_context
- Formula context role: formula_regression_model_context
- Empirical context role: model_specification
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: flood
- Topic tags: ["flood", "going", "risk", "beliefs", "main"]
- Attachment: NMZK24MN
- Parent attachment: 
- Record ID: 7819ac26c521-body-00051
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NMZK24MN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NMZK24MN/Bakkensen et al. 2022 - Going underwater Flood risk belief heterogeneity and coastal home price dynamics.pdf

Inline formula LaTeX preview:

````latex
$\Xi$
````

````text
Title: Going underwater? Flood risk belief heterogeneity and coastal home price dynamics
Channel: body
Page: 33
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: literature_map
Evidence role: model_specification
Agent use: design_regression_model
Identification family: observational
Design risk: translation_style_risk
Contribution role: frontier_map
Quality risk: translation_syntax_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: literature_stream
Context role: formula_regression_model_context
Table context role: table_model_specification_context
Formula context role: formula_regression_model_context
Empirical context role: model_specification
Section path: Going Underwater? Flood Risk Belief Heterogeneity and Coastal Home Price Dynamics > 2 Welfare

Table 3 summarizes the allocative inefficiency costs on a per-household basis, computed specifically as the present value of the flow costs (28) until policy reform. $^{37}$ The benchmark costs are estimated at 555 per household (2017)—a modest amount, though it should be noted that this is the average net cost across all
````

### 19. Too levered for pigou: carbon pricing, financial constraints, and leverage regulation

- Channel: body
- Page: 3
- Distance: strict_cache_score:16.645
- Section role: model
- Section role primary: model
- Section role secondary: 
- Section role tags: ["model"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: policy
- Research paradigm confidence: 0.438
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.494
- Document family tertiary: policy
- Document family quaternary: conceptual
- Document family quinary: empirical
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.494
- Paper shape tertiary: policy
- Paper shape quaternary: conceptual
- Paper shape quinary: empirical
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: appendix
- Document structure confidence: 0.254
- Document structure tags: ["derivation", "appendix", "model", "estimation", "data"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: research_article
- Document genre confidence: 0.56
- Document genre tags: ["theory_article", "research_article", "benchmark"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: theory_argument
- Content role tags: ["abstract_digest", "theory_argument", "model_setup", "empirical_result", "heterogeneity_analysis"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "abstract_summary", "theory_framing"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "explain_formula", "draft_abstract"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: moderation
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "model_contribution", "research_content_contribution", "theory_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "translation_syntax_risk", "indicator_first_prose_risk"]
- Paragraph function: abstract_finding
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2001-2025
- Citation span: 2001;2019;2021;2022;2023;2024;2025
- Topic: tau
- Topic tags: ["tau", "emissions", "proof", "pricing", "carbon"]
- Attachment: 6XQKF6BS
- Parent attachment: 
- Record ID: 99323e55d9e6-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6XQKF6BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6XQKF6BS/Döttling et al. 2025 - Too levered for pigou carbon pricing, financial constraints, and leverage regulation.pdf

Inline formula LaTeX preview:

````latex
$A^{i}$; $E^{a}$; $c_{t}$; $\gamma^{u}$; $I_{0}$; $I_{1} \leq I_{0}$; $R(I_{1}, E^{a})$; $I_{1}$; $\mu(I_{0} - I_{1})$; $\mu < 1$
````

````text
Title: Too levered for pigou: carbon pricing, financial constraints, and leverage regulation
Channel: body
Page: 3
Section role: model
Document structure: derivation
Document genre: theory_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: abstract_digest
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Design risk: translation_style_risk
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_finding
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: Too Levered for Pigou: Carbon pricing, financial constraints, and leverage regulation $^{☆}$ Inline formula LaTeX: $^{☆}$ > Model setup

Finally, our model also relates to the literature on socially responsible investing (Heinkel et al., 2001; Chowdhry et al., 2019; Pástor et al., 2021; Green and Roth, 2025; Broccardo et al., 2022; Gupta et al., 2025; Goldstein et al., 2022; Piccolo et al., 2022; Edmans et al., 2022; Hong et al., 2023; Oehmke and Opp, 2025; Geelen et al., 2024). Our findings highlight the role
````

### 20. Seawalls and stilts: a quantitative macro study of climate adaptation

- Channel: body
- Page: 39
- Distance: strict_cache_score:16.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.343
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.404
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.404
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: results
- Document structure primary: results
- Document structure secondary: model
- Document structure confidence: 0.203
- Document structure tags: ["results", "model", "theory", "data", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Review of Economic Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: data_description
- Content role tags: ["model_setup", "data_description", "empirical_result", "debate_position"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "data_source", "data_variable_definition"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "explain_formula", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_model_specification_context
- Formula context role: formula_regression_model_context
- Empirical context role: model_specification
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "viewpoint_contribution", "research_content_contribution", "data_contribution", "theory_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2004-2018
- Citation span: 2004;2018
- Topic: adaptation
- Topic tags: ["adaptation", "climate", "change", "damage", "calibration"]
- Attachment: EFE2ZFA3
- Parent attachment: 
- Record ID: ae228538f5fa-body-00068
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/EFE2ZFA3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/EFE2ZFA3/Fried et al. 2022 - Seawalls and stilts a quantitative macro study of climate adaptation.pdf

Inline formula LaTeX preview:

````latex
$h^{p} = \underline{h}^{p}$; $\eta = 0$; $\psi = \eta = 0$
````

````text
Title: Seawalls and stilts: a quantitative macro study of climate adaptation
Channel: body
Page: 39
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Model family: game_theory
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: stale_literature_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_model_specification_context
Formula context role: formula_regression_model_context
Empirical context role: model_specification
Section path: Calibration of the effectiveness of adaptation, $\theta$ Inline formula LaTeX: $\theta$ > 2. Federal disaster policy

Inline formula LaTeX: $h^{p} = \underline{h}^{p}$

## 5.2. Federal disaster policy

Federal aid for disaster relief decreases the damage households and firms experience from a storm, reducing their incentives to invest in adaptation capital. Federal subsidies for adaptation mitigate this moral hazard by increasing households' and firms
````

### 21. Sustainable investing with ESG rating uncertainty

- Channel: body
- Page: 1
- Distance: strict_cache_score:16.645
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.615
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.404
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.404
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: theory
- Document structure confidence: 0.24
- Document structure tags: ["data", "theory", "appendix", "conclusion", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: model_setup
- Content role tags: ["literature_map", "model_setup", "empirical_result", "research_question", "literature_gap"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "research_motivation", "research_gap", "literature_synthesis"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "draft_intro", "position_research_gap"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "claim_citation_mismatch", "translation_syntax_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2006-2021
- Citation span: 2006;2010;2015;2020;2021
- Topic: esg
- Topic tags: ["esg", "uncertainty", "asset", "return", "demand"]
- Attachment: 6GG8K8WP
- Parent attachment: 
- Record ID: cb841a59832d-body-00001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6GG8K8WP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6GG8K8WP/Avramov et al. 2022 - Sustainable investing with ESG rating uncertainty.pdf

Inline formula LaTeX preview:

````latex
$^{☆}$
````

````text
Title: Sustainable investing with ESG rating uncertainty
Channel: body
Page: 1
Section role: intro
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: literature_map
Evidence role: model_specification
Agent use: design_regression_model
Model family: game_theory
Variable role: measurement_variable
Design risk: translation_style_risk
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: literature_stream
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: Sustainable investing with ESG rating uncertainty $^{☆}$ Inline formula LaTeX: $^{☆}$ > Introduction

# Sustainable investing with ESG rating uncertainty $^{☆}$

Inline formula LaTeX: $^{☆}$

Doron Avramov $^{a,*}$ , Si Cheng $^{b}$ , Abraham Lioui $^{c}$ , Andrea Tarelli $^{d}$

$^{a}$ Interdisciplinary Center (IDC), Herzliya, Israel

$^{b}$ Chinese University of Hong Kong, Hong Kong

$^{c}$ EDHEC Business School and EDHEC & Scientific Beta Research Chair, Nice, France

$^{d}$ Catholic University of Milan, Milan, Italy

## ARTICL
````

### 22. Climate change and mutual fund voting on climate proposals

- Channel: body
- Page: 8
- Distance: strict_cache_score:16.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.833
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.732
- Document family tertiary: review
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.732
- Paper shape tertiary: review
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: results
- Document structure primary: results
- Document structure secondary: appendix
- Document structure confidence: 0.191
- Document structure tags: ["results", "appendix", "data", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Management Science
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: data_description
- Content role tags: ["concept_definition", "data_description", "estimation_design", "descriptive_pattern"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "theory_framing", "background_context", "data_source"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "build_theory", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: did
- Identification family: did
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable", "control_variable", "fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "translation_style_risk"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "translation_syntax_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2019-2021
- Citation span: 2019;2020;2021
- Topic: climate
- Topic tags: ["climate", "fund", "change", "proposals", "managers"]
- Attachment: 6W3BGFUW
- Parent attachment: 
- Record ID: e7ea9cc60117-body-00026
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6W3BGFUW/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6W3BGFUW/Di Giuli et al. 2025 - Climate change and mutual fund voting on climate proposals.pdf

Inline formula LaTeX preview:

````latex
$2^{\circ}$
````

````text
Title: Climate change and mutual fund voting on climate proposals
Channel: body
Page: 8
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: treatment_variable
Design risk: parallel_trends_needed
Contribution role: identification_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: literature_stream
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: Climate Change and Mutual Fund Voting on Climate Proposals > 1. Empirical Setting

Inline formula LaTeX: $2^{\circ}$

To illustrate the construction of the different cohorts, suppose that in 2020Q1, there is a temperature shock in Philadelphia and Miami (and that for all the funds located in these two cities it is their first temperature shock). The cohort would contain the votes on climate proposals from 2019Q1 to 2021Q1 by funds located in Philadelphia and Miami (treated votes) and the vo
````

### 23. Climate change: the ultimate challenge for economics

- Channel: body
- Page: 9
- Distance: strict_cache_score:16.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.417
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.457
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.457
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: results
- Document structure primary: results
- Document structure secondary: model
- Document structure confidence: 0.278
- Document structure tags: ["results", "model", "references", "framework", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: meta_analysis
- Content role primary: meta_analysis
- Content role secondary: concept_definition
- Content role tags: ["meta_analysis", "concept_definition", "model_setup"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "meta_analysis_evidence", "review_synthesis", "theory_framing"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "mine_meta_analysis", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: review_synthesis
- Identification family: review_synthesis
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "model_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "claim_citation_mismatch", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 1989-2018
- Citation span: 1989;2014;2016;2017;2018
- Topic: climate
- Topic tags: ["climate", "change", "carbon", "social", "cost"]
- Attachment: BTT3LA83
- Parent attachment: 
- Record ID: 1001ca44eaca-body-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BTT3LA83/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BTT3LA83/Nordhaus et al. 2019 - Climate change the ultimate challenge for economics.pdf

Inline formula LaTeX preview:

````latex
$1^{\circ}$; $2^{\circ}$; $1.5^{\circ}$; $3^{\circ}$; $6^{\circ}$
````

````text
Title: Climate change: the ultimate challenge for economics
Channel: body
Page: 9
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: meta_analysis
Evidence role: model_specification
Agent use: design_regression_model
Model family: review_synthesis
Identification family: review_synthesis
Design risk: translation_style_risk
Contribution role: frontier_map
Quality risk: stale_literature_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: Climate Change: The Ultimate Challenge for Economics $^{†}$ > B. The Astounding Finding of Shadow Prices and the Social Cost of Carbon

Scientists are particularly concerned about “tipping points” in the earth’s systems. These involve processes in which sudden or irreversible changes occur as systems cross thresholds. Many of these systems operate at such a large scale that they are effectively unmanageable by humans with existing technologies. Important global tipping points include the rapid melting of large ice sheets (such
````

### 24. Is the Risk of Sea Level Rise Capitalized in Residential Real Estate?

- Channel: body
- Page: 25
- Distance: strict_cache_score:16.145
- Section role: robustness
- Section role primary: other
- Section role secondary: robustness
- Section role tags: ["other", "robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.5
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.529
- Document family tertiary: theory
- Document family quaternary: mixed
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.529
- Paper shape tertiary: theory
- Paper shape quaternary: mixed
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: estimation
- Document structure confidence: 0.122
- Document structure tags: ["data", "estimation", "appendix", "discussion", "identification"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: data_description
- Content role tags: ["hypothesis_development", "data_description", "estimation_design", "empirical_result", "robustness_check"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "robustness_evidence"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_data_description_context
- Formula context role: formula_regression_model_context
- Empirical context role: data_description
- Model family: simulation
- Identification family: simulation
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "research_content_contribution", "identification_contribution", "data_contribution", "citation_support_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "stale_literature_risk", "translation_syntax_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 1985-2017
- Citation span: 1985;1995;2015;2017
- Topic: real
- Topic tags: ["real", "risk", "sea", "level", "rise"]
- Attachment: F284FH8A
- Parent attachment: 
- Record ID: 267151791664-body-00040
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/F284FH8A/rag_pack
- Zotero file: /Users/klause/Zotero/storage/F284FH8A/Murfin et al. 2020 - Is the Risk of Sea Level Rise Capitalized in Residential Real Estate.pdf

Inline formula LaTeX preview:

````latex
$8\%$; $10\mathrm{mm}$; $1.68\mathrm{km}$; $P - Pe^{-iTTI}$; $i$
````

````text
Title: Is the Risk of Sea Level Rise Capitalized in Residential Real Estate?
Channel: body
Page: 25
Section role: robustness
Section role primary: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: hypothesis_development
Evidence role: model_specification
Agent use: design_regression_model
Model family: simulation
Identification family: simulation
Design risk: translation_style_risk
Contribution role: mechanism_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: claim_support
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: Is the Risk of Sea Level Rise Capitalized in Residential Real Estate? > 4 Robustness

Table 3 uses the early sample of transactions from 1985 to 1995 and adjusts prices as before based on discount rates of $8\%$ and TTI implied by a baseline trend of 10 millimeters/year. As before, time to inundation is defined as elevation divided by a baseline trend plus local RSLR. Th
````

### 25. Rising temperatures, falling ratings: the effect of climate change on sovereign creditworthiness

- Channel: body
- Page: 44
- Distance: strict_cache_score:16.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.284
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.319
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.319
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.217
- Document structure tags: ["data", "model", "results", "related_work", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.857
- Document genre tags: ["research_article", "review_article"]
- Document language: en
- Record language: en
- Publication: Management Science
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: assumption_setup
- Content role tags: ["literature_gap", "assumption_setup", "model_setup", "data_description", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "research_gap", "theoretical_assumption", "model_setup"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "position_research_gap", "draft_intro"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "research_perspective_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "translation_syntax_risk"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1960-2021
- Citation span: 1960;2012;2014;2015;2018;2020;2021
- Topic: climate
- Topic tags: ["climate", "sovereign", "ratings", "change", "rcp"]
- Attachment: WDSTURUY
- Parent attachment: 
- Record ID: 2960921a0c6c-body-00063
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WDSTURUY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WDSTURUY/Klusak et al. 2023 - Rising temperatures, falling ratings the effect of climate change on sovereign creditworthiness.pdf

Inline formula LaTeX preview:

````latex
$22.6\%$; $7\%$; $13\%$
````

````text
Title: Rising temperatures, falling ratings: the effect of climate change on sovereign creditworthiness
Channel: body
Page: 44
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: Rising Temperatures, Falling Ratings: The Effect of Climate Change on Sovereign Creditworthiness* > Climate-economy models

A new body of research is emerging that combines climate science with long-run macroeconometric analyses of relationships between temperature and GDP growth at the country-level (Burke et al., 2015; Dell et al., 2012, 2014; Kalkuhl and Wenz 2020; Kahn et al., 2021). Such models are increasingly used to assess country-level impacts $^{27}$ of climate change and identif
````

### 26. Models or stars: the role of asset pricing models and heuristics in investor risk adjustment

- Channel: body
- Page: 24
- Distance: strict_cache_score:16.145
- Section role: model
- Section role primary: model
- Section role secondary: 
- Section role tags: ["model"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.344
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.38
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.38
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.258
- Document structure tags: ["model", "data", "framework", "results", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: theory_comparison
- Content role primary: theory_comparison
- Content role secondary: model_setup
- Content role tags: ["theory_comparison", "model_setup", "data_description", "empirical_result", "mechanism_explanation"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "model_setup"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_data_description_context
- Formula context role: formula_regression_model_context
- Empirical context role: data_description
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "research_perspective_contribution", "research_content_contribution", "data_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "translation_syntax_risk"]
- Paragraph function: mechanism_logic
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2013-2016
- Citation span: 2013;2014;2016
- Topic: models
- Topic tags: ["models", "ratings", "stars", "investor", "risk"]
- Attachment: SYR3QEPD
- Parent attachment: 
- Record ID: 5efe513f88f2-body-00035
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/SYR3QEPD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/SYR3QEPD/Evans et al. 2021 - Models or stars the role of asset pricing models and heuristics in investor risk adjustment.pdf

Inline formula LaTeX preview:

````latex
$D_{jk}$
````

````text
Title: Models or stars: the role of asset pricing models and heuristics in investor risk adjustment
Channel: body
Page: 24
Section role: model
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: theory_comparison
Evidence role: model_specification
Agent use: design_regression_model
Design risk: translation_style_risk
Contribution role: mechanism_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: mechanism_logic
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: Models or Stars: The Role of Asset Pricing Models and Heuristics in Investor Risk Adjustment > 4 Piecewise model horse race

Given the recent literature highlighting the important role of market segmentation in the mutual fund industry, $^{16}$ we divide the sample by brokers-sold versus direct-sold distribution channel, and report the results in Table A.2. We find that the Morningstar change mainly affects the self-directed investors,
````

### 27. CRISK: measuring the climate risk exposure of the financial system

- Channel: body
- Page: 8
- Distance: strict_cache_score:16.145
- Section role: other
- Section role primary: other
- Section role secondary: mechanism
- Section role tags: ["other", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.443
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.437
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.437
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: data
- Document structure confidence: 0.19
- Document structure tags: ["appendix", "data", "results", "model", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.933
- Document genre tags: ["research_article", "method_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: empirical_result
- Content role tags: ["model_setup", "empirical_result", "robustness_check", "mechanism_explanation", "method_procedure"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "conceptual_framework", "empirical_finding", "model_setup"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_mechanism", "interpret_results"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_model_specification_context
- Formula context role: formula_regression_model_context
- Empirical context role: model_specification
- Model family: moderation
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "research_content_contribution", "identification_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "translation_syntax_risk"]
- Paragraph function: mechanism_logic
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2012-2020
- Citation span: 2012;2020
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: UQDXAQSI
- Parent attachment: 
- Record ID: 6252de56f3b8-body-00032
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UQDXAQSI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UQDXAQSI/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

Inline formula LaTeX preview:

````latex
$w_{j}$; $p < 0.10$; $p < 0.05$; $p < 0.01$
````

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: body
Page: 8
Section role: other
Document structure: appendix
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Identification family: observational
Design risk: translation_style_risk
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: mechanism_logic
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_model_specification_context
Formula context role: formula_regression_model_context
Empirical context role: model_specification
Section path: CRISK: Measuring the climate risk exposure of the financial system $^{☆}$ Inline formula LaTeX: $^{☆}$ > 1. Loan portfolio climate beta

This relationship remains consistently strong (1) when we use the unlevered climate beta of firms to account for the firm's leverage (Table F.1), (2) when we compute loan shares based on utilized exposure instead of committed exposure (Table F.2), and (3) when we use the
````

### 28. CRISK: measuring the climate risk exposure of the financial system

- Channel: body
- Page: 8
- Distance: strict_cache_score:16.145
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.426
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.378
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.378
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: robustness
- Document structure confidence: 0.195
- Document structure tags: ["data", "robustness", "model", "estimation", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.652
- Document genre tags: ["research_article", "data_note", "method_article", "theory_article"]
- Document language: mixed
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: exclude_for_english_writing
- Style transfer: evidence_only_for_zh
- Style anchor eligible: False
- Evidence only for Chinese writing: True
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: en_evidence
- Chinese policy discourse: False
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "measurement_design", "data_description", "estimation_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "conceptual_framework", "empirical_finding", "data_variable_definition"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_mechanism", "interpret_results"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_mechanism_context
- Formula context role: formula_regression_model_context
- Empirical context role: mechanism
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "control_variable", "fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2020-2020
- Citation span: 2020
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-body-00043
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

Inline formula LaTeX preview:

````latex
$\beta_{it}^{Climate}$; $w_{j}$; $i$; $t$; $\mathrm{Beta}_{it} = \sum_{j\in J}w_{jt}\beta_{jt}^{\text{Climate}}$; $j$
````

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: body
Page: 8
Section role: data
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: hypothesis_development
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_mechanism_context
Formula context role: formula_regression_model_context
Empirical context role: mechanism
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 尽管 Y-14 data are confidential,

While climate betas are estimated daily, loan portfolio climate betas are computed quarterly, as Y-14 data are reported on a quarterly basis. To align frequencies, we aggregate the daily climate beta to a quarterly measure, defining the dependent variable, $\beta_{it}^{Climate}$ , as bank i's time-averaged daily cl
````

## Table evidence

### 1. Corporate accounting and reporting standard (revised)

- Channel: table
- Page: 107
- Distance: strict_cache_score:14.050
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.411
- Document family: mixed
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.314
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.314
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: identification
- Document structure primary: identification
- Document structure secondary: model
- Document structure confidence: 0.229
- Document structure tags: ["identification", "model", "data", "framework", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: 
- Authority tier: non_journal_source (50)
- Authority scope: non_journal
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: False
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_evidence
- Chinese policy discourse: False
- Content role: style_template
- Content role primary: style_template
- Content role secondary: 
- Content role tags: ["style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "table_blueprint", "specification_family", "model_specification"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: panel_regression
- Table design role: other
- Table style signature: panel_regression|other|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_context_unclassified
- Table context role: table_context_unclassified
- Formula context role: none
- Empirical context role: not_empirical_table
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise", "avoid_cross_paradigm_transfer"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1997-2003
- Citation span: 1997;1999;2000;2001;2002;2003
- Topic: ghg
- Topic tags: ["ghg", "emissions", "setting", "reporting", "notes"]
- Attachment: RT6CB59H
- Parent attachment: 
- Record ID: a600d676f4aa-table-00252
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RT6CB59H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RT6CB59H/Ranganathan et al. GHG protocol initiative team.pdf

Context window preview:

````text
[body:a600d676f4aa-body-00213 p.108 other] CO2e.com/Cantor Fitzgerald CODELCO Collier Shannon Scott Collins & Aikman Confederation of European Paper Industries Confederation of Indian Industry Conservation International Conservation International Consolidated Edison Company CRL Energy Ltd. Cumming Cockburn Limited Dalhousie University DEFRA/European Commission Deloitte & Touche Deloitte & Touche Deloitte & Touche Det Norske Veritas Det Norske Veritas Det Norske Veritas Det Norske Veritas Develop
````

````text
Title: Corporate accounting and reporting standard (revised)
Channel: table
Page: 107
Section role: other
Document structure: identification
Document genre: research_article
Document language: en
Record language: en
Authority tier: non_journal_source
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: panel_regression
Table design role: other
Table caption: Contributors
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_context_unclassified
Table context role: table_context_unclassified

Empirical/table context:
[body:a600d676f4aa-body-00213 p.108 other] CO2e.com/Cantor Fitzgerald CODELCO Collier Shannon Scott Collins & Aikman Confederation of European Paper Industries Confederation of Indian Industry Conservation International Conservation International Consolidated Edison Company CRL Energy Ltd. Cumming Cockburn Limited Dalhousie University DEFRA/European Commission Deloitte & Touche Deloitte & Touche D
````

### 2. News implied volatility and disaster concerns

- Channel: table
- Page: 57
- Distance: strict_cache_score:12.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.372
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.381
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.381
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.129
- Document structure tags: ["data", "results", "framework", "model", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: heterogeneity_analysis
- Content role primary: heterogeneity_analysis
- Content role secondary: style_template
- Content role tags: ["heterogeneity_analysis", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "robustness_evidence", "table_blueprint"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_heterogeneity", "learn_table_blueprint", "design_regression_model"]
- Table role: heterogeneity_analysis
- Table spec family: other
- Table design role: heterogeneity
- Table style signature: other|heterogeneity|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_heterogeneity_context
- Table context role: table_heterogeneity_context
- Formula context role: none
- Empirical context role: heterogeneity
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2016-2016
- Citation span: 2016
- Topic: about
- Topic tags: ["about", "here", "volatility", "disaster", "nvix"]
- Attachment: 5SH983DC
- Parent attachment: 
- Record ID: 4799a286257f-table-00011
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5SH983DC/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5SH983DC/Lucas et al. 2017 - News implied volatility and disaster concerns.pdf

Context window preview:

````text
[body:4799a286257f-body-00002 p.1 other] # Accepted Manuscript

## News implied volatility and disaster concerns

Asaf Manela, Alan Moreira

PII:

DOI:

S0304-405X(16)30175-1

10.1016/j.jfineco.2016.01.032
````

````text
Title: News implied volatility and disaster concerns
Channel: table
Page: 57
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: heterogeneity_analysis
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: heterogeneity_analysis
Table specification family: other
Table design role: heterogeneity
Table caption: Reported is the percentage of news implied volatility (NVIX) variance $[= \sum_{i \in C} h(i)]$ that each n-gram category C drives over the predict subsample.
Identification family: observational
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_heterogeneity_context
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: News implied volatility and disaster concerns $^{☆}$ Inline formula LaTeX: $^{☆}$ > Table 8

Empirical/table context:
[body:4799a286257f-body-00002 p.1 other] # Accepted Manuscript

## News implied volatility and disaster concerns

Asaf Man
````

### 3. Fintech credit markets around the world: size, drivers and policy issues

- Channel: table
- Page: 16
- Distance: strict_cache_score:9.615
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.818
- Document family: policy
- Document family primary: policy
- Document family secondary: empirical
- Document family confidence: 0.385
- Document family tertiary: application
- Document family quaternary: review
- Document family quinary: methodology
- Paper shape: policy
- Paper shape primary: policy
- Paper shape secondary: empirical
- Paper shape confidence: 0.385
- Paper shape tertiary: application
- Paper shape quaternary: review
- Paper shape quinary: methodology
- Document structure: conclusion
- Document structure primary: conclusion
- Document structure secondary: implications
- Document structure confidence: 0.267
- Document structure tags: ["conclusion", "implications", "framework", "related_work", "case_study"]
- Document genre: working_paper
- Document genre primary: working_paper
- Document genre secondary: research_article
- Document genre confidence: 0.833
- Document genre tags: ["working_paper", "research_article"]
- Document language: en
- Record language: en
- Publication: BIS Quarterly Review September
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: style_template
- Content role primary: style_template
- Content role secondary: 
- Content role tags: ["style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "table_blueprint", "specification_family", "model_design_logic"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: machine_learning
- Table design role: other
- Table style signature: machine_learning|other|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["table 2", "table2"]
- Context role: table_context_unclassified
- Table context role: table_context_unclassified
- Formula context role: none
- Empirical context role: not_empirical_table
- Model family: machine_learning
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "citation_support_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2015-2019
- Citation span: 2015;2016;2017;2018;2019
- Topic: credit
- Topic tags: ["credit", "fintech", "markets", "around", "world"]
- Attachment: X3MQM7CF
- Parent attachment: 
- Record ID: 47cab221c68a-table-00039
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/X3MQM7CF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/X3MQM7CF/Claessens et al. 2018 - Fintech credit markets around the world size, drivers and policy issues.pdf

Context window preview:

````text
[body:47cab221c68a-body-00029 p.15 other] consumers are involved. For example, in Australia and the Netherlands, fintech credit providers must apply for a specific licence (and meet the associated stricter requirements) to facilitate credit to consumers.

In the United States, platforms engaging in credit origination can be subject to licensing requirements in each state where they operate. For this reason, many platforms partner with banks to originate loans agreed online. There is a similar pr
````

````text
Title: Fintech credit markets around the world: size, drivers and policy issues
Channel: table
Page: 16
Section role: other
Document structure: conclusion
Document genre: working_paper
Document language: en
Record language: en
Publication: BIS Quarterly Review September
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: machine_learning
Table design role: other
Table caption: Selected features of dedicated fintech credit policy frameworks $^{1}$ Specific rules for fintech credit that are separate from pre-existing rules for other financial intermediaries. $^{2}$ New rules effective from 2019. Sources: CGFS-FSB (2017); national authorities
Model family: machine_learning
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_context_unclassified
Table context role: table_context_unclassified
Section path: Fintech credit markets around the world: size, drivers and policy i
````

### 4. Transition versus physical climate risk pricing in European financial markets: a text-based approach

- Channel: table
- Page: 35
- Distance: strict_cache_score:9.065
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.277
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.382
- Document family tertiary: review
- Document family quaternary: conceptual
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.382
- Paper shape tertiary: review
- Paper shape quaternary: conceptual
- Paper shape quinary: theory
- Document structure: results
- Document structure primary: results
- Document structure secondary: model
- Document structure confidence: 0.169
- Document structure tags: ["results", "model", "data", "framework", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The European Journal of Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: style_template
- Content role primary: style_template
- Content role secondary: 
- Content role tags: ["style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "table_blueprint", "specification_family", "model_specification"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: panel_regression
- Table design role: other
- Table style signature: panel_regression|other|panel|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: risk
- Topic tags: ["risk", "climate", "physical", "transition", "risks"]
- Attachment: Z5SIAY58
- Parent attachment: 
- Record ID: 857a8d0f16ee-table-00084
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Z5SIAY58/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Z5SIAY58/Bua et al. 2024 - Transition versus physical climate risk pricing in European financial markets a text-based approach.pdf

````text
Title: Transition versus physical climate risk pricing in European financial markets: a text-based approach
Channel: table
Page: 35
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: The European Journal of Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: panel_regression
Table design role: other
Table caption: Table A2. Physical risk and transition risk vocabularies list of acronyms. Note: Physical risk and transition risk summary vocabularies as in Figure 1 list of acronyms.
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other
Section path: Transition versus physical climate risk pricing in European financial markets: a text-based approach > A.2 Physical risk

Table caption: Table A2. Physical risk and transition risk vocabularies list of acronyms. Note: Physical risk and transition risk summary vocabularies as in Figure 1 list of acronyms.

Markdown table:
| Physical risk vocabulary acronyms |  |
| --- | --- |
| GHG | Greenhouse gas |
````

### 5. Corporate goodness and shareholder wealth

- Channel: table
- Page: 37
- Distance: strict_cache_score:8.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.471
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.508
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: mixed
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.508
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: mixed
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: data
- Document structure confidence: 0.2
- Document structure tags: ["related_work", "data", "results", "abstract", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: style_template
- Content role primary: style_template
- Content role secondary: 
- Content role tags: ["style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "table_blueprint", "specification_family", "model_specification"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: panel_regression
- Table design role: other
- Table style signature: panel_regression|other|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_context_unclassified
- Table context role: table_context_unclassified
- Formula context role: none
- Empirical context role: not_empirical_table
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2089-2089
- Citation span: 2089
- Topic: accepted
- Topic tags: ["accepted", "manuscript", "events", "insert", "here"]
- Attachment: LD922VLR
- Parent attachment: 
- Record ID: cd20898b1c62-table-00090
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/LD922VLR/rag_pack
- Zotero file: /Users/klause/Zotero/storage/LD922VLR/Krüger et al. 2015 - Corporate goodness and shareholder wealth.pdf

Context window preview:

````text
[body:cd20898b1c62-body-00076 p.39 other] # ACCEPTED MANUSCRIPT

## CARs and textual analysis (positive events)

Inline formula LaTeX: $c^{jk}$; $CAR_{it}^{j} = a^{jk} + b^{jk} \times Size_{it} + c^{jk} \times Textual_{it}^{k} + \epsilon_{it}^{jk}$; $CAR_{it}^{j}$; $Size_{it}$; $Textual_{it}^{k}$; $c^{jk}$; $c^{jk}$; $CAR_{it}^{j} = a^{jk} + b^{jk} \times Size_{it} + c^{jk} \times HighTextual_{it}^{jk} + \epsilon_{it}^{j}$; $HighTextual_{it}^{jk}$; $c^{jk}$; $^{*}p < 0.10$; $^{**}p < 0.05$; $^{*
````

````text
Title: Corporate goodness and shareholder wealth
Channel: table
Page: 37
Section role: other
Document structure: related_work
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: panel_regression
Table design role: other
Table caption: Textual analysis by issue area Table 11 This table provides a breakdown of the distribution of different types of words across the six issue areas. Panel A examines whether the average fraction of words used to describe events from a specific issue area is higher or lower than the average fraction across all issue areas. Panel B (C) repeats the exercise separately for negative (positive) event descriptions. The first row of Panel B, for instance, displays how the average fraction of words from a specific word category used to describe negative events from the community issue area deviates from the average fraction of words used to describe all events. Word categories are defined according to the Harvard IV-4 dictionary (see Section 6 for more details). The significance stars indicate whether the issue-area
````

### 6. Strength of words: Donald Trump's tweets, sanctions and Russia's ruble

- Channel: table
- Page: 23
- Distance: strict_cache_score:6.115
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.316
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.316
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.316
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: data
- Document structure confidence: 0.248
- Document structure tags: ["appendix", "data", "model", "framework", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Economic Behavior & Organization
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: style_template
- Content role primary: style_template
- Content role secondary: 
- Content role tags: ["style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "table_blueprint", "specification_family", "variable_role_map"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "audit_variable_roles", "design_regression_model"]
- Table role: other
- Table spec family: other
- Table design role: other
- Table style signature: other|other|controls|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2016-2018
- Citation span: 2016;2017;2018
- Topic: regime
- Topic tags: ["regime", "strength", "words", "donald", "trump"]
- Attachment: 3BC36RWS
- Parent attachment: 
- Record ID: 9e0dfcbfb26d-table-00067
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3BC36RWS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3BC36RWS/Afanasyev et al. 2021 - Strength of words Donald Trump's tweets, sanctions and Russia's ruble.pdf

````text
Title: Strength of words: Donald Trump's tweets, sanctions and Russia's ruble
Channel: table
Page: 23
Section role: other
Document structure: appendix
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Economic Behavior & Organization
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: other
Table design role: other
Table caption: Table E1 The US sanctions against Russia in the studied period excluding sanctions' extensions, sanctions against Crimea and diplomatic sanctions. Source: https://www.rferl.org/a/russia-sanctions-timeline/29/477/179.html.
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Section path: Strength of words: Donald Trump's tweets, sanctions and Russia's ruble > Table F1

Table caption: Table E1 The US sanctions against Russia in the studied period excluding sanctions' extensions, sanctions against Crimea and diplomatic sanctions. Source: https://www.rferl.org/a/russia-sanctions-timeline/29/477/179.html.

Markdown
````

### 7. Do corporate taxes hinder innovation?

- Channel: table
- Page: 61
- Distance: strict_cache_score:5.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.441
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.426
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.426
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: results
- Document structure primary: results
- Document structure secondary: data
- Document structure confidence: 0.188
- Document structure tags: ["results", "data", "assumptions", "model", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: style_template
- Content role primary: style_template
- Content role secondary: 
- Content role tags: ["style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "table_blueprint", "specification_family", "model_specification"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: panel_regression
- Table design role: other
- Table style signature: panel_regression|other|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_context_unclassified
- Table context role: table_context_unclassified
- Formula context role: none
- Empirical context role: not_empirical_table
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: innovation
- Topic tags: ["innovation", "taxes", "tax", "changes", "incentives"]
- Attachment: 5EU4Q2G3
- Parent attachment: 
- Record ID: f0332d1749b3-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5EU4Q2G3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5EU4Q2G3/Mukherjee et al. 2017 - Do corporate taxes hinder innovation.pdf

Context window preview:

````text
[body:f0332d1749b3-body-00002 p.1 other] # Accepted Manuscript

## Do Corporate Taxes Hinder Innovation?

Abhiroop Mukherjee, Manpreet Singh, Alminas Žaldokas

PII:

S0304-405X(17)30004-1

DOI: 10.1016/j.jfineco.2017.01.004
````

````text
Title: Do corporate taxes hinder innovation?
Channel: table
Page: 61
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: panel_regression
Table design role: other
Table caption: Panel A: Coincidence of tax changes
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_context_unclassified
Table context role: table_context_unclassified
Section path: ACCEPTED MANUSCRIPT > Table 11

Empirical/table context:
[body:f0332d1749b3-body-00002 p.1 other] # Accepted Manuscript

## Do Corporate Taxes Hinder Innovation?

Abhiroop Mukherjee, Manpreet Singh, Alminas Žaldokas

PII:

S0304-405X(17)30004-1

DOI: 10.1016/j.jfineco.2017.01.004

Table caption: Panel A: Coincidence of tax changes

Markdown table:
|  |  | Tax increases | Tax decreases |
| --- | --- | ---
````

### 8. Carry trades and global foreign exchange volatility

- Channel: table
- Page: 49
- Distance: strict_cache_score:5.595
- Section role: results
- Section role primary: results
- Section role secondary: 
- Section role tags: ["results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.6
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.592
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.592
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: results
- Document structure primary: results
- Document structure secondary: model
- Document structure confidence: 0.42
- Document structure tags: ["results", "model", "abstract", "appendix", "conclusion"]
- Document genre: commentary
- Document genre primary: commentary
- Document genre secondary: research_article
- Document genre confidence: 0.5
- Document genre tags: ["commentary", "research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: style_template
- Content role tags: ["empirical_result", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "table_blueprint", "specification_family"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: panel_regression
- Table design role: other
- Table style signature: panel_regression|other|panel|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "identification_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: risk
- Topic tags: ["risk", "volatility", "returns", "fx", "carry"]
- Attachment: NKM2AIF6
- Parent attachment: 
- Record ID: 93bde09fad3d-table-00066
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NKM2AIF6/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NKM2AIF6/Menkhoff et al. 2012 - Carry trades and global foreign exchange volatility.pdf

````text
Title: Carry trades and global foreign exchange volatility
Channel: table
Page: 49
Section role: results
Document structure: results
Document genre: commentary
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: panel_regression
Table design role: other
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other
Section path: B. Horse Races between Volatility and $HML_{FX}$ : A First Look Inline formula LaTeX: $HML_{FX}$ > Table II. Cross-Sectional Asset Pricing Results: Volatility Risk

Table caption:

Markdown table:
| Panel A: Factor Prices |  |  |  |  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
|  | All countries (with b-a) |  |  |  | Developed countries (with b-a) |  |  |  |  |
| GMM | DOL | VOL | $R^2$ | HJ-dist | GMM | DOL | VOL | $R^2$ | HJ-dist |
| b | 0.00 | -7.15 | 0.97 | 0.08 | b | 0.02 | -4.38 | 0.94 | 0.06 |
| s.e. | (0.05) | (2.96) |  | (0.79) | s.e. | (0.03) | (2.73) |  | (0.89) |
| λ | 0.21 | -0.07 |  |  | λ | 0.22 | -
````

### 9. Carry trades and global foreign exchange volatility

- Channel: table
- Page: 50
- Distance: strict_cache_score:5.595
- Section role: results
- Section role primary: results
- Section role secondary: 
- Section role tags: ["results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.6
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.592
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.592
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: results
- Document structure primary: results
- Document structure secondary: model
- Document structure confidence: 0.42
- Document structure tags: ["results", "model", "abstract", "appendix", "conclusion"]
- Document genre: commentary
- Document genre primary: commentary
- Document genre secondary: research_article
- Document genre confidence: 0.5
- Document genre tags: ["commentary", "research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: style_template
- Content role tags: ["empirical_result", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "table_blueprint", "specification_family"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: panel_regression
- Table design role: other
- Table style signature: panel_regression|other|panel|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "identification_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: risk
- Topic tags: ["risk", "volatility", "returns", "fx", "carry"]
- Attachment: NKM2AIF6
- Parent attachment: 
- Record ID: 93bde09fad3d-table-00067
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NKM2AIF6/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NKM2AIF6/Menkhoff et al. 2012 - Carry trades and global foreign exchange volatility.pdf

````text
Title: Carry trades and global foreign exchange volatility
Channel: table
Page: 50
Section role: results
Document structure: results
Document genre: commentary
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: panel_regression
Table design role: other
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other
Section path: B. Horse Races between Volatility and $HML_{FX}$ : A First Look Inline formula LaTeX: $HML_{FX}$ > Table III. Cross-Sectional Asset Pricing Results: Factor-mimicking Portfolio

Table caption:

Markdown table:
| Panel A: Factor Prices |  |  |  |  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| All countries (with b-a) |  |  |  |  | Developed countries (with b-a) |  |  |  |  |
| GMM | DOL | VOL | $R^2$ | HJ-dist | GMM | DOL | VOL | $R^2$ | HJ-dist |
| b | 0.00 | -0.71 | 0.97 | 0.08 | b | 0.01 | -0.58 | 0.97 | 0.06 |
| s.e. | (0.03) | (0.23) |  | (0.64) | s.e. | (0.03) | (0.26) |  | (0.86) |
| λ | 0.21 | -0.10 |  |  |
````

### 10. Does litigation risk shape environmental disclosure decisions? Evidence from peers’ environmental disclosure lawsuits

- Channel: table
- Page: 46
- Distance: strict_cache_score:5.582
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.375
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.412
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.412
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.192
- Document structure tags: ["data", "related_work", "results", "abstract", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Accounting Review
- Authority tier: field_leading (82)
- Authority scope: field_leading
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: style_template
- Content role primary: style_template
- Content role secondary: 
- Content role tags: ["style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "table_blueprint", "specification_family", "model_specification"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "learn_model_design", "design_regression_model"]
- Table role: other
- Table spec family: ols_fe
- Table design role: other
- Table style signature: ols_fe|other|fe|n|panel|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: environmental
- Topic tags: ["environmental", "disclosure", "litigation", "risk", "evidence"]
- Attachment: UIX9ADTY
- Parent attachment: 
- Record ID: 76921fee7a70-table-00073
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UIX9ADTY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UIX9ADTY/Robinson et al. 2025 - Does litigation risk shape environmental disclosure decisions Evidence from peers’ environmental di.pdf

````text
Title: Does litigation risk shape environmental disclosure decisions? Evidence from peers’ environmental disclosure lawsuits
Channel: table
Page: 46
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Accounting Review
Authority tier: field_leading
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: ols_fe
Table design role: other
Table caption: TABLE 4: Environmental Disclosure Litigation and Forward-Looking Disclosure Panel A: Environmental Disclosure Litigation and the Proportion of Forward-Looking Disclosure
Model family: panel_regression
Identification family: panel
Variable role: fixed_effect
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other

Table caption: TABLE 4: Environmental Disclosure Litigation and Forward-Looking Disclosure Panel A: Environmental Disclosure Litigation and the Proportion of Forward-Looking Disclosure

Markdown table:
| DEPVAR = | Pct Environmental FLS |  |  | Pct Climate FLS |  |  |
| --- | --- | --- | --- | --- | --- | --- |
| DEPVAR = | (1) | (2) | (3) | (4) | (5) | (6) |
| Affected Industry | -0.004(-0.634) |
````

## Formula evidence

### 1. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: formula
- Page: 43
- Distance: strict_cache_score:22.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: model_setup
- Content role tags: ["empirical_result", "model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: empirical_finding
- Evidence role tags: ["formula_interpretation", "empirical_finding", "model_setup", "model_design_logic", "model_specification"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: interpret_results
- Agent use tags: ["explain_formula", "interpret_results", "write_model", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\Delta \\mathrm{Rate}_{st}", "$\\Delta \\mathrm{Rate}_{st}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: claim_support
- Citation year range: 1999-2022
- Citation span: 1999;2009;2021;2022
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-formula-00217
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

Context window preview:

````text
[body:449bb0d68c1a-body-00076 p.43 other] n states. $^{41}$ Rates have grown 4 percentage points (p.p.) slower in high friction state relative to the other states over time. This may seem surprising given that high friction states have higher loss exposures (see Table IA.XXIV) and seemingly higher growth in expected losses (see Figure IA.1). $^{42}$

Inline formula LaTeX: $\Delta \mathrm{Rate}_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$; $\Delta Rate
````

Formula LaTeX:

````latex
\Delta \mathrm{Rate}_{st}
````

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: formula
Page: 43
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: model_contribution
Paragraph function: other
Citation support type: claim_support
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Pricing of Climate Risk Insurance > V.A. Decoupling of Rates from Risk

Formula (inline):
\Delta \mathrm{Rate}_{st}

Formula context:
[body:449bb0d68c1a-body-00076 p.43 other] n states. $^{41}$ Rates have grown 4 percentage points (p.p.) slower in high friction state relative to the other states over time. This may seem surprising given that high friction states have higher loss exposures (see Table IA.XXIV) and seemingly higher growth in expected losses (see Figure IA.1). $^{42}$

Inline formula LaTeX:
````

### 2. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: formula
- Page: 43
- Distance: strict_cache_score:22.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: model_setup
- Content role tags: ["empirical_result", "model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: empirical_finding
- Evidence role tags: ["formula_interpretation", "empirical_finding", "model_setup", "model_design_logic", "model_specification"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: interpret_results
- Agent use tags: ["explain_formula", "interpret_results", "write_model", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["P_{sT} = \\Pi_{t=2009}^{T}(1 + \\Delta Rate_{st})", "$P_{sT} = \\Pi_{t=2009}^{T}(1 + \\Delta Rate_{st})$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: claim_support
- Citation year range: 1999-2022
- Citation span: 1999;2009;2021;2022
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-formula-00222
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

Context window preview:

````text
[body:449bb0d68c1a-body-00076 p.43 other] e Table IA.XXIV) and seemingly higher growth in expected losses (see Figure IA.1). $^{42}$

Inline formula LaTeX: $\Delta \mathrm{Rate}_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$; $\Delta Rate_{st}$; $\Delta Rate_{st} = \sum_{i} Market Share_{ist-1} \times Rate \Delta Received_{ist}$; $P_{sT} = \Pi_{t=2009}^{T}(1 + \Delta Rate_{st})$

Inline formula LaTeX: $\Delta Rate_{st} = \sum_{i}$

Inline formula LaTeX:
````

Formula LaTeX:

````latex
P_{sT} = \Pi_{t=2009}^{T}(1 + \Delta Rate_{st})
````

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: formula
Page: 43
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: model_contribution
Paragraph function: other
Citation support type: claim_support
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Pricing of Climate Risk Insurance > V.A. Decoupling of Rates from Risk

Formula (inline):
P_{sT} = \Pi_{t=2009}^{T}(1 + \Delta Rate_{st})

Formula context:
[body:449bb0d68c1a-body-00076 p.43 other] e Table IA.XXIV) and seemingly higher growth in expected losses (see Figure IA.1). $^{42}$

Inline formula LaTeX: $\Delta \mathrm{Rate}_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$; $\Delta Rate_{st}$; $\Delta Rate_{st} = \sum_{i} Market Share_{ist-1} \times Rate \
````

### 3. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: formula
- Page: 43
- Distance: strict_cache_score:22.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: model_setup
- Content role tags: ["empirical_result", "model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: empirical_finding
- Evidence role tags: ["formula_interpretation", "empirical_finding", "model_setup", "model_design_logic", "model_specification"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: interpret_results
- Agent use tags: ["explain_formula", "interpret_results", "write_model", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\Delta \\mathrm{Rate}_{st})", "$\\Delta \\mathrm{Rate}_{st})$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: claim_support
- Citation year range: 1999-2022
- Citation span: 1999;2009;2021;2022
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-formula-00225
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

Context window preview:

````text
[body:449bb0d68c1a-body-00076 p.43 other] Rate_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$; $\Delta Rate_{st}$; $\Delta Rate_{st} = \sum_{i} Market Share_{ist-1} \times Rate \Delta Received_{ist}$; $P_{sT} = \Pi_{t=2009}^{T}(1 + \Delta Rate_{st})$

Inline formula LaTeX: $\Delta Rate_{st} = \sum_{i}$

Inline formula LaTeX: $Share_{ist-1} \times$

Inline formula LaTeX: $\Delta \mathrm{Rate}_{st})$

Inline formula LaTeX: $P_{sT} = \Pi_{t = 2009}^{T}(1 +$

## A.1. Sizing Up the Effects of Regula
````

Formula LaTeX:

````latex
\Delta \mathrm{Rate}_{st})
````

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: formula
Page: 43
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: model_contribution
Paragraph function: other
Citation support type: claim_support
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Pricing of Climate Risk Insurance > V.A. Decoupling of Rates from Risk

Formula (inline):
\Delta \mathrm{Rate}_{st})

Formula context:
[body:449bb0d68c1a-body-00076 p.43 other] Rate_{st}$

Inline formula LaTeX: $\Delta Rate_{st}$; $\Delta Rate_{st}$; $\Delta Rate_{st} = \sum_{i} Market Share_{ist-1} \times Rate \Delta Received_{ist}$; $P_{sT} = \Pi_{t=2009}^{T}(1 + \Delta Rate_{st})$

Inline formula LaTeX: $\Delta Rate_{st} = \sum_{i}$

Inline formula LaTeX: $Share_{ist-1} \times$

Inline formula LaTeX:
````

### 4. Learning, slowly unfolding disasters, and asset prices

- Channel: formula
- Page: 8
- Distance: strict_cache_score:16.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.373
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.356
- Document family tertiary: conceptual
- Document family quaternary: empirical
- Document family quinary: simulation
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.356
- Paper shape tertiary: conceptual
- Paper shape quaternary: empirical
- Paper shape quinary: simulation
- Document structure: model
- Document structure primary: model
- Document structure secondary: theory
- Document structure confidence: 0.425
- Document structure tags: ["model", "theory", "framework", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: empirical_result
- Content role tags: ["model_setup", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "empirical_finding", "model_design_logic", "model_specification"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "interpret_results", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\lambda_{t+1}", "$\\lambda_{t+1}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: theory_model
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2004-2019
- Citation span: 2004;2016;2019
- Topic: learning
- Topic tags: ["learning", "disasters", "asset", "prices", "moments"]
- Attachment: H4IF6BX8
- Parent attachment: 
- Record ID: f84093aa2405-formula-00211
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H4IF6BX8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H4IF6BX8/Ghaderi et al. 2022 - Learning, slowly unfolding disasters, and asset prices.pdf

Context window preview:

````text
[body:f84093aa2405-body-00023 p.7 other] }$ , various conditional moments can be computed in a semi-analytical way. Typically, calculating time-t conditional moments requires computing a time-t conditional expectation of a function with the following form:

Inline formula LaTeX: $\lambda_{t}$; $\pi_{t}$

Inline formula LaTeX: $s_{t+1}$; $\lambda_t$; $\pi_t$; $s_{t+1}$; $(\lambda_{t+1}, \pi_{t+1})$

As illustrated in Section 2.3, the conditional expectation of this general function can be written
````

Formula LaTeX:

````latex
\lambda_{t+1}
````

````text
Title: Learning, slowly unfolding disasters, and asset prices
Channel: formula
Page: 8
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: theory_model
Identification family: theory_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Learning, slowly unfolding disasters, and asset prices $^{☆}$ Inline formula LaTeX: $^{☆}$ > Calibration

Formula (inline):
\lambda_{t+1}

Context: Conditional on $(s_{t+1}, \lambda_t, \pi_t)$ , the distribution of $F_{t+1}$ is completely characterized by the distributions of $\epsilon_{t+1}^{\lambda}$ and $\Delta c_{t+1}$ . Specifically, under this conditioning, a shock to the jump intensity $\epsilon_{t+1}^{\lambda}$ pins down $\lambda_{t+1}$ and $\pi_{t+1}$ and, thus
````

### 5. Financial networks and contagion

- Channel: formula
- Page: 3
- Distance: strict_cache_score:15.595
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: 
- Research paradigm confidence: 1.0
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.667
- Document family tertiary: application
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.667
- Paper shape tertiary: application
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: theory
- Document structure confidence: 0.214
- Document structure tags: ["derivation", "theory", "appendix", "references", "framework"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["theory_article"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: formal_proposition
- Content role tags: ["model_setup", "formal_proposition", "proof_derivation"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "theoretical_proposition", "model_derivation", "proof_logic"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "write_theory_proposition", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["j", "$j$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: theory_model
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "formalization_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2005-2014
- Citation span: 2005;2014
- Topic: holdings
- Topic tags: ["holdings", "financial", "values", "distributions", "asset"]
- Attachment: M7UTXG44
- Parent attachment: 
- Record ID: 33d14e5fcd09-formula-00042
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/M7UTXG44/rag_pack
- Zotero file: /Users/klause/Zotero/storage/M7UTXG44/Elliott et al. 2014 - Financial networks and contagion.pdf

Context window preview:

````text
[body:33d14e5fcd09-body-00003 p.3 other] ion first falls below the face value of debt. There can be some regime of orderly write-down until a threshold where there is a disruption in the ability of the organization to operate, below which its value is reduced discontinuously, entering a regime of disorderly default. This is illustrated in Figure 3.

Inline formula LaTeX: $j$; $p_j$; $p_j$; $i$; $j$; $i$; $p_j$; $j$; $j$; $j$

More generally, the model is easily adapted to other sorts of liabilit
````

Formula LaTeX:

````latex
j
````

````text
Title: Financial networks and contagion
Channel: formula
Page: 3
Section role: other
Document structure: derivation
Document genre: theory_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: theory_model
Identification family: theory_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Online Appendix: Financial Networks and Contagion > Debt and Other Liabilities

Formula (inline):
j

Formula context:
[body:33d14e5fcd09-body-00003 p.3 other] ion first falls below the face value of debt. There can be some regime of orderly write-down until a threshold where there is a disruption in the ability of the organization to operate, below which its value is reduced discontinuously, entering a regime of disorderly default. This is illustrated in Figure 3.

Inline formula LaTeX: $j$;
````

### 6. Financial networks and contagion

- Channel: formula
- Page: 3
- Distance: strict_cache_score:15.595
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: 
- Research paradigm confidence: 1.0
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.667
- Document family tertiary: application
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.667
- Paper shape tertiary: application
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: theory
- Document structure confidence: 0.214
- Document structure tags: ["derivation", "theory", "appendix", "references", "framework"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["theory_article"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: formal_proposition
- Content role tags: ["model_setup", "formal_proposition", "proof_derivation"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "theoretical_proposition", "model_derivation", "proof_logic"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "write_theory_proposition", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["i", "$i$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: theory_model
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "formalization_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2005-2014
- Citation span: 2005;2014
- Topic: holdings
- Topic tags: ["holdings", "financial", "values", "distributions", "asset"]
- Attachment: M7UTXG44
- Parent attachment: 
- Record ID: 33d14e5fcd09-formula-00045
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/M7UTXG44/rag_pack
- Zotero file: /Users/klause/Zotero/storage/M7UTXG44/Elliott et al. 2014 - Financial networks and contagion.pdf

Context window preview:

````text
[body:33d14e5fcd09-body-00003 p.3 other] Also, we emphasize that the discontinuous failure costs need not be triggered at the point where the value of an organization first falls below the face value of debt. There can be some regime of orderly write-down until a threshold where there is a disruption in the ability of the organization to operate, below which its value is reduced discontinuously, entering a regime of disorderly default. This is illustrated in Figure 3.

Inline formula LaTeX: $j$;
````

Formula LaTeX:

````latex
i
````

````text
Title: Financial networks and contagion
Channel: formula
Page: 3
Section role: other
Document structure: derivation
Document genre: theory_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: theory_model
Identification family: theory_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Online Appendix: Financial Networks and Contagion > Debt and Other Liabilities

Formula (inline):
i

Formula context:
[body:33d14e5fcd09-body-00003 p.3 other] Also, we emphasize that the discontinuous failure costs need not be triggered at the point where the value of an organization first falls below the face value of debt. There can be some regime of orderly write-down until a threshold where there is a disruption in the ability of the organization to operate, below which its value is reduc
````

### 7. Pricing climate change exposure

- Channel: formula
- Page: 13
- Distance: strict_cache_score:15.095
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: mixed
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.368
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.455
- Document family tertiary: review
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.455
- Paper shape tertiary: review
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: estimation
- Document structure primary: estimation
- Document structure secondary: abstract
- Document structure confidence: 0.205
- Document structure tags: ["estimation", "abstract", "conclusion", "data", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Management Science
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: method_procedure
- Content role tags: ["model_setup", "method_procedure"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "method_design", "variable_role_map", "variable_definition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "write_methods", "audit_variable_roles", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["Sens^{CCE,SlopeD}", "$Sens^{CCE,SlopeD}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "method_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2011-2015
- Citation span: 2011;2014;2015
- Topic: exposure
- Topic tags: ["exposure", "risk", "climate", "change", "premium"]
- Attachment: 3EBLJYEF
- Parent attachment: 
- Record ID: 41d6951128cd-formula-00165
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3EBLJYEF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3EBLJYEF/Sautner et al. 2023 - Pricing climate change exposure.pdf

Context window preview:

````text
[body:41d6951128cd-body-00040 p.12 other] or CCExposure ( $RP_{t}^{Proxy}$ ) on the time-series values of the cross-sectional sensitivities of the risk quantities to CCExposure ( $Sens_{t}^{CCE,Risk}$ ). $RP_{t}^{Proxy}$ is estimated in the cross-sectional stage of the Fama–MacBeth procedure. We are interested in the $\gamma_{Risk}$ coefficients of the following regressions:

Inline formula LaTeX: $Sens_{t}^{CCE,Risk}$; $RP_{t}^{Proxy}$; $Sens_{t}^{CCE,Risk}$; $RP_{t}^{Proxy}$; $\gamma_{Risk}$
````

Formula LaTeX:

````latex
Sens^{CCE,SlopeD}
````

````text
Title: Pricing climate change exposure
Channel: formula
Page: 13
Section role: other
Document structure: estimation
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Variable role: measurement_variable
Design risk: possible_collinearity_stack
Contribution role: model_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Pricing Climate Change Exposure > 2. Explaining Conditional Risk Premium Dynamics

Formula (inline):
Sens^{CCE,SlopeD}

Context: Estimates of Model (10) are reported in Table 4 with the RET-based premium in columns (1) and (2), the MW-based premium in columns (3) and (4), and the GLB-based premium in columns (5) and (6). Three insights emerge. First, the sensitivities of the risk quantities to CCExposure in columns (1) and (2) are largely unrelated to the risk premium based on realized returns (RET) as reflected in
````

### 8. The climate in climate economics

- Channel: formula
- Page: 23
- Distance: strict_cache_score:13.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: conceptual
- Research paradigm primary: conceptual
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.286
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.333
- Document family tertiary: conceptual
- Document family quaternary: empirical
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.333
- Paper shape tertiary: conceptual
- Paper shape quaternary: empirical
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: framework
- Document structure confidence: 0.288
- Document structure tags: ["model", "framework", "data", "theory", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Review of Economic Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: assumption_setup
- Content role primary: assumption_setup
- Content role secondary: model_setup
- Content role tags: ["assumption_setup", "model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theoretical_assumption
- Evidence role tags: ["formula_interpretation", "theoretical_assumption", "model_setup", "model_design_logic", "model_specification"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_theory_assumptions
- Agent use tags: ["explain_formula", "write_theory_assumptions", "write_model", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["(\\frac{1+g}{1+r})^{t}\\Omega(T_{AT,t})", "$(\\frac{1+g}{1+r})^{t}\\Omega(T_{AT,t})$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: theory_model
- Identification family: theory_model
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "identification_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 1920-2021
- Citation span: 1920;2016;2021
- Topic: climate
- Topic tags: ["climate", "co", "dice", "test", "cases"]
- Attachment: E8899YZN
- Parent attachment: 
- Record ID: 43762c466eb2-formula-00320
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/E8899YZN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/E8899YZN/Folini et al. 2025 - The climate in climate economics.pdf

Context window preview:

````text
[body:43762c466eb2-body-00055 p.23 other] e on climate change, we assume that the temperature influences the economic activity via a damage function $\Omega(\cdot)$ that multiplies total output $Y_{t}^{\mathrm{Gross}}(\cdot)$ at time t. Given a constant interest rate r, and a constant growth rate of output, g, the present value of damages at some future date t is given by $(\frac{1+g}{1+r})^{t}\Omega(T_{AT,t})$ . In this section, we take $\frac{1+r}{1+g}$ as given, and refer to it simply as the
````

Formula LaTeX:

````latex
(\frac{1+g}{1+r})^{t}\Omega(T_{AT,t})
````

````text
Title: The climate in climate economics
Channel: formula
Page: 23
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: assumption_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: theory_model
Identification family: theory_model
Variable role: treatment_variable
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Temperature evolution as atmospheric $CO_{2}$ increases at 1% per year Inline formula LaTeX: $CO_{2}$ > THE SOCIAL COST OF CARBON IN PARTIAL EQUILIBRIUM

Formula (inline):
(\frac{1+g}{1+r})^{t}\Omega(T_{AT,t})

Context: Following the majority of the economic literature on climate change, we assume that the temperature influences the economic activity via a damage function $\Omega(\cdot)$ that multiplies total output $Y_{t}^{\mathrm{Gross}}(\cdot)$ at time
````

## Figure evidence

### 1. Segmented Housing Search

- Channel: figure
- Page: 18
- Distance: strict_cache_score:13.095
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.389
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.307
- Document family tertiary: empirical
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.307
- Paper shape tertiary: empirical
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.283
- Document structure tags: ["model", "data", "abstract", "identification", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: visual_framework
- Content role primary: visual_framework
- Content role secondary: 
- Content role tags: ["visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: conceptual_framework
- Evidence role tags: ["figure_framework", "conceptual_framework", "model_design_logic", "model_specification", "identification_strategy"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: search
- Topic tags: ["search", "segment", "housing", "segments", "level"]
- Attachment: RX9Z44PL
- Parent attachment: 
- Record ID: 3564cb582037-figure-00525
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RX9Z44PL/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RX9Z44PL/Piazzesi et al. 2020 - Segmented Housing Search.pdf

````text
Title: Segmented Housing Search
Channel: figure
Page: 18
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: visual_framework
Evidence role: figure_framework
Agent use: redraw_figure
Model family: panel_regression
Identification family: panel
Design risk: translation_style_risk
Contribution role: identification_contribution
Paragraph function: other
Section path: SEGMENTED HOUSING SEARCH* > Segment-Level Facts: Search-Breadth

Figure caption: Note: Figure shows scanned inventory by median searcher in each segment, presented as a share of total Bay Area inventory. In both panels, each dot corresponds to one segment. In the left panel, the horizontal axis shows the inventory in that segment as a fraction of total Bay Area inventory. The vertical axis shows the fraction of total Bay Area inventory scanned by the median searcher in that segment. The straight line is the 45-degree line. The right panel shows the geographic distribution of these segments. Dots for segments within the same zip code are arranged clockwise by price with the lowest priced segment at noon.

Image path: /Users/klause/Library/Application Support/mineru_wo
````

### 2. An experimental test of the Lucas asset pricing model

- Channel: figure
- Page: 25
- Distance: strict_cache_score:11.595
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.478
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.443
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.443
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: experiment
- Document structure primary: experiment
- Document structure secondary: model
- Document structure confidence: 0.15
- Document structure tags: ["experiment", "model", "results", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Review of Economic Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: visual_framework
- Content role primary: visual_framework
- Content role secondary: 
- Content role tags: ["visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: conceptual_framework
- Evidence role tags: ["figure_framework", "conceptual_framework", "variable_role_map", "variable_definition", "paper_structure"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "audit_variable_roles", "design_regression_model", "learn_dissertation_structure"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: paper_outline_logic
- Contribution role tags: ["paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: induced
- Topic tags: ["induced", "utility", "sessions", "linear", "asset"]
- Attachment: WJ9ZX2T8
- Parent attachment: 
- Record ID: 54f6bf2a2d02-figure-00602
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WJ9ZX2T8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WJ9ZX2T8/Crockett et al. 2019 - An experimental test of the Lucas asset pricing model.pdf

````text
Title: An experimental test of the Lucas asset pricing model
Channel: figure
Page: 25
Section role: other
Document structure: experiment
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: visual_framework
Evidence role: figure_framework
Agent use: redraw_figure
Variable role: treatment_variable
Design risk: translation_style_risk
Contribution role: paper_outline_logic
Paragraph function: other
Section path: The continuation probability $\pi$ Inline formula LaTeX: $\pi$ > Finding 5. In the linear induced utility treatment, the asset is “hoarded” by just a few subjects.

Figure caption: FIGURE 5 Distribution (by treatment) of mean shareholdings during the final two periods.

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WJ9ZX2T8/unzipped/images/d4d3da6075788f29ff6682f4ff962b8d37e3d81a2717048b2497a4eea40b2b5a.jpg
````

### 3. Does directed innovation mitigate climate damage? Evidence from U.S. agriculture

- Channel: figure
- Page: 46
- Distance: strict_cache_score:11.595
- Section role: results
- Section role primary: results
- Section role secondary: 
- Section role tags: ["results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.426
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.371
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.371
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: results
- Document structure primary: results
- Document structure secondary: model
- Document structure confidence: 0.26
- Document structure tags: ["results", "model", "data", "theory", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Quarterly Journal of Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: visual_framework
- Content role tags: ["empirical_result", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: empirical_finding
- Evidence role tags: ["figure_framework", "empirical_finding", "conceptual_framework", "results_figure", "model_design_logic"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "interpret_results", "learn_model_design", "design_regression_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: ii
- Topic tags: ["ii", "innovation", "iv", "vi", "damage"]
- Attachment: B5MC7VEG
- Parent attachment: 
- Record ID: f28506261d4f-figure-00311
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/B5MC7VEG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/B5MC7VEG/Moscona et al. 2023 - Does directed innovation mitigate climate damage Evidence from U.S. agriculture.pdf

````text
Title: Does directed innovation mitigate climate damage? Evidence from U.S. agriculture
Channel: figure
Page: 46
Section role: results
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: The Quarterly Journal of Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: figure_framework
Agent use: redraw_figure
Model family: panel_regression
Identification family: fixed_effects
Design risk: translation_style_risk
Contribution role: research_content_contribution
Paragraph function: other
Section path: THE QUARTERLY JOURNAL OF ECONOMICS > V.B. Results: Local Adaptation and Resilience

Figure caption: FIGURE VI Marginal Effect of County-Level Extreme Exposure as a Function of Innovation Exposure This figure reports the marginal effect of extreme-temperature exposure on (the log of) agricultural land values for quantiles of the innovation exposure distribution. The solid and dashed lines are 90% and 95% confidence intervals, respectively.

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/B5MC7VEG/unzipped/images/e69054a1cee6b52dff2419ed603d1bacd2bf6837c4160d7ec59ac5e1a4d7248a.jpg
````

## Reference evidence

### 1. “双碳”目标背景下基于ESG整合的投资组合研究

- Channel: reference
- Page: 18
- Distance: strict_cache_score:18.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.264
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.243
- Document family tertiary: review
- Document family quaternary: methodology
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.243
- Paper shape tertiary: review
- Paper shape quaternary: methodology
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.246
- Document structure tags: ["model", "abstract", "related_work", "framework", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "data_note", "review_article"]
- Document language: zh
- Record language: en
- Publication: 金融研究
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: en
- Chinese writing use: evidence_only
- English writing use: exclude_for_english_writing
- Style transfer: evidence_only_for_zh
- Style anchor eligible: False
- Evidence only for Chinese writing: True
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: en_evidence
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: moderation
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: esg
- Topic tags: ["esg", "组合", "整合", "投资", "green"]
- Attachment: RMW6KRMR
- Parent attachment: 
- Record ID: 3914995874ac-reference-entry-reference-0018-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RMW6KRMR/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RMW6KRMR/徐凤敏 et al. 2023 - “双碳”目标背景下基于ESG整合的投资组合研究.pdf

````text
Title: “双碳”目标背景下基于ESG整合的投资组合研究
Channel: reference
Page: 18
Section role: references
Document structure: model
Document genre: research_article
Document language: zh
Record language: en
Publication: 金融研究
Authority tier: zh_core
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: moderation
Design risk: avoid_cross_paradigm_transfer
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [17] Duque – Grisales, E. and Aguilera – Caracuel, J. 2021. “Environmental, Social and Governance (ESG) Scores and Financial Performance of Multilatinas: Moderating Effects of Geographic International Diversification and Financial Slack”, Journal of Business Ethics, 168:315 ~ 334.
````

### 2. ESG活动表现与企业升级

- Channel: reference
- Page: 18
- Distance: strict_cache_score:16.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.426
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.43
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.43
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.284
- Document structure tags: ["data", "mechanism", "model", "abstract", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "policy_report"]
- Document language: zh
- Record language: en
- Publication: 金融研究
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: en
- Chinese writing use: evidence_only
- English writing use: exclude_for_english_writing
- Style transfer: evidence_only_for_zh
- Style anchor eligible: False
- Evidence only for Chinese writing: True
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: en_evidence
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: moderation
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: esg
- Topic tags: ["esg", "development", "growth", "企业", "china"]
- Attachment: IYRBE2GI
- Parent attachment: 
- Record ID: 45c09bbd7ac6-reference-entry-reference-0025-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IYRBE2GI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IYRBE2GI/汪建新 et al. 2023 - ESG活动表现与企业升级.pdf

````text
Title: ESG活动表现与企业升级
Channel: reference
Page: 18
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: en
Publication: 金融研究
Authority tier: zh_core
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: moderation
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [24] Duque – Grisales, Eduardo, and Javier Aguilera – Caracuel. 2021. “Environmental, Social and Governance (ESG) Scores and Financial Performance of Multilatinas: Moderating Effects of Geographic International Diversification and Financial Slack”, Journal of Business Ethics, 168(2): 315 ~ 334.
````

### 3. Measuring economic policy uncertainty*

- Channel: reference
- Page: 35
- Distance: strict_cache_score:14.095
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.222
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.222
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: framework
- Document structure confidence: 0.195
- Document structure tags: ["model", "framework", "abstract", "conclusion", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Quarterly Journal of Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "variable_role_map", "variable_definition", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_variable_roles", "design_regression_model", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: unknown-unknown
- Citation span: 
- Topic: uncertainty
- Topic tags: ["uncertainty", "policy", "epu", "index", "our"]
- Attachment: TDP6JU5E
- Parent attachment: 
- Record ID: 1918fce37e5c-reference-entry-reference-0039-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/TDP6JU5E/rag_pack
- Zotero file: /Users/klause/Zotero/storage/TDP6JU5E/Baker et al. 2016 - Measuring economic policy uncertainty.pdf

````text
Title: Measuring economic policy uncertainty*
Channel: reference
Page: 35
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Quarterly Journal of Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- -Regulation: “regulation” OR “banking supervision” OR “Glass-Steagall” OR “tarp” OR “bank supervision” OR “thrift supervision” OR “Dodd-frank” OR “financial reform” OR “commodity futures trading commission” OR “cftc” OR “house financial services committee” OR “Basel” OR “capital requirement” OR “Volcker rule” OR “bank stress test” OR “securities and exchange commission” OR “sec” OR “deposit insurance” OR “fdic” OR “fslic” OR “ots” OR “occ” OR “firrea” OR “truth in lending” OR “union rights” OR “card check” OR “collective bargaining law” OR “national labor relations board” OR “nlrd” OR “minimum wage” OR “living wage” OR “right to work” OR “closed shop” OR “wages and hours” OR “workers compensation” OR “advanc
````

### 4. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: reference
- Page: 52
- Distance: strict_cache_score:13.595
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "variable_role_map", "variable_definition", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_variable_roles", "design_regression_model", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2014-2014
- Citation span: 2014
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-reference-entry-reference-0004-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: reference
Page: 52
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Autor, David H., Christopher J. Palmer, and Parag A. Pathak, 2014, Housing market spillovers: Evidence from the end of rent control in Cambridge, Massachusetts, Journal of Political Economy 122, 661–717.
````

### 5. 中国企业所得税的收入分配效应——基于一般均衡理论和模型

- Channel: reference
- Page: 23
- Distance: strict_cache_score:11.588
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.268
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.256
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.256
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.164
- Document structure tags: ["model", "data", "mechanism", "case_study", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "data_note"]
- Document language: zh
- Record language: mixed
- Publication: 数量经济技术经济研究
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: mixed
- Chinese writing use: mixed_check
- English writing use: exclude_for_english_writing
- Style transfer: check_language_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: mixed_check
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "contribution_boundary"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "model_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2011-2011
- Citation span: 2011
- Topic: 所得税
- Topic tags: ["所得税", "收入", "影响", "资本", "分配"]
- Attachment: KH58E45E
- Parent attachment: 
- Record ID: ebccd7f38fcc-reference-entry-reference-0039-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KH58E45E/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KH58E45E/娄 et al. 2025 - 中国企业所得税的收入分配效应——基于一般均衡理论和模型.pdf

````text
Title: 中国企业所得税的收入分配效应——基于一般均衡理论和模型
Channel: reference
Page: 23
Section role: references
Document structure: model
Document genre: research_article
Document language: zh
Record language: mixed
Publication: 数量经济技术经济研究
Authority tier: zh_core
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: game_theory
Design risk: avoid_cross_paradigm_transfer
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [38] Rausch S., Metcalf G. E., Reilly J. M., 2011, Distributional Impacts of Carbon Pricing: a General Equilibrium Approach with Micro-Data For Households [J], Energy Economics, 33, 20~33.
````

### 6. 地方政府债务扩张与系统性金融风险的触发机制

- Channel: reference
- Page: 19
- Distance: strict_cache_score:10.588
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: simulation
- Research paradigm confidence: 0.353
- Document family: empirical
- Document family primary: empirical
- Document family secondary: simulation
- Document family confidence: 0.289
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: simulation
- Paper shape confidence: 0.289
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: implications
- Document structure confidence: 0.175
- Document structure tags: ["mechanism", "implications", "simulation", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: mixed
- Publication: 中国工业经济
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: mixed
- Chinese writing use: mixed_check
- English writing use: exclude_for_english_writing
- Style transfer: check_language_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: mixed_check
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "contribution_boundary"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "model_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 1997-1997
- Citation span: 1997
- Topic: government
- Topic tags: ["government", "debt", "financial", "risk", "local"]
- Attachment: LNL28XFT
- Parent attachment: 
- Record ID: ffbb8e83ad22-reference-entry-reference-0022-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/LNL28XFT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/LNL28XFT/毛 et al. 2018 - 地方政府债务扩张与系统性金融风险的触发机制.pdf

````text
Title: 地方政府债务扩张与系统性金融风险的触发机制
Channel: reference
Page: 19
Section role: references
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: mixed
Publication: 中国工业经济
Authority tier: zh_core
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: game_theory
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [22]Carlstrom, C. T., and T. S. Fuerst. Agency Costs, Net Worth, and Business Fluctuations: A Computable General Equilibrium Analysis[J]. American Economic Review, 1997,87(5):893-910.
````

### 7. 气候冲击与企业违约风险：基于物理风险的视角

- Channel: reference
- Page: 18
- Distance: strict_cache_score:10.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.453
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.449
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.449
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: model
- Document structure confidence: 0.162
- Document structure tags: ["mechanism", "model", "abstract", "data", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.692
- Document genre tags: ["research_article", "commentary", "data_note"]
- Document language: zh
- Record language: zh
- Publication: 世界经济
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: direct_style_and_evidence
- Style anchor eligible: True
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "identification_strategy"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: machine_learning
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: risk
- Topic tags: ["risk", "climate", "corporate", "default", "风险"]
- Attachment: 5CKYBAVX
- Parent attachment: 
- Record ID: d4e1e03d1c9f-reference-entry-reference-0006-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5CKYBAVX/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5CKYBAVX/王文蔚 et al. 2025 - 气候冲击与企业违约风险：基于物理风险的视角.pdf

````text
Title: 气候冲击与企业违约风险：基于物理风险的视角
Channel: reference
Page: 18
Section role: references
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: machine_learning
Identification family: machine_learning_prediction
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 胡楠、薛付婧、王昊楠(2021):《管理者短视主义影响企业长期投资吗？——基于文本分析和机器学习》，《管理世界》第5期。
````

### 8. Level Playing Fields in International Financial Regulation

- Channel: reference
- Page: 43
- Distance: strict_cache_score:10.095
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.371
- Document family: theory
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.311
- Document family tertiary: empirical
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.311
- Paper shape tertiary: empirical
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: theory
- Document structure confidence: 0.167
- Document structure tags: ["model", "theory", "abstract", "appendix", "conclusion"]
- Document genre: benchmark
- Document genre primary: benchmark
- Document genre secondary: commentary
- Document genre confidence: 0.273
- Document genre tags: ["benchmark", "commentary", "theory_article", "research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "variable_role_map", "variable_definition", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_variable_roles", "design_regression_model", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2004-2009
- Citation span: 2004;2009
- Topic: playing
- Topic tags: ["playing", "level", "banks", "capital", "bank"]
- Attachment: R7WAT3CM
- Parent attachment: 
- Record ID: e5508e73690d-reference-entry-reference-0022-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/R7WAT3CM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/R7WAT3CM/MORRISON et al. 2009 - Level Playing Fields in International Financial Regulation.pdf

````text
Title: Level Playing Fields in International Financial Regulation
Channel: reference
Page: 43
Section role: references
Document structure: model
Document genre: benchmark
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Variable role: fixed_effect
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Morrison, Alan D., and Lucy White, 2009, Is deposit insurance a good thing and if so, who should pay for it? Working paper 2004-FE-08, Oxford Financial Research Center, University of Oxford.
````

### 9. Asset Pricing with Heterogeneous Consumers

- Channel: reference
- Page: 21
- Distance: strict_cache_score:10.095
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: conceptual
- Research paradigm primary: conceptual
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.286
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.484
- Document family tertiary: review
- Document family quaternary: conceptual
- Document family quinary: mixed
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.484
- Paper shape tertiary: review
- Paper shape quaternary: conceptual
- Paper shape quinary: mixed
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: model
- Document structure confidence: 0.211
- Document structure tags: ["appendix", "model", "theory", "conclusion", "intro"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: research_article
- Document genre confidence: 0.75
- Document genre tags: ["theory_article", "research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Political Economy
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "variable_role_map", "variable_definition", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_variable_roles", "design_regression_model", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 1992-1992
- Citation span: 1992
- Topic: asset
- Topic tags: ["asset", "pricing", "heterogeneous", "consumers", "cross"]
- Attachment: I536YJDP
- Parent attachment: 
- Record ID: f48a389ad42a-reference-entry-reference-0033-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I536YJDP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I536YJDP/Constantinides et al. 1996 - Asset Pricing with Heterogeneous Consumers.pdf

````text
Title: Asset Pricing with Heterogeneous Consumers
Channel: reference
Page: 21
Section role: references
Document structure: appendix
Document genre: theory_article
Document language: en
Record language: en
Publication: Journal of Political Economy
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Heaton, John, and Lucas, Deborah J. "The Effects of Incomplete Insurance Markets and Trading Costs in a Consumption-Based Asset Pricing Model." J. Econ. Dynamics and Control 16 (July–October 1992): 601–20.
````

### 10. 地方政府债务扩张与系统性金融风险的触发机制

- Channel: reference
- Page: 20
- Distance: strict_cache_score:10.088
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: simulation
- Research paradigm confidence: 0.353
- Document family: empirical
- Document family primary: empirical
- Document family secondary: simulation
- Document family confidence: 0.289
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: simulation
- Paper shape confidence: 0.289
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: implications
- Document structure confidence: 0.175
- Document structure tags: ["mechanism", "implications", "simulation", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: mixed
- Publication: 中国工业经济
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: mixed
- Chinese writing use: mixed_check
- English writing use: exclude_for_english_writing
- Style transfer: check_language_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: mixed_check
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "variable_role_map", "variable_definition", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_variable_roles", "design_regression_model", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2010-2010
- Citation span: 2010
- Topic: government
- Topic tags: ["government", "debt", "financial", "risk", "local"]
- Attachment: LNL28XFT
- Parent attachment: 
- Record ID: ffbb8e83ad22-reference-entry-reference-0032-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/LNL28XFT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/LNL28XFT/毛 et al. 2018 - 地方政府债务扩张与系统性金融风险的触发机制.pdf

````text
Title: 地方政府债务扩张与系统性金融风险的触发机制
Channel: reference
Page: 20
Section role: references
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: mixed
Publication: 中国工业经济
Authority tier: zh_core
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Variable role: control_variable
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [32]Meh, C. A., and K. Moran. The Role of Bank Capital in the Propagation of Shocks [J]. Journal of Economic Dynamics and Control, 2010, 34(3): 555–576.
````

### 11. 金融研究中自然语言处理技术的应用进展

- Channel: reference
- Page: 17
- Distance: strict_cache_score:9.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: application
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.35
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: review
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.35
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: review
- Document structure: algorithm
- Document structure primary: algorithm
- Document structure secondary: appendix
- Document structure confidence: 0.222
- Document structure tags: ["algorithm", "appendix", "model", "abstract", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "method_article", "tutorial", "policy_report"]
- Document language: zh
- Record language: mixed
- Publication: 系统工程理论与实践
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: mixed
- Chinese writing use: mixed_check
- English writing use: exclude_for_english_writing
- Style transfer: check_language_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: mixed_check
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "identification_strategy"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: machine_learning
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: nlp
- Topic tags: ["nlp", "语料", "文本", "应用", "financial"]
- Attachment: TF27EB6M
- Parent attachment: 
- Record ID: e8bc839a95f5-reference-entry-reference-0035-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/TF27EB6M/rag_pack
- Zotero file: /Users/klause/Zotero/storage/TF27EB6M/凌爱凡 et al. 2024 - 金融研究中自然语言处理技术的应用进展.pdf

````text
Title: 金融研究中自然语言处理技术的应用进展
Channel: reference
Page: 17
Section role: references
Document structure: algorithm
Document genre: research_article
Document language: zh
Record language: mixed
Publication: 系统工程理论与实践
Authority tier: zh_core
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: machine_learning
Identification family: machine_learning_prediction
Contribution role: reference_lineage
Quality risk: mature_topic_relabeling_risk
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [30] Choi J, Menon A, Tabakovic H. Using machine learning to revisit the diversification-performance relationship[J]. Strategic Management Journal, 2021, 42(9): 1632–1661.
````

### 12. 金融研究中自然语言处理技术的应用进展

- Channel: reference
- Page: 27
- Distance: strict_cache_score:9.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: application
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.35
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: review
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.35
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: review
- Document structure: algorithm
- Document structure primary: algorithm
- Document structure secondary: appendix
- Document structure confidence: 0.222
- Document structure tags: ["algorithm", "appendix", "model", "abstract", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "method_article", "tutorial", "policy_report"]
- Document language: zh
- Record language: mixed
- Publication: 系统工程理论与实践
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: mixed
- Chinese writing use: mixed_check
- English writing use: exclude_for_english_writing
- Style transfer: check_language_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: mixed_check
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "identification_strategy"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: machine_learning
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: nlp
- Topic tags: ["nlp", "语料", "文本", "应用", "financial"]
- Attachment: TF27EB6M
- Parent attachment: 
- Record ID: e8bc839a95f5-reference-entry-reference-0114-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/TF27EB6M/rag_pack
- Zotero file: /Users/klause/Zotero/storage/TF27EB6M/凌爱凡 et al. 2024 - 金融研究中自然语言处理技术的应用进展.pdf

````text
Title: 金融研究中自然语言处理技术的应用进展
Channel: reference
Page: 27
Section role: references
Document structure: algorithm
Document genre: research_article
Document language: zh
Record language: mixed
Publication: 系统工程理论与实践
Authority tier: zh_core
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: machine_learning
Identification family: machine_learning_prediction
Contribution role: reference_lineage
Quality risk: mature_topic_relabeling_risk
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [5] Choi J, Menon A, Tabakovic H. Using machine learning to revisit the diversification-performance relationship[J]. Strategic Management Journal, 2021, 42(9): 1632–1661.
````

### 13. Equilibrium Cross Section of Returns

- Channel: reference
- Page: 41
- Distance: strict_cache_score:9.595
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.387
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.298
- Document family tertiary: methodology
- Document family quaternary: simulation
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.298
- Paper shape tertiary: methodology
- Paper shape quaternary: simulation
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: appendix
- Document structure confidence: 0.139
- Document structure tags: ["derivation", "appendix", "model", "results", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: Journal of Political Economy
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "contribution_boundary"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "model_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 1995-1995
- Citation span: 1995
- Topic: returns
- Topic tags: ["returns", "stock", "equilibrium", "cross", "prices"]
- Attachment: PRHXWLWU
- Parent attachment: 
- Record ID: 3eb1c2ee25f7-reference-entry-reference-0045-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PRHXWLWU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PRHXWLWU/Gomes et al. 2003 - Equilibrium Cross Section of Returns.pdf

````text
Title: Equilibrium Cross Section of Returns
Channel: reference
Page: 41
Section role: references
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Political Economy
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: game_theory
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Rouwenhorst, K. Geert. “Asset Pricing Implications of Equilibrium Business Cycle Models.” In Frontiers of Business Cycle Research, edited by Thomas F. Cooley. Princeton, N.J.: Princeton Univ. Press, 1995.
````

### 14. Financial networks and contagion

- Channel: reference
- Page: 37
- Distance: strict_cache_score:9.595
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.5
- Document family: theory
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: derivation
- Document structure confidence: 0.246
- Document structure tags: ["model", "derivation", "theory", "results", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "variable_role_map", "variable_definition", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_variable_roles", "design_regression_model", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 1989-1989
- Citation span: 1989
- Topic: cross
- Topic tags: ["cross", "holdings", "values", "cascades", "integration"]
- Attachment: QXVKEAFL
- Parent attachment: 
- Record ID: 4ce8bbe881f2-reference-entry-reference-0013-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QXVKEAFL/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QXVKEAFL/Elliott et al. 2014 - Financial Networks and Contagion.pdf

````text
Title: Financial networks and contagion
Channel: reference
Page: 37
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Brioschi, Francesco, Luigi Buzzacchi, and Massimo M. Colombo. 1989. “Risk Capital Financing and the Separation of Ownership and Control in Business Groups.” Journal of Banking and Finance 13(4–5): 747–72.
````

### 15. Housing, consumption and asset pricing

- Channel: reference
- Page: 49
- Distance: strict_cache_score:9.595
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.32
- Document family tertiary: theory
- Document family quaternary: simulation
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.32
- Paper shape tertiary: theory
- Paper shape quaternary: simulation
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.276
- Document structure tags: ["data", "model", "theory", "related_work", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "contribution_boundary"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "model_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 1997-1997
- Citation span: 1997
- Topic: housing
- Topic tags: ["housing", "consumption", "returns", "asset", "composition"]
- Attachment: VVYL53I9
- Parent attachment: 
- Record ID: d03718150487-reference-entry-reference-0034-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VVYL53I9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VVYL53I9/Piazzesi et al. 2007 - Housing, consumption and asset pricing.pdf

````text
Title: Housing, consumption and asset pricing
Channel: reference
Page: 49
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: game_theory
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [33] McGrattan, Ellen R., Richard Rogerson, and Randall Wright (1997). “An Equilibrium Model of the Business Cycle with Household Production and Fiscal Policy.” International Economic Review 38, pp. 267-290.
````

### 16. 新能源电力的经济和碳排放效应分析——基于量化空间模型的研究

- Channel: reference
- Page: 18
- Distance: strict_cache_score:9.588
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.264
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.236
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.236
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.25
- Document structure tags: ["model", "abstract", "data", "appendix", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.562
- Document genre tags: ["research_article", "commentary", "review_article"]
- Document language: zh
- Record language: mixed
- Publication: 管理世界
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
- Style language: mixed
- Chinese writing use: mixed_check
- English writing use: exclude_for_english_writing
- Style transfer: check_language_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: mixed_check
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "model_design_logic", "model_specification", "contribution_boundary"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "learn_model_design", "design_regression_model", "audit_model_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "model_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 1995-1995
- Citation span: 1995
- Topic: energy
- Topic tags: ["energy", "new", "generation", "real", "新能源"]
- Attachment: AV4996ZY
- Parent attachment: 
- Record ID: 0b674f13454f-reference-entry-reference-0032-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AV4996ZY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AV4996ZY/段玉婉 et al. 2025 - 新能源电力的经济和碳排放效应分析——基于量化空间模型的研究.pdf

````text
Title: 新能源电力的经济和碳排放效应分析——基于量化空间模型的研究
Channel: reference
Page: 18
Section role: references
Document structure: model
Document genre: research_article
Document language: zh
Record language: mixed
Publication: 管理世界
Authority tier: zh_core
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: game_theory
Design risk: avoid_cross_paradigm_transfer
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- (46) Rouwenhorst, K., 1995, “Asset Pricing Implications of Equilibrium Business Cycle Models”, in Cooley, T., eds: Frontiers of Business Cycle Research, Princeton: Princeton University Press.
````
