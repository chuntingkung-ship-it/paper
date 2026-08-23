# MinerU Evidence Pack

- Query: 财产保险 理赔案件数 出险频率 洪涝 极端降雨 气候灾害 保险公司 面板 控制变量 固定效应
- Generated: 2026-08-20T20:34:26
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: insufficient_for_paper_writing
- Total hits: 18
- Unique sources: 9
- Unique titles: 9
- Unique journals: 7
- Source diversity: 0.5
- High-authority source share: 1.0
- Year range: 2016-2081
- Recent 5y share: 0.611
- Recent 10y share: 0.944
- Top-5 source share: 0.778
- Channel counts: table=10, formula=8, body=0, reference=0
- Document languages: zh=18
- Record languages: zh=15, mixed=2, en=1
- Authority tiers: zh_core=10, top_journal=8
- Source use roles: zh_style_anchor=10, zh_evidence=5, mixed_check=2, en_evidence=1
- Citation support types: measurement_precedent=6, citation_cluster=4, data_source=4, method_precedent=4
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70, reference_channel_missing
- Draft gate: DRAFT_BLOCKED
- Required readiness: none
- Allowed use: diagnostic only
- Required next step: do not draft from this pack; broaden topic, synonym, authority, and reference-channel retrieval
- Warnings: too_few_unique_sources_for_any_broad_writing, same_sources_repeat_too_often, reference_channel_missing

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; local pack is diagnostic only; it cannot support broad writing; reference-channel evidence is missing, so citation lineage is not auditable; retrieval repeats the same sources too often
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

No hits.

## Table evidence

