# MinerU Evidence Pack

- Query: 气候风险 极端降雨 自然灾害 财产保险 保险需求 保险公司 承保 定价 赔付 资本 再保险 风险转移 市场份额 业务配置
- Generated: 2026-08-21T00:30:42
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 65
- Unique sources: 14
- Unique titles: 14
- Unique journals: 5
- Source diversity: 0.215
- High-authority source share: 1.0
- Year range: 2017-2060
- Recent 5y share: 0.569
- Recent 10y share: 0.8
- Top-5 source share: 0.785
- Channel counts: body=24, reference=24, table=8, formula=6, figure=3
- Document languages: en=26, zh=21, mixed=18
- Record languages: en=44, zh=18, mixed=3
- Authority tiers: top_journal=65
- Source use roles: en_style_anchor=26, en_evidence=18, zh_evidence=18, mixed_check=3
- Citation support types: frontier_lineage=24, citation_cluster=21, literature_stream=10, measurement_precedent=6, data_source=2, method_precedent=2
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70, top5_source_concentration_above_0_45
- Draft gate: DRAFT_BLOCKED
- Required readiness: full_paper_reference_system_candidate
- Allowed use: local paragraph, subsection, or narrow design comparison
- Required next step: run broader field and close-paper searches before drafting major sections
- Warnings: not_enough_unique_sources_for_50_70_reference_paper, same_sources_repeat_too_often, top5_sources_too_concentrated

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; retrieval repeats the same sources too often; top sources are over-concentrated; imitation would be noisy or narrow
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. Firm-level climate change exposure