### 1. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: table
- Page: 13
- Distance: strict_cache_score:6.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: 
- Section role tags: ["robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.523
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.496
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.496
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: model
- Document structure confidence: 0.131
- Document structure tags: ["abstract", "model", "data", "estimation", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.688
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
- Chinese policy discourse: True
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: method_procedure
- Content role tags: ["hypothesis_development", "method_procedure", "measurement_design", "data_description", "estimation_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "robustness_evidence", "theory_framing", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_robustness", "build_theory", "write_mechanism"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1995-2024
- Citation span: 1995;2000;2001;2002;2008;2010;2013;2020;2021;2022;2023;2024
- Topic: climate
- Topic tags: ["climate", "change", "脆弱性", "气候变化", "cross"]
- Attachment: GR8EUL7J
- Parent attachment: 
- Record ID: 03114dab150c-table-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GR8EUL7J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GR8EUL7J/李兴申 et al. 2024 - 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据.pdf

Context window preview:

````text
[body:03114dab150c-body-00010 p.7 data] 总体而言,企业跨境辛迪加贷款融资规模在2013年后已超越2008年全球金融危机前的最高水平,达到1.6万亿美元左右,对全球金融市场产生重要影响。中国作为日益重要的全球贷款者,在跨境辛迪加贷款中所占份额已超过5%。微观层面,企业在跨境辛迪加贷款融资中,在标价货币的选择上具有高度集中性。在2000年之前,企业跨境辛迪加贷款中80%以上为美元标价贷款。2001年到2008年全球金融危机之前,随着欧元崛起,美元标价贷款份额跌至60%左右。而2008年全球金融危机的爆发使美元贷款重新崛起,美元发挥着“安全港效应”,在企业跨境辛迪加贷款中所占份额重新回到80%以上,欧元贷款份额降至10%左右。但2010年之后,人民币标价贷款占比开始逐渐上升,已达到0.4%以上,与日元贷款占比相近。因此,企业跨境辛迪加贷款市场受全球美元流动性的重要影响。

2. 核心解释变量:各国的气候变化脆弱性。本文基准回归中使用的各经济体气候变化脆弱性指标来自 ND-GAIN 数据库,该数据库提供了 1995-2021 年 192 个经济体的年度气
````

````text
Title: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据
Channel: table
Page: 13
Section role: robustness
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: hypothesis_development
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: ols_fe
Table design role: baseline
Table caption: 表5 重大气候灾害事件的影响 世界经济 * 2024年第9期 · 74
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据 > (二)稳健性检验

Empirical/table context:
[body:03114dab150c-body-00010 p.7 data] 总体而言,企业跨境辛迪加贷款融资规模在2013年后已超越2008年全球金融危机前的最高水平,达到1.6万亿美元左右,对全球金融市场产生重要影响。中国作为日益重要的全球贷款者,在跨境辛迪加贷款中所占份额已超过5%。微观层面,企业在跨境辛迪加贷款融资中,在标价货币的选
````

### 2. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: table
- Page: 14
- Distance: strict_cache_score:6.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: 
- Section role tags: ["robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.523
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.496
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.496
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: model
- Document structure confidence: 0.131
- Document structure tags: ["abstract", "model", "data", "estimation", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.688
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
- Chinese policy discourse: True
- Content role: proof_derivation
- Content role primary: proof_derivation
- Content role secondary: measurement_design
- Content role tags: ["proof_derivation", "measurement_design", "data_description", "identification_logic", "estimation_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "robustness_evidence", "proof_logic", "model_derivation"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_robustness", "write_theory_proposition", "write_model"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 6", "表6"]
- Context role: table_model_specification_context
- Table context role: table_model_specification_context
- Formula context role: none
- Empirical context role: model_specification
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "formalization_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 2008-2023
- Citation span: 2008;2015;2020;2023
- Topic: climate
- Topic tags: ["climate", "change", "脆弱性", "气候变化", "cross"]
- Attachment: GR8EUL7J
- Parent attachment: 
- Record ID: 03114dab150c-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GR8EUL7J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GR8EUL7J/李兴申 et al. 2024 - 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据.pdf

Context window preview:

````text
[body:03114dab150c-body-00012 p.10 robustness] 中，本文计算了滞后1-3期的累积影响，发现滞后3期后的累积影响依然显著为负，说明气候变化脆弱性的影响具有持久稳定性。

(3)重大气候灾害事件的影响。为进一步体现气候变化脆弱性影响的外生性，本文使用IMF的EM-DAT提供的各国气候相关自然灾害频数数据库，该数据库提供了各国每年因自然灾害发生的滑坡、暴雪、野火、干旱、高温、洪水共6个方面的重大灾害事件数量，及每年这6类灾害数量的合计数据。表5第(1)-(7)列分别将6类灾害数量总和、各分类灾害数量变量（统一以Disasters代表）与气候变化脆弱性变量Vulnerability相乘，借此反映各国在发生各类与气候相关的重大自然灾害事件时，是否会加剧贷款者对借款者气候变化脆弱性的敏感程度。结果发现，在一国发生重大自然灾害事件时，境外贷款者对该国借款者气候变化脆弱性的敏感程度会增强，进一步降低境外贷款者提供的逐笔跨境辛迪加贷款规模，这也能在一定程度上说明本文基准回归中的结论并未受到潜在内生性问题的影响。

2. 替换核心解释变量。(1)将气候变化脆弱
````

````text
Title: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据
Channel: table
Page: 14
Section role: robustness
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: proof_derivation
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: ols_fe
Table design role: baseline
Table caption: 表6 替换核心解释变量为六部门子指标
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_model_specification_context
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据 > (二)稳健性检验

Empirical/table context:
[body:03114dab150c-body-00012 p.10 robustness] 中，本文计算了滞后1-3期的累积影响，发现滞后3期后的累积影响依然显著为负，说明气候变化脆弱性的影响具有持久稳定性。

(3)重大气候灾害事件的影响。为进一步体现气候变化脆弱性影响的外生性，本文使用IMF的EM-DAT提供的各国气候相关自然灾害频数数据库，该数据库提供了各国每年因自然灾害发生的滑坡、暴雪、
````

### 3. 管理者短视主义影响企业长期投资吗？——基于文本分析和机器学习

- Channel: table
- Page: 6
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.299
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.356
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.356
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: conclusion
- Document structure confidence: 0.253
- Document structure tags: ["data", "conclusion", "results", "abstract", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 管理世界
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "proof_derivation", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: variable_definition
- Table spec family: ols_fe
- Table design role: variable_definition
- Table style signature: ols_fe|variable_definition|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "formalization_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1966-2019
- Citation span: 1966;1975;1988;1989;1991;1993;2003;2005;2008;2009;2011;2012
- Topic: 短视
- Topic tags: ["短视", "管理者", "主义", "工商管理", "myopia"]
- Attachment: 3ULA6778
- Parent attachment: 
- Record ID: 86ab91fe5da1-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3ULA6778/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3ULA6778/胡 et al. 2021 - 管理者短视主义影响企业长期投资吗？——基于文本分析和机器学习.pdf

Context window preview:

````text
[body:86ab91fe5da1-body-00008 p.3 other] ## H1:管理者短视主义与企业长期投资之间呈负相关关系。

管理者短视主义对长期投资的影响程度可能与企业的内外部监督水平有关。若假设H1得到证明，本文将进一步探讨公司治理水平、机构投资者持股比例以及分析师关注度这些监督因素的影响。

(1)公司治理水平。公司治理机制往往通过股东大会、董事会与监事会三方的权利分立和制衡来平衡企业内部利益主体之间的关系 $^{④}$ 。股东拥有对企业重大事项的监督权和决策参与权，可以“用手投票”替换不合格的管理者，制约管理者的短视等自利性行为。同时，股东间的有效制衡能够防止大股东诱导管理者短视、进行“隧道挖掘”而侵占中小股东权益。董事会设置的独立董事和专门委员会等制度，可以监督和制约管理者的职权行使。监事会可对企业的业务活动进行监督和检查，纠正管理者在执行职务时损害股东利益的自利性行

Inline formula LaTeX: $^{④}$

## 工商管理

为，降低管理者短视的可能性。综上，公司治理中有效的监督机制可以抑制管理者的机会主义行为(Cheng et al.
````

````text
Title: 管理者短视主义影响企业长期投资吗？——基于文本分析和机器学习
Channel: table
Page: 6
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理世界
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: ols_fe
Table design role: variable_definition
Table caption: 表1 变量定义表 注：*由于在我国很难获得董事长个人的工资及津贴等薪酬数据，本文使用公司金额最高的前三名高管薪酬总额代替董事长工资及津贴薪酬。
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: 管理者短视主义影响 企业长期投资吗？* ——基于文本分析和机器学习 > 实际对比法

Empirical/table context:
[body:86ab91fe5da1-body-00008 p.3 other] ## H1:管理者短视主义与企业长期投资之间呈负相关关系。

管理者短视主义对长期投资的影响程度可能与企业的内外部监督水平有关。若假设H1得到证明，本文将进一步探讨公司治理水平、机构投资者持股比例以及分析师关注度这些监督因素的影响。

(1)公司治理水平。公司治理机制往往通过股东大会、董事会与监事会三方的权利分立和制衡来平衡企业内部利益主体之间的
````

### 4. 东道国气候风险与中国对外直接投资

- Channel: table
- Page: 13
- Distance: strict_cache_score:6.138
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.429
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.365
- Document family tertiary: case_study
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.365
- Paper shape tertiary: case_study
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.214
- Document structure tags: ["data", "case_study", "model", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 经济学动态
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
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: measurement_design
- Content role tags: ["literature_gap", "measurement_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "case_evidence", "research_gap", "measurement_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "position_research_gap", "draft_intro"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "research_perspective_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2020-2024
- Citation span: 2020;2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-table-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

Context window preview:

````text
[body:912eac854124-body-00018 p.14 case_study] 续表6

## (二)能源密集行业的异质性

气候转型风险主要是各国政府和国际组织在全球气候治理过程中实施的系列措施如征收碳税和控制温室气体排放等给企业带来利益损失的潜在风险。如陈德球和张雯宇(2024)研究发现，《巴黎气候协定》中降低了全球气候变暖的相关气候治理措施会显著影响能源企业(即属于能源行业的企业)的投资效率。能源行业是温室气体排放量最大的行业，据统计，能源使用排放出的温室气体总量占全球温室气体排放总量的近73%。可以想见，在气候治理过程中，能源行业面临着更大的转型风险。因此，本文对上市企业是否属于能源行业进行异质性检验，进一步说明企业的能源密集特征在东道国气候风险与企业投资之间关系中的异质性作用。结果汇报于表7，列(1)至列(3)中物理风险和转型风险的估计系数均显著为负，列(4)至列(6)估计系数均不显著表明气候风险对非能源行业并未产生显著的作用。这可能是由于政府制定的气候治理政策使企业面临着更加严格的环境监管，在能源密集型企业中，这一变化会使得其经营的风险陡增，因此，在这些行业中
````

````text
Title: 东道国气候风险与中国对外直接投资
Channel: table
Page: 13
Section role: case_study
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: ols_fe
Table design role: baseline
Table caption: 注：滞后一期的估计结果即为基准回归结果，限于篇幅，此处未重复报告，详见表1。
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 东道国气候风险与中国对外直接投资* > (一)国家收入水平的异质性

Empirical/table context:
[body:912eac854124-body-00018 p.14 case_study] 续表6

## (二)能源密集行业的异质性

气候转型风险主要是各国政府和国际组织在全球气候治理过程中实施的系列措施如征收碳税和控制温室气体排放等给企业带来利益损失的潜在风险。如陈德球和张雯宇(2024)研究发现，《巴黎气候协定》中降低了全球气候变暖的相关气候治理措施会显著影响能源企业(即属于能源行业的企业)的投资效率。能源行业是温室气体排放量最大的行业，据
````

### 5. 东道国气候风险与中国对外直接投资

- Channel: table
- Page: 15
- Distance: strict_cache_score:6.138
- Section role: conclusion
- Section role primary: conclusion
- Section role secondary: 
- Section role tags: ["conclusion"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.429
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.365
- Document family tertiary: case_study
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.365
- Paper shape tertiary: case_study
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.214
- Document structure tags: ["data", "case_study", "model", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 经济学动态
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: measurement_design
- Content role tags: ["method_procedure", "measurement_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conclusion_takeaway", "method_design", "measurement_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_conclusion", "write_methods", "build_measurement_index"]
- Table role: robustness_check
- Table spec family: ols_fe
- Table design role: robustness
- Table style signature: ols_fe|robustness|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_robustness_context
- Table context role: table_robustness_context
- Formula context role: none
- Empirical context role: robustness
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 1906-2081
- Citation span: 1906;2081
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-table-00031
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

Context window preview:

````text
[body:912eac854124-body-00020 p.16 implications] 第三，中国跨国企业在全球化布局的过程中，应健全和完善对外投资风险评估机制。特别是在受负面冲击较大的能源行业中，企业需审慎考量对该行业的海外直接投资。此外，企业应重视干旱和极端气温对投资目的地的潜在负面影响，科学评估上述因素对项目可持续性及盈利能力的威胁，尽量减少或规避在受极端气候影响显著地区的投资布局，提高投资决策的稳健性和长期效益。在投资区位的选择上，应秉持风险和收益并重的原则，分析各地的气候风险程度与当地资源、市场、政策等比较优势，力求在两者之间找到最佳平衡点。

第四，国际社会和各国政府间亟须加强气候治理领域的合作，坚定不移地贯彻绿色低碳发展理念。作为人类命运共同体的一部分，各国应积极参与全球气候谈判，共同构建公平合理、合作共赢的全球气候治理框架。激发广泛而深刻的经济社会绿色转型，引领全球气候治理。各国还应在力所能及的范围内开展具有实质性影响的减缓和适应气候变化项目，以增强气候韧性，共建清洁可持续的全球发展环境。
````

````text
Title: 东道国气候风险与中国对外直接投资
Channel: table
Page: 15
Section role: conclusion
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: method_procedure
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: robustness_check
Table specification family: ols_fe
Table design role: robustness
Table caption: 表8 异质性检验结果 注：列(6)一(9)采用费舍尔组合检验方法进行组间系数差异的检验，抽样次数设定为100次，结果显示经验P值显著，表明分组之间系数具有显著差异。
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_robustness_context
Table context role: table_robustness_context
Empirical context role: robustness
Section path: 东道国气候风险与中国对外直接投资* > (一)主要结论

Empirical/table context:
[body:912eac854124-body-00020 p.16 implications] 第三，中国跨国企业在全球化布局的过程中，应健全和完善对外投资风险评估机制。特别是在受负面冲击较大的能源行业中，企业需审慎考量对该行业的海外直接投资。此外，企业应重视干旱和极端气温对投资目的地的潜在负面影响，科学评估上述因素对项目可持续性及盈利能力的威胁，尽量减少或规避在受极端气候影响显著地区的投资布局，提高投资决策的稳健性和长期效益。在投
````

### 6. 金融秩序维护与企业ESG表现——来自金融司法审判的证据

- Channel: table
- Page: 7
- Distance: strict_cache_score:6.138
- Section role: estimation
- Section role primary: estimation
- Section role secondary: 
- Section role tags: ["estimation"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.326
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.343
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.343
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: case_study
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.284
- Document structure tags: ["data", "abstract", "case_study", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.529
- Document genre tags: ["research_article", "commentary", "tutorial", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 经济学动态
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
- Chinese policy discourse: True
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "measurement_design", "data_description", "variable_definition"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "estimation_strategy", "theory_framing", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "write_identification", "build_theory"]
- Table role: variable_definition
- Table spec family: ols_fe
- Table design role: variable_definition
- Table style signature: ols_fe|variable_definition|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "model_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1946-2023
- Citation span: 1946;2017;2020;2022;2023
- Topic: esg
- Topic tags: ["esg", "司法", "审判", "financial", "金融"]
- Attachment: 4L888PD9
- Parent attachment: 
- Record ID: 9abfd2a41e22-table-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4L888PD9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4L888PD9/魏建 et al. 2024 - 金融秩序维护与企业ESG表现——来自金融司法审判的证据.pdf

Context window preview:

````text
[body:9abfd2a41e22-body-00008 p.5 data] 假说2:金融司法审判优化能够通过降低信息不对称、缓解企业融资约束、加强企业风险管理意识三个渠道,进而提升企业的ESG表现水平。

## 四、研究设计

## (一) 模型设定

为检验金融司法审判对企业 ESG 表现的影响,构建了以下回归模型:

其中，i 表示公司个体，j 表示城市，t 表示年份；被解释变量 ESG 为企业的 ESG 表现；核心解释变量 FinJudge 为城市层面的金融司法审判指标，即审判的效率和质量； $X_{i,j,t}$ 是控制变量，包括公司特征和地区特征。同时，模型中加入了时间固定效应 $(\lambda_{t})$ 、企业个体固定效应 $(\lambda_{i})$ 和城市固定效应 $(\lambda_{j})$ 。 $\varepsilon_{i,j,t}$ 表示随机扰动项。

Inline formula LaTeX: $X_{i,j,t}$; $(\lambda_{t})$; $(\lambda_{i})$; $(\lambda_{j})$; $\varepsilon_{
````

````text
Title: 金融秩序维护与企业ESG表现——来自金融司法审判的证据
Channel: table
Page: 7
Section role: estimation
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: hypothesis_development
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: ols_fe
Table design role: variable_definition
Table caption: 表 1 金融司法审判与企业 ESG 表现 注：*、**、***分别代表在 $10\%$ 、 $5\%$ 、 $1\%$ 的水平上显著；括号内为城市层面聚类的标准误。以下各表同。囿于篇幅，控制变量的估计系数未汇报，留存备索。
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: 金融秩序维护与企业 ESG 表现* > 处理效应估计

Empirical/table context:
[body:9abfd2a41e22-body-00008 p.5 data] 假说2:金融司法审判优化能够通过降低信息不对称、缓解企业融资约束、加强企业风险管理意识三个渠道,进而提升企业的ESG表现水平。
````

### 7. 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据

- Channel: table
- Page: 10
- Distance: strict_cache_score:6.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: 
- Section role tags: ["robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.495
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.47
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.47
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.238
- Document structure tags: ["data", "mechanism", "abstract", "case_study", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "data_note"]
- Document language: zh
- Record language: zh
- Publication: 金融研究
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "method_procedure", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "robustness_evidence", "research_gap", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_robustness", "position_research_gap", "draft_intro"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_model_specification_context
- Table context role: table_model_specification_context
- Formula context role: none
- Empirical context role: model_specification
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect", "measurement_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1971-2018
- Citation span: 1971;2000;2004;2010;2015;2018
- Topic: 极端
- Topic tags: ["极端", "气候", "承担", "风险", "financial"]
- Attachment: KKKX2ICP
- Parent attachment: 
- Record ID: b5c6800f4d53-table-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KKKX2ICP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KKKX2ICP/潘敏 et al. 2022 - 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据.pdf

Context window preview:

````text
[body:b5c6800f4d53-body-00011 p.7 data] 由于我国地域分布广阔，各区域间气候差异较大，采用相对阈值法定义的极端高、低温事件在不同地域对实体经济的影响可能存在差异。如，相对于东中部地区而言，采用相对阈值法得到的极端低温天气可能不会对南方地区的实体经济带来灾害性的影响；同样地，采用相对阈值法得到的极端高温天气也不会对东北和高原地区实体经济带来灾害性影响。这有可能影响基准回归中极端高、低温回归结果的显著性。为排除这种影响，我们将受极端低温影响较小的南岭以南的广东、广西和海南省份地区和受高温影响较小的东北、云贵和青藏高原的黑龙江、吉林、辽宁、西藏、青海、云南和贵州省份地区的数据分别从样本中进行剔除。其次，为了进一步检验极端高、低温的影响，我们在剔除上述相应样本的基础上分别调整极端高、低温阈值范围，将极端高温阈值从 $90\%$ 提高至 $95\%$ 以及将极端低温阈值从 $10\%$ 下降至 $5\%$ 。在进行样本剔除和阈值调整后，我们分别进行了稳健性检验。结果见表2。表2的结果与基准回归结论保持一致。

Inline formula LaTeX: $9
````

````text
Title: 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据
Channel: table
Page: 10
Section role: robustness
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: ols_fe
Table design role: baseline
Table caption: 表 2 剔除极端气温特殊样本与调整极端阈值的稳健性回归结果
Model family: panel_regression
Identification family: fixed_effects
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_model_specification_context
Table context role: table_model_specification_context
Empirical context role: model_specification
Section path: 极端气候对商业银行风险承担的影响 ——来自中国地方性商业银行的经验证据 > 其他稳健性检验

Empirical/table context:
[body:b5c6800f4d53-body-00011 p.7 data] 由于我国地域分布广阔，各区域间气候差异较大，采用相对阈值法定义的极端高、低温事件在不同地域对实体经济的影响可能存在差异。如，相对于东中部地区而言，采用相对阈值法得到的极端低温天气可能不会对南方地区的实体经济带来灾害性的影响；同样地，采用相对阈值法得到的极端高温天气也不会对东北和高原地区实体经济带来灾害性影响。这有可能影响基准
````

### 8. 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究

- Channel: table
- Page: 10
- Distance: strict_cache_score:6.138
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.366
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.344
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.344
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: mechanism
- Document structure confidence: 0.208
- Document structure tags: ["model", "mechanism", "data", "case_study", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 国际金融研究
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: model_setup
- Content role tags: ["concept_definition", "model_setup", "measurement_design", "data_description", "variable_definition"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "case_evidence", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_theory", "write_literature_review"]
- Table role: variable_definition
- Table spec family: ols_fe
- Table design role: variable_definition
- Table style signature: ols_fe|variable_definition|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "model_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: 风险
- Topic tags: ["风险", "溢出", "金融体系", "交互", "实体"]
- Attachment: W26DLWGF
- Parent attachment: 
- Record ID: e48edf042810-table-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/W26DLWGF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/W26DLWGF/崔婕 et al. 2024 - 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究.pdf

Context window preview:

````text
[body:e48edf042810-body-00008 p.7 data] ## 四、气候物理风险的影响和作用机制分析

由上文研究分析可知，气候物理风险事件下实体行业和金融体系间的风险交互溢出效应显著增强。为进一步分析气候物理风险对实体行业和金融体系间风险交互溢出效应的影响及传导渠道，本部分以金融机构为研究对象，进行了如下实证分析。

## （一）变量说明与模型构建

## 1. 变量说明

被解释变量（Risk）为实体行业和金融体系间的静态风险交互溢出水平，包括金融机构受实体行业的风险输入水平（Risk_from）以及金融机构对实体行业的风险输出水平（Risk_to）。

核心解释变量采用 Germanwatch 发布的全球气候风险指数 $^{②}$ 中的中国数据作为气候物理风险（PR）的度量指标。

Inline formula LaTeX: $^{②}$

控制变量的选取参考李洋等（2021）的研究，选取资产规模（SIZE）、资产收益率（ROA）、股价收益率（PER）与股价收益率波动率（PEV）作为微观个体层面控制变量；选取宏观经济增速（GDP）、货币供应量（ $M_{2}
````

````text
Title: 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究
Channel: table
Page: 10
Section role: case_study
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 国际金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: ols_fe
Table design role: variable_definition
Table caption: 表 4 基于不同类型金融机构的异质性检验结果
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: 气候物理风险对实体行业与金融体系间 风险交互溢出效应的影响研究* > 基于不同类型金融机构的异质性分析

Empirical/table context:
[body:e48edf042810-body-00008 p.7 data] ## 四、气候物理风险的影响和作用机制分析

由上文研究分析可知，气候物理风险事件下实体行业和金融体系间的风险交互溢出效应显著增强。为进一步分析气候物理风险对实体行业和金融体系间风险交互溢出效应的影响及传导渠道，本部分以金融机构为研究对象，进行了如下实证分析。

## （一）变量说明与模型
````

### 9. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: table
- Page: 13
- Distance: strict_cache_score:6.088
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.383
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.399
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.399
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.227
- Document structure tags: ["data", "mechanism", "related_work", "abstract", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.579
- Document genre tags: ["research_article", "data_note", "policy_report", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 经济研究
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "algorithm_design", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "position_research_gap", "draft_intro"]
- Table role: heterogeneity_analysis
- Table spec family: ols_fe
- Table design role: heterogeneity
- Table style signature: ols_fe|heterogeneity|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_heterogeneity_context
- Table context role: table_heterogeneity_context
- Formula context role: none
- Empirical context role: heterogeneity
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect", "measurement_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: unknown-unknown
- Citation span: 
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-table-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

Context window preview:

````text
[body:319e7bd33d78-body-00018 p.14 other] 表5报告了当期气候冲击对当期及未来四期特质波动率影响的估计结果。可以看出，核心解释变量的系数在冲击发生后的第二个月达到峰值，随后逐渐衰减，约三个月后不再显著。这种“先升后降”的动态轨迹与投资者风险信念更新的理论预期一致，即气候灾害作为信息冲击，在短期内迅速激发投资者关注交易分歧，推高情绪性风险溢价。随着时间的推移，信息逐步被市场消化，波动也随之回落。这一结果表明，在基本面路径之外，气候物理风险还可能通过触发并加剧投资者风险信念更新这一机制，提高风险溢价。

## (三)信息摩擦机制

理论分析表明,市场摩擦使得灾害风险发生后投资者因信息风险要求更高回报。对此,本文采取以下间接识别策略对该机制进行检验。具体而言,依据华证ESG评级中的E(环境)维度得分,将样本企业划分为高分组和低分组。若企业在样本期内的平均得分不低于全样本均值,则定义为信息披露质量较高,否则为较低。 $^{②}$ 若气候冲击通过信息摩擦渠道发挥作用,则其对权益资本成本的影响应在得分较低的企业中更为显著,因为这类企业在环境管理和信息披露方面
````

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: table
Page: 13
Section role: mechanism
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: heterogeneity_analysis
Table specification family: ols_fe
Table design role: heterogeneity
Table caption: 机制检验一:经营基本面机制
Model family: panel_regression
Identification family: fixed_effects
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_heterogeneity_context
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > (二)风险信念更新机制

Empirical/table context:
[body:319e7bd33d78-body-00018 p.14 other] 表5报告了当期气候冲击对当期及未来四期特质波动率影响的估计结果。可以看出，核心解释变量的系数在冲击发生后的第二个月达到峰值，随后逐渐衰减，约三个月后不再显著。这种“先升后降”的动态轨迹与投资者风险信念更新的理论预期一致，即气候灾害作为信息冲击，在短期内迅速激发投资者关注交易分歧，推高情绪性风险溢价。随着时间的推移，信息逐步被市场消化，波动也随之回落。这一结果表明，在基本面路径之外，气候物理风险还可能通过触发并加剧投资者风险信念更新这一机制，提高风险溢价。

## (三)信息摩擦机制

理
````

### 10. 企业社会责任与公司价值——基于ESG风险溢价的视角

- Channel: table
- Page: 11
- Distance: strict_cache_score:5.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.388
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.381
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.381
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.188
- Document structure tags: ["model", "data", "abstract", "theory", "case_study"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 经济研究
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: proof_derivation
- Content role tags: ["hypothesis_development", "proof_derivation", "measurement_design", "data_description", "estimation_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "research_gap", "proof_logic"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_mechanism", "write_theory_proposition"]
- Table role: robustness_check
- Table spec family: ols_fe
- Table design role: robustness
- Table style signature: ols_fe|robustness|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_robustness_context
- Table context role: table_robustness_context
- Formula context role: none
- Empirical context role: robustness
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "formalization_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 1973-2019
- Citation span: 1973;2019
- Topic: esg
- Topic tags: ["esg", "溢价", "风险", "market", "valuation"]
- Attachment: PZFV3TNS
- Parent attachment: 
- Record ID: 023344beed7a-table-00026
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PZFV3TNS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PZFV3TNS/史永东 et al. 2023 - 企业社会责任与公司价值——基于ESG风险溢价的视角.pdf

Context window preview:

````text
[body:023344beed7a-body-00012 p.7 other] ## 四、实证检验

## (一)ESG 风险溢价的存在性检验

本文首先采用单变量分组分析检验 ESG 风险溢价的存在性。具体而言,按照每只股票在 d 日的 $ESG^{PLS}$ 指标的大小,先将股票排序划分成 5 个投资组合,其中组 1(5) 为 $ESG^{PLS}$ 最低(高)的组合。之后,分别计算出每个投资组合在 $d+1$ 日的市值加权(等权)超额收益率。在此基础之上,通过买入组合 1 并卖出组合 5,构造多空头组合 $(1-5,LMH)$ ,并通过观测组合 LMH 的表现,检验 ESG 风险溢价是否存在,以此判断高 ESG 股票其企业价值是否更高。

Inline formula LaTeX: $ESG^{PLS}$; $ESG^{PLS}$; $d+1$; $(1-5,LMH)$

表 2 报告了单变量分组分析的结果,其中左侧三列为市值加权法计算出的超额收益率,右侧为等权法计算出的超额收益率。为确保结果可靠,分别使用 CAPM 和 Liu et al. (2019) 的 CH3 模型对各
````

````text
Title: 企业社会责任与公司价值——基于ESG风险溢价的视角
Channel: table
Page: 11
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: hypothesis_development
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: robustness_check
Table specification family: ols_fe
Table design role: robustness
Table caption: 表4 经济机制分析
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_robustness_context
Table context role: table_robustness_context
Empirical context role: robustness
Section path: 企业社会责任与公司价值* > ESG 与风险的联系

Empirical/table context:
[body:023344beed7a-body-00012 p.7 other] ## 四、实证检验

## (一)ESG 风险溢价的存在性检验

本文首先采用单变量分组分析检验 ESG 风险溢价的存在性。具体而言,按照每只股票在 d 日的 $ESG^{PLS}$ 指标的大小,先将股票排序划分成 5 个投资组合,其中组 1(5) 为 $ESG^{PLS}$ 最低(高)的组合。之后,分别计算出每个投资组合在 $d+1$ 日的市值加权(等权)超额收益率。在此基础之上,通过买入组合 1 并卖出组合 5,构造多空头组合 $(1-5,LMH)$ ,并通过观测组合 LMH 的表现,检验 ESG 风险溢价是否存在,以此判断高 ESG 股票其
````

## Formula evidence

### 1. Firm-level climate change exposure

- Channel: formula
- Page: 36
- Distance: strict_cache_score:4.145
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
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "background_context", "research_gap", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_literature_review", "write_mechanism", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: formula_display_equation_context
- Table context role: none
- Formula context role: formula_display_equation_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "sample_restriction", "measurement_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 1996-2021
- Citation span: 1996;2008;2016;2019;2021
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00290
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00080 p.36 other] where $OI\ Outcome_{i,t+1}$ is an option-implied measure for firm i measured at the end of quarter t (i.e., a conditional expectation of some quantity over the period(9) 结果表明，若我们采用 OLS（普通最小二乘法）模型以解决泊松模型可能存在的潜在问题，结论依然成立。我们分别估计了包含与不包含行业 - 年份固定效应的模型，并采用 # 绿色科技岗位数量或对数 (1 + # 绿色科技岗位数量) 作为变量。同时，我们还提供了将 CCExposure 的对数 1plus 版本替换为未取对数版本的估计结果。表 IA.XV 对绿色专利申请量进行了相同的替代模型检验。估计结果显示，我们的研究结论依然稳健。

Inline formula LaTeX: $OI\ Outcome_{i,t+1}$

表 IA.XVI 报告了仅依赖初始双字母组合的暴露度量
````

Formula LaTeX:

````latex
O I O u t c o m e _ {i, t + 1} = \alpha_ {i} + \beta L o g (1 + C C E x p o s u r e _ {i, t}) + \gamma \mathbf {X} _ {i, t} + \delta_ {j} \times \delta_ {t} + \epsilon_ {i, t + 1},\tag{6}
````

````text
Title: Firm-level climate change exposure
Channel: formula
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: display
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: variable_role_ambiguous
Contribution role: mechanism_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: proximity
Context role: formula_display_equation_context
Formula context role: formula_display_equation_context
Section path: 企业层面的气候变化风险敞口 > B.1. 期权市场风险与风险溢价

Formula (display):
O I O u t c o m e _ {i, t + 1} = \alpha_ {i} + \beta L o g (1 + C C E x p o s u r e _ {i, t}) + \gamma \mathbf {X} _ {i, t} + \delta_ {j} \times \delta_ {t} + \epsilon_ {i, t + 1},\tag{6}

Formula context:
[body:22370a21356c-body-00080 p.36 other] where $OI\ Outcome_{i,t+1}$ is an option-implied measure for firm i measured at the end of quarter t (i.e., a con
````

### 2. Firm-level climate change exposure

- Channel: formula
- Page: 36
- Distance: strict_cache_score:4.145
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
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "background_context", "research_gap", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_literature_review", "write_mechanism", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["OI\\ Outcome_{i,t+1}", "$OI\\ Outcome_{i,t+1}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "sample_restriction", "measurement_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 1996-2021
- Citation span: 1996;2008;2016;2019;2021
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00291
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00080 p.36 other] where $OI\ Outcome_{i,t+1}$ is an option-implied measure for firm i measured at the end of quarter t (i.e., a conditional expectation of some quantity over the period(9) 结果表明，若我们采用 OLS（普通最小二乘法）模型以解决泊松模型可能存在的潜在问题，结论依然成立。我们分别估计了包含与不包含行业 - 年份固定效应的模型，并采用 # 绿色科技岗位数量或对数 (1 + # 绿色科技岗位数量) 作为变量。同时，我们还提供了将 CCExposure 的对数 1plus 版本替换为未取对数版本的估计结果。表 IA.XV 对绿色专利申请量进行了相同的替代模型检验。估计结果显示，我们的研究结论依然稳健。

Inline formula LaTeX: $OI\ Outcome_{i,t+1}$

表 IA.XVI 报告了仅依赖初始双字母组合的暴露度量
````

Formula LaTeX:

````latex
OI\ Outcome_{i,t+1}
````

````text
Title: Firm-level climate change exposure
Channel: formula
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: variable_role_ambiguous
Contribution role: mechanism_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 企业层面的气候变化风险敞口 > B.1. 期权市场风险与风险溢价

Formula (inline):
OI\ Outcome_{i,t+1}

Context: where $OI\ Outcome_{i,t+1}$ is an option-implied measure for firm i measured at the end of quarter t (i.e., a conditional expectation of some quantity over the period(9) 结果表明，若我们采用 OLS（普通最小二乘法）模型以解决泊松模型可能存在的潜在问题，结论依然成立。我们分别估计了包含与不包含行业 - 年份固定效应的模型，并采用 # 绿色科技岗位数量或对数 (1 + # 绿色科技岗位数量) 作为变量。同时，我们还提供了将 CCExposure 的对数 1plus 版本替换为未取对数版本的估计结果
````

### 3. Firm-level climate change exposure

- Channel: formula
- Page: 36
- Distance: strict_cache_score:4.145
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
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "background_context", "research_gap", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_literature_review", "write_mechanism", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["_{i,t+1}", "$_{i,t+1}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "sample_restriction", "measurement_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 1996-2021
- Citation span: 1996;2008;2016;2019;2021
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00292
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00080 p.36 other] where $OI\ Outcome_{i,t+1}$ is an option-implied measure for firm i measured at the end of quarter t (i.e., a conditional expectation of some quantity over the period(9) 结果表明，若我们采用 OLS（普通最小二乘法）模型以解决泊松模型可能存在的潜在问题，结论依然成立。我们分别估计了包含与不包含行业 - 年份固定效应的模型，并采用 # 绿色科技岗位数量或对数 (1 + # 绿色科技岗位数量) 作为变量。同时，我们还提供了将 CCExposure 的对数 1plus 版本替换为未取对数版本的估计结果。表 IA.XV 对绿色专利申请量进行了相同的替代模型检验。估计结果显示，我们的研究结论依然稳健。

Inline formula LaTeX: $OI\ Outcome_{i,t+1}$

表 IA.XVI 报告了仅依赖初始双字母组合的暴露度量
````

Formula LaTeX:

````latex
_{i,t+1}
````

````text
Title: Firm-level climate change exposure
Channel: formula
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: variable_role_ambiguous
Contribution role: mechanism_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 企业层面的气候变化风险敞口 > B.1. 期权市场风险与风险溢价

Formula (inline):
_{i,t+1}

Context: 其中，OI Outcome $_{i,t+1}$ 是针对公司 i 在季度 t 末测算的期权隐含指标（即对某数量在该期间的条件预期）

Formula context:
[body:22370a21356c-body-00080 p.36 other] where $OI\ Outcome_{i,t+1}$ is an option-implied measure for firm i measured at the end of quarter t (i.e., a conditional expectation of some quantity over the period(9) 结果表明，若我们采用 OLS（普通最小二乘法）模型以解决泊松模型可能存在的潜在问题，结论依然成立。我
````

### 4. Firm-level climate change exposure

- Channel: formula
- Page: 37
- Distance: strict_cache_score:4.145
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: algorithm_design
- Content role tags: ["method_procedure", "algorithm_design", "measurement_design", "data_description", "estimation_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: method_design
- Evidence role tags: ["formula_interpretation", "method_design", "algorithm_detail", "measurement_design", "index_measurement"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_methods
- Agent use tags: ["explain_formula", "write_methods", "evaluate_algorithm", "compare_methods", "build_measurement_index"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["CCExposure^{Reg}", "$CCExposure^{Reg}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "measurement_contribution", "data_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2016-2016
- Citation span: 2016
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00303
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00082 p.37 other] nity exposure. Thus, investors are ready to pay an extra (volatility) premium when buying options on stocks with climate-related upside potential. However, the effect is small in magnitude and only marginally significant.

Inline formula LaTeX: $CCExposure^{Opp}$; $CCExposure^{Opp}$; $CCExposure^{Opp}$

In Panel C, the pattern for $CCExposure^{Reg}$ is similar to that for $CCExposure^{Opp}$ , though the magnitudes are smaller. While the right-tail option
````

Formula LaTeX:

````latex
CCExposure^{Reg}
````

````text
Title: Firm-level climate change exposure
Channel: formula
Page: 37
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
Content role: method_procedure
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 企业层面的气候变化风险敞口 > B.1. 期权市场风险与风险溢价

Formula (inline):
CCExposure^{Reg}

Context: In Panel C, the pattern for $CCExposure^{Reg}$ is similar to that for $CCExposure^{Opp}$ , though the magnitudes are smaller. While the right-tail option expensiveness increases by 2.6% of its standard deviation (i.e., SlopeU diminishes) for a one-standard-deviation change in $CCExposure^{Reg}$ , the crash protection grows
````

### 5. Firm-level climate change exposure

- Channel: formula
- Page: 37
- Distance: strict_cache_score:4.145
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
- Chinese policy discourse: False
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "background_context", "measurement_design", "index_measurement"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_literature_review", "build_measurement_index", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["t + 1", "$t + 1$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2016-2022
- Citation span: 2016;2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00306
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00082 p.37 other] olatility) premium when buying options on stocks with climate-related upside potential. However, the effect is small in magnitude and only marginally significant.

Inline formula LaTeX: $CCExposure^{Opp}$; $CCExposure^{Opp}$; $CCExposure^{Opp}$

In Panel C, the pattern for $CCExposure^{Reg}$ is similar to that for $CCExposure^{Opp}$ , though the magnitudes are smaller. While the right-tail option expensiveness increases by 2.6% of its standard deviation
````

Formula LaTeX:

````latex
t + 1
````

````text
Title: Firm-level climate change exposure
Channel: formula
Page: 37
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
Content role: concept_definition
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: research_content_contribution
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 企业层面的气候变化风险敞口 > B.1. 期权市场风险与风险溢价

Formula (inline):
t + 1

Context: In Panel C, the pattern for $CCExposure^{Reg}$ is similar to that for $CCExposure^{Opp}$ , though the magnitudes are smaller. While the right-tail option expensiveness increases by 2.6% of its standard deviation (i.e., SlopeU diminishes) for a one-standard-deviation change in $CCExposure^{Reg}$ , the crash protection grows by 2.3%. This confirms our earlier evidence that some firms with high regu
````

### 6. Firm-level climate change exposure

- Channel: formula
- Page: 27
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "background_context", "measurement_design", "index_measurement"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_literature_review", "build_measurement_index", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["CCExposure^{Opp}", "$CCExposure^{Opp}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2020-2020
- Citation span: 2020
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00231
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00064 p.27 other] ons are estimated at the firm-year level. In Panel A, the table reports the incremental $R^{2}$ from adding a specific fixed effect. In Panel B, the table decomposes the variation into a firm fixed effect and a residual component. CCExposure measures the relative frequency with which climate change bigrams occur in earnings calls. $CCExposure^{Opp}$ measures the relative frequency with which bigrams that capture opportunities related to climate change oc
````

Formula LaTeX:

````latex
CCExposure^{Opp}
````

````text
Title: Firm-level climate change exposure
Channel: formula
Page: 27
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: fixed_effect
Design risk: measurement_validity_needed
Contribution role: research_content_contribution
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 企业层面的气候变化风险敞口 > 面板A：碳排放

Formula (inline):
CCExposure^{Opp}

Context: This table reports regressions that relate carbon emissions and climate change news to the climate change exposure measures. Regressions are estimated at the firm-year level. CCExposure measures the relative frequency with which bigrams related to climate change occur in earnings calls. $CCExposure^{Opp}$ measures the relative frequency with which bigrams that capture opportunities related to climate cha
````

### 7. Firm-level climate change exposure

- Channel: formula
- Page: 27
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "background_context", "measurement_design", "index_measurement"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_literature_review", "build_measurement_index", "write_methods"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["*p<0.1", "$*p<0.1$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2020-2020
- Citation span: 2020
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00234
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00062 p.26 other] ) that captures climate change news in the Wall Street Journal. We divide the coefficient on WSJ Climate Change News Index by 100. The regressions control for Log(Assets), Debt/Assets, Cash/Assets, PP&E/Assets, EBIT/Assets, CAPEX/Assets, and R&D/Assets (all in t-1). In Panel B, we do not include time-varying industry fixed effects, as WSJ CC News Index varies only in the time series. Standard errors, clustered at the industry-year level, are in parenthes
````

Formula LaTeX:

````latex
*p<0.1
````

````text
Title: Firm-level climate change exposure
Channel: formula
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
Content role: concept_definition
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: research_content_contribution
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 企业层面的气候变化风险敞口 > 面板A：碳排放

Formula (inline):
*p<0.1

Context: This table reports regressions that relate carbon emissions and climate change news to the climate change exposure measures. Regressions are estimated at the firm-year level. CCExposure measures the relative frequency with which bigrams related to climate change occur in earnings calls. $CCExposure^{Opp}$ measures the relative frequency with which bigrams that capture oppor
````

### 8. Firm-level climate change exposure

- Channel: formula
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: concept_definition
- Content role tags: ["agenda_setting", "concept_definition", "method_procedure", "measurement_design", "data_description"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "theory_framing", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["^{®}", "$^{®}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "气候变化"]
- Attachment: HU673Y66
- Parent attachment: 
- Record ID: 22370a21356c-formula-00313
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HU673Y66/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HU673Y66/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Context window preview:

````text
[body:22370a21356c-body-00086 p.38 other] Inline formula LaTeX: $^{®}$

Inline formula LaTeX: $[5202/70/20]$; $[3.3212/16268045]$

their green innovation activity. In Panel D, the effects for $CCExposure^{Phy}$ are similar to those of the other measures. $^{33}$

Inline formula LaTeX: $CCExposure^{Phy}$

Overall, climate change exposure is priced in the options market. Considering all the evidence, stocks with higher exposure have probability mass shifted to the tails of the distribution, making
````

Formula LaTeX:

````latex
^{®}
````

````text
Title: Firm-level climate change exposure
Channel: formula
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
Content role: agenda_setting
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 企业层面的气候变化风险敞口 > 表 IX 前瞻性风险指标与气候变化暴露指标

Formula (inline):
^{®}

Formula context:
[body:22370a21356c-body-00086 p.38 other] Inline formula LaTeX: $^{®}$

Inline formula LaTeX: $[5202/70/20]$; $[3.3212/16268045]$

their green innovation activity. In Panel D, the effects for $CCExposure^{Phy}$ are similar to those of the other measures. $^{33}$

Inline formula LaTeX: $CCExposure^{Phy}$

Overall, climate c
````

## Figure evidence

No hits.

## Reference evidence

No hits.