- Channel: body
- Page: 5
- Distance: strict_cache_score:3.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: proof_derivation
- Content role tags: ["literature_gap", "proof_derivation", "method_procedure", "data_description", "identification_logic"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: research_gap
- Evidence role tags: ["abstract_summary", "research_gap", "proof_logic", "model_derivation", "method_design"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_abstract", "position_research_gap", "draft_intro", "write_theory_proposition", "write_model"]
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
- Model family: qualitative_case
- Identification family: qualitative_case
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "formalization_contribution", "research_perspective_contribution", "identification_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: abstract_method
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2006-2022
- Citation span: 2006;2016;2020;2021;2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 5
Section role: abstract
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: abstract_summary
Agent use: draft_abstract
Model family: qualitative_case
Identification family: qualitative_case
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: abstract_method
Logic progression: list_like
Citation support type: citation_cluster
Section path: 企业层面的气候变化风险敞口 > 摘要

绿色技术就业创造的效应同样延伸至绿色专利申请领域。气候变化暴露程度每增加一个标准差，次年绿色专利数量将增长72%。这一发现再次源于那些拥有更多机遇和监管压力的企业。高暴露企业并非简单地在各领域扩大招聘规模，其整体创新水平也未显著提升。事实上，暴露程度较高的企业在非绿色技术领域雇佣更少人员，产生的非绿色专利数量也更少。

其余两项应用将气候变化暴露与金融市场结果相关联。我们首先证明，所测量的暴露程度与期权市场的风险及风险溢价存在关联。这种关联性具有合理性，因为包括气候政策在内的监管政策不确定性已被期权市场定价（Kelly, Pastor 和 Veronesi (2016), Ilhan, Sautner 和 Vilkov (2021)）。同样，绿色技术或可再生能源投资也充满不确定性。把握这些机遇若成功将带来显著收益，失败则导致巨大损失。因此，测量得到的暴露程度与投资者对冲极端气候风险的倾向和 / 或押注气候结果的投机行为相关是合理的。事实上，对于高整体暴露企业的股票期权，尾部风险区域的定价相对更高。在具有高机遇暴露的企业中，投资者愿意支付（方差风险）溢价的现象类似。相比之下，高监管暴露企业的效应虽较小但仍具统计显著性。这一发现印证了某些高监管暴露企业既面临下行风险（源于监管压力），又具备上行潜力（通过创新活动）的观点。

我们还记录了一个反映气候变化总体暴露水平创新的因子条件定价。对该因子具有较高贝塔值的公司，面临与气候相关领域未来发
````

### 2. Firm-level climate change exposure

- Channel: body
- Page: 7
- Distance: strict_cache_score:3.145
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "method_procedure", "measurement_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "index_measurement", "research_gap", "background_context"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "build_measurement_index", "draft_intro", "position_research_gap"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: index_measurement
- Identification family: machine_learning_prediction
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2010-2023
- Citation span: 2010;2016;2020;2021;2022;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00018
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 7
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: data_source
Agent use: write_methods
Model family: index_measurement
Identification family: machine_learning_prediction
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 企业层面的气候变化风险敞口 > C. 公众对气候变化关注度的数据

The rest of the paper proceeds as follows. Section I describes the data. Section II presents our method to quantify firm-level climate change exposure. Section III validates the exposure measures. Section IV presents a variance decomposition of the exposure measures and addresses measurement error. Section V presents four applications of the exposure measures. Section VI concludes.

## I. Data

## A. Data on Earnings Conference Calls

We u
````

### 3. Firm-level climate change exposure

- Channel: body
- Page: 11
- Distance: strict_cache_score:3.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: concept_definition
- Content role tags: ["agenda_setting", "concept_definition", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: research_gap
- Evidence role primary: research_gap
- Evidence role secondary: background_context
- Evidence role tags: ["research_gap", "background_context", "theory_framing", "method_design", "algorithm_detail"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_literature_review", "write_methods"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "identification_contribution", "measurement_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2008-2023
- Citation span: 2008;2017;2019;2021;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00028
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 11
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: research_gap
Agent use: draft_intro
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: moderate
Citation support type: citation_cluster
Section path: 企业层面的气候变化风险敞口 > B. Construction of Climate Change Exposure Measures

To address these challenges, we adapt the keyword discovery algorithm proposed in King, Lam, and Roberts (2017). $^{19}$ This algorithm does not require a comprehensive “climate change” training library, but rather only a small set of “initial” bigrams (see Table IA.III). These initial bigrams are chosen because they relate unambiguously to climate change. The algorithm then uses these initial bigrams to search for new bigrams that also likely indicate climate change conversation and searches directly in the transcripts. Because each
````

### 4. Firm-level climate change exposure

- Channel: body
- Page: 1
- Distance: strict_cache_score:2.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: 
- Content role tags: ["abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: research_gap
- Evidence role tags: ["abstract_summary", "research_gap", "empirical_table", "table_style", "index_measurement"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_abstract", "position_research_gap", "draft_intro", "learn_empirical_table_style", "interpret_results"]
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
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect", "measurement_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "identification_contribution", "citation_support_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "mature_topic_relabeling_risk", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2000-2023
- Citation span: 2000;2002;2006;2010;2016;2017;2019;2020;2021;2022;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 1
Section role: abstract
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: abstract_digest
Evidence role: abstract_summary
Agent use: draft_abstract
Model family: panel_regression
Identification family: fixed_effects
Variable role: fixed_effect
Contribution role: author_claimed_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: Abstract

We develop a method that identifies the attention paid by earnings call participants to firms' climate change exposures. The method adapts a machine learning keyword discovery algorithm and captures exposures related to opportunity, physical, and regulatory shocks associated with climate change. The measures are available for more than 10,000 firms from 34 countries between 2002 and 2020. We show that the measures are useful in predicting important real outcomes related to the net-zero transition, in particular, job creation in disruptive green technologies and green patenting, and that they
````

### 5. Firm-level climate change exposure

- Channel: body
- Page: 6
- Distance: strict_cache_score:2.145
- Section role: data
- Section role primary: abstract
- Section role secondary: data
- Section role tags: ["abstract", "data"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: False
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "abstract_summary", "index_measurement", "theory_framing"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "draft_abstract", "build_measurement_index", "build_theory"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2016-2022
- Citation span: 2016;2020;2021;2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 6
Section role: data
Section role primary: abstract
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: data_source
Agent use: write_methods
Identification family: machine_learning_prediction
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 企业层面的气候变化风险敞口 > A. 盈利电话会议数据

Most closely related to our paper is the contemporaneous work by Li et al. (2021, LSTY), who also use earnings calls to identify climate risks. We diverge 获得该因子的正向平均条件风险溢价，更重要的是，发现风险溢价存在显著的时间序列波动性。8

我们通过文本提取气候相关信息的关键词发现方法，为同期研究提供了另一种思路——这些研究试图依赖自然语言处理（NLP）的其他技术突破实现相同目标。包括我们在内的所有工作都基于一个共识：标准 NLP 方法不适用于小众语言领域，即高度专业化、技术性词汇在不同文本来源中存在显著差异的情况（Varini 等人（2020），Webersinke 等人（2021））。当涉及复杂、模糊且快速演变的主题术语时，这些障碍会进一步加剧。在现有替代方案中，使用预训练语言模型学习语言模式颇具前景。研究者在特定领域（如气候变化）实施这种预训练方法时，相较于使用大型通用语料库，已取得一
````

### 6. Firm-level climate change exposure

- Channel: body
- Page: 24
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: measurement_design
- Content role tags: ["literature_gap", "measurement_design", "data_description", "empirical_result", "descriptive_pattern"]
- Evidence role: data_variable_definition
- Evidence role primary: data_variable_definition
- Evidence role secondary: formula_interpretation
- Evidence role tags: ["data_variable_definition", "formula_interpretation", "research_gap", "measurement_design", "index_measurement"]
- Agent use: write_variable_definition
- Agent use primary: write_variable_definition
- Agent use secondary: build_measurement_index
- Agent use tags: ["write_variable_definition", "build_measurement_index", "position_research_gap", "draft_intro", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_variable_definition_context
- Table context role: none
- Formula context role: formula_variable_definition_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_perspective_contribution", "research_content_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2002-2023
- Citation span: 2002;2008;2011;2013;2015;2017;2020;2021;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00058
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Inline formula LaTeX preview:

````latex
$^{®}$
````

````text
Title: Firm-level climate change exposure
Channel: body
Page: 24
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: data_variable_definition
Agent use: write_variable_definition
Model family: panel_regression
Identification family: panel
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_variable_definition_context
Formula context role: formula_variable_definition_context
Section path: 企业层面的气候变化风险敞口 > B.3. 气候变化风险敞口与碳排放

在面板 B 中，CCExposure $^{Opp}$ 的时间序列与整体指标走势相似：CCExposure $^{Opp}$ 呈上升趋势，尤其在样本初期表现明显。面板 C 显示，CCExposure $^{Reg}$ 在 2002 至 2008 年间增长，2011 至 2013 年间围绕显著较低水平波动，2015 年（《巴黎协定》签署年）出现峰值，2017 年后持续上升趋势。这与关于实现《巴黎协定》目标的政策讨论日益强化相一致。面板 D 中，CCExposure $^{Phy}$ 较其他指标波动更大，但仍保持总体上升趋势。值得注意的是，CCExposure $^{Phy}$ 并未强烈反映重大气候事件。例如，虽然美国主要飓风（如卡特里娜、桑迪、哈维）过后会出现跃升，但这些跃升存在明显滞后。该模式表明 CCExposure $^{Phy}$ 主要反映企业特定物理气候事件暴露度（如局部热浪或干旱）。

## B.3. 气候变化风险敞口与碳排放

我们探
````

### 7. CRISK: measuring the climate risk exposure of the financial system

- Channel: body
- Page: 4
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: data
- Section role secondary: other
- Section role tags: ["data", "other"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "data_description", "variable_definition", "method_procedure"]
- Evidence role: data_variable_definition
- Evidence role primary: data_variable_definition
- Evidence role secondary: data_source
- Evidence role tags: ["data_variable_definition", "data_source", "index_measurement", "theory_framing", "background_context"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: build_measurement_index
- Agent use tags: ["write_methods", "build_measurement_index", "extract_data_sources", "build_theory", "write_literature_review"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: measurement_contribution
- Contribution role tags: ["measurement_contribution", "data_contribution", "method_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2020-2024
- Citation span: 2020;2021;2022;2024
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-body-00026
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: body
Page: 4
Section role: other
Section role primary: data
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: data_variable_definition
Agent use: write_methods
Design risk: measurement_validity_needed
Contribution role: measurement_contribution
Paragraph function: data_method
Logic progression: moderate
Citation support type: literature_stream
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 棕色减去绿色因子

Every stress test begins with designing scenarios. To build market-based climate stress scenarios, we build upon studies on forming climate hedge portfolios (e.g., Engle et al., 2020; Alekseev et al., 2022; Nard et al., 2024; Litterman, 2021). These studies construct portfolios that are expected to rise in value as climate risk increases. Focusing on policy-driven climate transition risks, we form climate risk factors by taking a short position in such climate hedge portfolios or in the factors correlated with them. While our framework is flexible, so that other existing measures can be used, market-based return factors have dis
````

### 8. CRISK: measuring the climate risk exposure of the financial system

- Channel: body
- Page: 5
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "method_procedure", "algorithm_design", "data_description"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: background_context
- Evidence role tags: ["theory_framing", "background_context", "measurement_design", "index_measurement", "method_design"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_literature_review
- Agent use tags: ["build_theory", "write_literature_review", "build_measurement_index", "write_methods", "evaluate_algorithm"]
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
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: measurement_contribution
- Contribution role tags: ["measurement_contribution", "data_contribution", "method_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: list_like_prose_risk
- Quality risk tags: ["list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: data_method
- Logic progression: list_like
- Citation support type: measurement_precedent
- Citation year range: 2010-2050
- Citation span: 2010;2015;2020;2021;2050
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-body-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: body
Page: 5
Section role: other
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: theory_framing
Agent use: build_theory
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: measurement_contribution
Quality risk: list_like_prose_risk
Paragraph function: data_method
Logic progression: list_like
Citation support type: measurement_precedent
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 棕色减去绿色因子

## 3.1. Climate transition risk factors

We construct four climate transition risk factors: a stranded asset factor, an emission factor, a brown minus green factor, and a climate efficient factor mimicking portfolio. Each of these factors can be associated with stylized versions of climate transition scenarios, and all of these factors can be easily computed on a daily basis. We validate the factors by assessing their response to climate transition events.

## Stranded asset factor

The first factor we consider is the stranded asset factor. McGlade and Ekins (2015) find that, globally, a thi
````

### 9. CRISK: measuring the climate risk exposure of the financial system

- Channel: body
- Page: 5
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "method_procedure", "algorithm_design", "data_description"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: background_context
- Evidence role tags: ["theory_framing", "background_context", "measurement_design", "index_measurement", "method_design"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_literature_review
- Agent use tags: ["build_theory", "write_literature_review", "build_measurement_index", "write_methods", "evaluate_algorithm"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: measurement_contribution
- Contribution role tags: ["measurement_contribution", "data_contribution", "method_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: data_method
- Logic progression: weak
- Citation support type: literature_stream
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-body-00032
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: body
Page: 5
Section role: other
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: theory_framing
Agent use: build_theory
Design risk: measurement_validity_needed
Contribution role: measurement_contribution
Paragraph function: data_method
Logic progression: weak
Citation support type: literature_stream
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 棕色减去绿色因子

To consider climate stress besides stranded assets, we construct a climate-efficient factor mimicking portfolio (CEP) factor by taking a short position in the CEP formed by Nard et al. (2024). The CEP portfolio is a long-only portfolio of publicly available sustainable funds selected based on two criteria: (1) minimum variance and (2) maximum correlation with climate news after controlling for standard financial risks, the price of oil, and the stranded assets portfolio.
````

### 10. CRISK: measuring the climate risk exposure of the financial system

- Channel: body
- Page: 11
- Distance: strict_cache_score:2.145
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role secondary: measurement_design
- Content role tags: ["hypothesis_development", "measurement_design", "identification_logic", "estimation_design", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "conceptual_framework", "empirical_finding", "theory_framing"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_mechanism", "interpret_results", "build_theory"]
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
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "research_content_contribution", "identification_contribution", "measurement_contribution", "citation_support_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1960-2023
- Citation span: 1960;2019;2020;2021;2023
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-body-00051
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: body
Page: 11
Section role: mechanism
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
Variable role: fixed_effect
Design risk: measurement_validity_needed
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: citation_cluster
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 2. 机制

Consistent with the hypothesis, we find evidence that banks adjust both the price and the quantity of loans following an adverse shock. However, this adjustment begins only in 2020:Q1, despite the rise in climate betas starting in 2019:Q1 as shown in Fig. 6. There is little variation in both interest rate spread and size of loans between 2019:Q1 and 2020:Q1. These findings indicate that banks' responses to increases in th
````

### 11. Firm-level climate change exposure

- Channel: body
- Page: 1
- Distance: strict_cache_score:1.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: False
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "measurement_design", "empirical_result", "abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: research_gap
- Evidence role tags: ["abstract_summary", "research_gap", "theory_framing", "background_context", "measurement_design"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_abstract", "position_research_gap", "draft_intro", "build_theory", "write_literature_review"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "research_perspective_contribution"]
- Quality risk: indicator_first_prose_risk
- Quality risk tags: ["indicator_first_prose_risk"]
- Paragraph function: abstract_method
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2019-2023
- Citation span: 2019;2021;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 1
Section role: abstract
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: abstract_summary
Agent use: draft_abstract
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: indicator_first_prose_risk
Paragraph function: abstract_method
Logic progression: strong
Citation support type: measurement_precedent
Section path: 企业层面的气候变化风险敞口 > 摘要

To construct the climate change exposure measures, we build on recent work using quarterly earnings calls as a source for identifying firms' various risks and opportunities (Hassan et al. (2019, 2021, 2023a, 2023b), Jamilov, Rey, and Tahoun (2021)). These studies use the proportion of the conversation during an earnings call that relates to a particular topic to capture the firm's exposure to that topic. We follow these papers in defining "exposure" to an issue as the share of the conversation in a transcript devoted to that topic. $^{2}$ We depart from these papers, however, along two dimensions. First, our measures capture the market
````

### 12. Firm-level climate change exposure

- Channel: body
- Page: 2
- Distance: strict_cache_score:1.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: method_procedure
- Content role tags: ["concept_definition", "method_procedure", "algorithm_design", "measurement_design", "data_description"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: theory_framing
- Evidence role tags: ["abstract_summary", "theory_framing", "background_context", "method_design", "algorithm_detail"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: build_theory
- Agent use tags: ["draft_abstract", "build_theory", "write_literature_review", "write_methods", "evaluate_algorithm"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: measurement_contribution
- Contribution role tags: ["measurement_contribution", "data_contribution", "method_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "variable_dictionary_abstract_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2002-2023
- Citation span: 2002;2010;2017;2019;2020;2021;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 2
Section role: abstract
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: concept_definition
Evidence role: abstract_summary
Agent use: draft_abstract
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: measurement_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 企业层面的气候变化风险敞口 > 摘要

在本文中，我们通过利用收益电话会议的文字记录，构建了随时间变化的衡量指标，以反映全球范围内电话会议参与者如何看待企业对气候变化不同层面的暴露程度，从而在这一领域取得进展。收益电话会议是关键的企业活动，金融分析师通过聆听管理层并询问与公司当前及未来发展相关的重要问题（Hollander, Pronk, and Roelofsen (2010)）。我们将这些指标解读为捕捉了金融分析师和管理层在特定时间点对气候变化议题的关注程度。这些指标的一个优势在于，它们反映了源自管理层与分析师之间信息交流的软性信息。

为构建气候变化暴露度量指标，我们基于近期利用季度收益电话会议作为识别企业各类风险与机遇来源的研究（Hassan et al. (2019, 2021, 2023a, 2023b), Jamilov, Rey, and Tahoun (2021)）。这些研究采用电话会议中涉及特定议题的对话比例来衡量企业对该议题的暴露程度。我们沿袭这些文献的方法，将企业对某一议题的暴露定义为文字记录中该议题所占对话份额。然而，我们在两个维度上有所突破：首先，我们的指标捕捉了市场对企业面临气候变化相关上行或下行因素（即实体威胁、监管干预和技术机遇）暴露程度的认知；其次，为缓解…

2 此暴露度定义与资产定价文献中风险暴露的定义方式不同。我们的测量指标并非旨在捕捉与总体波动的协方差。Hassan 等人（2019）探讨了这两类文献领域之间的关联性。
````

### 13. Firm-level climate change exposure

- Channel: body
- Page: 31
- Distance: strict_cache_score:1.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: False
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: hypothesis_development
- Content role tags: ["literature_gap", "hypothesis_development", "assumption_setup", "proof_derivation", "method_procedure"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "research_gap", "theory_framing", "theoretical_assumption"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "position_research_gap", "draft_intro", "build_theory"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: none
- Formula context role: formula_theory_derivation_context
- Empirical context role: none
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "outcome_variable", "fixed_effect", "instrumental_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "formalization_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2005-2050
- Citation span: 2005;2011;2018;2021;2022;2050
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00072
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Inline formula LaTeX preview:

````latex
$_{i,t+1}$; $i,t+1$; $X_{i,t}$; $\delta_{j} \times \delta_{t}$
````

````text
Title: Firm-level climate change exposure
Channel: body
Page: 31
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: model_derivation
Agent use: write_model
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: 企业层面的气候变化风险敞口 > 经济应用

We estimate equation (5) using Poisson regressions, which have two advantages (Cohn, Liu, and Wardlaw (2022)). First, Poisson regressions account for the distributional characteristics of our count-based outcomes (they provide unbiased estimates for dependent variables with a large mass of values at zero combined with severe skewness). Second, Poisson regressions allow use to以及 CCExposure 自身作为工具变量时。虽然三种方法下 CCExposure 中测量误差所占比例的估计值略有差异，但约 5% 至 10% 的测量 CCExposure 变异可归因于测量误差。27 面板 B 中隐含的企业层面测量误差（约 2 个百分点）高于整体变
````

### 14. Firm-level climate change exposure

- Channel: body
- Page: 36
- Distance: strict_cache_score:1.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: method_procedure
- Content role tags: ["concept_definition", "method_procedure", "algorithm_design", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "theory_framing", "background_context", "method_design"]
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
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "measurement_contribution", "data_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2016-2022
- Citation span: 2016;2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00080
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Inline formula LaTeX preview:

````latex
$OI\ Outcome_{i,t+1}$; $_{i,t+1}$; $t + 1)$; $CCExposure_{i,t}$; $i$; $t$; $\mathbf{X}_{i,t}$; $\delta_j$; $\delta_t$
````

````text
Title: Firm-level climate change exposure
Channel: body
Page: 36
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: 企业层面的气候变化风险敞口 > B.1. 期权市场风险与风险溢价

where $OI\ Outcome_{i,t+1}$ is an option-implied measure for firm i measured at the end of quarter t (i.e., a conditional expectation of some quantity over the period(9) 结果表明，若我们采用 OLS（普通最小二乘法）模型以解决泊松模型可能存在的潜在问题，结论依然成立。我们分别估计了包含与不包含行业 - 年份固定效应的模型，并采用 # 绿色科技岗位数量或对数 (1 + # 绿色科技岗位数量) 作为变量。同时，我们还提供了将 CCExposure 的对数 1plus 版本替换为未取对数版本的估计结果。表 IA.XV 对绿色专利申请量进行了相同的替代模型检验。估计结果显示，我们的研究结论依然稳健。

Inline formula LaTeX: $OI\ Outcome
````

### 15. Firm-level climate change exposure

- Channel: body
- Page: 43
- Distance: strict_cache_score:1.145
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: concept_definition
- Content role tags: ["agenda_setting", "concept_definition", "proof_derivation", "method_procedure", "algorithm_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "index_measurement", "research_gap", "background_context"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: write_variable_definition
- Agent use tags: ["write_methods", "write_variable_definition", "extract_data_sources", "build_measurement_index", "draft_intro"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: machine_learning
- Identification family: machine_learning_prediction
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "formalization_contribution", "viewpoint_contribution", "identification_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2002-2022
- Citation span: 2002;2017;2018;2020;2021;2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-body-00094
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: body
Page: 43
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: data_source
Agent use: write_methods
Model family: machine_learning
Identification family: machine_learning_prediction
Variable role: index_component
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: citation_cluster
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: 企业层面的气候变化风险敞口 > 表 A.1 变量定义

Our measures build on recent work that identifies earnings calls as a source for identifying the various risks and opportunities that firms face over time. We adjust the approach of this prior work along several critical dimensions, allowing us to capture aspects of both the opportunities and the (physical and regulatory) risks associated with climate change. For this purpose, we adapt the machine-learning keyword discovery algorithm proposed by King, Lam, and Roberts (2017) to produce s
````

### 16. Global pricing of carbon-transition risk

- Channel: body
- Page: 4
- Distance: strict_cache_score:1.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.414
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.414
- Document family tertiary: conceptual
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.414
- Paper shape tertiary: conceptual
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.283
- Document structure tags: ["data", "results", "framework", "related_work", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.812
- Document genre tags: ["research_article", "commentary"]
- Document language: mixed
- Record language: en
- Publication: The Journal of Finance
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
- Content role: measurement_design
- Content role primary: measurement_design
- Content role secondary: debate_position
- Content role tags: ["measurement_design", "debate_position"]
- Evidence role: measurement_design
- Evidence role primary: measurement_design
- Evidence role secondary: index_measurement
- Evidence role tags: ["measurement_design", "index_measurement", "debate_position", "contribution_boundary", "novelty_audit"]
- Agent use: build_measurement_index
- Agent use primary: build_measurement_index
- Agent use secondary: write_methods
- Agent use tags: ["build_measurement_index", "write_methods", "write_commentary_position", "write_variable_definition", "audit_contribution"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: viewpoint_contribution
- Contribution role tags: ["viewpoint_contribution", "measurement_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: list_like_prose_risk
- Quality risk tags: ["list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: citation_support
- Logic progression: list_like
- Citation support type: literature_stream
- Citation year range: 2015-2022
- Citation span: 2015;2020;2022
- Topic: carbon
- Topic tags: ["carbon", "emissions", "stock", "returns", "risk"]
- Attachment: LD8TMWMB
- Parent attachment: 
- Record ID: 306ea1ef01cf-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/LD8TMWMB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/LD8TMWMB/Bolton et al. 2023 - Global pricing of carbon-transition risk.pdf

````text
Title: Global pricing of carbon-transition risk
Channel: body
Page: 4
Section role: other
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: measurement_design
Evidence role: measurement_design
Agent use: build_measurement_index
Design risk: measurement_validity_needed
Contribution role: viewpoint_contribution
Quality risk: list_like_prose_risk
Paragraph function: citation_support
Logic progression: list_like
Citation support type: literature_stream
Section path: Global Pricing of Carbon-Transition Risk > 碳转型风险的全球定价

and other climate finance studies. There are two reasons why asset managers have focused on emission intensity. First, from a portfolio diversification perspective, the emission intensity measure allows for a portfolio construction approach that is independent of the size of the portfolio. Second, emission intensity treats firms of different sizes the same way. Firms are evaluated on their carbon efficiency per unit of sales. By that metric, a large firm can be seen as more environmentally friendly than a small firm, even though its climate impact in terms of the size of its carbon emissions is much larger.

To be sure, the Fi
````

### 17. The impact of impact investing

- Channel: body
- Page: 1
- Distance: strict_cache_score:1.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.361
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.315
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.315
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.142
- Document structure tags: ["data", "model", "derivation", "abstract", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.684
- Document genre tags: ["research_article", "data_note", "theory_article"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: theory_argument
- Content role tags: ["abstract_digest", "theory_argument", "data_description", "empirical_result", "mechanism_explanation"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: theory_framing
- Evidence role tags: ["abstract_summary", "theory_framing", "data_source", "data_variable_definition", "empirical_finding"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: build_theory
- Agent use tags: ["draft_abstract", "build_theory", "write_model", "extract_data_sources", "write_methods"]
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
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "mechanism_contribution", "research_content_contribution", "data_contribution"]
- Quality risk: indicator_first_prose_risk
- Quality risk tags: ["indicator_first_prose_risk", "undefined_indicator_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: data_source
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: investors
- Topic tags: ["investors", "impact", "capital", "esg", "socially"]
- Attachment: RVNIPGU6
- Parent attachment: 
- Record ID: df322872a21f-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RVNIPGU6/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RVNIPGU6/Berk et al. 2025 - The impact of impact investing.pdf

````text
Title: The impact of impact investing
Channel: body
Page: 1
Section role: abstract
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: abstract_digest
Evidence role: abstract_summary
Agent use: draft_abstract
Variable role: control_variable
Contribution role: author_claimed_contribution
Quality risk: indicator_first_prose_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: data_source
Section path: The impact of impact investing $^{☆}$ Inline formula LaTeX: $^{☆}$ > ABSTRACT

When an investor chooses to sell a stock like a tobacco company, she necessarily sells it to another investor. Since this transaction simply exchanges one investor for another, it cannot directly impact how the company does business. There are, however, two possible ways the divestment decision can indirectly affect the company's business strategy. One way is for the new owners to exercise their rights of control. But since the impact of divesting is to effectively swap shareholders who care about social and environmental costs for other shareholders, it is hard to see why the new shareholders would be any more disposed to
````

### 18. The hedging channel of exchange rate determination

- Channel: body
- Page: 1
- Distance: strict_cache_score:0.145
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: model_setup
- Content role tags: ["agenda_setting", "model_setup", "data_description", "mechanism_explanation"]
- Evidence role: conceptual_framework
- Evidence role primary: conceptual_framework
- Evidence role secondary: empirical_finding
- Evidence role tags: ["conceptual_framework", "empirical_finding", "research_gap", "background_context", "model_setup"]
- Agent use: write_mechanism
- Agent use primary: write_mechanism
- Agent use secondary: interpret_results
- Agent use tags: ["write_mechanism", "interpret_results", "draft_intro", "position_research_gap", "write_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_mechanism_context
- Formula context role: none
- Empirical context role: mechanism
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_content_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "translation_syntax_risk"]
- Paragraph function: mechanism_logic
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2022-2024
- Citation span: 2022;2024
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-body-00001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: body
Page: 1
Section role: mechanism
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: agenda_setting
Evidence role: conceptual_framework
Agent use: write_mechanism
Identification family: observational
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: mechanism_logic
Logic progression: moderate
Citation support type: method_precedent
Table context role: table_mechanism_context
Empirical context role: mechanism
Section path: The Hedging Channel of Exchange Rate Determination

# The Hedging Channel of Exchange Rate Determination

Gordon Y. Liao Circle Internet Financial, United States

Tony Zhang

Board of Governors of the Federal Reserve System, United States

We propose the currency hedging channel that connects countries' external imbalances to their exchange rate behavior. We present a model in which investors increase their currency hedging during periods of financial distress in proportion to their net foreign asset exposure. This behavior coupled with constrained financial inte
````

### 19. The hedging channel of exchange rate determination

- Channel: body
- Page: 5
- Distance: strict_cache_score:0.145
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: comparative_statics
- Content role primary: comparative_statics
- Content role secondary: empirical_result
- Content role tags: ["comparative_statics", "empirical_result", "mechanism_explanation"]
- Evidence role: conceptual_framework
- Evidence role primary: conceptual_framework
- Evidence role secondary: empirical_finding
- Evidence role tags: ["conceptual_framework", "empirical_finding", "comparative_static", "model_derivation", "identification_strategy"]
- Agent use: write_mechanism
- Agent use primary: write_mechanism
- Agent use secondary: interpret_results
- Agent use tags: ["write_mechanism", "interpret_results", "derive_comparative_statics", "write_model", "write_identification"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_mechanism_context
- Formula context role: none
- Empirical context role: mechanism
- Model family: none
- Identification family: observational
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "formalization_contribution", "research_content_contribution", "identification_contribution", "citation_support_logic"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "translation_syntax_risk"]
- Paragraph function: mechanism_logic
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1983-2024
- Citation span: 1983;2002;2005;2006;2007;2019;2020;2022;2024
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-body-00009
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: body
Page: 5
Section role: mechanism
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: comparative_statics
Evidence role: conceptual_framework
Agent use: write_mechanism
Identification family: observational
Variable role: index_component
Design risk: translation_style_risk
Contribution role: mechanism_contribution
Quality risk: pseudo_novelty_risk
Paragraph function: mechanism_logic
Logic progression: moderate
Citation support type: citation_cluster
Table context role: table_mechanism_context
Empirical context role: mechanism
Section path: The Hedging Channel of Exchange Rate Determination

Finally, to quantify the significance of the hedging channel, we analyze the behavior of cross-currency bases during the introduction of the Solvency II directive. Solvency II standardized the penalty on currency mismatches for insurance companies in the European Union and the United Kingdom, which likely acted as a positive shock to currency hedging demand. Consistent with an increase in hedging demand, we show the magnitude of cross-currency bases for currencies affected by Sol
````

### 20. The hedging channel of exchange rate determination

- Channel: body
- Page: 5
- Distance: strict_cache_score:0.145
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: mechanism_explanation
- Content role tags: ["theory_argument", "mechanism_explanation", "debate_position"]
- Evidence role: conceptual_framework
- Evidence role primary: conceptual_framework
- Evidence role secondary: empirical_finding
- Evidence role tags: ["conceptual_framework", "empirical_finding", "theory_framing", "debate_position", "contribution_boundary"]
- Agent use: write_mechanism
- Agent use primary: write_mechanism
- Agent use secondary: interpret_results
- Agent use tags: ["write_mechanism", "interpret_results", "build_theory", "write_model", "write_commentary_position"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_mechanism_context
- Formula context role: none
- Empirical context role: mechanism
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "viewpoint_contribution", "research_content_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: mechanism_logic
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 1986-2024
- Citation span: 1986;2010;2011;2014;2015;2019;2020;2021;2023;2024
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: body
Page: 5
Section role: mechanism
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: theory_argument
Evidence role: conceptual_framework
Agent use: write_mechanism
Design risk: translation_style_risk
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: mechanism_logic
Logic progression: list_like
Citation support type: citation_cluster
Table context role: table_mechanism_context
Empirical context role: mechanism
Section path: The Hedging Channel of Exchange Rate Determination

From a theory perspective, our paper is most closely related to the literature studying inelastic demand in currency and fixed income markets (Gabaix and Maggiori 2015; Greenwood et al. 2023; Gourinchas, Ray, and Vayanos 2020). These papers argue for a quantity driven, supply-and-demand approach towards explaining asset prices, and has been successful in explaining patterns in bonds (Vayanos and Vila 2021; Greenwood and Vayanos 2010; Krishnamurthy and Vissing-Jorgensen 2011), swap spreads (Klingler and Sundaresan 2019), mortgage-backed securities
````

### 21. The hedging channel of exchange rate determination

- Channel: body
- Page: 7
- Distance: strict_cache_score:0.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: model_setup
- Content role tags: ["theory_argument", "model_setup"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "contribution_boundary", "novelty_audit", "model_design_logic"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "audit_contribution", "audit_novelty"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: model_setup
- Logic progression: fragmented
- Citation support type: citation_cluster
- Citation year range: 2018-2023
- Citation span: 2018;2019;2020;2022;2023
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-body-00011
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: body
Page: 7
Section role: other
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: theory_argument
Evidence role: theory_framing
Agent use: build_theory
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: fragmented
Citation support type: citation_cluster
Section path: The Hedging Channel of Exchange Rate Determination > Currency Hedging and Institutional Details

Finally, our paper relates to the growing body of literature studying persistent violations of covered interest rate parity. Much of this literature shows how regulation and shocks to dollar funding supply amplify cross-currency bases (Du, Tepper, and Verdelhan 2018; Cenedese, Della Corte, and Wang 2020), whereas we show demand-side factors are necessary for explaining the full cross-section of exchange rate behavior. $^{8}$ Others have shown that the magnitude of CIP violations covaries systematically with the broad dollar exchange rate (Avdjiev et al. 2019; Jiang, Krishnamurthy, and Lustig 2019; E
````

### 22. The hedging channel of exchange rate determination

- Channel: body
- Page: 8
- Distance: strict_cache_score:0.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: model_setup
- Content role tags: ["theory_argument", "model_setup", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "theory_framing"]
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
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "data_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: model_setup
- Logic progression: fragmented
- Citation support type: measurement_precedent
- Citation year range: 2010-2024
- Citation span: 2010;2018;2019;2024
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-body-00013
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

Inline formula LaTeX preview:

````latex
$R^{n}$; $R^{D}$; $S_{t}^{n}$; $F^{n}$
````

````text
Title: The hedging channel of exchange rate determination
Channel: body
Page: 8
Section role: other
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: theory_argument
Evidence role: model_specification
Agent use: design_regression_model
Variable role: measurement_variable
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: model_setup
Logic progression: fragmented
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: The Hedging Channel of Exchange Rate Determination > 1 Hedging demand

Internet Appendix Table A1 summarizes regulatory requirements on pension and insurance sectors and estimate the lower bound on FX hedging ratios for the countries associated with our sample of G-10 currencies. The regulations and currency match requirements are mainly applicable to large institutional investors, such as pensions and insurers. These two sectors hold relat
````

### 23. The hedging channel of exchange rate determination

- Channel: body
- Page: 14
- Distance: strict_cache_score:0.145
- Section role: derivation
- Section role primary: derivation
- Section role secondary: 
- Section role tags: ["derivation"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: benchmark_evaluation
- Content role tags: ["model_setup", "benchmark_evaluation", "proof_derivation", "formal_proposition"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "model_setup", "benchmark_evidence", "proof_logic"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "explain_formula", "evaluate_algorithm", "compare_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: none
- Formula context role: formula_theory_derivation_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "formalization_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-body-00026
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

Inline formula LaTeX preview:

````latex
$X^{n}$
````

````text
Title: The hedging channel of exchange rate determination
Channel: body
Page: 14
Section role: derivation
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_derivation
Agent use: write_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: translation_syntax_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: The Hedging Channel of Exchange Rate Determination > Proposition 4. Term structure of cross-currency bases

Recent work by Du, Hebert, and Huber (2023) shows the term structure of cross-currency bases also varies systematically over the business cycle. We extend the benchmark model by an additional period and show how hedging demand explains the systematic variation in the term structure of currency bases. We provide the general setup below but leave the model details for interested readers in Internet Appendix Section 2.5. Three time periods exist, t=1,2,3. In period 1, the country-n inve
````

### 24. The hedging channel of exchange rate determination

- Channel: body
- Page: 24
- Distance: strict_cache_score:0.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "theory_framing", "background_context", "measurement_design"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "build_theory", "write_literature_review", "build_measurement_index"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: moderation
- Identification family: none
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: measurement_contribution
- Contribution role tags: ["measurement_contribution", "data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "translation_syntax_risk"]
- Paragraph function: citation_support
- Logic progression: moderate
- Citation support type: measurement_precedent
- Citation year range: 2012-2022
- Citation span: 2012;2016;2022
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-body-00040
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: body
Page: 24
Section role: other
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: concept_definition
Evidence role: data_source
Agent use: write_methods
Model family: moderation
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: measurement_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: citation_support
Logic progression: moderate
Citation support type: measurement_precedent
Table context role: table_data_description_context
Empirical context role: data_description
Section path: The Hedging Channel of Exchange Rate Determination > 4 Spot exchange rates and forecasting

Our interpretation of this result is that even though Della Corte, Riddiough, and Sarno (2016) showed a broad relationship between external imbalances, volatility and spot exchange rates, the specific mechanisms that tie these variable together can differ across countries. Within our sample of large, developed economies, the relationship between dollar debt imbalances and exchange rates may be more salient due to the increase
````

## Table evidence

### 1. Firm-level climate change exposure

- Channel: table
- Page: 38
- Distance: strict_cache_score:3.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: model_setup
- Content role tags: ["concept_definition", "model_setup", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "background_context", "model_setup"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_literature_review", "write_model"]
- Table role: other
- Table spec family: ols_fe
- Table design role: other
- Table style signature: ols_fe|other|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "model_contribution", "identification_contribution", "measurement_contribution", "method_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2016-2022
- Citation span: 2016;2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-table-00118
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00082 p.37 other] The three remaining panels consider the topic-based measures. Earnings calls should contain more discussions of climate-related opportunities if a firm is well positioned for the growth potential arising from climate change. The realization of these opportunities could lead to large gains if successful and to large losses if unsuccessful. Investors may in turn trade in the options market to reflect the two-sided effects of climate opportunities. Panel B
````

````text
Title: Firm-level climate change exposure
Channel: table
Page: 38
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: concept_definition
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: ols_fe
Table design role: other
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 企业层面的气候变化风险敞口 > 表 IX 前瞻性风险指标与气候变化暴露指标

Empirical/table context:
[body:22370a21356c-body-00082 p.37 other] The three remaining panels consider the topic-based measures. Earnings calls should contain more discussions of climate-related opportunities if a firm is well positioned for the growth pot
````

### 2. Firm-level climate change exposure

- Channel: table
- Page: 23
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: meta_analysis
- Content role primary: meta_analysis
- Content role secondary: literature_gap
- Content role tags: ["meta_analysis", "literature_gap", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "meta_analysis_evidence", "review_synthesis", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "mine_meta_analysis", "write_literature_review", "position_research_gap"]
- Table role: correlation_matrix
- Table spec family: panel_regression
- Table design role: other
- Table style signature: panel_regression|other|n|panel
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: panel_regression
- Identification family: panel
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "frontier_map", "research_gap_boundary", "research_perspective_contribution", "identification_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2002-2023
- Citation span: 2002;2008;2011;2013;2015;2017;2020;2021;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-table-00101
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00058 p.24 other] 在面板 B 中，CCExposure $^{Opp}$ 的时间序列与整体指标走势相似：CCExposure $^{Opp}$ 呈上升趋势，尤其在样本初期表现明显。面板 C 显示，CCExposure $^{Reg}$ 在 2002 至 2008 年间增长，2011 至 2013 年间围绕显著较低水平波动，2015 年（《巴黎协定》签署年）出现峰值，2017 年后持续上升趋势。这与关于实现《巴黎协定》目标的政策讨论日益强化相一致。面板 D 中，CCExposure $^{Phy}$ 较其他指标波动更大，但仍保持总体上升趋势。值得注意的是，CCExposure $^{Phy}$ 并未强烈反映重大气候事件。例如，虽然美国主要飓风（如卡特里娜、桑迪、哈维）过后会出现跃升，但这些跃升存在明显滞后。该模式表明 CCExposure $^{Phy}$ 主要反映企业特定物理气候事件暴露度（如局部热浪或干旱）。

## B.3. 气候变化风险敞口与碳排放

我们探究风险敞口指标与企业碳排放之间的相关性。碳排放是衡量企业层
````

````text
Title: Firm-level climate change exposure
Channel: table
Page: 23
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: meta_analysis
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: correlation_matrix
Table specification family: panel_regression
Table design role: other
Model family: panel_regression
Identification family: panel
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 企业层面的气候变化风险敞口 > B.2. 气候变化暴露度：时间序列变化

Empirical/table context:
[body:22370a21356c-body-00058 p.24 other] 在面板 B 中，CCExposure $^{Opp}$ 的时间序列与整体指标走势相似：CCExposure $^{Opp}$ 呈上升趋势，尤其在样本初期表现明显。面板 C 显示，CCExposure $^{Reg}$ 在 2002 至 2008 年间增长，2011 至 2013 年间围绕显著较低水平波动，2015 年（《巴黎协定》签署年）出现峰值，2017 年后持续上升趋势。这与关于实现《巴
````

### 3. Firm-level climate change exposure

- Channel: table
- Page: 27
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: mixed
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: mixed
- Chinese writing use: mixed_check
- English writing use: exclude_for_english_writing
- Style transfer: check_language_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: mixed_check
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "assumption_setup", "model_setup", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: heterogeneity_analysis
- Table spec family: iv_2sls
- Table design role: heterogeneity
- Table style signature: iv_2sls|heterogeneity|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_heterogeneity_context
- Table context role: table_heterogeneity_context
- Formula context role: none
- Empirical context role: heterogeneity
- Model family: iv_2sls
- Identification family: iv
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "instrumental_variable", "measurement_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "model_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "sample_only_contribution_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2002-2023
- Citation span: 2002;2008;2011;2013;2015;2017;2019;2020;2021;2023
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-table-00103
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00060 p.26 other] ## B.4. Climate Change Exposure and Public Attention to Climate Change

Time-series variation in public attention to climate change, as proxied by WSJ CC News Index, has been shown to affect financial market participants (e.g., Choi, Gao, and Jiang (2020) or Ilhan, Sautner, and Vilkov (2021)). Accordingly, we expect earnings call discussions to react to the salience of climate topics in the public arena. Indeed, Table IV, Panel B, shows that measured cli
````

````text
Title: Firm-level climate change exposure
Channel: table
Page: 27
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: mixed
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: heterogeneity_analysis
Table specification family: iv_2sls
Table design role: heterogeneity
Table caption: Panel A: Carbon Emissions
Model family: iv_2sls
Identification family: iv
Variable role: control_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_heterogeneity_context
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: 企业层面的气候变化风险敞口 > 面板A：碳排放

Empirical/table context:
[body:22370a21356c-body-00060 p.26 other] ## B.4. Climate Change Exposure and Public Attention to Climate Change

Time-series variation in public attention to climate change, as proxied by WSJ CC News Index, has been shown to affect f
````

### 4. CRISK: measuring the climate risk exposure of the financial system

- Channel: table
- Page: 9
- Distance: strict_cache_score:2.145
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: theory_argument
- Content role tags: ["concept_definition", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "build_theory", "write_literature_review"]
- Table role: mechanism_test
- Table spec family: ols_fe
- Table design role: mechanism
- Table style signature: ols_fe|mechanism|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["table 1", "table1"]
- Context role: table_mechanism_context
- Table context role: table_mechanism_context
- Formula context role: none
- Empirical context role: mechanism
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "control_variable", "fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2012-2021
- Citation span: 2012;2018;2019;2020;2021
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-table-00096
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

Context window preview:

````text
[body:b3435a0a28cb-body-00043 p.8 data] as Y-14 data are reported on a quarterly basis. To align frequencies, we aggregate the daily climate beta to a quarterly measure, defining the dependent variable, $\beta_{it}^{Climate}$ , as bank i's time-averaged daily climate beta during the last month of quarter t. Bank control variables include: log assets, leverage, return on assets (ROA), loans/assets, deposits/assets, book/market, loan loss reserves/loans, noninterest income/net income, and market b
````

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: table
Page: 9
Section role: mechanism
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: mechanism_test
Table specification family: ols_fe
Table design role: mechanism
Table caption: Bank climate beta and loan portfolio climate beta Quarterly data from 2012:Q2 to 2021:Q4 for listed US banks in Y-14. Standard errors are clustered by banks. * $p < {0.10}, * * p < {0.05}, * * * p < {0.01}$ . t statistics in parentheses.
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_mechanism_context
Table context role: table_mechanism_context
Empirical context role: mechanism
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 2. 机制

Empirical/tab
````

### 5. CRISK: measuring the climate risk exposure of the financial system

- Channel: table
- Page: 9
- Distance: strict_cache_score:2.145
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: theory_argument
- Content role tags: ["concept_definition", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "build_theory", "write_literature_review"]
- Table role: mechanism_test
- Table spec family: ols_fe
- Table design role: mechanism
- Table style signature: ols_fe|mechanism|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_mechanism_context
- Table context role: table_mechanism_context
- Formula context role: none
- Empirical context role: mechanism
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "control_variable", "fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2012-2021
- Citation span: 2012;2018;2019;2020;2021
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-table-00097
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

Context window preview:

````text
[body:b3435a0a28cb-body-00051 p.11 mechanism] Consistent with the hypothesis, we find evidence that banks adjust both the price and the quantity of loans following an adverse shock. However, this adjustment begins only in 2020:Q1, despite the rise in climate betas starting in 2019:Q1 as shown in Fig. 6. There is little variation in both interest rate spread and size of loans between 2019:Q1 and 2020:Q1. These findings indicate that banks' responses to increases in their borrowers' climate betas
````

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: table
Page: 9
Section role: mechanism
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: mechanism_test
Table specification family: ols_fe
Table design role: mechanism
Table caption: climate beta and loan portfolio climate beta Quarterly data from 2012:Q2 to 2021:Q4 for listed US banks in Y-14. Standard errors are clustered by banks. * $p < {0.10}, * * p < {0.05}, * * * p < {0.01}$ . 非上市银行贝塔系数。虽然无法估计非上市银行的市场化气候贝塔，但可以通过使用资产负债表信息以及贷款构成的粒度信息来近似估算，前提是贷款贝塔与银行贝塔之间的关系在上市银行和非上市银行之间是一致的。25
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_mechanism_context
Table context role: table_mechanism_context
Empirical context role: mechanism
````

### 6. CRISK: measuring the climate risk exposure of the financial system

- Channel: table
- Page: 24
- Distance: strict_cache_score:2.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: appendix
- Section role tags: ["abstract", "appendix"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: algorithm_design
- Content role tags: ["theory_argument", "algorithm_design", "mechanism_explanation", "debate_position", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "abstract_summary", "appendix_detail", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_abstract", "write_methods", "build_theory"]
- Table role: mechanism_test
- Table spec family: other
- Table design role: mechanism
- Table style signature: other|mechanism|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_mechanism_context
- Table context role: table_mechanism_context
- Formula context role: none
- Empirical context role: mechanism
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "viewpoint_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2000-2021
- Citation span: 2000;2001;2002;2003;2004;2005;2006;2007;2008;2009;2010;2011
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-table-00113
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

Context window preview:

````text
[body:b3435a0a28cb-body-00087 p.27 other] ## Table C.6 响应 of climate factor (brown minus green) to transition-related climate events The list of events is from Barnett,

Inline formula LaTeX: $p < {0.1}, *  * p < {0.05}, *  *  * p < {0.01}$

## Table C.7 响应 of climat

Inline formula LaTeX: $r_t = \alpha + \beta^{yy} s p y_t + \beta^{conel} cov lo_t + \varepsilon_t$; $p < {0.1}$; $p < {0.05}$; $p < {0.01}$; $r_{t}=\alpha+\beta^{opt}spy_{t}+\varepsilon_{t}$; $ar_{t} = r_{t} - \hat{r}_{t}$

Inline
````

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: table
Page: 24
Section role: abstract
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: mechanism_test
Table specification family: other
Table design role: mechanism
Table caption: (continued on next page) (continued on next page)
Identification family: observational
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_mechanism_context
Table context role: table_mechanism_context
Empirical context role: mechanism
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 附录 B. 摘要统计

Empirical/table context:
[body:b3435a0a28cb-body-00087 p.27 other] ## Table C.6 响应 of climate factor (brown minus green) to transition-related climate events The list of events is from Barnett,

Inline formula LaTeX: $p < {0.1}, *  * p < {0.05}, *  *  * p < {0.01}$

## Table C.7 响应 of climat

Inline formula La
````

### 7. CRISK: measuring the climate risk exposure of the financial system

- Channel: table
- Page: 25
- Distance: strict_cache_score:2.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: appendix
- Section role tags: ["abstract", "appendix"]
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
- Content role: style_template
- Content role primary: style_template
- Content role secondary: method_procedure
- Content role tags: ["style_template", "method_procedure", "algorithm_design", "data_description", "data_resource"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "abstract_summary", "appendix_detail", "method_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_abstract", "write_methods", "evaluate_algorithm"]
- Table role: other
- Table spec family: other
- Table design role: other
- Table style signature: other|other|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_context_unclassified
- Table context role: table_context_unclassified
- Formula context role: none
- Empirical context role: not_empirical_table
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: mixed_table_style_noise
- Design risk tags: ["mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "data_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2011-2050
- Citation span: 2011;2012;2013;2014;2015;2016;2017;2018;2019;2020;2021;2030
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-table-00114
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

Context window preview:

````text
[body:b3435a0a28cb-body-00085 p.26 other] ## Table C.3

Inline formula LaTeX: $r_{t} = \alpha + \beta^{spy} s p y_{t} + \beta^{covol} c o v o l_{t} + \varepsilon_{t}$; $ar_{t} = r_{t} - \hat{r}_{t}$; $p < {0.1}, *  * p < {0.05}, *  *  * p < {0.01}$

## Table C.4

Inline formula LaTeX: $r_{t} = \alpha + \beta^{spy} s p y_{t} + \varepsilon_{t}$; $ar_{t} = r_{t} - \hat{r}_{t}$; $p < {0.1}$; $p < {0.05}$; $p < {0.01}$; $r_{t} = \alpha + \beta^{3py} s p y_{t} + \varepsilon_{t}$

## Table C.2 响应 of cl
````

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: table
Page: 25
Section role: abstract
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: style_template
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: other
Table design role: other
Table caption: Table C.1 (continued). (continued on next page)
Identification family: observational
Design risk: mixed_table_style_noise
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_context_unclassified
Table context role: table_context_unclassified
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 附录 B. 摘要统计

Empirical/table context:
[body:b3435a0a28cb-body-00085 p.26 other] ## Table C.3

Inline formula LaTeX: $r_{t} = \alpha + \beta^{spy} s p y_{t} + \beta^{covol} c o v o l_{t} + \varepsilon_{t}$; $ar_{t} = r_{t} - \hat{r}_{t}$; $p < {0.1}, *  * p < {0.05}, *  *  * p < {0.01}$

## Table C.4

Inline formula LaTeX: $r_{t} =
````

### 8. CRISK: measuring the climate risk exposure of the financial system

- Channel: table
- Page: 26
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: model_setup
- Content role tags: ["literature_gap", "model_setup", "data_description", "estimation_design", "empirical_result"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "model_setup", "data_source"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "write_model"]
- Table role: robustness_check
- Table spec family: other
- Table design role: robustness
- Table style signature: other|robustness|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_robustness_context
- Table context role: table_robustness_context
- Formula context role: none
- Empirical context role: robustness
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "model_contribution", "research_perspective_contribution", "research_content_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2019-2021
- Citation span: 2019;2020;2021
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-table-00116
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

Context window preview:

````text
[body:b3435a0a28cb-body-00087 p.27 other] ## Table C.6 响应 of climate factor (brown minus green) to transition-related climate events The list of events is from Barnett,

Inline formula LaTeX: $p < {0.1}, *  * p < {0.05}, *  *  * p < {0.01}$

## Table C.7 响应 of climat

Inline formula LaTeX: $r_t = \alpha + \beta^{yy} s p y_t + \beta^{conel} cov lo_t + \varepsilon_t$; $p < {0.1}$; $p < {0.05}$; $p < {0.01}$; $r_{t}=\alpha+\beta^{opt}spy_{t}+\varepsilon_{t}$; $ar_{t} = r_{t} - \hat{r}_{t}$

Inline
````

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: table
Page: 26
Section role: other
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: robustness_check
Table specification family: other
Table design role: robustness
Table caption: Extended to 2021. T&F: For 40-Cents are included, Stock takes a value of 1 if the event is associated with a movement toward a greener economy (e.g., Paris Agreement) and it takes a value of -1 if the event is associated with a movement away from a greener economy (e.g., withdrawal from the Paris Agreement). The regressions are on non-overlapping data. Standard errors are Newey-West adjusted. Abnormal return ar is based on the market model: $r_{i} = \alpha + \beta^{w/w} s p y_{i} + \varepsilon_{i}$ Table C.1 (continued).
Identification family: observational
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Con
````

## Formula evidence

### 1. Understanding the strength of the dollar

- Channel: formula
- Page: 1
- Distance: strict_cache_score:0.145
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.435
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.337
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.337
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: framework
- Document structure confidence: 0.25
- Document structure tags: ["data", "framework", "model", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.4
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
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
- Content role secondary: measurement_design
- Content role tags: ["model_setup", "measurement_design", "data_description", "data_resource", "replication_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: abstract_summary
- Evidence role tags: ["formula_interpretation", "abstract_summary", "model_setup", "measurement_design", "index_measurement"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_abstract
- Agent use tags: ["explain_formula", "draft_abstract", "write_model", "build_measurement_index", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: equilibrium_condition
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["^{☆}", "$^{☆}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk", "avoid_cross_paradigm_transfer"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 1970-2055
- Citation span: 1970;2000;2002;2008;2021;2055
- Topic: dollar
- Topic tags: ["dollar", "demand", "assets", "exchange", "rates"]
- Attachment: 9MREJT9S
- Parent attachment: 
- Record ID: 0cfbb3320c38-formula-00066
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9MREJT9S/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9MREJT9S/Jiang et al. 2025 - Understanding the strength of the dollar.pdf

Context window preview:

````text
[body:0cfbb3320c38-body-00002 p.1 abstract] # Understanding the strength of the dollar $^{☆}$

Inline formula LaTeX: $^{☆}$

Zhengyang Jiang $^{a,b}$ , Robert J. Richmond $^{c,b}$ , Tony Zhang $^{d,*}$

$^{a}$ Northwestern University, Kellogg School of Management, 2211 Campus Drive, Evanston, 60208, IL, USA $^{b}$ NBER, USA

$^{c}$ New York University, Stern School of Business, 44 West 4th Street, New York, 10012, NY, USA

$^{d}$ Federal Reserve Board, 20th Street and Constitution Avenue N.W., W
````

Formula LaTeX:

````latex
^{☆}
````

````text
Title: Understanding the strength of the dollar
Channel: formula
Page: 1
Section role: abstract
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: panel
Design risk: measurement_validity_needed
Contribution role: model_contribution
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Understanding the strength of the dollar $^{☆}$ Inline formula LaTeX: $^{☆}$ > ABSTRACT

Formula (inline):
^{☆}

Context: Understanding the strength of the dollar $^{☆}$

Formula context:
[body:0cfbb3320c38-body-00002 p.1 abstract] # Understanding the strength of the dollar $^{☆}$

Inline formula LaTeX: $^{☆}$

Zhengyang Jiang $^{a,b}$ , Robert J. Richmond $^{c,b}$ , Tony Zhang $^{d,*}$

$^{a}$ Northwestern University, Kellogg School of Management, 2211 Campus Drive, Evanston, 60208
````

### 2. “bad” oil, “worse” oil, and carbon misallocation

- Channel: formula
- Page: 1
- Distance: strict_cache_score:0.145
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.786
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.597
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.597
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.25
- Document structure tags: ["data", "results", "abstract", "robustness", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: benchmark
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "benchmark"]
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
- Content role: data_description
- Content role primary: data_description
- Content role secondary: empirical_result
- Content role tags: ["data_description", "empirical_result", "heterogeneity_analysis", "policy_recommendation", "debate_position"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_motivation
- Evidence role tags: ["formula_interpretation", "research_motivation", "research_gap", "data_source", "data_variable_definition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "extract_data_sources", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["CO_{2}", "$CO_{2}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_content_contribution", "data_contribution", "context_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1992-2060
- Citation span: 1992;2018;2019;2021;2050;2060
- Topic: supply
- Topic tags: ["supply", "recomposition", "gtco", "eq", "carbon"]
- Attachment: ENH3DSTK
- Parent attachment: 
- Record ID: 2395f4b98afa-formula-00071
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/ENH3DSTK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/ENH3DSTK/Coulomb et al. 2025 - “bad” oil, “worse” oil, and carbon misallocation.pdf

Context window preview:

````text
[body:2395f4b98afa-body-00002 p.1 intro] y quantifies the additional emissions and costs from having extracted the “wrong” deposits. We do so by comparing historical deposit-level supplies to counterfactuals that factor in pollution costs, while keeping annual global consumption unchanged. Between 1992 and 2018, carbon misallocation amounted to at least 11.00 gigatons of $CO_{2}$ -equivalent ( $GtCO_{2}eq$ ), incurring an environmental cost evaluated at 2.2 trillion (US 2018). This translates in
````

Formula LaTeX:

````latex
CO_{2}
````

````text
Title: “bad” oil, “worse” oil, and carbon misallocation
Channel: formula
Page: 1
Section role: intro
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: data_description
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: “Bad” Oil, “Worse” Oil, and Carbon Misallocation > INTRODUCTION

Formula (inline):
CO_{2}

Context: Not all barrels of oil are created equal: their extraction varies in both private cost and carbon intensity. Leveraging a comprehensive micro-dataset on world oil fields, alongside detailed estimates of carbon intensities and private extraction costs, this study quantifies the additional emissions and costs from having extracted the “wrong” deposits. We do so by comparing historical deposit-level supplies to counterfactuals that factor
````

### 3. “bad” oil, “worse” oil, and carbon misallocation

- Channel: formula
- Page: 1
- Distance: strict_cache_score:0.145
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.786
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.597
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.597
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.25
- Document structure tags: ["data", "results", "abstract", "robustness", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: benchmark
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "benchmark"]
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
- Content role: data_description
- Content role primary: data_description
- Content role secondary: empirical_result
- Content role tags: ["data_description", "empirical_result", "heterogeneity_analysis", "policy_recommendation", "debate_position"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_motivation
- Evidence role tags: ["formula_interpretation", "research_motivation", "research_gap", "data_source", "data_variable_definition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "extract_data_sources", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["GtCO_{2}eq", "$GtCO_{2}eq$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_content_contribution", "data_contribution", "context_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1992-2060
- Citation span: 1992;2018;2019;2021;2050;2060
- Topic: supply
- Topic tags: ["supply", "recomposition", "gtco", "eq", "carbon"]
- Attachment: ENH3DSTK
- Parent attachment: 
- Record ID: 2395f4b98afa-formula-00072
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/ENH3DSTK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/ENH3DSTK/Coulomb et al. 2025 - “bad” oil, “worse” oil, and carbon misallocation.pdf

Context window preview:

````text
[body:2395f4b98afa-body-00002 p.1 intro] onal emissions and costs from having extracted the “wrong” deposits. We do so by comparing historical deposit-level supplies to counterfactuals that factor in pollution costs, while keeping annual global consumption unchanged. Between 1992 and 2018, carbon misallocation amounted to at least 11.00 gigatons of $CO_{2}$ -equivalent ( $GtCO_{2}eq$ ), incurring an environmental cost evaluated at 2.2 trillion (US 2018). This translates into a significant supply
````

Formula LaTeX:

````latex
GtCO_{2}eq
````

````text
Title: “bad” oil, “worse” oil, and carbon misallocation
Channel: formula
Page: 1
Section role: intro
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: data_description
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: “Bad” Oil, “Worse” Oil, and Carbon Misallocation > INTRODUCTION

Formula (inline):
GtCO_{2}eq

Context: Not all barrels of oil are created equal: their extraction varies in both private cost and carbon intensity. Leveraging a comprehensive micro-dataset on world oil fields, alongside detailed estimates of carbon intensities and private extraction costs, this study quantifies the additional emissions and costs from having extracted the “wrong” deposits. We do so by comparing historical deposit-level supplies to counterfactuals that fa
````

### 4. “bad” oil, “worse” oil, and carbon misallocation

- Channel: formula
- Page: 3
- Distance: strict_cache_score:0.145
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.786
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.597
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.597
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.25
- Document structure tags: ["data", "results", "abstract", "robustness", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: benchmark
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "benchmark"]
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: data_description
- Content role tags: ["method_procedure", "data_description", "empirical_result", "heterogeneity_analysis", "research_question"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_motivation
- Evidence role tags: ["formula_interpretation", "research_motivation", "research_gap", "method_design", "data_source"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["46\\%", "$46\\%$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_content_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1992-2060
- Citation span: 1992;1997;2002;2014;2018;2019;2020;2060
- Topic: supply
- Topic tags: ["supply", "recomposition", "gtco", "eq", "carbon"]
- Attachment: ENH3DSTK
- Parent attachment: 
- Record ID: 2395f4b98afa-formula-00083
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/ENH3DSTK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/ENH3DSTK/Coulomb et al. 2025 - “bad” oil, “worse” oil, and carbon misallocation.pdf

Context window preview:

````text
[body:2395f4b98afa-body-00006 p.2 intro] ained by other market distortions such as market power, countries' preferences for domestic production, and production taxes. We still find large environmental gains from removing carbon misallocation when these other market distortions are not corrected. In particular, recomposing past supply without changing countries' observed annual production still yields large emission reductions of about 8.50 GtCO $_{2}$ eq over the 1992–2018 period, due to signifi
````

Formula LaTeX:

````latex
46\%
````

````text
Title: “bad” oil, “worse” oil, and carbon misallocation
Channel: formula
Page: 3
Section role: intro
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: method_procedure
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: “Bad” Oil, “Worse” Oil, and Carbon Misallocation > INTRODUCTION

Formula (inline):
46\%

Context: In a next step, we map countries' supply side "ecological debts", i.e. their over-extraction from the comparison of their aggregate historical supply to their optimal supply. We in particular show that Annex B countries, which committed to mitigation targets in the 1997 Kyoto Protocol, over-extracted oil by $46\%$ in the 1992-2018 period, whereas the Rest of the World under-extracted by $21\%$ .

Formula context:
[body:2395f4b98afa-body-0
````

### 5. “bad” oil, “worse” oil, and carbon misallocation

- Channel: formula
- Page: 3
- Distance: strict_cache_score:0.145
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.786
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.597
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.597
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.25
- Document structure tags: ["data", "results", "abstract", "robustness", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: benchmark
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "benchmark"]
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: data_description
- Content role tags: ["method_procedure", "data_description", "empirical_result", "heterogeneity_analysis", "research_question"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_motivation
- Evidence role tags: ["formula_interpretation", "research_motivation", "research_gap", "method_design", "data_source"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["9.30\\ GtCO_{2}eq", "$9.30\\ GtCO_{2}eq$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_content_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1992-2060
- Citation span: 1992;2002;2014;2018;2019;2020;2021;2050;2060
- Topic: supply
- Topic tags: ["supply", "recomposition", "gtco", "eq", "carbon"]
- Attachment: ENH3DSTK
- Parent attachment: 
- Record ID: 2395f4b98afa-formula-00085
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/ENH3DSTK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/ENH3DSTK/Coulomb et al. 2025 - “bad” oil, “worse” oil, and carbon misallocation.pdf

Context window preview:

````text
[body:2395f4b98afa-body-00007 p.2 intro] We then evaluate the benefits of future optimal resource extraction against a perfectly competitive supply that overlooks pollution heterogeneity, assuming both future aggregate supplies align with the 2050 carbon neutrality goal (IPCC, 2018; IEA, 2021b). Optimal oil extraction starting in 2019 could prevent $9.30\ GtCO_{2}eq$ . Consequently, without implementing optimal extraction starting in 2019, carbon misallocation—both past and future—could amount t
````

Formula LaTeX:

````latex
9.30\ GtCO_{2}eq
````

````text
Title: “bad” oil, “worse” oil, and carbon misallocation
Channel: formula
Page: 3
Section role: intro
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: method_procedure
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: “Bad” Oil, “Worse” Oil, and Carbon Misallocation > INTRODUCTION

Formula (inline):
9.30\ GtCO_{2}eq

Context: We then evaluate the benefits of future optimal resource extraction against a perfectly competitive supply that overlooks pollution heterogeneity, assuming both future aggregate supplies align with the 2050 carbon neutrality goal (IPCC, 2018; IEA, 2021b). Optimal oil extraction starting in 2019 could prevent $9.30\ GtCO_{2}eq$ . Consequently, without implementing optimal extraction starting in 2019, carbon misallocation—both p
````

### 6. “bad” oil, “worse” oil, and carbon misallocation

- Channel: formula
- Page: 3
- Distance: strict_cache_score:0.145
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.786
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.597
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.597
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.25
- Document structure tags: ["data", "results", "abstract", "robustness", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: benchmark
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "benchmark"]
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: data_description
- Content role tags: ["method_procedure", "data_description", "empirical_result", "heterogeneity_analysis", "policy_recommendation"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_motivation
- Evidence role tags: ["formula_interpretation", "research_motivation", "research_gap", "method_design", "data_source"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "write_methods", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["30\\ GtCO_{2}eq", "$30\\ GtCO_{2}eq$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_content_contribution", "data_contribution", "method_contribution", "context_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1992-2060
- Citation span: 1992;2002;2014;2018;2019;2020;2021;2050;2060
- Topic: supply
- Topic tags: ["supply", "recomposition", "gtco", "eq", "carbon"]
- Attachment: ENH3DSTK
- Parent attachment: 
- Record ID: 2395f4b98afa-formula-00087
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/ENH3DSTK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/ENH3DSTK/Coulomb et al. 2025 - “bad” oil, “worse” oil, and carbon misallocation.pdf

Context window preview:

````text
[body:2395f4b98afa-body-00008 p.3 intro] emission reductions by up to 41% compared with scenarios with fixed carbon intensities. Similarly, halving future methane emissions could yield comparable benefits to gas flaring elimination. Taking these additional mitigation opportunities into consideration, carbon mispricing from 1992 to 2060 could be responsible for more than $30\ GtCO_{2}eq$ of additional emissions, solely from the supply side.

Inline formula LaTeX: $30\ GtCO_{2}eq$

Our findings in
````

Formula LaTeX:

````latex
30\ GtCO_{2}eq
````

````text
Title: “bad” oil, “worse” oil, and carbon misallocation
Channel: formula
Page: 3
Section role: intro
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: method_procedure
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: “Bad” Oil, “Worse” Oil, and Carbon Misallocation > INTRODUCTION

Formula (inline):
30\ GtCO_{2}eq

Context: Our conservative estimates for the environmental benefits of supply recomposition, both historical and future, assume unchanged extraction technologies and carbon intensities due to data constraints on emission abatement costs at the field level (Malins et al., 2014b). Incorporating the potential for reduced deposit carbon intensities alongside supply recomposition suggests greater overall environmental benefits from climate ac
````

## Figure evidence

### 1. Feedback effects and systematic risk exposures

- Channel: figure
- Page: 19
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.549
- Document family: theory
- Document family primary: theory
- Document family secondary: review
- Document family confidence: 0.57
- Document family tertiary: conceptual
- Document family quaternary: empirical
- Document family quinary: methodology
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: review
- Paper shape confidence: 0.57
- Paper shape tertiary: conceptual
- Paper shape quaternary: empirical
- Paper shape quinary: methodology
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: related_work
- Document structure confidence: 0.417
- Document structure tags: ["derivation", "related_work", "assumptions", "model", "abstract"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: commentary
- Document genre confidence: 0.538
- Document genre tags: ["theory_article", "commentary", "research_article", "review_article", "benchmark"]
- Document language: mixed
- Record language: en
- Publication: The Journal of Finance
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
- Content role: theory_comparison
- Content role primary: theory_comparison
- Content role secondary: visual_framework
- Content role tags: ["theory_comparison", "visual_framework", "literature_map", "evidence_synthesis", "benchmark_evaluation"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: theory_comparison
- Evidence role tags: ["figure_framework", "theory_comparison", "theory_framing", "conceptual_framework", "literature_synthesis"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "compare_theories", "build_theory", "write_literature_review"]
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
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_perspective_contribution", "identification_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2029-2029
- Citation span: 2029
- Topic: risk
- Topic tags: ["risk", "price", "investment", "project", "climate"]
- Attachment: R4DENX76
- Parent attachment: 
- Record ID: 6ea16d3e5e0a-figure-01286
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/R4DENX76/rag_pack
- Zotero file: /Users/klause/Zotero/storage/R4DENX76/Banerjee et al. 2025 - Feedback effects and systematic risk exposures.pdf

````text
Title: Feedback effects and systematic risk exposures
Channel: figure
Page: 19
Section role: other
Document structure: derivation
Document genre: theory_article
Document language: mixed
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: theory_comparison
Evidence role: figure_framework
Agent use: redraw_figure
Model family: panel_regression
Identification family: panel
Contribution role: frontier_map
Paragraph function: other
Citation support type: literature_stream
Section path: 假设 1: (i) 气候风险的平均暴露 $\mu_{Z}$ 是正的, 即, $\mu_{Z} > 0$ 。 Inline formula LaTeX: $\mu_{Z}$; $\mu_{Z} > 0$ > C. 投资概率

Figure caption: Panel A. Prob(Invest) versus $\alpha$ when $\mu_{\theta} > c$ Panel B. Prob(Invest) versus $\alpha$ when $\mu_{\theta} < c$

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/R4DENX76/unzipped/images/a5621d908554dad901a38cebe5bc64a3f748b7f8520290c290deff9c46d67a33.jpg
````

### 2. CRISK: measuring the climate risk exposure of the financial system

- Channel: figure
- Page: 12
- Distance: strict_cache_score:2.145
- Section role: model
- Section role primary: model
- Section role secondary: 
- Section role tags: ["model"]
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
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: visual_framework
- Content role tags: ["model_setup", "visual_framework", "conceptual_framework", "mechanism_explanation", "data_description"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: model_setup
- Evidence role tags: ["figure_framework", "model_setup", "conceptual_framework", "theory_framing", "empirical_finding"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "write_model", "explain_formula", "build_theory"]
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
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "research_perspective_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2021-2053
- Citation span: 2021;2023;2053
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-figure-00556
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: figure
Page: 12
Section role: model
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
Evidence role: figure_framework
Agent use: redraw_figure
Model family: panel_regression
Identification family: panel
Contribution role: mechanism_contribution
Paragraph function: other
Citation support type: literature_stream
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 1. 方法论

Figure caption: Fig. 9. Climate Indices The top panel is from Climate Change Laws of the World, the middle panel is from Gavriilidis (2021), and the bottom panel is from Sautner et al. (2023). The climate policy uncertainty and the average climate change exposure are standardized to have mean zero and standard deviation of 1.

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/unzipped/images/a8779d8808be5201ed34826c03538a0f0a01c23a1ac0287039a5d355ee20531b.jpg
````

### 3. CRISK: measuring the climate risk exposure of the financial system

- Channel: figure
- Page: 13
- Distance: strict_cache_score:2.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: data_description
- Content role primary: data_description
- Content role secondary: visual_framework
- Content role tags: ["data_description", "visual_framework", "data_resource", "variable_definition", "measurement_design"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: data_source
- Evidence role tags: ["figure_framework", "data_source", "data_variable_definition", "conceptual_framework", "data_documentation"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "extract_data_sources", "write_methods", "document_dataset"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: measurement_contribution
- Contribution role tags: ["measurement_contribution", "data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2019-2042
- Citation span: 2019;2042
- Topic: climate
- Topic tags: ["climate", "risk", "crisk", "factor", "banks"]
- Attachment: I7YWXU3H
- Parent attachment: 
- Record ID: b3435a0a28cb-figure-00561
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I7YWXU3H/Jung et al. 2025 - CRISK measuring the climate risk exposure of the financial system.pdf

````text
Title: CRISK: measuring the climate risk exposure of the financial system
Channel: figure
Page: 13
Section role: other
Document structure: data
Document genre: research_article
Document language: mixed
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: data_description
Evidence role: figure_framework
Agent use: redraw_figure
Design risk: measurement_validity_needed
Contribution role: measurement_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: literature_stream
Section path: CRISK: 衡量金融体系的气候风险敞口 ☆ > 布朗利斯

Figure caption: 图 10. Marginal CRISK of US Banks The sample banks are the top 10 large US banks by the average total assets in 2019. Marginal CRISK is difference between the stressed CRISK and non-stressed CRISK. The stressed CRISK is computed as: $k \cdot D - (1 - k) \cdot \exp\left(\beta^{Climate} \log(1 - \theta)\right) \cdot W$ and the non-stressed CRISK is computed as: $k \cdot D - (1 - k) \cdot W$ where $k$

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I7YWXU3H/unzipped/images/204201d3affa95b8b4bfae352a3c61a7a891360522105e7f11d50b9b4d2b1263.jpg
````

## Reference evidence

### 1. Firm-level climate change exposure

- Channel: reference
- Page: 47
- Distance: strict_cache_score:2.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Citation year range: 2019-2019
- Citation span: 2019
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-reference-entry-reference-0023-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: reference
Page: 47
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Berkman, Henk, Jonathan Jona, and Naomi S. Soderstrom, 2019, 企业特定气候风险与市场估值，工作论文，奥克兰大学商学院.
````

### 2. Firm-level climate change exposure

- Channel: reference
- Page: 49
- Distance: strict_cache_score:2.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: mixed
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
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
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Citation year range: 2019-2019
- Citation span: 2019
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-reference-entry-reference-0103-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: reference
Page: 49
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: mixed
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Hong, Harrison, Frank Weikai Li, 和 Jiangmin Xu, 2019, 气候风险与市场效率, 《计量经济学杂志》 208, 265–281。
````

### 3. Firm-level climate change exposure

- Channel: reference
- Page: 49
- Distance: strict_cache_score:2.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: True
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "debate_position", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_commentary_position", "audit_citation_logic", "learn_dissertation_structure"]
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
- Citation year range: 2020-2022
- Citation span: 2020;2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-reference-entry-reference-0111-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: reference
Page: 49
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- lbel, Julian F., Markus Leippold, Jordy Rillaerts, 和 Qian Wang, 2022, 询问 BERT: 转型与实体气候风险的监管披露如何影响 CDS 期限结构，《金融计量经济学杂志》（即将出版）。Krueger, Philipp, Zacharias Sautner, 和 Laura T. Starks, 2020, 气候风险对机构投资者的重要性，《金融研究评论》33, 1067-1111.
````

### 4. Firm-level climate change exposure

- Channel: reference
- Page: 49
- Distance: strict_cache_score:2.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "index_measurement", "measurement_design", "model_design_logic"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "build_measurement_index", "write_methods", "write_variable_definition"]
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
- Model family: index_measurement
- Identification family: none
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2011-2021
- Citation span: 2011;2021
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-reference-entry-reference-0115-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: reference
Page: 49
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: index_measurement
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Li, Qing, Hongyu Shan, Yuehua Tang, 与 Vincent Yao, 2021, 企业气候风险：测度与应对，工作论文，佛罗里达大学. Loughran, Tim, 与 Bill McDonald, 2011, 何时负债不为负债？文本分析、词典与 10-K 文件，《金融杂志》66, 35–65.
````

### 5. Firm-level climate change exposure

- Channel: reference
- Page: 48
- Distance: strict_cache_score:1.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-reference-entry-reference-0050-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: reference
Page: 48
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Bolton, Patrick, Marcin Kacperczyk, 和 Frédéric Samama, 2021, 《碳信息披露与资本成本》, 工作论文, 伦敦帝国理工学院.
````

### 6. Firm-level climate change exposure

- Channel: reference
- Page: 49
- Distance: strict_cache_score:1.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: zh
- Chinese writing use: style_and_evidence
- English writing use: exclude_for_english_writing
- Style transfer: check_authority_before_style_transfer
- Style anchor eligible: False
- Evidence only for Chinese writing: False
- Exclude for English writing: True
- Translated secondary text: False
- Source use role: zh_evidence
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-reference-entry-reference-0112-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: reference
Page: 49
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: zh_evidence
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Kruttli, Mathias S., Brigitte Roth Tran, 和 Sumudu W. Watugala, 2021, 为波塞冬定价：极端天气不确定性与公司回报动态，工作论文，旧金山联邦储备银行。
````

### 7. Firm-level climate change exposure

- Channel: reference
- Page: 50
- Distance: strict_cache_score:1.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.441
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.436
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: policy
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.436
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.506
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.64
- Document genre tags: ["research_article", "commentary", "data_note", "policy_report"]
- Document language: zh
- Record language: mixed
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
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
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-reference-entry-reference-0134-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

````text
Title: Firm-level climate change exposure
Channel: reference
Page: 50
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: mixed
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: mixed_check
Chinese writing use: mixed_check
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Sautner, Zacharias、Laurence van Lent、Grigory Vilkov 和 Ruishen Zhang，2022 年，《气候变化暴露的定价》，《管理科学》（即将出版）。
````

### 8. On the foundations of corporate social responsibility

- Channel: reference
- Page: 55
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.53
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.548
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.548
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: results
- Document structure primary: results
- Document structure secondary: data
- Document structure confidence: 0.271
- Document structure tags: ["results", "data", "model", "robustness", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.8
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2014-2030
- Citation span: 2014;2030
- Topic: csr
- Topic tags: ["csr", "firm", "country", "firms", "countries"]
- Attachment: FYIJKJ5I
- Parent attachment: 
- Record ID: 010a24222442-reference-entry-reference-0022-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FYIJKJ5I/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FYIJKJ5I/Liang et al. 2017 - On the foundations of corporate social responsibility.pdf

````text
Title: On the foundations of corporate social responsibility
Channel: reference
Page: 55
Section role: references
Document structure: results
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
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Edmans, Alex, Lucius Li, and Chendi Zhang, 2014, Employee satisfaction, labor market flexibility, and stock returns around the world, NBER Working Paper No. 20300.
````

### 9. Pricing uncertainty induced by climate change

- Channel: reference
- Page: 41
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: review
- Research paradigm confidence: 0.245
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.226
- Document family tertiary: empirical
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.226
- Paper shape tertiary: empirical
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: implications
- Document structure confidence: 0.194
- Document structure tags: ["model", "implications", "data", "discussion", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: mixed
- Record language: en
- Publication: The Review of Financial Studies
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "review_synthesis"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: climate
- Topic tags: ["climate", "hjb", "social", "damages", "损害"]
- Attachment: GZXX6VML
- Parent attachment: 
- Record ID: 040fc8e36606-reference-entry-reference-0004-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GZXX6VML/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GZXX6VML/Barnett et al. 2020 - Pricing uncertainty induced by climate change.pdf

````text
Title: Pricing uncertainty induced by climate change
Channel: reference
Page: 41
Section role: references
Document structure: model
Document genre: research_article
Document language: mixed
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Anderson, E. W., W. A. Brock, and A. Sanstad. 2018. Robust consumption and energy decisions. In Climate change economics: The role of uncertainty and risk, eds. V. V. Chari and R. Litterman. Hoboken, NJ: Wiley.
````

### 10. Pricing uncertainty induced by climate change

- Channel: reference
- Page: 41
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: review
- Research paradigm confidence: 0.245
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.226
- Document family tertiary: empirical
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.226
- Paper shape tertiary: empirical
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: implications
- Document structure confidence: 0.194
- Document structure tags: ["model", "implications", "data", "discussion", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: mixed
- Record language: en
- Publication: The Review of Financial Studies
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "review_synthesis"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: climate
- Topic tags: ["climate", "hjb", "social", "damages", "损害"]
- Attachment: GZXX6VML
- Parent attachment: 
- Record ID: 040fc8e36606-reference-entry-reference-0009-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GZXX6VML/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GZXX6VML/Barnett et al. 2020 - Pricing uncertainty induced by climate change.pdf

````text
Title: Pricing uncertainty induced by climate change
Channel: reference
Page: 41
Section role: references
Document structure: model
Document genre: research_article
Document language: mixed
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Brock, W. A., and L. P. Hansen. 2018. Wrestling with uncertainty in climate economic models. In Climate change economics: The role of uncertainty and risk, ed S. V. V. Chari and R. Litterman. Hoboken, NJ: Wiley.
````

### 11. Pricing uncertainty induced by climate change

- Channel: reference
- Page: 42
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: review
- Research paradigm confidence: 0.245
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.226
- Document family tertiary: empirical
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.226
- Paper shape tertiary: empirical
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: implications
- Document structure confidence: 0.194
- Document structure tags: ["model", "implications", "data", "discussion", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: mixed
- Record language: en
- Publication: The Review of Financial Studies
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "review_synthesis"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: climate
- Topic tags: ["climate", "hjb", "social", "damages", "损害"]
- Attachment: GZXX6VML
- Parent attachment: 
- Record ID: 040fc8e36606-reference-entry-reference-0060-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GZXX6VML/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GZXX6VML/Barnett et al. 2020 - Pricing uncertainty induced by climate change.pdf

````text
Title: Pricing uncertainty induced by climate change
Channel: reference
Page: 42
Section role: references
Document structure: model
Document genre: research_article
Document language: mixed
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Keane, M. P., and T. Neal. 2018. The impact of climate change on U.S. agriculture: The roles of adaptation techniques and emissions reductions. Working Paper, University of New South Wales.
````

### 12. Pricing uncertainty induced by climate change

- Channel: reference
- Page: 43
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: review
- Research paradigm confidence: 0.245
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.226
- Document family tertiary: empirical
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.226
- Paper shape tertiary: empirical
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: implications
- Document structure confidence: 0.194
- Document structure tags: ["model", "implications", "data", "discussion", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: mixed
- Record language: en
- Publication: The Review of Financial Studies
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "review_synthesis"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: climate
- Topic tags: ["climate", "hjb", "social", "damages", "损害"]
- Attachment: GZXX6VML
- Parent attachment: 
- Record ID: 040fc8e36606-reference-entry-reference-0071-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GZXX6VML/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GZXX6VML/Barnett et al. 2020 - Pricing uncertainty induced by climate change.pdf

````text
Title: Pricing uncertainty induced by climate change
Channel: reference
Page: 43
Section role: references
Document structure: model
Document genre: research_article
Document language: mixed
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- MacDougall, A. H., N. C. Swart, and R. Knutti. 2017. The Uncertainty in the transient climate response to cumulative CO2 emissions arising from the uncertainty in physical climate parameters. Journal of Climate 30:813–27.
````

### 13. The hedging channel of exchange rate determination

- Channel: reference
- Page: 35
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "theory_framing"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-reference-entry-reference-0007-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: reference
Page: 35
Section role: references
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Ben Zeev, N., and D. Nathan. 2024a. The persistent widening of cross-currency basis: When increased fx swap demand meets a shortage of global arbitrage capital. Journal of International Economics 152.
````

### 14. The hedging channel of exchange rate determination

- Channel: reference
- Page: 35
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "theory_framing"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-reference-entry-reference-0008-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: reference
Page: 35
Section role: references
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- ——. 2024b. Shorting the dollar when global stock markets roar: The equity hedging channel of exchange rate determination. Review of Asset Pricing Studies Working Paper.
````

### 15. The hedging channel of exchange rate determination

- Channel: reference
- Page: 35
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.375
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.328
- Document family tertiary: case_study
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.328
- Paper shape tertiary: case_study
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: derivation
- Document structure primary: derivation
- Document structure secondary: case_study
- Document structure confidence: 0.236
- Document structure tags: ["derivation", "case_study", "results", "theory", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "theory_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "theory_framing"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: currency
- Topic tags: ["currency", "exchange", "proposition", "basis", "hedging"]
- Attachment: 834NW2BS
- Parent attachment: 
- Record ID: 048de599d6a0-reference-entry-reference-0011-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/834NW2BS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/834NW2BS/Liao et al. 2025 - The hedging channel of exchange rate determination.pdf

````text
Title: The hedging channel of exchange rate determination
Channel: reference
Page: 35
Section role: references
Document structure: derivation
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Borio, C., M. Iqbal, R. N. McCauley, P. McGuire, and V. Sushko. 2018. The failure of covered interest parity: Fx hedging demand and costly balance sheets. Working Paper, BIS.
````

### 16. The importance of being special: repo markets during the crisis

- Channel: reference
- Page: 37
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.432
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.384
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.384
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.203
- Document structure tags: ["model", "results", "data", "framework", "theory"]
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
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "theory_framing"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: during
- Topic tags: ["during", "crisis", "importance", "being", "special"]
- Attachment: BTWUV2E5
- Parent attachment: 
- Record ID: 04a1e34a38ec-reference-entry-reference-0005-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BTWUV2E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BTWUV2E5/Corradin et al. 2020 - The importance of being special repo markets during the crisis.pdf

````text
Title: The importance of being special: repo markets during the crisis
Channel: reference
Page: 37
Section role: references
Document structure: model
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
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Aggarwal, R., Bai, J., Laeven, L., 2018. Safe asset shortages: evidence from the European government bond lending market. Georgetown McDonough School of Business, Unpublished working paper.
````

### 17. The importance of being special: repo markets during the crisis

- Channel: reference
- Page: 37
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.432
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.384
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.384
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.203
- Document structure tags: ["model", "results", "data", "framework", "theory"]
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
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "theory_framing"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: during
- Topic tags: ["during", "crisis", "importance", "being", "special"]
- Attachment: BTWUV2E5
- Parent attachment: 
- Record ID: 04a1e34a38ec-reference-entry-reference-0020-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BTWUV2E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BTWUV2E5/Corradin et al. 2020 - The importance of being special repo markets during the crisis.pdf

````text
Title: The importance of being special: repo markets during the crisis
Channel: reference
Page: 37
Section role: references
Document structure: model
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
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- D'Amico, S., Fan, R., Kitsul, Y., 2018. The scarcity value of treasury collateral: repo-market effects of security-specific supply and demand factors. J. Financ. Quant. Anal. 53 (5), 2103–2129.
````

### 18. Employee satisfaction, labor market flexibility, and stock returns around the world

- Channel: reference
- Page: 31
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.605
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.526
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.526
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: case_study
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.349
- Document structure tags: ["data", "results", "abstract", "appendix", "assumptions"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: satisfaction
- Topic tags: ["satisfaction", "labor", "market", "employee", "returns"]
- Attachment: BS33ZR2G
- Parent attachment: 
- Record ID: 04aa5bc96e4c-reference-entry-reference-0061-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BS33ZR2G/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BS33ZR2G/Edmans et al. 2024 - Employee satisfaction, labor market flexibility, and stock returns around the world.pdf

````text
Title: Employee satisfaction, labor market flexibility, and stock returns around the world
Channel: reference
Page: 31
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Leung, Woon S., Khelifa Mazouz, Jie Chen, and Geoffrey Wood. (2018): “Organization Capital, Labor Market Flexibility, and Stock Returns Around the World.” Journal of Banking & Finance 89, 150-168.
````

### 19. Employee satisfaction, labor market flexibility, and stock returns around the world

- Channel: reference
- Page: 31
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.605
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.526
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.526
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: case_study
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.349
- Document structure tags: ["data", "results", "abstract", "appendix", "assumptions"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: satisfaction
- Topic tags: ["satisfaction", "labor", "market", "employee", "returns"]
- Attachment: BS33ZR2G
- Parent attachment: 
- Record ID: 04aa5bc96e4c-reference-entry-reference-0062-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BS33ZR2G/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BS33ZR2G/Edmans et al. 2024 - Employee satisfaction, labor market flexibility, and stock returns around the world.pdf

````text
Title: Employee satisfaction, labor market flexibility, and stock returns around the world
Channel: reference
Page: 31
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Lins, Karl V., Henri Servaes, and Ane Tamayo (2017): “Social Capital, Trust, and Firm Performance: The Value of Corporate Social Responsibility During the Financial Crisis.” Journal of Finance 72, 1785–1824.
````

### 20. Market expectations of a warming climate

- Channel: reference
- Page: 14
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "empirical_finding", "robustness_evidence", "citation_support"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_heterogeneity", "interpret_results", "audit_citation_logic"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: trends
- Topic tags: ["trends", "climate", "weather", "term", "prices"]
- Attachment: H8WK8NQV
- Parent attachment: 
- Record ID: 054b21453cd7-reference-entry-reference-0023-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H8WK8NQV/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H8WK8NQV/Schlenker et al. 2021 - Market expectations of a warming climate.pdf

````text
Title: Market expectations of a warming climate
Channel: reference
Page: 14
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
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Kaufmann, R.K., Mann, M.L., Gopal, S., Liederman, J.A., Howe, P.D., Pretis, F., Tang, X., Gilmore, M., 2017. Spatial heterogeneity of climate change as an experiential basis for skepticism. Proc. Natl. Acad. Sci. 114 (1), 67–71.
````

### 21. Corporate ESG profiles and banking relationships

- Channel: reference
- Page: 43
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.69
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.575
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.575
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.368
- Document structure tags: ["data", "results", "conclusion", "identification", "references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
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
- Topic tags: ["esg", "bank", "reprisk", "index", "corporate"]
- Attachment: 6XEM937C
- Parent attachment: 
- Record ID: 05e475b37ccb-reference-entry-reference-0006-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6XEM937C/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6XEM937C/Houston et al. 2022 - Corporate ESG profiles and banking relationships.pdf

````text
Title: Corporate ESG profiles and banking relationships
Channel: reference
Page: 43
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Bartram, S. M., K. Hou, and S. Kim. 2021. Real effects of climate policy: Financial constraints and spillovers. Journal of Financial Economics. Advance Access published June 23, 2021, 10.1016/j.jfineco.2021.06.015.
````

### 22. Corporate ESG profiles and banking relationships

- Channel: reference
- Page: 43
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.69
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.575
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.575
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.368
- Document structure tags: ["data", "results", "conclusion", "identification", "references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2020-2020
- Citation span: 2020
- Topic: esg
- Topic tags: ["esg", "bank", "reprisk", "index", "corporate"]
- Attachment: 6XEM937C
- Parent attachment: 
- Record ID: 05e475b37ccb-reference-entry-reference-0012-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6XEM937C/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6XEM937C/Houston et al. 2022 - Corporate ESG profiles and banking relationships.pdf

````text
Title: Corporate ESG profiles and banking relationships
Channel: reference
Page: 43
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Cao, J., S. Titman, X. Zhan, and W. E. Zhang. 2020. ESG preference and market efficiency: Evidence from mispricing and institutional trading. Working Paper, The Chinese University of Hong Kong.
````

### 23. Corporate ESG profiles and banking relationships

- Channel: reference
- Page: 44
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.69
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.575
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.575
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.368
- Document structure tags: ["data", "results", "conclusion", "identification", "references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2017-2017
- Citation span: 2017
- Topic: esg
- Topic tags: ["esg", "bank", "reprisk", "index", "corporate"]
- Attachment: 6XEM937C
- Parent attachment: 
- Record ID: 05e475b37ccb-reference-entry-reference-0028-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6XEM937C/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6XEM937C/Houston et al. 2022 - Corporate ESG profiles and banking relationships.pdf

````text
Title: Corporate ESG profiles and banking relationships
Channel: reference
Page: 44
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Hasan, I., C. K. Hoi, Q. Wu, and H. Zhang. 2017. Social capital and debt contracting: Evidence from bank loans and public bonds. Journal of Financial and Quantitative Analysis 52:1017–47.
````

### 24. Corporate ESG profiles and banking relationships

- Channel: reference
- Page: 44
- Distance: strict_cache_score:0.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.69
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.575
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.575
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.368
- Document structure tags: ["data", "results", "conclusion", "identification", "references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "paper_structure", "method_design"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "learn_dissertation_structure", "audit_title_structure"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: esg
- Topic tags: ["esg", "bank", "reprisk", "index", "corporate"]
- Attachment: 6XEM937C
- Parent attachment: 
- Record ID: 05e475b37ccb-reference-entry-reference-0029-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6XEM937C/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6XEM937C/Houston et al. 2022 - Corporate ESG profiles and banking relationships.pdf

````text
Title: Corporate ESG profiles and banking relationships
Channel: reference
Page: 44
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Hauptmann, C. 2018. Corporate sustainability performance and bank loan pricing: It pays to be good, but only when banks are too. In Academy of Management Annual Meeting Proceedings, ed. S. Taneja. Briarcliff Manor, NY: Academy of Management.
````


## Draft Gate Failure

DRAFT_BLOCKED: evidence pack readiness local_argument_pack is below required full_paper_reference_system_candidate. Unique sources=14; full-paper gate failures=['unique_sources_below_50', 'source_diversity_below_0_70', 'top5_source_concentration_above_0_45']; required next step: run broader field and close-paper searches before drafting major sections.
