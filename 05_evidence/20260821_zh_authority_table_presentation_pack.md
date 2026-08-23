# MinerU Evidence Pack

- Query: 气候风险 极端天气 保险 金融 风险承担 固定效应 基准回归 稳健性检验 异质性分析 机制检验 描述性统计 表注
- Generated: 2026-08-21T12:34:36
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: section_or_chapter_pack
- Total hits: 84
- Unique sources: 45
- Unique titles: 45
- Unique journals: 12
- Source diversity: 0.536
- High-authority source share: 1.0
- Year range: 2022-2090
- Recent 5y share: 0.762
- Recent 10y share: 0.762
- Top-5 source share: 0.262
- Channel counts: table=48, body=36
- Document languages: zh=84
- Record languages: zh=84
- Authority tiers: zh_core=84
- Source use roles: zh_style_anchor=84
- Citation support types: citation_cluster=54, measurement_precedent=10, method_precedent=9, data_source=7, literature_stream=4
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70, reference_channel_missing
- Draft gate: DRAFT_BLOCKED
- Required readiness: section_or_chapter_pack
- Allowed use: section, chapter, or close-literature baseline
- Required next step: expand reference and body retrieval before full-paper writing
- Warnings: not_enough_unique_sources_for_50_70_reference_paper, same_sources_repeat_too_often, reference_channel_missing

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; reference-channel evidence is missing, so citation lineage is not auditable; retrieval repeats the same sources too often
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 5
- Distance: strict_cache_score:15.138
- Section role: model
- Section role primary: estimation
- Section role secondary: data
- Section role tags: ["estimation", "data", "model", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.586
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.522
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.522
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: data
- Document structure confidence: 0.262
- Document structure tags: ["mechanism", "data", "theory", "estimation", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 计量经济学报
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
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: hypothesis_development
- Content role tags: ["literature_map", "hypothesis_development", "measurement_design", "data_description", "variable_definition"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "estimation_strategy"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "write_variable_definition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_variable_definition_context
- Formula context role: formula_regression_model_context
- Empirical context role: variable_definition
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2002-2024
- Citation span: 2002;2012;2018;2020;2022;2023;2024
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Inline formula LaTeX preview:

````latex
$1\%$; $99\%$; $34\%$; $33^{\circ}\mathrm{C}$; $30^{\circ}\mathrm{C}$; $35^{\circ}\mathrm{C}$; $0^{\circ}\mathrm{C}$; $0.5^{\circ} \times 0.5^{\circ}$; $33^{\circ}C$; $y_{i,t}$; $i$; $t$; $X_{i,t}$; $\theta_i$; $\lambda_t$; $\varepsilon_i$
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: body
Page: 5
Section role: model
Section role primary: estimation
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_map
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 2 回归模型

假设 4 极端气温对商业健康保险市场的影响在医疗服务水平较高地区更显著.

## 3 数据、变量和回归模型

## 3.1 数据和变量说明

## 3.1.1 健康保险数据和变量

本文在基准回归中使用人均健康保险保费（保险密度）增速衡量健康保险市场发展，并在稳健性分析中使用单位国内生产总值健康保险保费（保险深度）增速来衡量健康保险市场发展。市级层面的健康保险保费收入数据来自《中国保险年鉴》地方版数据库。因为2002年之前的《中国保险年鉴》未将健康保险数据单独列出来，所以本文仅使用2002年及之后的数据。保费收入以及其他经济变量都按照2002年价格水平进行计算
````

### 2. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 2
- Distance: strict_cache_score:13.138
- Section role: theory
- Section role primary: intro
- Section role secondary: theory
- Section role tags: ["intro", "theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.586
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.522
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.522
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: data
- Document structure confidence: 0.262
- Document structure tags: ["mechanism", "data", "theory", "estimation", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 计量经济学报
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "literature_map", "literature_gap", "theory_argument"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "research_motivation", "research_gap", "theory_framing"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "draft_intro", "position_research_gap", "build_theory"]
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
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2002-2030
- Citation span: 2002;2012;2014;2016;2018;2019;2020;2021;2022;2023;2024;2025
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Inline formula LaTeX preview:

````latex
$33^{\circ}$; $0^{\circ}$
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: body
Page: 2
Section role: theory
Section role primary: intro
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: model_derivation
Agent use: write_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: fixed_effect
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 理论分析及研究假设

“积极发展商业健康保险”是《“健康中国2030”规划纲要》提出的重点内容，党的二十大报告再次强调要“推进健康中国建设……把保障人民健康放在优先发展的战略位置”。健康中国建设是增进民生福祉，提高人民生活品质的重要途径，也是全面建成小康社会、基本实现社会主义现代化的重要基础。因此，引导气候适应性健康保险市场发展，通过市场化机制积极应对和有效管理气候变化所导致的健康风险，是推进健康中国建设的重要抓手。

健康保险是管理健康风险的重要手段。健康保险市场是否对气候风险做出有效反应，决定了健康保险是否能起到管理气候变化所致健康风险的作用。从理论上来讲，气候风险可能通过多种渠道影响健康保险发展：首先，气候风险导致健康风险增加，使得对健康保险的需求上升；其次，气候风险可能通过显著效应改变了人们对风险的主观信念，从而增加对健康保险的购买；再次，气候风险会增加居民的收入风险，使得预算约束缩紧，从而抑制健康保险需求；最后，气候风险也可能增加保
````

### 3. 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究

- Channel: body
- Page: 9
- Distance: strict_cache_score:13.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: case_study
- Section role tags: ["mechanism", "case_study", "implications", "conclusion"]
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: measurement_design
- Content role tags: ["agenda_setting", "measurement_design", "data_description", "identification_logic", "estimation_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "conceptual_framework"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "instrumental_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "internal_draft_tone_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2018-2023
- Citation span: 2018;2019;2020;2022;2023
- Topic: 风险
- Topic tags: ["风险", "溢出", "金融体系", "交互", "实体"]
- Attachment: W26DLWGF
- Parent attachment: 
- Record ID: e48edf042810-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/W26DLWGF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/W26DLWGF/崔婕 et al. 2024 - 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究.pdf

Inline formula LaTeX preview:

````latex
$\mathrm{F_Z}$; $^{①}$; $^{②}$; $^{③}$
````

````text
Title: 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究
Channel: body
Page: 9
Section role: mechanism
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 国际金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: independent_variable
Design risk: weak_instrument_check
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气候物理风险对实体行业与金融体系间 风险交互溢出效应的影响研究* > 传导渠道分析

第二，将该估计指标替换基准模型中的气候物理风险指标，由此得到第二阶段模型式（13），该模型中的系数的符号和显著性可以最终识别出气候物理风险是否通过影响实体企业经营能力间接影响实体行业和金融体系间的风险交互溢出效应。

表3为基于实体企业经营能力的中介机制检验结果。列（1）为第一阶段的回归结果，列（2）和列（3）为第二阶段的回归结果。第一阶段回归结果中的气候物理风险（PR）回归系数显著为负，说明气候物理风险会导致实体企业经营风险的上升。第二阶段回归结果表明，经实体企业经营能力估计的新指标（ $\mathrm{F_Z}$ ）对金融机构受实体行业的风险输入（Risk_from）以及其对实体行业的风险输出（Risk_to）显著为负，说明气候物理风险会通过提升实体企业的经营风险进而加大实体行业和金融体系间的风险交互溢出水平。出现这种结
````

### 4. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 7
- Distance: strict_cache_score:12.138
- Section role: data
- Section role primary: data
- Section role secondary: estimation
- Section role tags: ["data", "estimation", "results"]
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: algorithm_design
- Content role tags: ["method_procedure", "algorithm_design", "measurement_design", "data_description", "measurement_validation"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "measurement_contribution", "data_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: list_like_prose_risk
- Quality risk tags: ["list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: list_like
- Citation support type: data_source
- Citation year range: 2010-2025
- Citation span: 2010;2022;2023;2024;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

Inline formula LaTeX preview:

````latex
$^{②}$; $^{①}$; $1\%$
````

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 7
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: method_procedure
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: identification_contribution
Quality risk: list_like_prose_risk
Paragraph function: data_method
Logic progression: list_like
Citation support type: data_source
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > 遗漏变量问题

## (二)变量选取

被解释变量为权益资本成本。现有研究表明，事前权益资本成本的测度(如PEG模型、MPEG模型等)优于资本资产定价模型(CAPM)和Fama-French三因子模型下的事后权益资本成本测度(蔡贵龙等,2022)。为避免单一模型测算导致的测量误差问题，参考现有文献常用做法，本文以PEG模型、MPEG模型和OJ模型测算的事前权益资本成本的平均值作为企业权益资本成本的代理变量。①

核心解释变量为气候物理风险。本文聚焦于我国最典型的洪涝风险展开系统性分析。依据在于，洪涝既可通过单次极端事件的破坏与冲击反映极端天气的突发性和即时性，也能通过长期频率、强度上升的趋势反映长期气候模式改变的累积性和持续性，因而能够较好反映整体气候物理风险。与此同时，本文在后续也对高温、台风等其他典型物理风险类型进行了补充分析，并使用厄尔尼诺指数工具变量、灾害损失统计数据以及各类综合性风险指数进行稳健性检验。

为精准测度上市公司的洪
````

### 5. ESG建设与企业共同富裕

- Channel: body
- Page: 13
- Distance: strict_cache_score:11.138
- Section role: references
- Section role primary: data
- Section role secondary: implications
- Section role tags: ["data", "implications", "conclusion", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.455
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.418
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.418
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.299
- Document structure tags: ["data", "abstract", "background", "implications", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 经济评论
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "index_measurement", "policy_implication", "conclusion_takeaway"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "build_measurement_index", "write_policy_implications", "write_conclusion"]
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
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "policy_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic", "mature_literature_warning"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "internal_draft_tone_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2011-2024
- Citation span: 2011;2021;2024
- Topic: esg
- Topic tags: ["esg", "共同富裕", "corporate", "common", "prosperity"]
- Attachment: D5CQ3LWM
- Parent attachment: 
- Record ID: 73726da7c64a-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/D5CQ3LWM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/D5CQ3LWM/董晓林 et al. 2026 - ESG建设与企业共同富裕.pdf

````text
Title: ESG建设与企业共同富裕
Channel: body
Page: 13
Section role: references
Section role primary: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济评论
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: data_source
Agent use: write_methods
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: identification_contribution
Quality risk: pseudo_novelty_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: measurement_precedent
Table context role: table_data_description_context
Empirical context role: data_description
Section path: ESG 建设与企业共同富裕 > 参考文献:

## 六、稳健性检验

为确保前文基准回归结果的稳健性,本文接下来依次从工具变量法、双重差分检验、动态效应检验、替换关键变量、改变模型设定方式、排除同时期政策冲击干扰等多个维度进行稳健性测试②。

## 1. 替换核心变量

首先，对于解释变量，本文从如下两个维度进行稳健性测试，以排除指标构建方法差异对研究结论的影响：(1) 使用 ESG 得分年度均值(ESG_mean) 和中位数(ESG_median) 替换原有测度指标进行稳健性检验；(2) 使用彭博 ESG 评分(BloomBESG) 和 CNRDS 的企业 ESG 评分(CNRDSESG) 替换原有测度指标进行稳健性检验。其次，对于被解释变量，本文参考陈林和吴梦萱(2024) 的做法，从总体富裕程度与发展成果共享程度两个维度重新构建企业共同富裕指标体系 Common2，来替换原有测度指标进行稳健性测试。同时，为避免关键变量均采用合成指标测算而引发的内生性问题，本文将对被解释变量中具有相关性的二级指标进行剔除，并重新构建代理变量 Common3 进行稳健性检验。上述回归结果依次列示于表 7 第 (1)—(6) 列。从表 7 的各
````

### 6. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:10.638
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "literature_gap", "theory_argument", "measurement_design"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "background_context", "theory_framing"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "draft_abstract", "build_theory", "write_model"]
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
- Identification family: matching_psm
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2010-2035
- Citation span: 2010;2017;2019;2021;2023;2024;2025;2035
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 1
Section role: intro
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: abstract_digest
Evidence role: research_motivation
Agent use: draft_intro
Model family: index_measurement
Identification family: matching_psm
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > 引言

# 气候物理风险与资本市场定价：基于权益资本成本视角*

程时雄 何宇航 刘朝良

内容提要:极端天气已成为我国经济可持续发展面临的重大安全挑战,资本市场作为引导资源配置的枢纽,能否准确识别并定价相关风险,是有待深入研究的问题。本文基于一个包含气候物理冲击、投资者风险信念更新和企业经营调整的理论分析框架,揭示了气候物理风险定价的传导机制。在此基础上,利用气象站点、台风路径、灾害统计等多元数据集,对我国上市公司2010—2023年的气候物理风险敞口进行测度,并研究其与权益资本成本之间的动态关联。研究发现,我国资本市场对气候物理风险呈现“事后定价”特征,即当年气候物理风险显著提高次年权益资本成本,对当年权益资本成本则无显著影响。机制检验表明,气候物理风险通过引发企业经营基本面重估、投资者风险信念更新及市场信息摩擦加剧,推高后期权益资本成本。异质性分析揭示,资本市场对气候物理风险的定价效率随企业经营条件、市场风险认知与信息披露环境不同而存在结构性差异。进一步研究发现,市场定价信号会传导至企业灾后资产配置决策。同时,地方政府加强防灾基础设施投入与气候适应性城市建设,均有助于降低企业气候物理风险溢价。本文为理解气候风险、资本市场与实体经济之间的关系提供了经验证据,为健全气候风险治理体系与引导资本市场更好地服务实体经济高质量发
````

### 7. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 19
- Distance: strict_cache_score:10.638
- Section role: implications
- Section role primary: implications
- Section role secondary: conclusion
- Section role tags: ["implications", "conclusion", "references"]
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
- Chinese policy discourse: True
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: empirical_finding
- Evidence role primary: empirical_finding
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_finding", "table_style", "policy_implication", "conclusion_takeaway", "reference_entry"]
- Agent use: write_heterogeneity
- Agent use primary: write_heterogeneity
- Agent use secondary: interpret_results
- Agent use tags: ["write_heterogeneity", "interpret_results", "write_policy_implications", "write_conclusion", "trace_references"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_heterogeneity_context
- Formula context role: none
- Empirical context role: heterogeneity
- Model family: optimization
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: citation_support
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2025-2025
- Citation span: 2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 19
Section role: implications
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: empirical_finding
Agent use: write_heterogeneity
Model family: optimization
Contribution role: model_contribution
Quality risk: claim_citation_mismatch
Paragraph function: citation_support
Logic progression: strong
Citation support type: method_precedent
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > 结论与政策建议

## 八、结论与政策建议

党的二十届四中全会和2025年中央经济工作会议明确了我国“十五五”时期社会经济发展和进一步深化改革的重点任务，其中强调“统筹发展和安全”以及“推动全面绿色转型”。“十五五”时期是我国实现社会主义现代化的关键时期，随着气候变暖态势不断加剧，提高应对极端天气能力,不仅是筑牢国家安全屏障、推进治理能力现代化的内在要求,更是推动经济高质量发展的必要举措。近年来,我国颁布了《关于做好金融“五篇大文章”的指导意见》《银行业保险业绿色金融高质量发展实施方案》《企业可持续披露准则第1号——气候(试行)》等一系列重要政策性文件,旨在提高金融服务实体经济绿色发展的质效。但与其他金融体系相比,资本市场在这方面的核心功能尚未充分发挥。基于这一现实背景,本文系统考察了气候物理风险对资本市场定价的影响及其传导机制。研究具有三方面的现实意义:首先,通过检验气候物理风险是否被纳入资产定价,为评估资本市场风险定价能力与资源配置效率提供直接证据;其次,揭示气候物理风险的定价机制与传导渠道,为防范气候相关金融风险、完善宏观审慎管理提供依据;最后,通过识别定价效应在企业、区域或信息环境特征上的异质性,为实施差异化政策支持、提升实体经济气候韧性提供参考。

研究结果显示,我国资本市场对气候物理风险存在显著的“事后定价”特征,即气候物理风险会显著提高次年权益资本成本,但
````

### 8. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: body
- Page: 7
- Distance: strict_cache_score:10.138
- Section role: data
- Section role primary: data
- Section role secondary: robustness
- Section role tags: ["data", "robustness"]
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: measurement_design
- Content role tags: ["method_procedure", "measurement_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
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
- Identification family: observational
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1995-2023
- Citation span: 1995;2000;2001;2002;2006;2008;2010;2013;2016;2020;2021;2022
- Topic: climate
- Topic tags: ["climate", "change", "脆弱性", "气候变化", "cross"]
- Attachment: GR8EUL7J
- Parent attachment: 
- Record ID: 03114dab150c-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GR8EUL7J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GR8EUL7J/李兴申 et al. 2024 - 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据.pdf

Inline formula LaTeX preview:

````latex
$^{①}$
````

````text
Title: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据
Channel: body
Page: 7
Section role: data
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
Content role: method_procedure
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: observational
Variable role: independent_variable
Design risk: measurement_validity_needed
Contribution role: research_content_contribution
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据 > (二)变量选取与数据说明

总体而言,企业跨境辛迪加贷款融资规模在2013年后已超越2008年全球金融危机前的最高水平,达到1.6万亿美元左右,对全球金融市场产生重要影响。中国作为日益重要的全球贷款者,在跨境辛迪加贷款中所占份额已超过5%。微观层面,企业在跨境辛迪加贷款融资中,在标价货币的选择上具有高度集中性。在2000年之前,企业跨境辛迪加贷款中80%以上为美元标价贷款。2001年到2008年全球金融危机之前,随着欧元崛起,美元标价贷款份额跌至60%左右。而2008年全球金融危机的爆发使美元贷款重新崛起,美元发挥着“安全港效应”,在企业跨境辛迪加贷款中所占份额重新回到80%以上,欧元贷款份额降至10%左右。但2010年之后,人民币标价贷款占比开始逐渐上升,已达到0.4%以上,与日元贷款占比相近。因此,企业跨境辛迪
````

### 9. 政府环境影响评价制度与企业绿色技术创新

- Channel: body
- Page: 7
- Distance: strict_cache_score:10.138
- Section role: robustness
- Section role primary: other
- Section role secondary: estimation
- Section role tags: ["other", "estimation", "robustness", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.386
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.473
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.473
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: conceptual
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.329
- Document structure tags: ["mechanism", "abstract", "data", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role secondary: hypothesis_development
- Content role tags: ["literature_gap", "hypothesis_development", "model_setup", "proof_derivation", "method_procedure"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "estimation_strategy"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "extract_data_sources", "write_identification"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: table_data_description_context
- Formula context role: formula_theory_derivation_context
- Empirical context role: data_description
- Model family: event_study
- Identification family: event_study
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "mediator_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "formalization_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2016-2023
- Citation span: 2016;2017;2019;2020;2023
- Topic: 环评
- Topic tags: ["环评", "绿色", "技术创新", "政府", "企业"]
- Attachment: 7TCLE3BD
- Parent attachment: 
- Record ID: 11415482b381-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7TCLE3BD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7TCLE3BD/李哲 et al. 2024 - 政府环境影响评价制度与企业绿色技术创新.pdf

Inline formula LaTeX preview:

````latex
$10\%$; $5\%$; $1\%$; $t$
````

````text
Title: 政府环境影响评价制度与企业绿色技术创新
Channel: body
Page: 7
Section role: robustness
Section role primary: other
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: model_derivation
Agent use: write_model
Model family: event_study
Identification family: event_study
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_data_description_context
Formula context role: formula_theory_derivation_context
Empirical context role: data_description
Section path: 政府环境影响评价制度与 企业绿色技术创新 > (三)稳健性检验

## 3. 控制变量

在控制变量的选择上,本文参照 Amore and Bennedsen(2016)、张琦等(2019)。第一方面为公司经营特征,选取公司规模(Size)、资产负债率(Lev)、总资产净利润率(ROA)。第二方面为公司治理特征,选取公司的产权性质(SOE)、两职合一情况(Dual)、独立董事占比(Indir)、是否被四大审计(Big4)。第三方面为高管基本特征,选取公司 CEO 性别(CEO_Gender)、公司 CEO 年龄(CEO_Age)、公司 CEO 薪酬(CEO_Salary)。第四方面为地区相关特征,选取公司所在地级市国民生产总值(GDP_City)、公司所在地级市人口增长速度(Pop_City_Growth)。本文对所有连续变量进行上下 1% 的缩尾处理。

## (二)模型设定

参照 Balsmeier et al. (2
````

### 10. 估值修复还是信息混淆?——基于多方ESG评级与股票错误定价的研究

- Channel: body
- Page: 8
- Distance: strict_cache_score:10.138
- Section role: data
- Section role primary: data
- Section role secondary: other
- Section role tags: ["data", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.43
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.389
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.389
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.283
- Document structure tags: ["data", "model", "related_work", "abstract", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "tutorial"]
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
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: measurement_design
- Content role tags: ["model_setup", "measurement_design", "data_description", "measurement_validation", "identification_logic"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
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
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect", "measurement_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: list_like_prose_risk
- Quality risk tags: ["list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: list_like
- Citation support type: measurement_precedent
- Citation year range: 2022-2023
- Citation span: 2022;2023
- Topic: esg
- Topic tags: ["esg", "评级", "分歧", "定价", "信息"]
- Attachment: 42Y46KCH
- Parent attachment: 
- Record ID: 245e2de609b4-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/42Y46KCH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/42Y46KCH/张伟伟 et al. 2024 - 估值修复还是信息混淆——基于多方ESG评级与股票错误定价的研究.pdf

Inline formula LaTeX preview:

````latex
$MisP_{Cross}$; $MisP_{Time}$; $MisP_{i,t}$; $ESG\_Z_{i,g,t}$; $ESG\_Z_{i,t}$; $i$; $G_i$; $DivESG_{i,t}$; $DivESG_{i,t-1}$; $\beta_{1}$; $X_{i,t-1}$; $(\lambda_{t})$; $(\mu_{i})$; $\varepsilon_{i,t}$
````

````text
Title: 估值修复还是信息混淆?——基于多方ESG评级与股票错误定价的研究
Channel: body
Page: 8
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: model_contribution
Quality risk: list_like_prose_risk
Paragraph function: model_setup
Logic progression: list_like
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 估值修复还是信息混淆？基于多方ESG评级与股票错误定价的研究 > 核心解释变量: ESG 评级分歧

股票错误定价存在方向性,所以 $MisP_{Cross}$ 和 $MisP_{Time}$ 可能为正(高估),也可能为负(低估),所以采用 $MisP_{Cross}$ 和 $MisP_{Time}$ 的绝对值反映错误定价( $MisP_{i,t}$ )。 $MisP_{i,t}$ 越大,表明股价与真实价值的偏离越大,错误定价程度越高,如下:

Inline formula LaTeX: $MisP_{Cross}$; $MisP_{Time}$; $MisP_{Cross}$; $MisP_{Time}$; $MisP_{i,t}$; $MisP_{i,t}$

## 2. 核心解释变量: ESG 评级分歧

借鉴 Berg et al. (2022) 的做法,本文采用不同评级机构对同一企业 ESG 评级的标准差测度 ESG 评级分歧。具体
````

### 11. 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响

- Channel: body
- Page: 7
- Distance: strict_cache_score:10.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: data
- Section role tags: ["robustness", "data", "case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.427
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.41
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.41
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.186
- Document structure tags: ["case_study", "data", "abstract", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.562
- Document genre tags: ["research_article", "commentary", "review_article"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "hypothesis_development", "method_procedure", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "robustness_evidence", "index_measurement", "case_evidence"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_robustness", "build_measurement_index", "interpret_results"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2008-2024
- Citation span: 2008;2020;2022;2023;2024
- Topic: 人工智能
- Topic tags: ["人工智能", "创新", "绿色", "效率", "企业"]
- Attachment: SP6TAJY3
- Parent attachment: 
- Record ID: 275119e8b497-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/SP6TAJY3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/SP6TAJY3/钞小静 et al. 2025 - 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响.pdf

````text
Title: 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响
Channel: body
Page: 7
Section role: robustness
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: data_source
Agent use: write_methods
Model family: iv_2sls
Identification family: iv
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响* > (二)稳健性检验

核心解释变量。相较于实用新型和外观设计专利，发明专利能更加真实、准确地反映人工智能技术的研发质量。此外，专利授权因经过国家专利管理部门的严格审批，较专利申请而言更具含金量。因此，本文采用人工智能发明专利授权数衡量人工智能技术发展水平(AI)。人工智能发明专利的具体识别步骤如下：第一步，根据国家知识产权局发布的《关键数字技术专利分类体系(2023)》中的人工智能技术专利分类体系表，筛选出人工智能专利分类号；第二步，将重复的人工智能专利分类号删除；第三步，根据上述人工智能专利分类号，从国家知识产权局官网中逐一手动检索相关专利；第四步，根据检索专利的申请人信息（如上市公司的名称），将其与上市公司代码匹配，并汇总作为各制造业上市公司人工智能发展水平的代理变量。

控制变量。参考屠西伟和张平淡(2024)、孙早和陈玉洁(2023)的研究,选取以下控制变量:(1)盈利能力(profit),以营业总收入增长率表征;(2)资产负债率(leverage),以企业负债总额与资产总额之比表征;(3)企业年龄(lnage),采用取对数后的企业成立时间表征;(4)企业规模(lnsize),采用取对数后的企业员工总数表征;(5)企
````

### 12. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:10.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "intro"]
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
- Chinese policy discourse: True
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "reference_entry", "citation_context"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "draft_intro"]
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
- Variable role tags: ["instrumental_variable", "measurement_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 2017-2025
- Citation span: 2017;2020;2023;2024;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 2
Section role: related_work
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: literature_stream
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > (二)气候物理风险与资本市场定价的文献回顾

本文识别的核心挑战在于,如何精准有效地测度企业的气候物理风险敞口。与转型风险的测度指标体系相比,企业的物理风险测度在方法、数据与披露要求方面均存在滞后。由于我国上市公司的业务活动往往呈地理分散化特征,故其气候物理风险敞口并非局限于公司总部,而是可能通过生产基地、供应链等环节形成系统性暴露。然而,受制于当前我国跨部门数据共享壁垒与企业资产信息披露颗粒度不足,无法将上市公司数据精确到资产层面。基于经济地理学理论，本文以上市公司总部的风险暴露作为代理变量。其合理性在于，对于上市公司等规模较大、多地经营的企业，其实际办公地总部承担着主要经济职能，通常是企业战略决策、资源配置和风险管理的核心枢纽（胡国建等，2024）。现有研究中，当面临企业资产级地理信息缺失的约束时，使用公司总部作为其地理位置是一种常见且必要的简化处理(宁博等，2025)。为进一步缓解公司地理分散化经营特征带来的内生性问题，本文在后续通过工具变量回归、控制跨区域经营程度、使用省级层面指标以及随机化匹配气象站点等手段进行了稳健性检验，确保识别的可靠性。

本文的边际贡献体现在三个方面。第一，构建了更精细的企业级气候物理风险指标体系，为气候风险相关研究提供了可靠的测度思路。现有文献在“气候物理风险是否被定价”问题上结论不一，其分歧很大程
````

### 13. 绿色信贷政策能够促进企业绿色创新吗?——基于政策效应分化的视角

- Channel: body
- Page: 7
- Distance: strict_cache_score:10.138
- Section role: model
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results", "model", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.349
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.383
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.383
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: abstract
- Document structure confidence: 0.162
- Document structure tags: ["case_study", "abstract", "data", "mechanism", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "commentary"]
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
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "method_procedure", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "estimation_strategy"]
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
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 1973-2042
- Citation span: 1973;2010;2011;2012;2013;2018;2020;2042
- Topic: 绿色
- Topic tags: ["绿色", "企业", "green", "信贷政策", "innovation"]
- Attachment: NH4HBMCC
- Parent attachment: 
- Record ID: 599748271620-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NH4HBMCC/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NH4HBMCC/丁杰 et al. 2022 - 绿色信贷政策能够促进企业绿色创新吗——基于政策效应分化的视角.pdf

Inline formula LaTeX preview:

````latex
$X_{it-1}$; $Asset_{it-1}$; $Roa_{it-1}$; $Growth_{it-1}$; $Lev_{it-1}$; $Ocf_{it-1}$; $Age_{it-1}$; $HPE \times GD$; $EEE \times GD$; $* * * p < 0.01$; $* * p < 0.05$; $* p < 0.1$; $\times$; $95\%$
````

````text
Title: 绿色信贷政策能够促进企业绿色创新吗?——基于政策效应分化的视角
Channel: body
Page: 7
Section role: model
Section role primary: estimation
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 绿色信贷政策能够促进企业绿色创新吗？基于政策效应分化的视角 > PSM - DID 模型

控制变量的定义。参考关于企业绿色创新的已有研究(齐绍洲等,2018;王晓祺等,2020)。控制变量向量 $X_{it-1}$ 主要包括:企业规模 $Asset_{it-1}$ ,用企业总资产的自然对数来衡量;企业盈利能力 $Roa_{it-1}$ ,以总资产收益率来衡量;企业未来的成长性 $Growth_{it-1}$ ,用企业营业收入与总资产的比值来衡量;企业的总资产负债率 $Lev_{it-1}$ ;企业经营性现金流量净额与总资产的比值 $Ocf_{it-1}$ ;企业成熟度 $Age_{it-1}$ ,以企业成立的年限来衡量。

Inline formula LaTeX: $X_{it-1}$; $Asset_{it-1}$; $Roa_{it-1}$; $Growth_{it-1}$; $Lev_{it
````

### 14. 金融考核“绿色化”与污染企业绿色并购——基于信号效应的视角

- Channel: body
- Page: 5
- Distance: strict_cache_score:10.138
- Section role: model
- Section role primary: model
- Section role secondary: data
- Section role tags: ["model", "data", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.483
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.52
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.52
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: data
- Document structure confidence: 0.154
- Document structure tags: ["abstract", "data", "results", "related_work", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.562
- Document genre tags: ["research_article", "policy_report", "commentary", "review_article"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "model_setup", "method_procedure", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "model_setup"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "write_variable_definition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_variable_definition_context
- Formula context role: formula_regression_model_context
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "control_variable", "fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "identification_contribution", "measurement_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2011-2023
- Citation span: 2011;2012;2013;2016;2017;2018;2020;2021;2023
- Topic: 绿色
- Topic tags: ["绿色", "green", "并购", "企业", "mpa"]
- Attachment: WM4T8SLQ
- Parent attachment: 
- Record ID: 78ab26afdab1-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WM4T8SLQ/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WM4T8SLQ/陈海强 et al. 2024 - 金融考核“绿色化”与污染企业绿色并购——基于信号效应的视角.pdf

Inline formula LaTeX preview:

````latex
$Emi_{ind,2011}$; $Post_{t}$; $i$; $t$; $GreMerger_{i,t}$; $1\%$; $99\%$; $(\delta_{i})$; $(\mu_{t})$; $5\%$; $22.77\% (= 0.4452 \times 0.0224 / 0.0438)$; $19.01\% (= 0.4452 \times 0.4278)$
````

````text
Title: 金融考核“绿色化”与污染企业绿色并购——基于信号效应的视角
Channel: body
Page: 5
Section role: model
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: parallel_trends_needed
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 金融考核“绿色化”与污染企业绿色并购 > (二)模型设定与变量定义

## (一) 数据来源

由于央行首次将绿色信贷纳入 MPA 考核框架的时间为 2017 年第三季度,本文选取 2013—2020 年作为样本期 $^{1}$ 。初始样本包含 2013 年至 2020 年上交所 (SSE) 和深交所 (SZSE) 属于采矿业、制造业、电力、热力、燃气及水生产和供应业的上市公司,代表受政策影响的污染型行业样本。本文采用如下处理:(1)剔除总资产和营业收入缺失或为 0 的样本;(2)剔除 ST 样本;(3)剔除重要变量缺失的样本。最终样本由 2541 家公司的 15458 个公司—年份观测值组成。企业的财务信息和并购信息主要来源于国泰安 (CSMAR) 数据库,行业排放数据来源于中国环境统计年鉴,工业总产值来源于中国工业统计年鉴,并购标的企业经营范围数据主要来源于企查查和爱企查网站。

## (二)模型设定与变量定义

参照彭俞超等(2023)，本文使用了以行业污染排放密度构
````

### 15. 气候政策不确定性对企业绿色全要素生产率的影响与机制研究

- Channel: body
- Page: 10
- Distance: strict_cache_score:10.138
- Section role: other
- Section role primary: other
- Section role secondary: data
- Section role tags: ["other", "data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.472
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.463
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.463
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.261
- Document structure tags: ["data", "mechanism", "abstract", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "tutorial"]
- Document language: zh
- Record language: zh
- Publication: 计量经济学报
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "index_measurement", "research_motivation", "research_gap"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "fixed_effect", "instrumental_variable", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2008-2024
- Citation span: 2008;2009;2018;2019;2020;2021;2022;2024
- Topic: gtfp
- Topic tags: ["gtfp", "不确定性", "气候", "企业", "政策"]
- Attachment: AH7X6WB8
- Parent attachment: 
- Record ID: aca3d9aff256-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AH7X6WB8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AH7X6WB8/贺志芳 et al. 2026 - 气候政策不确定性对企业绿色全要素生产率的影响与机制研究.pdf

````text
Title: 气候政策不确定性对企业绿色全要素生产率的影响与机制研究
Channel: body
Page: 10
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: data_source
Agent use: write_methods
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: The Impact and Mechanism of Climate Policy Uncertainty on Enterprise Green Total Factor Productivity > 4.2 企业规模

## 4.2 内生性检验

为了解决内生性问题, 本文将影响份额与外生冲击相乘构建 Bartik 工具变量 (IV), 并采用两阶段最小二乘 (2SLS) 回归方法进行分析. 借鉴易行健和周利 (2018) 的研究, 采用滞后一阶的气候政策不确定性指数作为影响份额. 此外, 根据 Ren et al. (2022) 和 Liu et al. (2024) 的研究, 采用美国气候政策不确定性指数 (U.S. Climate Policy Uncertainty Index,

USCPU) 和全球地表平均温度 (global mean surface temperature, GMST) 作为外生冲击, 这两个变量均不会明显地受到某个省份企业 GTFP 特征的影响. 考虑到美国在全球经济发展和金融领域具有巨大影响力, 其气候政策不确定性具有较强的溢出效应, 因而美国气候政策不确定性对中国气候政策不确定性具有一定的影响. 然而, 美国的气候政
````

### 16. 金融不确定性、企业违约风险与宏观经济下行

- Channel: body
- Page: 8
- Distance: strict_cache_score:10.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: data
- Section role tags: ["mechanism", "data"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.26
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.278
- Document family tertiary: methodology
- Document family quaternary: simulation
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.278
- Paper shape tertiary: methodology
- Paper shape quaternary: simulation
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.206
- Document structure tags: ["model", "data", "abstract", "simulation", "theory"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: research_article
- Document genre confidence: 0.5
- Document genre tags: ["theory_article", "research_article", "review_article"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: hypothesis_development
- Content role tags: ["theory_argument", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "conceptual_framework"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check", "measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: data_source
- Citation year range: 2002-2023
- Citation span: 2002;2015;2022;2023
- Topic: 不确定性
- Topic tags: ["不确定性", "金融", "下行", "风险", "负面影响"]
- Attachment: RK3P7WTI
- Parent attachment: 
- Record ID: ca5dfcb379b7-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RK3P7WTI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RK3P7WTI/郭珺莹 et al. 2024 - 金融不确定性、企业违约风险与宏观经济下行.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $5\%$; $25\%$; $50\%$; $75\%$; $95\%$; $m_{t+h}$; $z_{t}$; $\beta_{2}^{q,h}$; $^{②}$
````

````text
Title: 金融不确定性、企业违约风险与宏观经济下行
Channel: body
Page: 8
Section role: mechanism
Document structure: model
Document genre: theory_article
Document language: zh
Record language: zh
Publication: 国际金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: data_source
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 金融不确定性、企业违约风险与宏观经济下行* > 传导机制分析

## （三）数据来源及描述性统计

本文使用的数据为月度数据，样本期为2002年7月—2022年3月，数据来源包括锐思数据库、国泰安数据库、CEIC数据库、Wind数据库、中经网数据库。金融不确定性指数根据其均值以及标准差进行标准化处理。对所有变量进行单位根检验，均为平稳时间序列 $^{①}$ 。

Inline formula LaTeX: $^{①}$

## （四）结果分析

本文实证分析中的在险增长为 $5\%$ 分位点的工业增加值增长率，该值越小经济下行风险越大。根据式（19）的回归方程，q分别取 $5\%$ 、 $25\%$ 、 $50\%$ 、 $75\%$ 、 $95\%$ ，h分别取1至8进行回归。

Inline formula LaTeX: $5\%$; $5\%$; $25\%$; $50\%$; $75\%$; $95\%$

如图6所示，各分位点的工业增加值增长率对金融不确定性的回归系数普遍小于0。其中，5%

分位
````

### 17. 企业ESG表现与创新——来自A股上市公司的证据

- Channel: body
- Page: 2
- Distance: strict_cache_score:10.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.474
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.433
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.433
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.193
- Document structure tags: ["data", "mechanism", "case_study", "abstract", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: research_gap
- Evidence role primary: research_gap
- Evidence role secondary: background_context
- Evidence role tags: ["research_gap", "background_context", "theory_framing", "measurement_design", "index_measurement"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_model", "write_mechanism"]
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
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1995-2060
- Citation span: 1995;2013;2016;2019;2020;2021;2022;2030;2060
- Topic: esg
- Topic tags: ["esg", "创新", "企业", "corporate", "innovation"]
- Attachment: LRYNKL2A
- Parent attachment: 
- Record ID: d8aef556e755-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/LRYNKL2A/rag_pack
- Zotero file: /Users/klause/Zotero/storage/LRYNKL2A/方先明 et al. 2023 - 企业ESG表现与创新——来自A股上市公司的证据.pdf

````text
Title: 企业ESG表现与创新——来自A股上市公司的证据
Channel: body
Page: 2
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: research_gap
Agent use: draft_intro
Identification family: observational
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 企业 ESG 表现与创新* > (四) 企业 ESG 优势、风险承担与企业创新

本文后续内容安排如下: 第二部分为理论分析与研究假说; 第三部分为实证策略与样本描述性统计; 第四部分为基准检验结果及稳健性分析; 第五部分为异质性分析; 第六部分为机制检验; 第七部分为拓展分析; 第八部分为结论与政策建议。

## 二、理论分析与研究假说

## (一) ESG 优势与企业创新

在传统经济学观点中，企业的唯一经营目标为企业价值最大化。其中，创新是延长企业生命周期，获得超额经济利润的主要手段之一。然而在两权分离的现代管理机制下，由于信息不对称等原因，所有者与管理者之间存在不同程度的委托代理问题。例如，创新项目通常具有周期长、成本及不确定性高等特点，管理者出于自身声誉或以短期利润为核心的绩效考核等考虑，往往更倾向于风险规避的常规投资，而对于有助于企业长期发展，但风险较大的创新项目缺乏足够激励（郑志刚等，2021）。类似地，在不对称信息条件下，投资者和金融机构无法形成对大股东或管理层的有效监督，对企业的风险容忍度也较为缺乏，从而更倾向于投资周期短、风险低的常规项目（Amore et al., 2013）。

ESG 理念为突破这一困境提供了新的思路。随着近年来社会问题的频发，公众逐渐开始注重企业经济价值与社会价值的平衡，以 ESG 为代表的可持续性发展理念日益受到重视。2020 年 9 月，国家主席习近平在第七十五届联合国大会一般性辩论上宣布，中国将力争于 2030 年前二氧化碳排放达到峰值，努力争取 2060 年前实现碳中和。同时，可持续性发展
````

### 18. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: body
- Page: 10
- Distance: strict_cache_score:9.638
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
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "robustness_evidence", "proof_logic", "model_derivation"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_robustness", "write_theory_proposition", "write_model"]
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
- Identification family: fixed_effects
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: formalization_contribution
- Contribution role tags: ["formalization_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: data_source
- Citation year range: 2020-2023
- Citation span: 2020;2023
- Topic: climate
- Topic tags: ["climate", "change", "脆弱性", "气候变化", "cross"]
- Attachment: GR8EUL7J
- Parent attachment: 
- Record ID: 03114dab150c-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GR8EUL7J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GR8EUL7J/李兴申 et al. 2024 - 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据.pdf

````text
Title: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据
Channel: body
Page: 10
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
Evidence role: data_source
Agent use: write_methods
Model family: moderation
Identification family: fixed_effects
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: formalization_contribution
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: data_source
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据 > (二)稳健性检验

其他控制变量的符号也基本符合预期,期限更长的定期贷款规模相对更大,优先偿还的贷款对贷款者来说更具吸引力,贷款者会增加优先偿还贷款的发放。企业规模越大,对贷款的需求规模越大。企业盈利性越强,可以越多依赖自有资金,对外部贷款的需求可能越低。一国经济增速越快、金融发展水平越高就越能吸引跨境辛迪加贷款流入。

## (二)稳健性检验

1. 处理潜在内生性问题。(1)遗漏变量。本文在基准回归中控制了借方×贷方固定效应以控制双边不随时间变化因素的影响,贷款者方面的影响因素也通过贷方×年份固定效应加以控制,那么本文最主要的遗漏变量来源便可能是借款者因素。本文核心解释变量为借款方变量,因此在基准回归中并未控制借方×年份固定效应。对此,我们首先通过将气候变化脆弱性变量 Vulnerability 与全球金融风险代理变量 VIX

(标普500指数期权隐含波动率)这一全球性变量相乘,进而控制借方×年份固定效应,以此估计出二者交互项的系数,由表3第(1)列可知,当全球风险情绪上升时将显著增强气候变化脆弱性上升对企业逐笔跨境辛迪加贷款规模的负向影响。此外,虽无法
````

### 19. 估值修复还是信息混淆?——基于多方ESG评级与股票错误定价的研究

- Channel: body
- Page: 10
- Distance: strict_cache_score:9.638
- Section role: robustness
- Section role primary: other
- Section role secondary: robustness
- Section role tags: ["other", "robustness", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.43
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.389
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.389
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.283
- Document structure tags: ["data", "model", "related_work", "abstract", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "tutorial"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: theory_argument
- Content role tags: ["concept_definition", "theory_argument", "method_procedure", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "robustness_evidence"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "write_variable_definition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_variable_definition_context
- Formula context role: formula_regression_model_context
- Empirical context role: variable_definition
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "mechanism_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "measurement_contribution", "data_contribution", "method_contribution", "theory_contribution"]
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2012-2024
- Citation span: 2012;2014;2015;2018;2019;2020;2021;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "评级", "分歧", "定价", "信息"]
- Attachment: 42Y46KCH
- Parent attachment: 
- Record ID: 245e2de609b4-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/42Y46KCH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/42Y46KCH/张伟伟 et al. 2024 - 估值修复还是信息混淆——基于多方ESG评级与股票错误定价的研究.pdf

Inline formula LaTeX preview:

````latex
$10\%$; $5\%$; $1\%$; $M_{i,t}$; $\pi_1$
````

````text
Title: 估值修复还是信息混淆?——基于多方ESG评级与股票错误定价的研究
Channel: body
Page: 10
Section role: robustness
Section role primary: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: identification_contribution
Quality risk: mature_topic_relabeling_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 估值修复还是信息混淆？基于多方ESG评级与股票错误定价的研究 > (四) 其他稳健性检验

Inline formula LaTeX: $10\%$; $5\%$; $1\%$

## (三) 内生性处理 $^{1}$

## 1. Heckman 两步法

本文采用被2家及以上评级机构ESG评级的样本，导致样本选择失去随机性。为此，本文使用Heckman两步法进行稳健性测试。具体地，第一阶段以全部A股非金融企业为样本，构造是否被2家及以上评级机构评级的虚拟变量（ESGRater），参考潘玉坤和郭萌萌(2023)构建排他性约束变量的思想，引入行业ESG评级机构平均数量（ARater）作为排他性约束变量，采用Probit模型对ESGRater进行估计，计算逆米尔斯比率（IMR）；第二阶段将IMR作为控制变量纳入基准回归，控制样本选择偏差的影响。ESG评级分歧的估计系数依旧显著
````

### 20. 地方绿色信贷贴息政策效果研究——基于财政与金融政策协调视角

- Channel: body
- Page: 9
- Distance: strict_cache_score:9.638
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: model
- Section role tags: ["mechanism", "model", "robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.293
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.35
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.35
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.154
- Document structure tags: ["data", "mechanism", "assumptions", "background", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 中国工业经济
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
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "conceptual_framework"]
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
- Model family: event_study
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2017-2023
- Citation span: 2017;2020;2023
- Topic: 贴息
- Topic tags: ["贴息", "绿色", "政策", "信贷", "policies"]
- Attachment: 9KA6U76J
- Parent attachment: 
- Record ID: 3868e52ea0ff-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9KA6U76J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9KA6U76J/洪祥骏 et al. 2023 - 地方绿色信贷贴息政策效果研究——基于财政与金融政策协调视角.pdf

Inline formula LaTeX preview:

````latex
$Y_{i,t+1}$; $i$; $t+1$; $0^{①}$; $X_{i,c,t}$; $\gamma_{i}$; $\lambda_{t}$; $\varepsilon_{it}$; $Y_{it}$; $1\%$; $5\%$; $10\%$; $^{②}$
````

````text
Title: 地方绿色信贷贴息政策效果研究——基于财政与金融政策协调视角
Channel: body
Page: 9
Section role: mechanism
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: event_study
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 地方绿色信贷贴息政策效果研究 ——基于财政与金融政策协调视角 > 激励银行绿色信贷供给机制

为检验前述研究假说,本文以颁布绿色信贷贴息政策作为研究时点,采用多期DID模型检验绿色信贷贴息政策对企业环境社会责任履行程度的影响,设定的计量模型为:

其中， $Y_{i,t+1}$ 对应企业 $i$ 在年份 $t+1$ 采取的环境治理计划和环境治理行动，分别用年报中的环保战略和措施等词频衡量（FrontActWord 和 EndTreatWord）。CGLoanSubsidy $_{c,t}$ 为城市绿色信贷贴息政策实施前后哑变量，企业注册地所在城市实施绿色信贷贴息政策前取值为 $0^{①}$ ，政策实施后取值为 1。

Inline formula LaTeX: $Y_{i,t+1}$; $i$; $t+1$; $0^{①}$

由于存在时滞和锚定效应，企业开展环境治理的决策可能与相关因素存在反向因果关系，本文对被解释变量进行前推一
````

### 21. 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:9.638
- Section role: intro
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.583
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.5
- Document family tertiary: application
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.5
- Paper shape tertiary: application
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: mechanism
- Document structure confidence: 0.163
- Document structure tags: ["abstract", "mechanism", "case_study", "framework", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "commentary"]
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
- Chinese policy discourse: True
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "research_motivation", "research_gap", "theory_framing"]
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
- Model family: optimization
- Identification family: observational
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 1961-2035
- Citation span: 1961;1990;1991;2011;2012;2014;2015;2016;2017;2018;2020;2021
- Topic: 极端
- Topic tags: ["极端", "天气", "溢出", "风险", "经济波动"]
- Attachment: PETXRZ7M
- Parent attachment: 
- Record ID: 89fd826af94b-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PETXRZ7M/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PETXRZ7M/李力 et al. 2023 - 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角.pdf

Inline formula LaTeX preview:

````latex
$58\%$
````

````text
Title: 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角
Channel: body
Page: 1
Section role: intro
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: model_specification
Agent use: design_regression_model
Model family: optimization
Identification family: observational
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: ——基于网络关联与空间溢出双重视角 > 引言

# 极端天气风险与宏观经济波动

# ——基于网络关联与空间溢出双重视角

李力 吴施美 陈贞竹

(南开大学金融学院, 天津 300353; 湖南大学经济与贸易学院, 湖南长沙 410006; 国家外汇管理局中央外汇业务中心, 北京 100033)

摘 要:在全球气候变暖背景下,极端天气的广发频发对实体经济高质量发展和金融市场平稳运行的影响日益显著。本文首先构建了我国省级层面的极端天气指数,进一步基于网络关联和空间溢出双重视角,探究了极端天气风险对我国宏观经济波动的具体影响。本文研究发现:(1)我国省级极端天气风险的网络关联性明显上升,这对于我国宏观经济波动具有不利影响;(2)各省极端天气风险的增加会通过空间溢出效应影响其他省份的实体经济,一方面通过需求渠道降低其他省份的消费、投资等实体经济活动,另一方面通过金融渠道导致其他省份的银行信贷出现下降;(3)省级极端天气风险的空间溢出效应具有区域异质性。随着各省之间市场分割程度的削弱,极端天气风险的空间溢出效应会显著增强。本文的研究对于提升我国气候变化的应对能力,加
````

### 22. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: body
- Page: 5
- Distance: strict_cache_score:9.638
- Section role: other
- Section role primary: other
- Section role secondary: model
- Section role tags: ["other", "model", "data", "estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.341
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.349
- Document family tertiary: case_study
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.349
- Paper shape tertiary: case_study
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.138
- Document structure tags: ["case_study", "data", "model", "related_work", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "hypothesis_development", "measurement_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "model_setup", "index_measurement", "estimation_strategy"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: write_variable_definition
- Agent use tags: ["write_methods", "write_variable_definition", "extract_data_sources", "write_model", "explain_formula"]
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
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1989-2023
- Citation span: 1989;2003;2007;2015;2017;2018;2019;2020;2023
- Topic: climate
- Topic tags: ["climate", "corporate", "innovation", "异质性", "适应"]
- Attachment: CGXJE5SG
- Parent attachment: 
- Record ID: a010d82b2dc1-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CGXJE5SG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CGXJE5SG/邹梦琪 et al. 2026 - 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验.pdf

````text
Title: 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验
Channel: body
Page: 5
Section role: other
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: data_source
Agent use: write_methods
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: parallel_trends_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: ——基于气候适应型城市建设的准自然实验* > 气候适应型城市建设、企业内部能力建设与企业创新

## 2. 气候适应型城市建设、企业内部能力建设与企业创新

创新活动因其固有的高风险、长周期与高度不确定性，不仅对稳定运营环境有着根本依赖（Holmstrom，1989），更需要企业动态能力为其注入持续动力。然而，频发且难以预测的气候风险作为一种系统性冲击，会持续威胁企业运营环境的稳定。在此情境下，动态能力虽是驱动企业创新的引擎，但其效用发挥却建立在企业韧性所构筑的稳定基石之上（Sutcliffe 和 Vogus，2003）。韧性本质上是一种应对危机的高阶适应体系（Edgeman，2015；Sincorá 等，2018；Buyl 等，2019），其核心在于通过培育抵御冲击能力保障持续性运营，并通过适应性恢复实现成长进化。企业韧性建设不仅能够帮助企业有效抵御危机冲击，为创新活动创造稳定环境，还能够促进企业在适应性恢复中提升机会识别、资源调动与整合等能力，为创新活动夯实持续的能力基础。据此，本文预期，气候适应型城市建设能够通过提升企业韧性，即增强冲击抵御能力和适应恢复能力，促进企业创新。

在冲击抵御能力方面，气候适应型城市建设通过提升城市基础设施的气候韧性，能够显著提升企业应对极端气候事件的物理防护水平；通
````

### 23. 金融不确定性冲击、生产—融资网络关联与企业产出

- Channel: body
- Page: 11
- Distance: strict_cache_score:9.638
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: estimation
- Section role tags: ["mechanism", "estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.418
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.385
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.385
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: review
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: theory
- Document structure confidence: 0.182
- Document structure tags: ["mechanism", "theory", "model", "abstract", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "data_note"]
- Document language: zh
- Record language: zh
- Publication: 中国工业经济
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: measurement_design
- Content role tags: ["theory_argument", "measurement_design", "data_description", "identification_logic", "estimation_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "conceptual_framework"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2020-2023
- Citation span: 2020;2021;2023
- Topic: financial
- Topic tags: ["financial", "uncertainty", "firm", "检验", "网络"]
- Attachment: CUVLPMAS
- Parent attachment: 
- Record ID: aa6fa7ee4a03-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CUVLPMAS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CUVLPMAS/陈国进 et al. 2024 - 金融不确定性冲击、生产—融资网络关联与企业产出.pdf

Inline formula LaTeX preview:

````latex
$Produce_{i,k,t}$; $i$; $k$; $t$; $\varepsilon_{i,k,t}$; $\alpha$; $FUShock_{it}$; $Network_{it}$; $Network\_up_{it}$; $Network\_down_{it}$; $X_{i,k,t}$; $M2_t$; $GDP_t$; $\varphi_{tp}$; $\mu_k$; $\theta$; $55.32\%$; $10\%$; $5\%$; $1\%$
````

````text
Title: 金融不确定性冲击、生产—融资网络关联与企业产出
Channel: body
Page: 11
Section role: mechanism
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: identification_contribution
Quality risk: mechanical_rewrite_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 金融不确定性冲击、生产—融资网络 关联与企业产出 > 银行信贷机制检验

其中，被解释变量 $Produce_{i,k,t}$ 表示行业 $i$ 的企业 $k$ 在 $t$ 期的产出， $\varepsilon_{i,k,t}$ 表示残差项。 $\alpha$ 表示常数项； $FUShock_{it}$ 表示行业 $i$ 受到的金融不确定性冲击，用来刻画金融不确定性冲击对企业的直接影响； $Network_{it}$ 表示企业 $k$ 受到的总体网络效应； $Network\_up_{it}$ 和 $Network\_down_{it}$ 分别表示企业 $k$ 在生产网络中受到的上游网络效应与下游网络效应，用来刻画金融不确定性冲击通过生产—融资网络向企业 $k$ 传导的间接影响； $X_{i,k,t}$ 代表企业层面的控制变量。此外，本文借鉴田国强和李双建(2020)，加入广义货币同比增速 $M2_t$ 和GDP同比增长率 $GDP_t$ 来控制宏观层面因素的影响；借鉴
````

### 24. 逆风前行：台风灾害与银行风险行为

- Channel: body
- Page: 3
- Distance: strict_cache_score:9.638
- Section role: other
- Section role primary: other
- Section role secondary: mechanism
- Section role tags: ["other", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.349
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.358
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.358
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.292
- Document structure tags: ["model", "data", "abstract", "mechanism", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.846
- Document genre tags: ["research_article", "review_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "conceptual_framework"]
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
- Identification family: observational
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1980-2023
- Citation span: 1980;2004;2009;2011;2014;2016;2017;2019;2021;2022;2023
- Topic: 台风
- Topic tags: ["台风", "灾害", "风险", "银行", "反馈"]
- Attachment: QUDTUK93
- Parent attachment: 
- Record ID: b7da7c262b2c-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QUDTUK93/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QUDTUK93/吕勇斌 et al. 2024 - 逆风前行：台风灾害与银行风险行为.pdf

Inline formula LaTeX preview:

````latex
$1\%$
````

````text
Title: 逆风前行：台风灾害与银行风险行为
Channel: body
Page: 3
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: model_specification
Agent use: design_regression_model
Identification family: observational
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 逆风前行: 台风灾害与银行风险行为 > 台风破坏力指标

第二，台风灾害对微观经济主体带来的损失不确定性一直是灾后重建工作的重点难点，而此类研究多集中于台风灾害带来的直接经济损失，包括企业资产损失、家庭财产损失（潘越等，2017），以及金融层面的资本市场股价波动（古志辉和张睿，2021），但台风灾害造成的间接经济损失影响范围更广、破坏性更大，且台风对微观企业以及宏观经济的影响具有“循环反馈”特点（孙天琦和苗萌萌，2023），分析台风灾害后续带来的连锁反应尤为重要。因此，本文深入分析台风灾害给银行风险带来的一系列反馈行为，为金融业评估气候风险提供理论支撑，也为后续相关研究设计提供参考。

第三，通过模型计算台风灾害对企业造成的资产损失，可以为金融机构未来的贷款决策提供科学依据，有助于避免顺周期的影响。本文使用Holland(1980)提供的风场模型以及Emanuel(2011)提出的破坏力指标来度量台风灾害破坏程度，这不仅可以精确拟合我国沿海地区的台风风场（杨万康等，2017），还能量化台风对地区造成的财产损失。考虑到未来台风的频率或强度有
````

### 25. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: body
- Page: 10
- Distance: strict_cache_score:9.638
- Section role: other
- Section role primary: other
- Section role secondary: model
- Section role tags: ["other", "model", "estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.424
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.349
- Document family tertiary: case_study
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.349
- Paper shape tertiary: case_study
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.206
- Document structure tags: ["data", "case_study", "model", "mechanism", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "data_note"]
- Document language: zh
- Record language: zh
- Publication: 财贸经济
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: hypothesis_development
- Content role tags: ["research_question", "hypothesis_development", "proof_derivation", "measurement_design", "data_description"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "model_setup"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "extract_data_sources", "explain_formula"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: table_data_description_context
- Formula context role: formula_theory_derivation_context
- Empirical context role: data_description
- Model family: logit_probit
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "formalization_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2008-2024
- Citation span: 2008;2009;2010;2020;2022;2024
- Topic: 并购
- Topic tags: ["并购", "风险", "跨境", "企业", "气候"]
- Attachment: NRC2TRDU
- Parent attachment: 
- Record ID: d2f9c5f54f01-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NRC2TRDU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NRC2TRDU/谭小芬 et al. 2026 - 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $highforeign_{j,i,t}$; $(gcpri_{j,t})$; $(cpri_{i,t})$; $1\%$; $1.974\%$; $2.451\%$
````

````text
Title: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据
Channel: body
Page: 10
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财贸经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: model_derivation
Agent use: write_model
Model family: logit_probit
Identification family: matching_psm
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: model_setup
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_theory_derivation_context
Table context role: table_data_description_context
Formula context role: formula_theory_derivation_context
Empirical context role: data_description
Section path: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据* > 物理风险对企业经营的负面影响与投资组合调整

鉴于本文的被解释变量属于二元选择问题,模型(13)采用Logit模型进行估计。为进一步提升稳健性,本文参考谭小芬等(2024)使用RE-Mundlak模型进行估计。考虑到宣布向低物理风险目标企业发起跨境并购是小概率事件,本文在使用RE-Mundlak估计时,假设Gumbel极值分布,估计补对数-对数模型。回归结果报告Wald检验和AUROC结果。 $^{①}$

Inline formula LaTeX: $^{①}$

## 五、实证结果及其分析

## (一)基准回归结果①

表1第(1)~(2)列检验了企业物理风险上升是否将促使其向低气候风险目标开展跨境并购。结果表明，企业物理风险上升显著提高了企业向低气候风险目标进行跨境并购的概率。就影响程度而言，以第(2)列为例，企业物理风险增加一个单位标准差(6.201)，企业向低气候风险目标跨境并购的可能
````

### 26. 中国的低碳交通建设：整合性治理框架下的减碳实践

- Channel: body
- Page: 6
- Distance: strict_cache_score:9.138
- Section role: other
- Section role primary: data
- Section role secondary: model
- Section role tags: ["data", "model", "estimation", "results", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.338
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.379
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.379
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: theory
- Document structure: estimation
- Document structure primary: estimation
- Document structure secondary: abstract
- Document structure confidence: 0.153
- Document structure tags: ["estimation", "abstract", "model", "data", "background"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: algorithm_design
- Content role tags: ["method_procedure", "algorithm_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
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
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "data_contribution", "method_contribution", "citation_support_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: data_source
- Citation year range: 2006-2023
- Citation span: 2006;2011;2015;2023
- Topic: carbon
- Topic tags: ["carbon", "transport", "低碳", "交通", "low"]
- Attachment: TEL5HBCM
- Parent attachment: 
- Record ID: 364b38ac61ad-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/TEL5HBCM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/TEL5HBCM/姚洪江 et al. 2023 - 中国的低碳交通建设：整合性治理框架下的减碳实践.pdf

Inline formula LaTeX preview:

````latex
$Y_{ct}$; $pilot_{ct}$; $base_{ct}'$; $gov_{ct}'$; $\mu_{c}$; $\eta_{p} \times \lambda_{t}$; $\eta_{p}$; $\lambda_{t}$; $\epsilon_{ct}$; $\alpha$; $R^{2}$
````

````text
Title: 中国的低碳交通建设：整合性治理框架下的减碳实践
Channel: body
Page: 6
Section role: other
Section role primary: data
Document structure: estimation
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: method_procedure
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: matching_psm
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_content_contribution
Quality risk: claim_citation_mismatch
Paragraph function: model_setup
Logic progression: strong
Citation support type: data_source
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 中国的低碳交通建设:整合性治理框架下的 减碳实践 > (二) 溢出效应

除此之外，稳健性检验部分也涉及植物固碳量的计算。使用卫星数据中关于各类陆地植物的光合作用信息，借助机器学习算法得到当年的植物固碳量(万吨，回归中取对数)。对应行政区划范围加总方法与核心被解释变量能源相关碳排放量的方法相同。

城市环境问题的影响因素比较复杂,包括经济发展水平、人口和环保意识等多个方面。本文选择四个方面城市级别的因素作为控制变量:经济发达程度,用人均实际GDP(万元,回归中取对数)衡量;产业结构,用三产/二产和二三产业就业占比(%)衡量;人口和环保意识因素,用非农就业人口数(万人,回归中取对数)、人口密度(人/平方公里,回归中取对数)和城市中在校大学生数(万人,回归中取对数)衡量;环境治理因素,用一般工业固体废物综合利用率(%)和生活垃圾无害化处理率(%)衡量。其中前三个方面为基准控制变量。控制变量主
````

### 27. 低碳城市政策、企业债务融资与环保实践：基于政企互动的视角

- Channel: body
- Page: 12
- Distance: strict_cache_score:9.138
- Section role: other
- Section role primary: mechanism
- Section role secondary: other
- Section role tags: ["mechanism", "other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.221
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.308
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.308
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: results
- Document structure primary: results
- Document structure secondary: data
- Document structure confidence: 0.171
- Document structure tags: ["results", "data", "related_work", "model", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.846
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "conceptual_framework"]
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
- Model family: moderation
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "moderator_variable", "fixed_effect", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2005-2024
- Citation span: 2005;2008;2012;2013;2015;2018;2020;2024
- Topic: firms
- Topic tags: ["firms", "低碳", "governments", "policy", "environmental"]
- Attachment: RXNNAJ2W
- Parent attachment: 
- Record ID: 39c3dca52ce3-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RXNNAJ2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RXNNAJ2W/陈笑 et al. 2025 - 低碳城市政策、企业债务融资与环保实践：基于政企互动的视角.pdf

Inline formula LaTeX preview:

````latex
$t + 1$; $t + 2$; $LCCP^{*} Green\_Inv$; $LCCP^{*} Green\_Pat$; $5\%$
````

````text
Title: 低碳城市政策、企业债务融资与环保实践：基于政企互动的视角
Channel: body
Page: 12
Section role: other
Section role primary: mechanism
Document structure: results
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 低碳城市政策、企业债务融资与环保实践：基于政企互动的视角* > 行业类型

## 5. 敏感性分析

本文还通过一系列敏感性分析进行稳健性检验。首先，根据祝继高等（2015）的做法，只用短期借款和长期借款的和除以期初总资产（Loan1）以及短期借款和长期借款的增量除以期初总资产（DLoan1）来度量企业的债务融资水平。其次，虽然部分城市在第二批和第三批入选为了低碳城市（例如，广州市、武汉市），但其所在的省份早已在第一批就被确立为低碳省区（例如，广东省、湖北省）。本文进一步剔除了这些重复受政策影响的样本。最后，本文还控制了行业乘以年度固定效应以及省份乘以年度固定效应，从而排除随时间变化的行业以及省份之间差异对研究结论的影响。结果显示，本文的结论仍然成立。

## 6. 排除其他政策干扰

第一，为了消除2012年出台的《环境空气质量标准》的影响，本文在模型（1）中对《环境空气质量标准》（EAQS）进
````

### 28. “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿

- Channel: body
- Page: 5
- Distance: strict_cache_score:9.138
- Section role: other
- Section role primary: other
- Section role secondary: estimation
- Section role tags: ["other", "estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.356
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.351
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.351
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.196
- Document structure tags: ["data", "related_work", "assumptions", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "measurement_design", "data_description", "identification_logic"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "estimation_strategy"]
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
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "control_variable", "fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "citation_support_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: empirical_finding
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: esg
- Topic tags: ["esg", "漂绿", "environmental", "risk", "perception"]
- Attachment: 3TAH6FG8
- Parent attachment: 
- Record ID: 4398c7b75ebd-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3TAH6FG8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3TAH6FG8/龙 et al. 2025 - “推波助澜”抑或“激浊扬清”投资者环境风险感知与企业ESG漂绿.pdf

Inline formula LaTeX preview:

````latex
$\alpha_{1}$; $ESG_{Disclosure}$; $ESG_{Raiting}$; $^{⑥}$
````

````text
Title: “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿
Channel: body
Page: 5
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: independent_variable
Design risk: measurement_validity_needed
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: empirical_finding
Logic progression: strong
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: “推波助澜”抑或“激浊扬清”：投资者环境风险感知与企业 ESG 漂绿* > （一）描述性统计

## （三）模型设计

为考察投资者环境风险感知与企业 ESG 漂绿之间的关系，本文构建了模型（2）。

其中，i 表示公司，t 表示年份；Greenwash 表示企业 ESG 漂绿水平；IERP 表示投资者环境风险感知，由环境风险问题个数加 1 取自然对数（LnQ）和环境风险问题字数加 1 取自然对数（LnW）衡量；Controls 表示相关控制变量；Year、Id、Ind 和 Pro 分别表示年度、个体、行业和省份固定效应。若 $\alpha_{1}$ 显著为正，则说明投资者环境风险感知会助长企业 ESG 漂绿，表现出“推波助澜”效应，反之则表现为“激浊扬清”效应。此外，考虑到模型误差项很可能存在行业内相关性，本文对回归中的标准误在行业层面进行了聚类处理。

Inline formula LaTeX: $\alpha_
````

### 29. 数字化转型如何赋能企业绿色创新发展

- Channel: body
- Page: 5
- Distance: strict_cache_score:9.138
- Section role: robustness
- Section role primary: data
- Section role secondary: estimation
- Section role tags: ["data", "estimation", "results", "mechanism", "robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.505
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.481
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.481
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: case_study
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: data
- Document structure confidence: 0.128
- Document structure tags: ["related_work", "data", "abstract", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "tutorial"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "theory_argument", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "empirical_table", "table_style", "data_variable_definition"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "interpret_results", "learn_empirical_table_style"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_descriptive_context
- Formula context role: formula_regression_model_context
- Empirical context role: descriptive
- Model family: optimization
- Identification family: observational
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "mechanism_variable", "control_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "non_academic_expression_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: enterprises
- Topic tags: ["enterprises", "数字化", "转型", "绿色", "digital"]
- Attachment: AKNGUPY7
- Parent attachment: 
- Record ID: 49cf4fc2a6b2-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AKNGUPY7/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AKNGUPY7/王海 et al. 2023 - 数字化转型如何赋能企业绿色创新发展.pdf

Inline formula LaTeX preview:

````latex
$(rd\_emp)$; $(rd)$; $(lgreninv)$; $(enviresg)$; $(tax)$; $(loan)$; $(ldigital)$
````

````text
Title: 数字化转型如何赋能企业绿色创新发展
Channel: body
Page: 5
Section role: robustness
Section role primary: data
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: model_specification
Agent use: design_regression_model
Model family: optimization
Identification family: observational
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_descriptive_context
Formula context role: formula_regression_model_context
Empirical context role: descriptive
Section path: 数字化转型如何赋能企业绿色创新发展* > (四)稳健性检验

3. 控制变量。包括企业规模（size_emp，员工数对数值）、企业年龄（age，所在年份与成立年份之差）、资本结构（leverage，总负债/总资产）、流动比率（liquid，流动资产/流动负债）、固定资产比率（fixasset，固定资产净额/总资产）、资本密集度（capinten，总资产/营业收入）、盈利能力（roa，净利润/总资产）、现金量（cash，货币资金/总资产）、两职合一（dual，董事长和总经理是否两职合一）、股权集中度（top10，前十大股东持股比例）。变量描述性统计见表1。

## 四、实证结果分析

## (一)基准回归结果

为加快实现生产方式绿色变革、破解绿色低碳发展面临的瓶颈制约，中国强调建设绿色智慧的数字生态文明、加快数字化绿色化协同转型。但就其具体实现路径，现有研究仍未予以充分解读。对此，本文构建模型(1)进行实证
````

### 30. 客户企业数字化、供应商企业ESG表现与供应链可持续发展

- Channel: body
- Page: 7
- Distance: strict_cache_score:9.138
- Section role: other
- Section role primary: other
- Section role secondary: model
- Section role tags: ["other", "model", "data", "estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.397
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.421
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.421
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: case_study
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: abstract
- Document structure confidence: 0.137
- Document structure tags: ["related_work", "abstract", "model", "robustness", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.846
- Document genre tags: ["research_article", "review_article"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "data_description", "measurement_validation"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk", "non_academic_expression_risk"]
- Paragraph function: model_setup
- Logic progression: list_like
- Citation support type: method_precedent
- Citation year range: 2022-2023
- Citation span: 2022;2023
- Topic: supply
- Topic tags: ["supply", "数字化", "供应链", "供应商", "esg"]
- Attachment: FVJUV47X
- Parent attachment: 
- Record ID: 7856f932fe41-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FVJUV47X/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FVJUV47X/肖红军 et al. 2024 - 客户企业数字化、供应商企业ESG表现与供应链可持续发展.pdf

Inline formula LaTeX preview:

````latex
$5\%$; $(IV)$; $IV$
````

````text
Title: 客户企业数字化、供应商企业ESG表现与供应链可持续发展
Channel: body
Page: 7
Section role: other
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: control_variable
Design risk: weak_instrument_check
Contribution role: mechanism_contribution
Quality risk: mature_topic_relabeling_risk
Paragraph function: model_setup
Logic progression: list_like
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 客户企业数字化、供应商企业 ESG 表现与供应链可持续发展* > 内生性问题的处理

Controls为控制变量，参考Tang et al.(2023)的做法，主要包括供应商企业特征变量、供应商企业治理变量和客户企业特征变量。其中，供应商企业特征变量包括资产规模(Size_supplier)、负债(Lev_supplier)、上市年限(Age_supplier)、资产收益率(ROA_supplier)、企业成长性(Growth_supplier)、产权性质(SOE_supplier)、账面市值比(BM_supplier)、企业数字化(Digital_supplier)。供应商企业治理变量包括第一大股东持股比例(Top_supplier)、两职合一(Duality_supplier)。客户企业特征变量包括资产规模(Size_customer)、负债(Lev_customer)、上市年限(Age_customer)、资产收益率(ROA_customer)、企业成长性(G
````

### 31. 金融秩序维护与企业ESG表现——来自金融司法审判的证据

- Channel: body
- Page: 6
- Distance: strict_cache_score:9.138
- Section role: data
- Section role primary: data
- Section role secondary: estimation
- Section role tags: ["data", "estimation", "other"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable", "instrumental_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2014-2023
- Citation span: 2014;2018;2021;2022;2023
- Topic: esg
- Topic tags: ["esg", "司法", "审判", "financial", "金融"]
- Attachment: 4L888PD9
- Parent attachment: 
- Record ID: 9abfd2a41e22-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4L888PD9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4L888PD9/魏建 et al. 2024 - 金融秩序维护与企业ESG表现——来自金融司法审判的证据.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $10\%$; $5\%$; $1\%$
````

````text
Title: 金融秩序维护与企业ESG表现——来自金融司法审判的证据
Channel: body
Page: 6
Section role: data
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
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: treatment_variable
Design risk: weak_instrument_check
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 金融秩序维护与企业 ESG 表现* > 工具变量法

## (三) 数据来源与描述性统计

金融司法审判的数据来源于中国裁判文书网， $^{①}$ 其他城市层面变量来源于历年《中国城市统计年鉴》以及各城市的统计公报和统计年鉴。中国A股上市公司的ESG数据来自华证指数，其他企业特征变量来自国泰安(CSMAR)数据库。为了保证数据的质量，对原始数据进行以下处理：第一，剔除资不抵债、股票受证监会特别处理的公司样本；第二，剔除银行、证券、保险等金融类上市公司样本；第三，剔除主要变量存在数据缺失的样本；第四，对连续型变量进行双侧1%的缩尾处理。数据时间范围为2014—2021年。 $^{①}$

Inline formula LaTeX: $^{①}$; $^{①}$

关于金融司法判决数据的整理,参考已有文献(江鸿泽、梁平汉,2022;Xue et al.,2023b)的做法,具体步骤如下:第一,选择案由为“刑事案件”,并在具体类别中选择“破坏金融
````

### 32. 气候冲击与企业违约风险：基于物理风险的视角

- Channel: body
- Page: 6
- Distance: strict_cache_score:9.138
- Section role: model
- Section role primary: data
- Section role secondary: estimation
- Section role tags: ["data", "estimation", "results", "model", "mechanism"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: hypothesis_development
- Content role tags: ["theory_argument", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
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
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2007-2023
- Citation span: 2007;2019;2020;2021;2022;2023
- Topic: risk
- Topic tags: ["risk", "climate", "corporate", "default", "风险"]
- Attachment: 5CKYBAVX
- Parent attachment: 
- Record ID: d4e1e03d1c9f-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5CKYBAVX/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5CKYBAVX/王文蔚 et al. 2025 - 气候冲击与企业违约风险：基于物理风险的视角.pdf

Inline formula LaTeX preview:

````latex
$phyclimt$; $^{①}$; $^{②}$
````

````text
Title: 气候冲击与企业违约风险：基于物理风险的视角
Channel: body
Page: 6
Section role: model
Section role primary: data
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: panel
Variable role: independent_variable
Design risk: measurement_validity_needed
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气候冲击与企业违约风险：基于物理风险的视角 > (二)替换解释变量 度量方法

2. 解释变量 $phyclimt$ 。企业层面的气候物理冲击指的是基于微观企业的视角，刻画和衡量其所受到的来自短期极端气候环境灾害事件的冲击和长期气候模式变迁的影响。基于企业微观视角的指标刻画能够有效把握各个微观企业的独特特征和气候物理冲击强弱在微观层面的异质性，从而更为精准地把握微观企业受到的气候冲击影响。本文以企业年报中气候相关词频作为企业层面物理冲击程度的度量指标。参考杜剑等(2023)的做法，基于Li et al.(2020)所构建的英文气候词典，考虑到中英文之间的差异性，本文进一步阅读部分企业年报，拓展中文语境下更加多元化的气候关键词表达方式。同时，结合国家气象科学数据中心和《中国气象灾害年鉴》中的气候相关词汇，最终制定出本文所采用的气候物理冲击种子词集。在此基础上，本文进一步利用文构财经文本数据平台(Wingo)，通过深
````

### 33. 碳排放权交易政策是否促进了企业数字化转型?

- Channel: body
- Page: 5
- Distance: strict_cache_score:9.138
- Section role: other
- Section role primary: other
- Section role secondary: data
- Section role tags: ["other", "data", "estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.345
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.378
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.378
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.214
- Document structure tags: ["data", "mechanism", "model", "related_work", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.786
- Document genre tags: ["research_article", "commentary"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "write_variable_definition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_variable_definition_context
- Formula context role: formula_regression_model_context
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "treatment_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2011-2023
- Citation span: 2011;2021;2022;2023
- Topic: 数字化
- Topic tags: ["数字化", "排放", "转型", "政策", "carbon"]
- Attachment: SINCKM5N
- Parent attachment: 
- Record ID: f371ea4afb5a-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/SINCKM5N/rag_pack
- Zotero file: /Users/klause/Zotero/storage/SINCKM5N/刘建秋 et al. 2024 - 碳排放权交易政策是否促进了企业数字化转型.pdf

Inline formula LaTeX preview:

````latex
$DCG1_{f,j,p,t}/DCG2_{f,j,p,t}$; $did_{f,t}$; $Control_{f,t}$; $1\%$; $27.5\% (18.09\%)$; $0.461 = 0.275$; $0.973 = 0.1809$; $*\mathrm{p} < 0.1, **\mathrm{p} < 0.05, ***\mathrm{p} < 0.01$; $95\%$
````

````text
Title: 碳排放权交易政策是否促进了企业数字化转型?
Channel: body
Page: 5
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 碳排放权交易政策是否促进了企业数字化转型?* > (四) 描述性分析

## 2. 解释变量

中国已先后在北京、天津、重庆、上海、湖北、广东和深圳等7个试点省市开展了碳排放权交易试点工作。本文的处理组为北京、天津、重庆、上海、湖北和广东的企业，其他省份(除港澳台地区)的企业为控制组。在试点时间方面，本文参考张杨等(2022)的划分方法，将2011年之前设定为非试点期，2011年之后(包括2011年)设定为试点期。本文的处理期虚拟变量time取0表示在碳排放权交易试点时间2011年之前，取1则表示在政策试点时间之后。如果企业位于试点地区，处理组虚拟变量treat取值为1，否则取值为0。试点地区的did(did=treat×time)系数就是本文所关注的碳排放权交易政策对企业数字化转型的影响。

## 3. 控制变量

借鉴张黎娜等(2021)、唐松等(2022)以及申明浩等(2022)研究成果,本文选用控制变量如下:公司规模、公司年龄、成长机会、盈利能力、资产负债率、现金流动性、独
````

### 34. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.638
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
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
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: 
- Content role tags: ["abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: index_measurement
- Evidence role tags: ["abstract_summary", "index_measurement", "measurement_design", "data_source", "empirical_finding"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: build_measurement_index
- Agent use tags: ["draft_abstract", "build_measurement_index", "write_methods", "write_variable_definition", "extract_data_sources"]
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
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2010-2025
- Citation span: 2010;2023;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 1
Section role: abstract
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: abstract_digest
Evidence role: abstract_summary
Agent use: draft_abstract
Model family: index_measurement
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: claim_citation_mismatch
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: measurement_precedent
Section path: Abstract

极端天气已成为我国经济可持续发展面临的重大安全挑战,资本市场作为引导资源配置的枢纽,能否准确识别并定价相关风险,是有待深入研究的问题。本文基于一个包含气候物理冲击、投资者风险信念更新和企业经营调整的理论分析框架,揭示了气候物理风险定价的传导机制。在此基础上,利用气象站点、台风路径、灾害统计等多元数据集,对我国上市公司2010—2023年的气候物理风险敞口进行测度,并研究其与权益资本成本之间的动态关联。研究发现,我国资本市场对气候物理风险呈现“事后定价”特征,即当年气候物理风险显著提高次年权益资本成本,对当年权益资本成本则无显著影响。机制检验表明,气候物理风险通过引发企业经营基本面重估、投资者风险信念更新及市场信息摩擦加剧,推高后期权益资本成本。异质性分析揭示,资本市场对气候物理风险的定价效率随企业经营条件、市场风险认知与信息披露环境不同而存在结构性差异。进一步研究发现,市场定价信号会传导至企业灾后资产配置决策。同时,地方政府加强防灾基础设施投入与气候适应性城市建设,均有助于降低企业气候物理风险溢价。本文为理解气候风险、资本市场与实体经济之间的关系提供了经验证据,为健全气候风险治理体系与引导资本市场更好地服务实体经济高质量发展提供了参考。 Global warming and the escalating frequency of extreme weather events present profound
````

### 35. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 9
- Distance: strict_cache_score:8.638
- Section role: data
- Section role primary: data
- Section role secondary: other
- Section role tags: ["data", "other"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: proof_derivation
- Content role tags: ["concept_definition", "proof_derivation", "method_procedure", "measurement_design", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "index_measurement", "theory_framing", "background_context"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "build_measurement_index", "build_theory", "write_literature_review"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "fixed_effect", "instrumental_variable", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: formalization_contribution
- Contribution role tags: ["formalization_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2021-2025
- Citation span: 2021;2023;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 9
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: data_source
Agent use: write_methods
Model family: iv_2sls
Identification family: iv
Variable role: independent_variable
Design risk: variable_role_ambiguous
Contribution role: formalization_contribution
Quality risk: mechanical_rewrite_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: measurement_precedent
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > 遗漏变量问题

## (二)内生性讨论

虽然基准模型通过同时引入当期和滞后一期的气候物理风险有效缓解了反向因果问题，但可能存在其他的内生性偏误，例如，存在未被观测的遗漏变量同时驱动气候物理风险与权益资本成本。同时，绝大部分上市公司的经营活动并不局限于某一特定地理范围，跨地区经营特征可能对识别结果造成干扰。因此，本文接下来进行内生性讨论。

## 1. 遗漏变量问题

(1) 排除高温风险的干扰。高温热浪与洪涝事件在区域与季节上常相继出现，故可能对识别结果造成挑战。对此，本文进一步控制同期的极端高温风险。依据中国气象局《气候指数—高温》(QX/T 595—2021)的方法体系，首先测度各气象站点样本期内的高温风险指数，并按照与洪涝风险相类似的方法将其与上市公司总部的地理坐标相匹配，获得企业高温风险敞口。然后将其当期值和滞后一期值纳入基准回归式中进行回归。

(2) 排除台风风险的干扰。台风引起的极端降雨是引发洪涝的直接原因之一，二者在现实中常相伴发生。若不加控制，台风风险的独立效应会被混淆在洪涝风险的估计值中。为测度企业台风风险，本文从温州台风网获取了我国历史真实台风路径信息，并利用GIS空间分析技术，将每一条台风路径与上市公司总部的地理坐标进行匹配。具体
````

### 36. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 4
- Distance: strict_cache_score:8.638
- Section role: other
- Section role primary: other
- Section role secondary: data
- Section role tags: ["other", "data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.33
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.347
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.347
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.19
- Document structure tags: ["case_study", "data", "abstract", "model", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: 财经研究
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
- Content role secondary: theory_argument
- Content role tags: ["concept_definition", "theory_argument", "hypothesis_development", "model_setup", "method_procedure"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "write_variable_definition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_variable_definition_context
- Formula context role: formula_regression_model_context
- Empirical context role: variable_definition
- Model family: none
- Identification family: observational
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "identification_contribution", "method_contribution", "theory_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1996-2023
- Citation span: 1996;2003;2014;2015;2016;2018;2020;2021;2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

Inline formula LaTeX preview:

````latex
$t + 1$; $1\%$; $OP$
````

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: body
Page: 4
Section role: other
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财经研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: model_specification
Agent use: design_regression_model
Identification family: observational
Variable role: dependent_variable
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 气候政策不确定性与中国企业升级困境 > 企业全要素生产率

假设 2c: 限定其他条件, 政府的政策引导力度越薄弱, 气候政策不确定性对企业全要素生产率的影响越显著。

本文的逻辑框架见图 1。

## 三、研究设计

## (一)样本选择与数据来源

本文构建的企业气候政策不确定性综合了宏观气候政策不确定性(CPU)指数和企业气候转型得分数据。其中，宏观CPU指数来自Lee和Cho(2023)的研究，通过爬取社交媒体上含有气候政策不确定性主题的推文获得；而企业气候变化评级数据则来自秩鼎ESG数据库，鉴于该数据库自2014年起披露我国A股上市公司气候与ESG各分项评级，本文选择2014—2020年所有A股上市公司作为初始研究样本。由于在基准回归模型中对被解释变量全要素生产率进行了推后一期处理（即采用 $t + 1$ 期数值），全要素生产率变量的样本期间为2015—2021年。此外，企业财务特征和公司治理层面的数据来自国泰安数据库，地区因素的数据来自相关统计年鉴，产权性质等数据则来自手工比对整理的企业-年度基本信息数据库。本文对初始样本进行了以下清洗：第一，剔除经营状况异常的ST类上市
````

## Table evidence

### 1. 气候风险对中国农业经济发展的影响——异质性及机制分析

- Channel: table
- Page: 6
- Distance: strict_cache_score:15.638
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.527
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.468
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.468
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.253
- Document structure tags: ["data", "case_study", "abstract", "mechanism", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.75
- Document genre tags: ["research_article", "policy_report"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 1", "表1"]
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1927-2044
- Citation span: 1927;1973;1992;2001;2006;2011;2012;2014;2015;2018;2020;2021
- Topic: 农业
- Topic tags: ["农业", "气候", "风险", "异质性", "经济"]
- Attachment: WG7ZT4Y9
- Parent attachment: 
- Record ID: d1f469126dd6-table-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WG7ZT4Y9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WG7ZT4Y9/丁宇刚 et al. 2022 - 气候风险对中国农业经济发展的影响——异质性及机制分析.pdf

Context window preview:

````text
[body:d1f469126dd6-body-00006 p.3 theory] 升会导致受气候风险影响较大行业(包括农业)劳动时长降低(Zivin et al., 2018);气候风险上升导致的制造业劳动效率下降而造成的损失,为制造业总产值的3.95% - 4.73%(Limskul, 2018)。虽然目前没有研究专门分析气候风险对农业劳动力效率的影响,但是农业属于经济的重要部分,从已有相关研究的结论可以推断,气候风险上升会降低农业劳动力效率,并最终将会影响农业产出。上述由气候风险所增加的农业生产边际成本,会使得农业总供给曲线上移,最终导致均衡的农业产出降低。

综上所述,本文提出如下待检假设:

假设 1: 气候风险会对农业经济发展造成负面影响。

假设 2: 气候风险可能通过影响农业投入环节对农业经济发展造成负面影响。

假设 3: 气候风险可能通过增强自然灾害对农业经济发展造成不利影响。

另外,气候风险对农业经济发展的影响存在异质性。现有研究主要根据人均收入和气温水平进行了异质性分析。一方面,因为人均收入水平较低地区的农林水利基础设施建设相对不完善,而且应对气候风险的意识和
````

````text
Title: 气候风险对中国农业经济发展的影响——异质性及机制分析
Channel: table
Page: 6
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表 1 描述性统计 数据来源: NCDC 气象站观测数据、《中国城市统计年鉴》和《中国农村统计年鉴》。
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 气候风险对中国农业经济发展的影响 ——异质性及机制分析 > 气候风险数据和变量

Empirical/table context:
[body:d1f469126dd6-body-00006 p.3 theory] 升会导致受气候风险影响较大行业(包括农业)劳动时长降低(Zivin et al., 2018);气候风险上升导致的制造业劳动效率下降而造成的损失,为制造业总产值的3.95% - 4.73%(Limskul, 2018)。虽然目前没有研究专门分析气候风险对农业劳动力效率的影响,但是农业属于经济的重要部分,从已有相关研究的结论可以推断,气候风险上升会降低农业劳动力
````

### 2. 气候政策不确定性与中国企业升级困境

- Channel: table
- Page: 12
- Distance: strict_cache_score:14.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.33
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.347
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.347
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.19
- Document structure tags: ["case_study", "data", "abstract", "model", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: 财经研究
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "research_gap", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: iv_2sls
- Table design role: descriptive
- Table style signature: iv_2sls|descriptive|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2006-2023
- Citation span: 2006;2012;2015;2017;2018;2021;2022;2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

Context window preview:

````text
[body:6a2bbb2391dc-body-00012 p.9 case_study] ## 五、进一步分析

## (一)作用机制分析

上文研究表明，气候政策不确定性会造成企业升级困境，显著抑制企业全要素生产率提升，但尚未探讨两者之间的具体作用机制。在实物期权理论框架下，气候政策不确定性会影响企业各类投资选择的期权价值，从而影响企业的投资结构，最终影响企业全要素生产率。结合上文理论分析，本文主要从实体投资挤出、绿色创新挤出以及金融投资挤入三个方面来分析气候政策不确定性影响企业全要素生产率的机制。

参考江艇(2022)对于机制检验的建议, 本文基于实物期权理论框架, 考察了气候政策不确定性对企业投资选择的影响。基于 Richardson(2006)的投资效率模型, 本文测算了企业的实体投资不足指标, 当估计得到的残差小于零时, 企业存在投资不足(Underinv), 以此作为实体投资挤出效应的代理变量。参考刘金科和肖翊阳(2022)的做法, 本文采用当年的绿色专利申请情况来衡量企业的绿色创新(Ginno)。此外, 本文使用金融资产占比(Finratio)来衡量企业的金融化程度,
````

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: table
Page: 12
Section role: other
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财经研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: iv_2sls
Table design role: descriptive
Table caption: 表 7 行业碳密集度的影响
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 气候政策不确定性与中国企业升级困境 > (三)经济后果分析

Empirical/table context:
[body:6a2bbb2391dc-body-00012 p.9 case_study] ## 五、进一步分析

## (一)作用机制分析

上文研究表明，气候政策不确定性会造成企业升级困境，显著抑制企业全要素生产率提升，但尚未探讨两者之间的具体作用机制。在实物期权理论框架下，气候政策不确定性会影响企业各类投资选择的期权价值，从而影响企业的投资结构，最终影响企业全要素生产率。结合上文理论分析，本文主要从实体投资挤出、绿色创新挤出以及金融投资挤入三个方面来分析气候政策不确定性影响企业全要素
````

### 3. 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据

- Channel: table
- Page: 7
- Distance: strict_cache_score:14.138
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.384
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.385
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.385
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.353
- Document structure tags: ["data", "abstract", "results", "theory", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: concept_definition
- Content role tags: ["agenda_setting", "concept_definition", "theory_argument", "hypothesis_development", "proof_derivation"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: descriptive_statistics
- Table spec family: moderation
- Table design role: descriptive
- Table style signature: moderation|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: moderation
- Identification family: matching_psm
- Variable role: treatment_variable
- Variable role tags: ["treatment_variable", "moderator_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "formalization_contribution", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2000-2022
- Citation span: 2000;2010;2011;2012;2014;2015;2016;2017;2018;2019;2020;2021
- Topic: 资管
- Topic tags: ["资管", "新规", "影子", "银行", "风险"]
- Attachment: IR5U9EXA
- Parent attachment: 
- Record ID: 5fc9bccb654a-table-00015
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IR5U9EXA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IR5U9EXA/刘 et al. 2023 - 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据.pdf

Context window preview:

````text
[body:5fc9bccb654a-body-00010 p.8 other] 表 2 展示了影子银行监管对商业银行的风险防范作用,第一列是不加控制变量的回归结果,三重交互项在 5% 的水平上显著为负,第二列回归在控制了银行层面的相关控制变量后,结果依旧稳健,支持了研究假设 H1a。从三重交互项结果来看更依赖理财产品的银行在资管新规之后,相较高风险行业,将更多的贷款分配到了低风险行业,证明了影子银行监管的风险防范作用。从双重交互结果来看, $Post\_2017_{t} \times Highrisk_{i}$ 系数显著为负,表明相较资管新规之前,控制组银行在资管新规之后降低了风险偏好。

Inline formula LaTeX: $Post\_2017_{t} \times Highrisk_{i}$

## （二）影子银行监管的信贷紧缩效应

表 3 展示了影子银行监管对商业银行的信贷紧缩效应,前两列回归了控制时间、个体固定效应,为增强稳健性在第(3)和(4)列回归中展示不控制时间固定效应,控制宏观经济变量(GDP 同比增速,CPI 以及 R007)的回归结果,从结果来看双重交
````

````text
Title: 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据
Channel: table
Page: 7
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: moderation
Table design role: descriptive
Table caption: 表 1 主要变量的描述性统计
Model family: moderation
Identification family: matching_psm
Variable role: treatment_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 影子银行监管的风险防范和信贷紧缩效应 > （四）变量的描述性统计

Empirical/table context:
[body:5fc9bccb654a-body-00010 p.8 other] 表 2 展示了影子银行监管对商业银行的风险防范作用,第一列是不加控制变量的回归结果,三重交互项在 5% 的水平上显著为负,第二列回归在控制了银行层面的相关控制变量后,结果依旧稳健,支持了研究假设 H1a。从三重交互项结果来看更依赖理财产品的银行在资管新规之后,相较高风险行业,将更多的贷款分配到了低风险行业,证明了影子银行监管的风险防范作用。从双重交互结果来看, $Po
````

### 4. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: table
- Page: 6
- Distance: strict_cache_score:13.138
- Section role: model
- Section role primary: model
- Section role secondary: estimation
- Section role tags: ["model", "estimation"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.586
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.522
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.522
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: data
- Document structure confidence: 0.262
- Document structure tags: ["mechanism", "data", "theory", "estimation", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 计量经济学报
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "model_setup", "estimation_strategy", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_model", "explain_formula", "write_methods"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|n|panel|latex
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
- Variable role tags: ["control_variable", "fixed_effect"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1970-2024
- Citation span: 1970;1976;2008;2009;2011;2012;2014;2015;2016;2020;2021;2022
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-table-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Context window preview:

````text
[body:3109df129957-body-00010 p.7 mechanism] 控制变量包括极端低温 (LowTemper)、年总降水 (Prec)、医疗服务可及性 (MedAcc)、金融市场发展程度 (FinDev)、教育水平 (EduLev) $^{4}$ . 其中, MedAcc、FinDev 和 EduLev 分别用每万人医疗机构床位数 (对数)、年末金融机构各项贷款余额增速和每百人在校大学生数量 (对数) 来衡量. 根据相关文献, 这些控制变量是影响商业健康保险市场发展的可能因素 (杜霞和姚奕, 2021; 胡祁和朱铭来, 2021; 彭晓博和孙祁祥, 2012; 王晓全和孙祁祥, 2011). 从因果推断的角度来看, 需要控制的是混杂因子, 即同时影响健康保险市场发展和气温水平的因素 (Angrist and Pischke, 2009). 在本文控制变量之中, 极端低温和降水是可能的混杂因子, 而其他三个变量仅会影响健康保险市场发展, 而不会影响气温变化, 所以加入 MedAcc、FinDev 和 EduLev 的结果仅作为稳健性检验, 而不作为因果推断的证据.
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: table
Page: 6
Section role: model
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表 1 变量描述性统计
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 2 回归模型

Empirical/table context:
[body:3109df129957-body-00010 p.7 mechanism] 控制变量包括极端低温 (LowTemper)、年总降水 (Prec)、医疗服务可及性 (MedAcc)、金融市场发展程度 (FinDev)、教育水平 (EduLev) $^{4}$ . 其中, MedAcc、FinDev 和 EduLev 分别用每万人医疗机构床位数 (对数)、年末金融机构各项贷款余额增速和每百人在校大学生数量 (对数) 来衡量. 根据相关文
````

### 5. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: table
- Page: 14
- Distance: strict_cache_score:13.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.424
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.349
- Document family tertiary: case_study
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.349
- Paper shape tertiary: case_study
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.206
- Document structure tags: ["data", "case_study", "model", "mechanism", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "data_note"]
- Document language: zh
- Record language: zh
- Publication: 财贸经济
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
- Content role tags: ["hypothesis_development", "proof_derivation", "measurement_design", "data_description", "identification_logic"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "research_gap", "proof_logic"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_mechanism", "write_theory_proposition"]
- Table role: baseline_regression
- Table spec family: moderation
- Table design role: baseline
- Table style signature: moderation|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: moderation
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "moderator_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "formalization_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2015-2024
- Citation span: 2015;2018;2021;2022;2024
- Topic: 并购
- Topic tags: ["并购", "风险", "跨境", "企业", "气候"]
- Attachment: NRC2TRDU
- Parent attachment: 
- Record ID: d2f9c5f54f01-table-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NRC2TRDU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NRC2TRDU/谭小芬 et al. 2026 - 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据.pdf

Context window preview:

````text
[body:d2f9c5f54f01-body-00012 p.10 other] 鉴于本文的被解释变量属于二元选择问题,模型(13)采用Logit模型进行估计。为进一步提升稳健性,本文参考谭小芬等(2024)使用RE-Mundlak模型进行估计。考虑到宣布向低物理风险目标企业发起跨境并购是小概率事件,本文在使用RE-Mundlak估计时,假设Gumbel极值分布,估计补对数-对数模型。回归结果报告Wald检验和AUROC结果。 $^{①}$

Inline formula LaTeX: $^{①}$

## 五、实证结果及其分析

## (一)基准回归结果①

表1第(1)~(2)列检验了企业物理风险上升是否将促使其向低气候风险目标开展跨境并购。结果表明，企业物理风险上升显著提高了企业向低气候风险目标进行跨境并购的概率。就影响程度而言，以第(2)列为例，企业物理风险增加一个单位标准差(6.201)，企业向低气候风险目标跨境并购的可能性提升3.43%。第(3)~(4)列的回归系数显著为负，说明物理风险上升时企业向高气候风险目标并购的概率显著下降。本文计算得到企业向低气候风险目标跨境并购
````

````text
Title: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据
Channel: table
Page: 14
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财贸经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: hypothesis_development
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: moderation
Table design role: baseline
Table caption: 表 2 实物期权机制: 物理风险上升对企业经营的负面影响 注：若无特别说明，本文所有回归均与基准回归一致，加入控制变量并对年份、地区、行业固定效应进行控制。
Model family: moderation
Identification family: matching_psm
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据* > 物理风险对企业经营的负面影响与投资组合调整

Empirical/table context:
[body:d2f9c5f54f01-body-00012 p.10 other] 鉴于本文的被解释变量属于二元选择问题,模型(13)采用Logit模型进行估计。为进一步提升稳健性,本文参考谭小芬等(2024)使用RE-Mundlak模型进行估计。考虑到宣布向低物理风险目标企业发起跨境并购是小
````

### 6. 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究

- Channel: table
- Page: 8
- Distance: strict_cache_score:13.138
- Section role: estimation
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results"]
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
- Chinese policy discourse: True
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: measurement_design
- Content role tags: ["theory_argument", "measurement_design", "data_description", "identification_logic", "estimation_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "estimation_strategy", "empirical_finding", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "write_identification", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: mediation
- Table design role: descriptive
- Table style signature: mediation|descriptive|controls|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: mediation
- Identification family: observational
- Variable role: control_variable
- Variable role tags: ["control_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 2011-2028
- Citation span: 2011;2022;2028
- Topic: 风险
- Topic tags: ["风险", "溢出", "金融体系", "交互", "实体"]
- Attachment: W26DLWGF
- Parent attachment: 
- Record ID: e48edf042810-table-00013
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/W26DLWGF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/W26DLWGF/崔婕 et al. 2024 - 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究.pdf

Context window preview:

````text
[body:e48edf042810-body-00010 p.9 mechanism] 第二，将该估计指标替换基准模型中的气候物理风险指标，由此得到第二阶段模型式（13），该模型中的系数的符号和显著性可以最终识别出气候物理风险是否通过影响实体企业经营能力间接影响实体行业和金融体系间的风险交互溢出效应。

表3为基于实体企业经营能力的中介机制检验结果。列（1）为第一阶段的回归结果，列（2）和列（3）为第二阶段的回归结果。第一阶段回归结果中的气候物理风险（PR）回归系数显著为负，说明气候物理风险会导致实体企业经营风险的上升。第二阶段回归结果表明，经实体企业经营能力估计的新指标（ $\mathrm{F_Z}$ ）对金融机构受实体行业的风险输入（Risk_from）以及其对实体行业的风险输出（Risk_to）显著为负，说明气候物理风险会通过提升实体企业的经营风险进而加大实体行业和金融体系间的风险交互溢出水平。出现这种结果可能的原因为，极端气候事件会降低实体企业的盈利能力，使与这类企业有借贷关系的金融机构面临严重的违约风险，增加金融机构的脆弱性，导致金融机构受实体行业的风险输入水平提升；而极端
````

````text
Title: 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究
Channel: table
Page: 8
Section role: estimation
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 国际金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: theory_argument
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: mediation
Table design role: descriptive
Table caption: 表1 变量描述性统计
Model family: mediation
Identification family: observational
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 气候物理风险对实体行业与金融体系间 风险交互溢出效应的影响研究* > 基准回归

Empirical/table context:
[body:e48edf042810-body-00010 p.9 mechanism] 第二，将该估计指标替换基准模型中的气候物理风险指标，由此得到第二阶段模型式（13），该模型中的系数的符号和显著性可以最终识别出气候物理风险是否通过影响实体企业经营能力间接影响实体行业和金融体系间的风险交互溢出效应。

表3为基于实体企业经营能力的中介机制检验结果。列（1）为第一阶段的回归结果，列（2）和列（3）为第二阶段的回归结果。第一阶段回归结果中的气候物理风险（PR）回
````

### 7. 绿色信贷政策能够促进企业绿色创新吗?——基于政策效应分化的视角

- Channel: table
- Page: 11
- Distance: strict_cache_score:12.638
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.349
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.383
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.383
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: abstract
- Document structure confidence: 0.162
- Document structure tags: ["case_study", "abstract", "data", "mechanism", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "commentary"]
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
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "position_research_gap", "draft_intro"]
- Table role: descriptive_statistics
- Table spec family: moderation
- Table design role: descriptive
- Table style signature: moderation|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: moderation
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1973-2071
- Citation span: 1973;2012;2013;2014;2016;2018;2020;2042;2071
- Topic: 绿色
- Topic tags: ["绿色", "企业", "green", "信贷政策", "innovation"]
- Attachment: NH4HBMCC
- Parent attachment: 
- Record ID: 599748271620-table-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NH4HBMCC/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NH4HBMCC/丁杰 et al. 2022 - 绿色信贷政策能够促进企业绿色创新吗——基于政策效应分化的视角.pdf

Context window preview:

````text
[body:599748271620-body-00014 p.12 case_study] 表 5 第(1)、(2)列交互项 $HPE \times GD$ 的系数表明绿色信贷政策之后，重污染企业的创新质量并没有得到优化，主要体现为实用新型专利的增加，发明专利没有得到显著提升，即重污染企业在同时面临政策带来的规制压力和信贷限制的情况下选择了策略性创新而非实质性创新。第(3)、(4)列为绿色信贷政策对节能环保企业绿色创新质量的影响，结果显示节能环保企业不管是绿色发明专利还是绿色实用新型专利都得到显著提升，绿色信贷政策带来的信贷支持和政策激励不仅提高了节能环保企业的绿色创新数量，也使得企业有更多资金致力于绿色创新质量的提升，表明节能环保企业采用了“竞争优势策略”。

Inline formula LaTeX: $HPE \times GD$

归纳以上实证结果，重污染企业面对绿色信贷政策带来的规制压力有绿色创新的内在动力，但绿色信贷政策同时给重污染企业施加了信贷限制。同时面对规制压力和信贷限制，重污染企业选择“低成本策略”，通过低成本的治理型绿色投资和策略性绿色创新去缓解银行与企业之间的
````

````text
Title: 绿色信贷政策能够促进企业绿色创新吗?——基于政策效应分化的视角
Channel: table
Page: 11
Section role: mechanism
Document structure: case_study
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
Table role: descriptive_statistics
Table specification family: moderation
Table design role: descriptive
Table caption: 表 4 重污染企业的行为决策: 绿色投资结构 注: 由于变量 CO2 本身是随时间变化的行业数据,为避免共线性,不再控制行业 × 年度固定效应。
Model family: moderation
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 绿色信贷政策能够促进企业绿色创新吗？基于政策效应分化的视角 > (四) 影响机制的进一步探讨: 基于重污染企业绿色行为决策的视角

Empirical/table context:
[body:599748271620-body-00014 p.12 case_study] 表 5 第(1)、(2)列交互项 $HPE \times GD$ 的系数表明绿色信贷政策之后，重污染企业的创新质量并没有得到优化，主要体现为实用新型专利的增加，发明专利没有得到显著提升，即重污染企业在同时面临政策带来的规制压力和信贷限制的情
````

### 8. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: table
- Page: 9
- Distance: strict_cache_score:12.138
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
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
- Chinese policy discourse: False
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: concept_definition
- Content role tags: ["agenda_setting", "concept_definition", "hypothesis_development", "assumption_setup", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: variable_definition
- Table spec family: moderation
- Table design role: variable_definition
- Table style signature: moderation|variable_definition|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: moderation
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1930-2024
- Citation span: 1930;1976;1987;1995;2001;2002;2005;2007;2008;2009;2013;2015
- Topic: climate
- Topic tags: ["climate", "change", "脆弱性", "气候变化", "cross"]
- Attachment: GR8EUL7J
- Parent attachment: 
- Record ID: 03114dab150c-table-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GR8EUL7J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GR8EUL7J/李兴申 et al. 2024 - 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据.pdf

Context window preview:

````text
[body:03114dab150c-body-00012 p.10 robustness] 其他控制变量的符号也基本符合预期,期限更长的定期贷款规模相对更大,优先偿还的贷款对贷款者来说更具吸引力,贷款者会增加优先偿还贷款的发放。企业规模越大,对贷款的需求规模越大。企业盈利性越强,可以越多依赖自有资金,对外部贷款的需求可能越低。一国经济增速越快、金融发展水平越高就越能吸引跨境辛迪加贷款流入。

## (二)稳健性检验

1. 处理潜在内生性问题。(1)遗漏变量。本文在基准回归中控制了借方×贷方固定效应以控制双边不随时间变化因素的影响,贷款者方面的影响因素也通过贷方×年份固定效应加以控制,那么本文最主要的遗漏变量来源便可能是借款者因素。本文核心解释变量为借款方变量,因此在基准回归中并未控制借方×年份固定效应。对此,我们首先通过将气候变化脆弱性变量 Vulnerability 与全球金融风险代理变量 VIX

(标普500指数期权隐含波动率)这一全球性变量相乘,进而控制借方×年份固定效应,以此估计出二者交互项的系数,由表3第(1)列可知,当全球风险情绪上升时将显著增强气候变化脆弱性上升对企
````

````text
Title: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据
Channel: table
Page: 9
Section role: data
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: moderation
Table design role: variable_definition
Table caption: 表1 主要变量描述性统计
Model family: moderation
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
Section path: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据 > (二)变量选取与数据说明

Empirical/table context:
[body:03114dab150c-body-00012 p.10 robustness] 其他控制变量的符号也基本符合预期,期限更长的定期贷款规模相对更大,优先偿还的贷款对贷款者来说更具吸引力,贷款者会增加优先偿还贷款的发放。企业规模越大,对贷款的需求规模越大。企业盈利性越强,可以越多依赖自有资金,对外部贷款的需求可能越低。一国经济增速越快、金融发展水平越高就越能吸引跨境辛迪加贷款流入。

## (二)稳健性检验

1. 处理潜在内生性问题。(1)遗漏变量。本文在
````

### 9. 政府环境影响评价制度与企业绿色技术创新

- Channel: table
- Page: 13
- Distance: strict_cache_score:12.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.386
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.473
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.473
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: conceptual
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.329
- Document structure tags: ["mechanism", "abstract", "data", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "model_setup", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "model_setup"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: event_study
- Table design role: descriptive
- Table style signature: event_study|descriptive|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 6", "表6"]
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: event_study
- Identification family: event_study
- Variable role: mediator_variable
- Variable role tags: ["mediator_variable", "control_variable", "fixed_effect", "measurement_variable", "index_component"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "model_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2016-2083
- Citation span: 2016;2017;2019;2020;2021;2083
- Topic: 环评
- Topic tags: ["环评", "绿色", "技术创新", "政府", "企业"]
- Attachment: 7TCLE3BD
- Parent attachment: 
- Record ID: 11415482b381-table-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7TCLE3BD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7TCLE3BD/李哲 et al. 2024 - 政府环境影响评价制度与企业绿色技术创新.pdf

Context window preview:

````text
[body:11415482b381-body-00012 p.11 mechanism] 度是否会对上述两者关系产生影响从而检验该机制是否成立:

其中，Env_Index 为公共环境关注度，根据百度指数对环境相关关键词的搜索量来表示。检验结果如表 5 所示：第(1)列表示政府环评对公共环境关注度在 1% 的水平上正向显著，表明政府环评能够提高地区的公共环境关注度。第(2)至(4)列表示政府环评、公共环境关注度和绿色专利质量的回归结果，由检验结果可知政府环评在 1% 的水平上对绿色技术创新有显著的促进作用，同时中介变量回归结果全部显著为正。这表明，政府环评能够通过提高地区公共环境关注度从而促进企业的绿色技术创新。检验结果支持假设 H4。

## 六、进一步分析

## (一)按行政层级构建政府环评指标

Ke et al. (2021) 对于企业高管权力进行多维度测度, 探究不同权力分布对企业影响的经济后果。本文按照其研究思路, 根据我国不同行政层级进行划分, 研究政府环评是否能倒逼企业进行绿色技术创新。本文对国家级、省级和地级市三个不同层级的政府环评行为是否能够有效促进公司绿色技术
````

````text
Title: 政府环境影响评价制度与企业绿色技术创新
Channel: table
Page: 13
Section role: other
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: event_study
Table design role: descriptive
Table caption: 表 6 按行政层级划分政府环评对企业绿色技术创新的影响
Model family: event_study
Identification family: event_study
Variable role: mediator_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description

Empirical/table context:
[body:11415482b381-body-00012 p.11 mechanism] 度是否会对上述两者关系产生影响从而检验该机制是否成立:

其中，Env_Index 为公共环境关注度，根据百度指数对环境相关关键词的搜索量来表示。检验结果如表 5 所示：第(1)列表示政府环评对公共环境关注度在 1% 的水平上正向显著，表明政府环评能够提高地区的公共环境关注度。第(2)至(4)列表示政府环评、公共环境关注度和绿色专利质量的回归结果，由检验结果可知政府环评在 1% 的水平上对绿色技术创新有显著的促进作用，
````

### 10. 地方绿色信贷贴息政策效果研究——基于财政与金融政策协调视角

- Channel: table
- Page: 9
- Distance: strict_cache_score:12.138
- Section role: model
- Section role primary: model
- Section role secondary: 
- Section role tags: ["model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.293
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.35
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.35
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.154
- Document structure tags: ["data", "mechanism", "assumptions", "background", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 中国工业经济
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
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "model_setup", "research_gap", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_model", "explain_formula", "position_research_gap"]
- Table role: variable_definition
- Table spec family: event_study
- Table design role: variable_definition
- Table style signature: event_study|variable_definition|controls|fe|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: event_study
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2000-2023
- Citation span: 2000;2009;2013;2016;2018;2020;2021;2022;2023
- Topic: 贴息
- Topic tags: ["贴息", "绿色", "政策", "信贷", "policies"]
- Attachment: 9KA6U76J
- Parent attachment: 
- Record ID: 3868e52ea0ff-table-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9KA6U76J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9KA6U76J/洪祥骏 et al. 2023 - 地方绿色信贷贴息政策效果研究——基于财政与金融政策协调视角.pdf

Context window preview:

````text
[body:3868e52ea0ff-body-00008 p.6 data] )。为避免极端值影响，本文对所有连续性变量进行上下1%缩尾处理。主要变量定义和具体计算方法如表1所示。

Inline formula LaTeX: $^{②}$

## 3. 主要变量说明

(1)环境社会责任履行程度。本文将企业环境社会责任定义为企业内化其经营活动所造成的环境成本,承担法律规定的环境保护义务的行为。其包括环境治理计划和环境治理行动两个层面:①环境治理计划(FrontActWord),根据年报文本中相关表述(李哲,2018) $^{①}$ ,使用“企业开发或运用对环境有益的创新产品、设备或技术”相关的词频来度量。变量FrontActWord统计了企业当年在年报中不同类型环境战略、环境行动和环境技术的词汇种类,为连续变量。②环境治理行动(EndTreatWord),用年报中“企业采取减少工业废弃物、废气、废水及温室气体排放等定性和定量的政策措施”相关的词频来度量。变量EndTreatWord统计了企业当年在年报中汇报能源和水资源、温室气体、废气、废水和固体废弃物削减与处理措施、绿化、噪声和物
````

````text
Title: 地方绿色信贷贴息政策效果研究——基于财政与金融政策协调视角
Channel: table
Page: 9
Section role: model
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: event_study
Table design role: variable_definition
Table caption: 表 2 主要变量描述性统计 四、绿色信贷贴息政策对企业环境社会责任的影响
Model family: event_study
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: 地方绿色信贷贴息政策效果研究 ——基于财政与金融政策协调视角 > 计量模型

Empirical/table context:
[body:3868e52ea0ff-body-00008 p.6 data] )。为避免极端值影响，本文对所有连续性变量进行上下1%缩尾处理。主要变量定义和具体计算方法如表1所示。

Inline formula LaTeX: $^{②}$

## 3. 主要变量说明

(1)环境社会责任履行程度。本文将企业环境社会责任定义为企业内化其经营活动所造成的环境成本,承担法律规定的环境保护义务的行为。其包括环
````

### 11. 外资持股的供应链低碳化效应研究

- Channel: table
- Page: 9
- Distance: strict_cache_score:12.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.394
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.362
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.362
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: case_study
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.167
- Document structure tags: ["model", "data", "implications", "results", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 中国工业经济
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
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "model_setup", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "position_research_gap", "draft_intro"]
- Table role: baseline_regression
- Table spec family: moderation
- Table design role: baseline
- Table style signature: moderation|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: moderation
- Identification family: fixed_effects
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "policy_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "model_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2007-2056
- Citation span: 2007;2019;2021;2022;2023;2056
- Topic: 供应链
- Topic tags: ["供应链", "carbon", "supply", "chain", "foreign"]
- Attachment: UA8DRSLP
- Parent attachment: 
- Record ID: 4133e2a1e229-table-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UA8DRSLP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UA8DRSLP/宋德勇 et al. 2023 - 外资持股的供应链低碳化效应研究.pdf

Context window preview:

````text
[body:4133e2a1e229-body-00008 p.6 estimation] (2) 异质性检验模型设定。为检验与示范效应、知识溢出相关的异质性,本文进一步通过调节效应模型,即构建式(2)进行考察:

其中，式(2)不仅控制了核心解释变量 $FCE\_ds_{i,t-1}$ ，还加入了可能影响企业外资持股对供应商碳减排效应的特征 $M$ ，其他变量符号与式(1)含义相同。式(2)重点考察交乘项 $(FCE\_ds_{i,t-1} \times M)$ 系数 $\alpha_1$ ，当 $\alpha_1$ 显著为负时，则说明企业或供应商的特征 $M$ 有利于企业外资持股对供应商的碳减排效应。

Inline formula LaTeX: $FCE\_ds_{i,t-1}$; $M$; $(FCE\_ds_{i,t-1} \times M)$; $\alpha_1$; $\alpha_1$; $M$

## 四、实证结果分析

## 1. 基准回归结果

为检验企业外资持股对供应商的碳减排效应，本文就式(1)进行检验，均控制个体与时间固定效应，回归结果见表1。其中，第(1)
````

````text
Title: 外资持股的供应链低碳化效应研究
Channel: table
Page: 9
Section role: mechanism
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: moderation
Table design role: baseline
Table caption: 表3 机制检验：“资金链”渠道 ① 由于许多供应商年报中并未披露相关支出或信息不全，导致观测值数量大幅减少。
Model family: moderation
Identification family: fixed_effects
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 变量定义 $^{②}$ Inline formula LaTeX: $^{②}$ > 机制检验：“资金链”渠道与“创新链”渠道

Empirical/table context:
[body:4133e2a1e229-body-00008 p.6 estimation] (2) 异质性检验模型设定。为检验与示范效应、知识溢出相关的异质性,本文进一步通过调节效应模型,即构建式(2)进行考察:

其中，式(2)不仅控制了核心解释变量 $FCE\_ds_{i,t-1}$ ，还加入了可能影响企业外资持股对供应商碳减排效应的特征 $M$ ，其他
````

### 12. “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿

- Channel: table
- Page: 8
- Distance: strict_cache_score:12.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.356
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.351
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.351
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.196
- Document structure tags: ["data", "related_work", "assumptions", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: concept_definition
- Content role tags: ["research_question", "concept_definition", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: variable_definition
- Table spec family: did
- Table design role: variable_definition
- Table style signature: did|variable_definition|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "control_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1966-2025
- Citation span: 1966;2011;2012;2015;2017;2020;2021;2022;2023;2025
- Topic: esg
- Topic tags: ["esg", "漂绿", "environmental", "risk", "perception"]
- Attachment: 3TAH6FG8
- Parent attachment: 
- Record ID: 4398c7b75ebd-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3TAH6FG8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3TAH6FG8/龙 et al. 2025 - “推波助澜”抑或“激浊扬清”投资者环境风险感知与企业ESG漂绿.pdf

Context window preview:

````text
[body:4398c7b75ebd-body-00010 p.5 other] ## （三）模型设计

为考察投资者环境风险感知与企业 ESG 漂绿之间的关系，本文构建了模型（2）。

其中，i 表示公司，t 表示年份；Greenwash 表示企业 ESG 漂绿水平；IERP 表示投资者环境风险感知，由环境风险问题个数加 1 取自然对数（LnQ）和环境风险问题字数加 1 取自然对数（LnW）衡量；Controls 表示相关控制变量；Year、Id、Ind 和 Pro 分别表示年度、个体、行业和省份固定效应。若 $\alpha_{1}$ 显著为正，则说明投资者环境风险感知会助长企业 ESG 漂绿，表现出“推波助澜”效应，反之则表现为“激浊扬清”效应。此外，考虑到模型误差项很可能存在行业内相关性，本文对回归中的标准误在行业层面进行了聚类处理。

Inline formula LaTeX: $\alpha_{1}$

## 四、实证结果与分析

## （一）描述性统计

由表 1 所示的描述性统计结果可知，企业 ESG 漂绿水平（Greenwash）的均值为 -0.0037，表明样本企业的
````

````text
Title: “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿
Channel: table
Page: 8
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: did
Table design role: variable_definition
Table caption: 表 3 影响机制检验：融资约束
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: “推波助澜”抑或“激浊扬清”：投资者环境风险感知与企业 ESG 漂绿* > 媒体关注

Empirical/table context:
[body:4398c7b75ebd-body-00010 p.5 other] ## （三）模型设计

为考察投资者环境风险感知与企业 ESG 漂绿之间的关系，本文构建了模型（2）。

其中，i 表示公司，t 表示年份；Greenwash 表示企业 ESG 漂绿水平；IERP 表示投资者环境风险感知，由环境风险问题个数加 1 取自然对数（LnQ）和环境风险问题字数加 1 取自然对数（LnW）衡量；Controls 表示相关控制变量；Ye
````

### 13. 排污许可监管、绿色金融创新与企业信贷融资

- Channel: table
- Page: 13
- Distance: strict_cache_score:12.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: 
- Section role tags: ["robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.267
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.312
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.312
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: application
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: mechanism
- Document structure confidence: 0.18
- Document structure tags: ["appendix", "mechanism", "model", "data", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.611
- Document genre tags: ["research_article", "data_note", "policy_report"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "concept_definition", "theory_argument"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "robustness_evidence", "research_motivation", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_robustness", "draft_intro", "position_research_gap"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 3", "表3"]
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "policy_variable", "control_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_not_systematic_risk
- Quality risk tags: ["citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1910-2024
- Citation span: 1910;2013;2014;2015;2016;2017;2018;2021;2022;2023;2024
- Topic: 排污
- Topic tags: ["排污", "许可", "企业", "高污染", "绿色"]
- Attachment: XELCV4W8
- Parent attachment: 
- Record ID: 50a702e1ffba-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/XELCV4W8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/XELCV4W8/俞中 et al. 2025 - 排污许可监管、绿色金融创新与企业信贷融资.pdf

Context window preview:

````text
[body:50a702e1ffba-body-00014 p.16 robustness] 政策变量permit同时纳入模型(1)中进行回归检验。表5第(4)-(6)列结果显示，permit的回归系数均未发生显著改变，而gfin的回归系数不显著，说明绿色金融改革创新试验区政策对本文基准回归结论的影响较小。

第三,2018年1月实施的环保“费改税”提升了污染企业面临的环境成本,可能引发银行重新评估企业还贷能力,更加审慎地发放贷款。因此,本文参考刘金科和肖翊阳(2022)的做法,将应税污染物课税标准提高的地区设定为处理组,其他地区作为对照组,将环保“费改税”政策冲击(gtax)与排污许可政策变量permit同时纳入模型(1)中进行回归检验。表5第(7)-(9)列结果显示,permit的回归系数均未发生显著改变,说明环保“费改税”政策对本文基准回归结论的影响较小。

第四，2013-2014年期间，中国相继在深圳市、上海市、北京市、广东省、湖北省、天津市和重庆市7个地区开启了碳市场交易的地方试点。虽然第一批碳排放权交易政策冲击不在本文研究样本期，但是随着2017年福建省加入碳交易市场，以
````

````text
Title: 排污许可监管、绿色金融创新与企业信贷融资
Channel: table
Page: 13
Section role: robustness
Document structure: appendix
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表3 排污许可政策的实施对排污企业信贷融资的影响
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_not_systematic_risk
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 排污许可监管、绿色金融创新 与企业信贷融资 > (二)稳健性检验

Empirical/table context:
[body:50a702e1ffba-body-00014 p.16 robustness] 政策变量permit同时纳入模型(1)中进行回归检验。表5第(4)-(6)列结果显示，permit的回归系数均未发生显著改变，而gfin的回归系数不显著，说明绿色金融改革创新试验区政策对本文基准回归结论的影响较小。

第三,2018年1月实施的环保“费改税”提升了污染企业面临的环境成本,可能引发银行重新评估企业还贷能力,更加审慎地
````

### 14. 绿色信贷政策能够促进企业绿色创新吗?——基于政策效应分化的视角

- Channel: table
- Page: 10
- Distance: strict_cache_score:12.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.349
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.383
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.383
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: abstract
- Document structure confidence: 0.162
- Document structure tags: ["case_study", "abstract", "data", "mechanism", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "commentary"]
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
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "method_procedure", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "position_research_gap", "draft_intro"]
- Table role: descriptive_statistics
- Table spec family: mediation
- Table design role: descriptive
- Table style signature: mediation|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: mediation
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "mediator_variable", "moderator_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1936-2042
- Citation span: 1936;1973;2012;2016;2018;2020;2042
- Topic: 绿色
- Topic tags: ["绿色", "企业", "green", "信贷政策", "innovation"]
- Attachment: NH4HBMCC
- Parent attachment: 
- Record ID: 599748271620-table-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NH4HBMCC/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NH4HBMCC/丁杰 et al. 2022 - 绿色信贷政策能够促进企业绿色创新吗——基于政策效应分化的视角.pdf

Context window preview:

````text
[body:599748271620-body-00010 p.7 estimation] 控制变量的定义。参考关于企业绿色创新的已有研究(齐绍洲等,2018;王晓祺等,2020)。控制变量向量 $X_{it-1}$ 主要包括:企业规模 $Asset_{it-1}$ ,用企业总资产的自然对数来衡量;企业盈利能力 $Roa_{it-1}$ ,以总资产收益率来衡量;企业未来的成长性 $Growth_{it-1}$ ,用企业营业收入与总资产的比值来衡量;企业的总资产负债率 $Lev_{it-1}$ ;企业经营性现金流量净额与总资产的比值 $Ocf_{it-1}$ ;企业成熟度 $Age_{it-1}$ ,以企业成立的年限来衡量。

Inline formula LaTeX: $X_{it-1}$; $Asset_{it-1}$; $Roa_{it-1}$; $Growth_{it-1}$; $Lev_{it-1}$; $Ocf_{it-1}$; $Age_{it-1}$

表 1 是按企业类型划分的主要变量的描述性统计。节能环保企业绿色创新的平均值为 0.640，在三类企业中其绿色创新水平最
````

````text
Title: 绿色信贷政策能够促进企业绿色创新吗?——基于政策效应分化的视角
Channel: table
Page: 10
Section role: mechanism
Document structure: case_study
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
Table role: descriptive_statistics
Table specification family: mediation
Table design role: descriptive
Table caption: 表 3 影响机制检验: 基于信贷融资的视角
Model family: mediation
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 绿色信贷政策能够促进企业绿色创新吗？基于政策效应分化的视角 > (四) 影响机制的进一步探讨: 基于重污染企业绿色行为决策的视角

Empirical/table context:
[body:599748271620-body-00010 p.7 estimation] 控制变量的定义。参考关于企业绿色创新的已有研究(齐绍洲等,2018;王晓祺等,2020)。控制变量向量 $X_{it-1}$ 主要包括:企业规模 $Asset_{it-1}$ ,用企业总资产的自然对数来衡量;企业盈利能力 $Roa_{it-1}$ ,以总资产收益率来衡量;企业未来的成长性 $Growth_{it-1}$ ,用企业营业收入与总资
````

### 15. 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据

- Channel: table
- Page: 9
- Distance: strict_cache_score:12.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: 
- Section role tags: ["robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.384
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.385
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.385
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.353
- Document structure tags: ["data", "abstract", "results", "theory", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Chinese policy discourse: True
- Content role: research_question
- Content role primary: research_question
- Content role secondary: theory_argument
- Content role tags: ["research_question", "theory_argument", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "robustness_evidence", "research_motivation", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_robustness", "draft_intro", "position_research_gap"]
- Table role: descriptive_statistics
- Table spec family: did
- Table design role: descriptive
- Table style signature: did|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["影子银行监管的信贷紧缩效应"]
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2010-2022
- Citation span: 2010;2014;2017;2019;2020;2022
- Topic: 资管
- Topic tags: ["资管", "新规", "影子", "银行", "风险"]
- Attachment: IR5U9EXA
- Parent attachment: 
- Record ID: 5fc9bccb654a-table-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IR5U9EXA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IR5U9EXA/刘 et al. 2023 - 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据.pdf

Context window preview:

````text
[body:5fc9bccb654a-body-00008 p.6 other] s$ Highrisk $_{i}$ 进行实证分析，模型如下：

Inline formula LaTeX: $\times$; $\times$

(1)

其中， $i = 1, \ldots, N$ 表示行业， $b = 1, \ldots, N$ 表示银行个体，t 表示时间；被解释变量 $industry\_ratio_{i,b,t}$ 代表在 t 时刻银行 b 行业 i 的贷款占贷款总额的比例， $Treat_{b} \times Post\_2017_{t}$ ， $Treat_{b} \times Highrisk_{i}$ ， $Post\_2017_{t} \times Highrisk_{i}$ 为需要固定的双重交互项。如果 $Treat_{b} \times Post\_2017_{t} \times Highrisk_{i}$ 的系数为负，则说明更依赖理财产品的银行在资管新规之后,与高风险行业相比,增加了对低风险行业的贷款配置,假设 H1a 得到证实。反之如果系数为正,则说明银行降
````

````text
Title: 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据
Channel: table
Page: 9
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
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: did
Table design role: descriptive
Table caption: 表 3 影子银行监管的信贷紧缩效应
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 影子银行监管的风险防范和信贷紧缩效应 > （三）稳健性检验

Empirical/table context:
[body:5fc9bccb654a-body-00008 p.6 other] s$ Highrisk $_{i}$ 进行实证分析，模型如下：

Inline formula LaTeX: $\times$; $\times$

(1)

其中， $i = 1, \ldots, N$ 表示行业， $b = 1, \ldots, N$ 表示银行个体，t 表示时间；被解释变量 $industry\_ratio_{i,b,t}$ 代表在 t 时刻银行 b 行业 i 的贷款占贷款总额的比例， $Tr
````

### 16. 逆风前行：台风灾害与银行风险行为

- Channel: table
- Page: 7
- Distance: strict_cache_score:12.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.349
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.358
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.358
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.292
- Document structure tags: ["model", "data", "abstract", "mechanism", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.846
- Document genre tags: ["research_article", "review_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "literature_synthesis"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "write_literature_review"]
- Table role: descriptive_statistics
- Table spec family: panel_regression
- Table design role: descriptive
- Table style signature: panel_regression|descriptive|controls|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: matching_psm
- Variable role: control_variable
- Variable role tags: ["control_variable", "measurement_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1980-2024
- Citation span: 1980;1996;2000;2004;2005;2009;2010;2011;2012;2014;2016;2017
- Topic: 台风
- Topic tags: ["台风", "灾害", "风险", "银行", "反馈"]
- Attachment: QUDTUK93
- Parent attachment: 
- Record ID: b7da7c262b2c-table-00015
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QUDTUK93/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QUDTUK93/吕勇斌 et al. 2024 - 逆风前行：台风灾害与银行风险行为.pdf

Context window preview:

````text
[body:b7da7c262b2c-body-00008 p.5 other] 基于上述分析,台风灾害通过各种渠道提高银行不良贷款率的同时,也会影响银行下一步的放贷决策。具体而言,台风灾害带来的冲击可能会降低银行风险识别能力以及风险偏好。传导至企业层面,受影响的企业在获得信贷方面可能面临着更大的挑战,需要支付更高的利率并提供更多的抵押品(Aguilar-Gomez et al.,2024)。基于此,本文提出研究假设3。

假设 3: 台风灾害提升贷款违约率会降低银行的风险识别能力及风险偏好,导致银行的放贷决策更趋谨慎,企业面临更严峻的融资约束。

## 三、研究设计

## (一) 重要变量测度

## 1. 台风破坏力指标

分析台风灾害对银行信用风险的影响,关键在于如何构建城市的台风破坏力指数。我国对于台风灾害的应急响应均是以城市为行政单位,参考潘越等(2017)的研究,采用气象学中的风场模型计算台风在特定地点产生的破坏力。具体构建方式如下。

模型(1)中， $V_{ikt}$ 表示 t 时刻城市 i 在台风 k 的影响下的风速， $V_{max,kt}$ 为台风 k 在 t
````

````text
Title: 逆风前行：台风灾害与银行风险行为
Channel: table
Page: 7
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: panel_regression
Table design role: descriptive
Table caption: 表 1 主要变量及控制变量描述性统计结果 数据来源: 中国气象局热带气旋资料中心、国泰安数据库、CnOpenData 数据库、国家统计局。
Model family: panel_regression
Identification family: matching_psm
Variable role: control_variable
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 逆风前行: 台风灾害与银行风险行为 > (四) 描述性统计

Empirical/table context:
[body:b7da7c262b2c-body-00008 p.5 other] 基于上述分析,台风灾害通过各种渠道提高银行不良贷款率的同时,也会影响银行下一步的放贷决策。具体而言,台风灾害带来的冲击可能会降低银行风险识别能力以及风险偏好。传导至企业层面,受影响的企业在获得信贷方面可能面临着更大的挑战,需要支付更高的利率并提供更多的抵押品(Aguilar-Gomez et al.,2024)。基于此,本文提出研究假设3。

假设 3: 台风灾害提升贷款违约率会降低银行的风险识别能力及风险偏好,导致银行的放贷决策更趋谨慎
````

### 17. 气候物理冲击与企业金融资产配置：来自异常降水的证据

- Channel: table
- Page: 13
- Distance: strict_cache_score:12.138
- Section role: estimation
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.464
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.45
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.45
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.134
- Document structure tags: ["model", "abstract", "estimation", "related_work", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "hypothesis_development", "model_setup"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "estimation_strategy", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "write_identification", "draft_intro"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect", "measurement_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1967-2025
- Citation span: 1967;2006;2018;2019;2021;2025
- Topic: 气候
- Topic tags: ["气候", "金融资产", "物理", "climate", "企业"]
- Attachment: CWP5U9K8
- Parent attachment: 
- Record ID: c0ccdbf47a0c-table-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CWP5U9K8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CWP5U9K8/宁博 et al. 2025 - 气候物理冲击与企业金融资产配置：来自异常降水的证据.pdf

Context window preview:

````text
[body:c0ccdbf47a0c-body-00010 p.9 model] 综上,本文提出以下假说:

假说: 当企业所在地区面临气候物理冲击时, 企业会更多地投资金融资产。

世界经济 * 2025年第2期 · 204 ·

## 三 研究设计

## (一)样本与数据

本文选取2006-2019年A股非金融上市公司作为初始样本，其原因为2006年上市公司股权分置改革基本完成，至2019年结束则是为了避免全球性公共卫生事件对企业投资活动的可能影响。我们对初始样本进行了如下筛选：(1)剔除资不抵债的企业样本；(2)剔除上市之前年度的企业样本；(3)剔除数据缺失的样本，最终获得32206例“公司-年度”观测值。本文计算异常降水所需的气象站日度观测数据来自中国国家气象科学数据中心(http://data.cma.cn/)，上市公司的财务数据和其他数据来自国泰安金融数据库(CSMAR)与万得数据库(Wind)。

## (二)模型与变量

为检验研究假说,本文构建如下回归模型:

其中，下标i、t分别表示公司与年度。

1. 企业金融资产投资(fin_asset)。参考彭俞超等(20
````

````text
Title: 气候物理冲击与企业金融资产配置：来自异常降水的证据
Channel: table
Page: 13
Section role: estimation
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表2 描述性统计
Model family: panel_regression
Identification family: fixed_effects
Variable role: fixed_effect
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 气候物理冲击与企业金融资产配置：来自异常降水的证据 > (二)基准回归

Empirical/table context:
[body:c0ccdbf47a0c-body-00010 p.9 model] 综上,本文提出以下假说:

假说: 当企业所在地区面临气候物理冲击时, 企业会更多地投资金融资产。

世界经济 * 2025年第2期 · 204 ·

## 三 研究设计

## (一)样本与数据

本文选取2006-2019年A股非金融上市公司作为初始样本，其原因为2006年上市公司股权分置改革基本完成，至2019年结束则是为了避免全球性公共卫生事件对企业投资活动的可能影响。我们对初始样本进行了如下筛选：(1)剔除资不抵债的企业样本；(2)剔除上市之前年度的企业样本；(3)剔除数据缺失的样本，最终获得32206例“公司-年度”观测值。本
````

### 18. 气候物理冲击与企业金融资产配置：来自异常降水的证据

- Channel: table
- Page: 14
- Distance: strict_cache_score:12.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.464
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.45
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.45
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.134
- Document structure tags: ["model", "abstract", "estimation", "related_work", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "concept_definition", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "research_gap", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 3", "表3"]
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1906-2077
- Citation span: 1906;2006;2013;2016;2018;2019;2021;2022;2025;2077
- Topic: 气候
- Topic tags: ["气候", "金融资产", "物理", "climate", "企业"]
- Attachment: CWP5U9K8
- Parent attachment: 
- Record ID: c0ccdbf47a0c-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CWP5U9K8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CWP5U9K8/宁博 et al. 2025 - 气候物理冲击与企业金融资产配置：来自异常降水的证据.pdf

Context window preview:

````text
[body:c0ccdbf47a0c-body-00012 p.13 estimation] ## 四 回归结果

## (一)描述性统计

表2报告了本文各主要变量的描述性统计结果。其中，企业金融资产投资fin_asset的均值为3.7143，意味着样本内企业的平均金融资产投资水平约为 $3.7\%$ ；标准差为7.3332，表明样本内不同企业的金融资产投资水平差异非常大，这一方面可能因为企业所处行业的典型特性以及外部宏观环境的差异，另一方面也可能源于样本期内企业各自投资决策的不同。异常降水clim的均值为10.2229，表明总体上样本内各地的降水量的年度内波动幅度不大；clim的最大值为20.4735，表明由于中国地域辽阔，不同地区间气象状况差别较大，个别城市在某个年度降雨量有较大波动，当年存在遭受洪涝灾害冲击的较大可能性。其他各控制变量的描述性统计结果与前期文献较为接近。

Inline formula LaTeX: $3.7\%$

## (二)基准回归

表3报告了气候物理冲击对企业金融资产投资影响的基准回归结果。列(1)中未加入控制变量, $clim$ 的系数显著为正,初步
````

````text
Title: 气候物理冲击与企业金融资产配置：来自异常降水的证据
Channel: table
Page: 14
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表3 气候物理冲击对企业金融资产配置的影响:基准回归结果 说明:①括弧内为t值统计量,其中列(3)标准误在企业层面进行聚类调整;②常数项已省略;③显著性水平: $^{*}$ p<0.10, $^{**}$ p<0.05, $^{***}$ p<0.01。后表同。
Model family: panel_regression
Identification family: matching_psm
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive

Empirical/table context:
[body:c0ccdbf47a0c-body-00012 p.13 estimation] ## 四 回归结果

## (一)描述性统计

表2报告了本文各主要变量的描述性统计结果。其中，企业金融资产投资fin_asset的均值为3.7143，意味着样本内企业的平均金融资产投资水平约为 $3.7\%$ ；标准差为7.3332，表明样本内不同企业的金融资产投资水平差异非常大，这一方面可能因
````

### 19. 暴雨如何冲击城市——来自极端降水与城投债信用利差的证据

- Channel: table
- Page: 11
- Distance: strict_cache_score:12.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.545
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.52
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.52
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: data
- Document structure confidence: 0.151
- Document structure tags: ["abstract", "data", "results", "estimation", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.75
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 经济学（季刊）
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
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "background_context", "model_setup"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_literature_review", "write_model"]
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
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect", "index_component"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "model_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1964-2071
- Citation span: 1964;1981;2010;2012;2015;2016;2019;2020;2021;2022;2023;2025
- Topic: chengtou
- Topic tags: ["chengtou", "极端", "投债", "bonds", "降水"]
- Attachment: IQMR53YY
- Parent attachment: 
- Record ID: d40933828761-table-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IQMR53YY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IQMR53YY/纪 et al. 2025 - 暴雨如何冲击城市——来自极端降水与城投债信用利差的证据.pdf

Context window preview:

````text
[body:d40933828761-body-00008 p.5 data] 核心解释变量为极端降水事件的天数(Ex_days)和降水总量(Ex_amount)。由于气候类型存在明显的地域性差异，极端降水事件不能用统一的日降水量来简单定义。因此，目前国际上普遍采用百分位法来确定极端降水事件的阈值。按照世界气象组织的要求，一般选择30年作为气候要素常年值的参考时段。 $^{①}$ 本文的样本期为2012—2020年，因此我们选取1981—2010年(共30年)作为极端降水指标度量的基准期。参考潘敏等(2022)的研究,本文将基准期内每年大于0的逐日降水量升序排列,以第90%分位数降水量的30年(1981—2010年)平均值作为极端降水阈值。当城市某日的日降水量超过极端降水阈值时,认为该城市出现了一次极端降水事件。最后,我们计算样本城市在城投债发行日前7天内发生极端降水事件的天数和降水总量,将其作为核心解释变量。

Inline formula LaTeX: $^{①}$

控制变量方面，参考城投债信用利差影响因素的相关研究（罗党论和余国满，2015；Painter，2020；钟宁桦等，
````

````text
Title: 暴雨如何冲击城市——来自极端降水与城投债信用利差的证据
Channel: table
Page: 11
Section role: other
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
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
Table caption: 表 4 机制检验: 地方财政与融资平台
Model family: panel_regression
Identification family: fixed_effects
Variable role: independent_variable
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
Section path: 暴雨如何冲击城市 > 金融市场与投资者关注

Empirical/table context:
[body:d40933828761-body-00008 p.5 data] 核心解释变量为极端降水事件的天数(Ex_days)和降水总量(Ex_amount)。由于气候类型存在明显的地域性差异，极端降水事件不能用统一的日降水量来简单定义。因此，目前国际上普遍采用百分位法来确定极端降水事件的阈值。按照世界气象组织的要求，一般选择30年作为气候要素常年值的参考时段。 $^{①}$ 本文的样本期为2012—2020年，因此我们选取1981—2010年(共30年)作
````

### 20. 企业ESG表现与创新——来自A股上市公司的证据

- Channel: table
- Page: 7
- Distance: strict_cache_score:12.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.474
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.433
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.433
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.193
- Document structure tags: ["data", "mechanism", "case_study", "abstract", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Chinese policy discourse: True
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "research_gap", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: baseline_regression
- Table spec family: other
- Table design role: baseline
- Table style signature: other|baseline|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: none
- Identification family: observational
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "measurement_variable", "index_component", "robustness_measure"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2000-2088
- Citation span: 2000;2010;2012;2013;2015;2016;2019;2021;2022;2088
- Topic: esg
- Topic tags: ["esg", "创新", "企业", "corporate", "innovation"]
- Attachment: LRYNKL2A
- Parent attachment: 
- Record ID: d8aef556e755-table-00018
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/LRYNKL2A/rag_pack
- Zotero file: /Users/klause/Zotero/storage/LRYNKL2A/方先明 et al. 2023 - 企业ESG表现与创新——来自A股上市公司的证据.pdf

Context window preview:

````text
[body:d8aef556e755-body-00008 p.4 other] 作为企业知识的主要载体，人力资本在企业创新能力积累和创意开发当中具有核心地位。企业创新成功与否，很大程度上依赖于核心员工的知识水平和创新能力。然而，随着企业规模增长，其内部沟通成本提高，灵活性下降，冗余的雇员结构造成员工平均素质和创新效率低下，其中尤以国有企业为典型。一方面，国有企业员工具有“经济人”和“政治人”的双重属性，往往机械地完成上级任务，创新积极性不高；另一方面，国有企业面临较严重的多重代理问题。尽管以研发人员为主的员工承担了企业创新的关键任务，但无法分享创新带来的超额利润，还可能承担创新失败带来的额外的政治风险，这也一定程度上弱化了员工的创新意识。如何激励员工的创新积极性，提高员工创新效率，是提高企业创新水平的关键问题。

首先，ESG理念将传统观点中企业对股东的忠诚义务延伸至各方关联利益者，可以在发展面临瓶颈时增进信任、获得支持，有助于企业长期发展目标的实现（Huang,2022）。具体到本文的研究问题上，将社会责任标准纳入企业建设可以向公众传递履行社会责任的积极信号，有助于提高关联利益方的
````

````text
Title: 企业ESG表现与创新——来自A股上市公司的证据
Channel: table
Page: 7
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: other
Table design role: baseline
Table caption: 表 2 基准回归结果 注: 括号内表示稳健标准差; $^{*}$ 、 $^{**}$ 、 $^{***}$ 分别表示在 10%、5%、1% 水平上显著, 下表同。
Identification family: observational
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 企业 ESG 表现与创新* > (二) 内生性问题

Empirical/table context:
[body:d8aef556e755-body-00008 p.4 other] 作为企业知识的主要载体，人力资本在企业创新能力积累和创意开发当中具有核心地位。企业创新成功与否，很大程度上依赖于核心员工的知识水平和创新能力。然而，随着企业规模增长，其内部沟通成本提高，灵活性下降，冗余的雇员结构造成员工平均素质和创新效率低下，其中尤以国有企业为典型。一方面，国有企业员工具有“经济人”和“
````

### 21. 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响

- Channel: table
- Page: 10
- Distance: strict_cache_score:11.638
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.427
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.41
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.41
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.186
- Document structure tags: ["case_study", "data", "abstract", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.562
- Document genre tags: ["research_article", "commentary", "review_article"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "case_evidence", "research_motivation", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "draft_intro", "position_research_gap"]
- Table role: descriptive_statistics
- Table spec family: iv_2sls
- Table design role: descriptive
- Table style signature: iv_2sls|descriptive|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 5", "表5"]
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: iv_2sls
- Identification family: iv
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1989-2024
- Citation span: 1989;2008;2010;2022;2023;2024
- Topic: 人工智能
- Topic tags: ["人工智能", "创新", "绿色", "效率", "企业"]
- Attachment: SP6TAJY3
- Parent attachment: 
- Record ID: 275119e8b497-table-00024
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/SP6TAJY3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/SP6TAJY3/钞小静 et al. 2025 - 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响.pdf

Context window preview:

````text
[body:275119e8b497-body-00014 p.10 case_study] 表 5 为人工智能技术影响制造业企业两阶段绿色创新效率的 2SLS 回归结果。第一阶段回归结果显示，三个工具变量与人工智能技术均显著相关，且 Kleibergen-Paap rk Wald F 统计结果表明强烈拒绝弱工具变量的原假设，满足了相关性的要求；制造业企业绿色科技研发与绿色成果转化效率的 Kleibergen-Paap rk LM 统计量均在 1% 的水平上显著，强烈拒绝不可识别的原假设，满足了外生性的要求。第二阶段回归结果显示，在选取有效的工具变量后，人工智能技术对提升制造业企业两阶段绿色创新效率依然产生了显著的正向影响，这证实了本文核心结论的稳健性。

## (三) 异质性分析

## 1. 专利被引异质性

基准回归发现人工智能技术对制造业企业两阶段绿色创新效率均具有显著的正向影响。然而，人工智能专利的质量及其后续影响力可能存在一定差别，由此导致对企业两阶段绿色创新效率的影响响产生差异。本文利用专利公布号将基准回归中被授权的人工智能发明专利与其被引情况进行手工匹配，并根据被引次数
````

````text
Title: 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响
Channel: table
Page: 10
Section role: case_study
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: iv_2sls
Table design role: descriptive
Table caption: 表 5 内生性检验结果 注: 中括号内为 p 值。
Model family: iv_2sls
Identification family: iv
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 创新价值链视角下人工智能技术对制造业企业绿色创新效率的影响* > 专利被引异质性

Empirical/table context:
[body:275119e8b497-body-00014 p.10 case_study] 表 5 为人工智能技术影响制造业企业两阶段绿色创新效率的 2SLS 回归结果。第一阶段回归结果显示，三个工具变量与人工智能技术均显著相关，且 Kleibergen-Paap rk Wald F 统计结果表明强烈拒绝弱工具变量的原假设，满足了相关性的要求；制造业企业绿色科技研发与绿色成果转化效率的 Kleibergen-Paap r
````

### 22. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: table
- Page: 10
- Distance: strict_cache_score:11.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: True
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: model_setup
- Content role tags: ["theory_argument", "model_setup", "measurement_design", "data_description", "measurement_validation"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "model_setup", "measurement_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_model", "explain_formula"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "model_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_not_systematic_risk
- Quality risk tags: ["citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2010-2025
- Citation span: 2010;2019;2020;2023;2024;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

Context window preview:

````text
[body:319e7bd33d78-body-00012 p.7 data] 距离，将最近5个站点与企业地理距离(球面距离)的倒数作为权重，进行归一化处理；最后，计算各站点的洪涝风险指数与逆地理距离权重的乘积之和，作为企业洪涝风险敞口的代理变量。 $^{①}$ 为进一步检验该指标的有效性，本文将其与《中国水旱灾害防御公报》公布的省级洪涝灾害损失数据以及县级尺度的洪涝灾害信息(Fu et al., 2024)进行回归分析。结果表明，无论是在省级还是区县级层面，本文构建的风险指数均与当年实际洪涝灾害强度呈现显著正相关关系，有效验证了该指数在不同空间尺度上预测洪涝灾害风险的能力。 $^{②}$

Inline formula LaTeX: $^{①}$; $^{②}$

在进行回归分析时，本文还控制如下变量：公司规模，以总资产的自然对数衡量；杠杆率，以公司总负债/总资产衡量；账面市值比，以账面价值/总市值衡量；公司年龄，以上市公司成立的年份数加1取对数衡量；股票系统性风险，将各公司、各年度考虑现金红利再投资的日回报率与对应的各分市场日回报率进行回归，取各分市场回报率的回归系数作为该公司该年
````

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: table
Page: 10
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: theory_argument
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表2 内生性讨论:遗漏变量问题
Model family: panel_regression
Identification family: matching_psm
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_not_systematic_risk
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > 测量误差问题

Empirical/table context:
[body:319e7bd33d78-body-00012 p.7 data] 距离，将最近5个站点与企业地理距离(球面距离)的倒数作为权重，进行归一化处理；最后，计算各站点的洪涝风险指数与逆地理距离权重的乘积之和，作为企业洪涝风险敞口的代理变量。 $^{①}$ 为进一步检验该指标的有效性，本文将其与《中国水旱灾害防御公报》公布的省级洪涝灾害损失数据以及县级尺度的洪涝灾害信息(Fu et al., 2024)进行回归分析。结果表明，无论是在省级
````

### 23. 碳交易管控的债券定价效应——来自中国碳排放权交易试点的经验证据

- Channel: table
- Page: 12
- Distance: strict_cache_score:11.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.366
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.39
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.39
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.195
- Document structure tags: ["mechanism", "abstract", "background", "data", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "policy_report"]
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
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: policy_variable
- Variable role tags: ["policy_variable", "control_variable", "fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2014-2023
- Citation span: 2014;2017;2018;2020;2021;2022;2023
- Topic: carbon
- Topic tags: ["carbon", "管控", "排放", "交易", "market"]
- Attachment: IZV89FIS
- Parent attachment: 
- Record ID: 5dbbeab4c7fb-table-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IZV89FIS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IZV89FIS/温慧愉 et al. 2025 - 碳交易管控的债券定价效应——来自中国碳排放权交易试点的经验证据.pdf

Context window preview:

````text
[body:5dbbeab4c7fb-body-00010 p.8 mechanism] 表 2 报告了发债人信用质量对碳排放权交易管控的债券定价效应影响的回归结果。第(1)和(2)列显示,碳排放权交易管控对发债人信用利差的影响在非 AAA 评级债券中在5%的显著性水平上显著为正,但在AAA评级债券中为正但不显著。第(3)和(4)列表明,碳排放权交易管控对ROA位于行业领先水平的发债人的影响较小,但在ROA较低的发债人产生显著的信用利差提升效应。第(5)和(6)列表明,当发债人面临较激烈的行业竞争时,投资者预期碳要素的成本效应更有可能使管控企业因碳排放约束而降低生产效率,落后于不受管控的行业竞争对手,进而恶化信用质量,因此信用利差显著提升。可见,碳交易管控在发债人信用质量较差时定价效应更强,支持了假设2。

企业的减污降碳能力是碳风险管理的关键环节。对于具有一定低碳技术储备和绿色转型能力的碳密集型企业而言,更容易调整生产活动,缓解碳排放权交易管控带来的潜在不利影响。投资者可能预期在同等条件下，这些企业由碳交易管控带来的信用风险提升幅度更低。我们分别根据企业在发行债券前一年是否已采取“三
````

````text
Title: 碳交易管控的债券定价效应——来自中国碳排放权交易试点的经验证据
Channel: table
Page: 12
Section role: other
Document structure: mechanism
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
Table specification family: did
Table design role: baseline
Table caption: 表 6 碳排放权交易对公司债券融资成本的异质性影响
Model family: did
Identification family: did
Variable role: policy_variable
Design risk: parallel_trends_needed
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: ——来自中国碳排放权交易试点的经验证据 > 碳排放权交易管控的绿色导向功能

Empirical/table context:
[body:5dbbeab4c7fb-body-00010 p.8 mechanism] 表 2 报告了发债人信用质量对碳排放权交易管控的债券定价效应影响的回归结果。第(1)和(2)列显示,碳排放权交易管控对发债人信用利差的影响在非 AAA 评级债券中在5%的显著性水平上显著为正,但在AAA评级债券中为正但不显著。第(3)和(4)列表明,碳排放权交易管控对ROA位于行业领先水平的发债人的影响较小,但在ROA较低的发债人产生显著的信用利差提升效应。第(5)和(6)列表明,当发债人面临较激烈的行业竞争时,投资者
````

### 24. 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据

- Channel: table
- Page: 8
- Distance: strict_cache_score:11.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.384
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.385
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.385
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.353
- Document structure tags: ["data", "abstract", "results", "theory", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Chinese policy discourse: True
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "research_gap", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: baseline_regression
- Table spec family: moderation
- Table design role: baseline
- Table style signature: moderation|baseline|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: moderation
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1945-2022
- Citation span: 1945;2010;2011;2012;2014;2015;2017;2018;2019;2020;2021;2022
- Topic: 资管
- Topic tags: ["资管", "新规", "影子", "银行", "风险"]
- Attachment: IR5U9EXA
- Parent attachment: 
- Record ID: 5fc9bccb654a-table-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IR5U9EXA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IR5U9EXA/刘 et al. 2023 - 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据.pdf

Context window preview:

````text
[body:5fc9bccb654a-body-00012 p.10 mechanism] ## 五、进一步检验

## （一）机制检验

研究表明,银行筹集资金、发行其他证券和吸引存款的成本可能会影响银行信贷的分配和定价(Gertler and Kiyotak,2010)。资管新规导致理财产品发行受阻直接冲击了商业银行资金来源,为补充资金银行通过提高存款利率以竞争存款。以存款为主的中期资金成本可以有效地传导至贷款,因而存款成本的上升会抬高贷款价格。而另一方面,资管新规也使得商业银行负债业务回归本源,提高了存款占比,降低了负债端的风险承担,依据“风险匹配”理论,资产端的风险承担也会随之相应降低。为此本文设计如下模型检验可能存在的机制:

其中， $Y_{b,t}$ 为被解释变量，描述银行 b 在 t 期的存款平均付息率 ( $Depost\_costR$ )、定期存款平均付息率 ( $TermDepost\_costR$ )、存款占比 ( $Depost\_ratio$ )。其余设定与模型(2)完全一致。从第一列和第二列的结果我们可以看出，交互项在 1% 的水平上显著，表明在资管新规之
````

````text
Title: 影子银行监管的风险防范和信贷紧缩效应——来自资管新规的证据
Channel: table
Page: 8
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: moderation
Table design role: baseline
Table caption: 表 2 影子银行监管的风险防范作用 注：*、**、***分别表示在10%、5%、1%的水平上显著；括号内是银行层面聚类稳健的t值。下表同。
Model family: moderation
Identification family: matching_psm
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 影子银行监管的风险防范和信贷紧缩效应 > （二）影子银行监管的信贷紧缩效应

Empirical/table context:
[body:5fc9bccb654a-body-00012 p.10 mechanism] ## 五、进一步检验

## （一）机制检验

研究表明,银行筹集资金、发行其他证券和吸引存款的成本可能会影响银行信贷的分配和定价(Gertler and Kiyotak,2010)。资管新规导致理财产品发行受阻直
````

### 25. 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角

- Channel: table
- Page: 6
- Distance: strict_cache_score:11.638
- Section role: estimation
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.36
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.362
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.362
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: application
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: mechanism
- Document structure confidence: 0.159
- Document structure tags: ["case_study", "mechanism", "model", "theory", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 中国工业经济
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "estimation_strategy", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "write_identification", "draft_intro"]
- Table role: descriptive_statistics
- Table spec family: did
- Table design role: descriptive
- Table style signature: did|descriptive|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2002-2023
- Citation span: 2002;2005;2017;2018;2019;2020;2021;2022;2023
- Topic: green
- Topic tags: ["green", "外部性", "绿色", "innovation", "异质性"]
- Attachment: YCGQJLXI
- Parent attachment: 
- Record ID: 91e25a9d6b89-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YCGQJLXI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YCGQJLXI/王辉 et al. 2024 - 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角.pdf

Context window preview:

````text
[body:91e25a9d6b89-body-00008 p.7 robustness] ## 2. 识别条件检验

参考 Cengiz et al.(2019) 的做法,采用事件研究法进行平行趋势检验。具体构建模型如下:

其中， $coope_{it}^{k}$ 是一系列虚拟变量，其赋值规则具体为：假设 $c_{i}$ 为 $i$ 企业发生绿色研发合作行为的年份。若 $t - c_{i} = k$ ，定义 $coope_{it}^{k} = 1$ ；否则定义 $coope_{it}^{k} = 0$ ；其他变量设置同基准模型(1)一致。为避免事件研究窗口期过长使得两端数据量过少进而导致估计偏误的问题，本文将事件研究窗口期设定为初始合作前后5期。由图5可知，在初次公共科研机构绿色研发介入前，核心解释变量系数不显著；初次公共科研机构绿色研发介入之后核心解释变量系数显著，表明通过平行趋势检验，且整体上公共科研机构参与企业绿色研发对其绿色创新的作用呈现动态可持续性。

Inline formula LaTeX: $coope_{it}^{k}$; $c_{i}$; $i$; $t - c
````

````text
Title: 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角
Channel: table
Page: 6
Section role: estimation
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: did
Table design role: descriptive
Table caption: 表1 基准回归结果 注：*、**、***分别表示 $10\%$ 、 $5\%$ 、 $1\%$ 的显著性水平，括号内的值为在行业一年份层面进行聚类处理的标准误。以下各表同。 ① 变量描述性统计结果参见《中国工业经济》网站(ciejournal.ajcass.com)附件。
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 公共科研机构绿色研发介入与企业绿色创新 ——基于环境外部性视角 > 基准回归

Empirical/table context:
[body:91e25a9d6b89-body-00008 p.7 robustness] ## 2. 识别条件检验

参考 Cengiz et al.(2019) 的做法,采用事件研究法进行平行趋势检验。具体构建模型如下:

其中， $coope_{it}^{k}$ 是一
````

### 26. 气候政策不确定性对企业绿色全要素生产率的影响与机制研究

- Channel: table
- Page: 15
- Distance: strict_cache_score:11.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.472
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.463
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.463
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.261
- Document structure tags: ["data", "mechanism", "abstract", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "tutorial"]
- Document language: zh
- Record language: zh
- Publication: 计量经济学报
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
- Content role secondary: hypothesis_development
- Content role tags: ["literature_gap", "hypothesis_development", "proof_derivation", "method_procedure", "algorithm_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "proof_logic"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "formalization_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2007-2024
- Citation span: 2007;2008;2009;2015;2016;2018;2019;2020;2021;2022;2024
- Topic: gtfp
- Topic tags: ["gtfp", "不确定性", "气候", "企业", "政策"]
- Attachment: AH7X6WB8
- Parent attachment: 
- Record ID: aca3d9aff256-table-00031
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AH7X6WB8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AH7X6WB8/贺志芳 et al. 2026 - 气候政策不确定性对企业绿色全要素生产率的影响与机制研究.pdf

Context window preview:

````text
[body:aca3d9aff256-body-00014 p.10 other] ## 4.2 内生性检验

为了解决内生性问题, 本文将影响份额与外生冲击相乘构建 Bartik 工具变量 (IV), 并采用两阶段最小二乘 (2SLS) 回归方法进行分析. 借鉴易行健和周利 (2018) 的研究, 采用滞后一阶的气候政策不确定性指数作为影响份额. 此外, 根据 Ren et al. (2022) 和 Liu et al. (2024) 的研究, 采用美国气候政策不确定性指数 (U.S. Climate Policy Uncertainty Index,

USCPU) 和全球地表平均温度 (global mean surface temperature, GMST) 作为外生冲击, 这两个变量均不会明显地受到某个省份企业 GTFP 特征的影响. 考虑到美国在全球经济发展和金融领域具有巨大影响力, 其气候政策不确定性具有较强的溢出效应, 因而美国气候政策不确定性对中国气候政策不确定性具有一定的影响. 然而, 美国的气候政策主要是对美国企业的生产经营进行监管, 其气候政策变动不会直接影响
````

````text
Title: 气候政策不确定性对企业绿色全要素生产率的影响与机制研究
Channel: table
Page: 15
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 9 内部控制质量异质性
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: The Impact and Mechanism of Climate Policy Uncertainty on Enterprise Green Total Factor Productivity > 4.3 内部控制质量

Empirical/table context:
[body:aca3d9aff256-body-00014 p.10 other] ## 4.2 内生性检验

为了解决内生性问题, 本文将影响份额与外生冲击相乘构建 Bartik 工具变量 (IV), 并采用两阶段最小二乘 (2SLS) 回归方法进行分析. 借鉴易行健和周利 (2018) 的研究,
````

### 27. 气候政策不确定性对企业绿色全要素生产率的影响与机制研究

- Channel: table
- Page: 16
- Distance: strict_cache_score:11.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.472
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.463
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.463
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.261
- Document structure tags: ["data", "mechanism", "abstract", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "tutorial"]
- Document language: zh
- Record language: zh
- Publication: 计量经济学报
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
- Content role secondary: hypothesis_development
- Content role tags: ["literature_gap", "hypothesis_development", "proof_derivation", "method_procedure", "algorithm_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "proof_logic"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "formalization_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2007-2024
- Citation span: 2007;2008;2009;2015;2016;2018;2019;2020;2021;2022;2024
- Topic: gtfp
- Topic tags: ["gtfp", "不确定性", "气候", "企业", "政策"]
- Attachment: AH7X6WB8
- Parent attachment: 
- Record ID: aca3d9aff256-table-00032
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AH7X6WB8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AH7X6WB8/贺志芳 et al. 2026 - 气候政策不确定性对企业绿色全要素生产率的影响与机制研究.pdf

Context window preview:

````text
[body:aca3d9aff256-body-00018 p.17 other] ## 5.1.2 环境规制 (ER)

借鉴刘金焕和万广华 (2021) 的做法, 本文采用上市公司所在地区当年投入废气废水污染治理的金额占该年工业总产值的比例来衡量企业面临的环境规制强度. 表 11 第 (3) 列和第 (4) 列结果显示, 气候政策不确定性的系数在 $1\%$ 水平上显著为正, 说明气候政策不确定性会显著提高政府的环境规制程度. 然而, 环境规制强度的不断提高使得污染较为严重的工业企业面临越来越强的节能减排约束, 增加了企业的生产成本, 并且设备更新和技术升级也使得企业技术成熟度下降, 总体上损害了企业的产出效率. 此外, 成本上升的压力也导致企业在环境治理方面的投资下降. 因此, 气候政策不确定性通过增强环境规制降低企业 GTFP 水平, 研究假说 H2b 得到验证.

Inline formula LaTeX: $1\%$

## 5.1.3 绿色投资 (GINV)

借鉴陈宇峰和马延柏 (2021) 的研究, 本文将上市公司年报在建工程与环境治理、绿色生产等相关的投资支出项 (
````

````text
Title: 气候政策不确定性对企业绿色全要素生产率的影响与机制研究
Channel: table
Page: 16
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 10 分析师关注度异质性
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: The Impact and Mechanism of Climate Policy Uncertainty on Enterprise Green Total Factor Productivity > 4.4 分析师关注度

Empirical/table context:
[body:aca3d9aff256-body-00018 p.17 other] ## 5.1.2 环境规制 (ER)

借鉴刘金焕和万广华 (2021) 的做法, 本文采用上市公司所在地区当年投入废气废水污染治理的金额占该年工业总产值的比例来衡量企业面临的环境规制强度. 表 11 第 (3) 列
````

### 28. 数字经济的碳减排效应：理论分析与经验证据

- Channel: table
- Page: 10
- Distance: strict_cache_score:11.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: 
- Section role tags: ["robustness"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.289
- Document family: theory
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.305
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.305
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: theory
- Document structure primary: theory
- Document structure secondary: data
- Document structure confidence: 0.211
- Document structure tags: ["theory", "data", "model", "abstract", "case_study"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 中国工业经济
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
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "proof_derivation", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "robustness_evidence", "research_gap", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_robustness", "position_research_gap", "draft_intro"]
- Table role: descriptive_statistics
- Table spec family: iv_2sls
- Table design role: descriptive
- Table style signature: iv_2sls|descriptive|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: iv_2sls
- Identification family: iv
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "instrumental_variable", "measurement_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "formalization_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2006-2022
- Citation span: 2006;2007;2009;2016;2017;2020;2022
- Topic: carbon
- Topic tags: ["carbon", "digital", "economic", "economy", "数字"]
- Attachment: F2ACLXAW
- Parent attachment: 
- Record ID: 3745f65b00db-table-00029
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/F2ACLXAW/rag_pack
- Zotero file: /Users/klause/Zotero/storage/F2ACLXAW/杨刚强 et al. 2023 - 数字经济的碳减排效应：理论分析与经验证据.pdf

Context window preview:

````text
[body:3745f65b00db-body-00012 p.8 data] 狭义数字经济指数字核心行业，而广义数字经济包括数字技术对于整个经济系统的影响。可见，数字技术的应用程度才是数字经济发展的具体体现。云计算、人工智能、大数据、物联网、区块链技术共同构成了数字技术的基础，数字经济作为中国政府的重大战略，这类信息更容易体现在具有总结和指导性质的年度报告中。因此，本文从《政府工作报告》中检索了与“数字技术”相关的词频数，来表征地区全行业数字经济发展水平。具体地，本文首先从五个维度构建数字经济的特征词图谱， $^{①}$ 通过Python爬虫功能归集整理了所有县(区)所属城市的年度《政府工作报告》，并依据特征词图谱进行分词处理，最后形成所有关键词总词频数。

Inline formula LaTeX: $^{①}$

单要素能源利用效率(sfee)。能源利用效率可以分为单要素能源利用效率与全要素能源利用效率(史丹和李少林，2020)，前者代表在不考虑其他要素投入的前提下，经济体产出与能源投入的比值关系，常以单位地区生产总值能耗来表示。由于夜间灯光数据与能源消耗之间的线性相关性在以往文
````

````text
Title: 数字经济的碳减排效应：理论分析与经验证据
Channel: table
Page: 10
Section role: robustness
Document structure: theory
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: iv_2sls
Table design role: descriptive
Table caption: 表1 数字经济的碳效应估计 注: 在个体层面上进行聚类, 括号内为聚类稳健标准误, ***, **, *分别表示 1%, 5%, 10% 的显著性水平。以下各表同。
Model family: iv_2sls
Identification family: iv
Variable role: control_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 数字经济的碳减排效应:理论分析与经验证据 > 稳健性检验

Empirical/table context:
[body:3745f65b00db-body-00012 p.8 data] 狭义数字经济指数字核心行业，而广义数字经济包括数字技术对于整个经济系统的影响。可见，数字技术的应用程度才是数字经济发展的具体体现。云计算、人工智能、大数据、物联网、区块链技术共同构成了数字技术的基础，数字经济作为中国政府的重大战略，这类信息更容易体现在具有总结和指导性质的年度报告中。因此，本文从《政府工作报告》中检索了与“数字技术”相关的词频数，来表征地区全行业数字经济发展
````

### 29. “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿

- Channel: table
- Page: 9
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.356
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.351
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.351
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.196
- Document structure tags: ["data", "related_work", "assumptions", "model", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: hypothesis_development
- Content role tags: ["research_question", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "theory_framing", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: did
- Table design role: descriptive
- Table style signature: did|descriptive|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "control_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2012-2090
- Citation span: 2012;2015;2017;2020;2023;2090
- Topic: esg
- Topic tags: ["esg", "漂绿", "environmental", "risk", "perception"]
- Attachment: 3TAH6FG8
- Parent attachment: 
- Record ID: 4398c7b75ebd-table-00024
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3TAH6FG8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3TAH6FG8/龙 et al. 2025 - “推波助澜”抑或“激浊扬清”投资者环境风险感知与企业ESG漂绿.pdf

Context window preview:

````text
[body:4398c7b75ebd-body-00010 p.5 other] ## （三）模型设计

为考察投资者环境风险感知与企业 ESG 漂绿之间的关系，本文构建了模型（2）。

其中，i 表示公司，t 表示年份；Greenwash 表示企业 ESG 漂绿水平；IERP 表示投资者环境风险感知，由环境风险问题个数加 1 取自然对数（LnQ）和环境风险问题字数加 1 取自然对数（LnW）衡量；Controls 表示相关控制变量；Year、Id、Ind 和 Pro 分别表示年度、个体、行业和省份固定效应。若 $\alpha_{1}$ 显著为正，则说明投资者环境风险感知会助长企业 ESG 漂绿，表现出“推波助澜”效应，反之则表现为“激浊扬清”效应。此外，考虑到模型误差项很可能存在行业内相关性，本文对回归中的标准误在行业层面进行了聚类处理。

Inline formula LaTeX: $\alpha_{1}$

## 四、实证结果与分析

## （一）描述性统计

由表 1 所示的描述性统计结果可知，企业 ESG 漂绿水平（Greenwash）的均值为 -0.0037，表明样本企业的
````

````text
Title: “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿
Channel: table
Page: 9
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: did
Table design role: descriptive
Table caption: 表 4 影响机制检验：媒体关注
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: “推波助澜”抑或“激浊扬清”：投资者环境风险感知与企业 ESG 漂绿* > 个股平台互动性

Empirical/table context:
[body:4398c7b75ebd-body-00010 p.5 other] ## （三）模型设计

为考察投资者环境风险感知与企业 ESG 漂绿之间的关系，本文构建了模型（2）。

其中，i 表示公司，t 表示年份；Greenwash 表示企业 ESG 漂绿水平；IERP 表示投资者环境风险感知，由环境风险问题个数加 1 取自然对数（LnQ）和环境风险问题字数加 1 取自然对数（LnW）衡量；Controls 表示相关控制变量；Year、Id、Ind 和 Pro 分别表示年度、个体、
````

### 30. ESG活动表现与企业升级

- Channel: table
- Page: 6
- Distance: strict_cache_score:11.138
- Section role: data
- Section role primary: data
- Section role secondary: mechanism
- Section role tags: ["data", "mechanism"]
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
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: descriptive_statistics
- Table spec family: iv_2sls
- Table design role: descriptive
- Table style signature: iv_2sls|descriptive|fe|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "fixed_effect", "instrumental_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1997-2023
- Citation span: 1997;2002;2008;2012;2015;2016;2017;2019;2020;2021;2022;2023
- Topic: esg
- Topic tags: ["esg", "development", "growth", "企业", "china"]
- Attachment: IYRBE2GI
- Parent attachment: 
- Record ID: 45c09bbd7ac6-table-00015
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IYRBE2GI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IYRBE2GI/汪建新 et al. 2023 - ESG活动表现与企业升级.pdf

Context window preview:

````text
[body:45c09bbd7ac6-body-00006 p.3 mechanism] ## 二、理论机制

代理理论、信息不对称理论、信号理论和利益相关者理论等理论从不同的逻辑视角解释了 ESG 活动的作用机制。结合相关研究,本文梳理和分析了 ESG 活动表现影响企业升级的四条关键机制:一是融资约束渠道,二是代理成本渠道,三是声誉效应渠道,四是信息披露质量渠道。

## （一）融资约束渠道

企业必须要按照法规和规则要求来披露有关其 ESG 活动的信息,具体包括环境保护责任、履行社会责任和完善企业治理责任等非财务信息。ESG 活动信息披露更加全面,这可与金融机构等利益相关者建立更好的长期关系,由此形成了“社会资本”。而社会资本积累深厚的企业可以通过银行关系融资获得贷款以缓解信贷配给。这是因为企业家的社会资本使他们能够获得第三方担保并获得直接或间接融资,特别是债务融资,这表明社会资本充当贷款抵押品的替代资产(Zhang,2015)。此外,Shane and Cable(2002)发现社会资本可以克服企业家和投资者之间的信息不对称,并促进网络中成员之间的信息流动。因此,社会资本促进了信
````

````text
Title: ESG活动表现与企业升级
Channel: table
Page: 6
Section role: data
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
Table role: descriptive_statistics
Table specification family: iv_2sls
Table design role: descriptive
Table caption: 表 1 企业升级变量的构建
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: ESG 活动表现与企业升级 > 中间机制变量与调节变量

Empirical/table context:
[body:45c09bbd7ac6-body-00006 p.3 mechanism] ## 二、理论机制

代理理论、信息不对称理论、信号理论和利益相关者理论等理论从不同的逻辑视角解释了 ESG 活动的作用机制。结合相关研究,本文梳理和分析了 ESG 活动表现影响企业升级的四条关键机制:一是融资约束渠道,二是代理成本渠道,三是声誉效应渠道,四是信息披露质量渠道。

## （一）融资约束渠道

企业必须要按照法规和规则要求来披露有关其 ESG 活动的信息,具体包括环境保护责任、履行社会责任和完善企业治理责任等非财务信息。ESG 活动信息披露更加全面,这可与金融机构等利益相关者建立更好的长期关系,由此形成了“社会资本”。而
````

### 31. ESG活动表现与企业升级

- Channel: table
- Page: 11
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: True
- Content role: proof_derivation
- Content role primary: proof_derivation
- Content role secondary: method_procedure
- Content role tags: ["proof_derivation", "method_procedure", "measurement_design", "data_description", "data_resource"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "proof_logic", "model_derivation", "method_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_theory_proposition", "write_model", "explain_formula"]
- Table role: descriptive_statistics
- Table spec family: did
- Table design role: descriptive
- Table style signature: did|descriptive|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 6", "表6"]
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "policy_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "formalization_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2008-2022
- Citation span: 2008;2010;2012;2013;2014;2015;2016;2017;2018;2020;2022
- Topic: esg
- Topic tags: ["esg", "development", "growth", "企业", "china"]
- Attachment: IYRBE2GI
- Parent attachment: 
- Record ID: 45c09bbd7ac6-table-00021
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IYRBE2GI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IYRBE2GI/汪建新 et al. 2023 - ESG活动表现与企业升级.pdf

Context window preview:

````text
[body:45c09bbd7ac6-body-00012 p.11 other] 表 6 的列(7)到列(10)按照陈诗一和陈登科(2018)计算方法,量化各环境规制强度(用 er 代表)。本文把大于环境规制强度均值的设为高环境规制样本,低于均值的设为低环境规制样本,表 6 的列(7)到列(8)是对高环境规制成本的回归结果,列(9)到列(10)为对低环境规制样本的回归结果,从中看到,一方面,在环境规制强度不同的城市里,ESG 活动表现对企业升级的作用是显著且稳健的;另一方面,如果上市企业所处的城市环境规制强度较低,ESG 评级对企业升级的作用会更为强劲,可能的原因是 ESG 评级在低环境规制城市部分替代了政府环境规制的作用,这里存在着一个正向的环境规制替代促进效应。

3. 排除环保法、双碳、“一带一路”、宽带中国、“低碳城市”、智慧城市试点等的干扰

本部分主要排除其他影响企业升级的政策或战略的干扰,第一,排除环保法的干扰。根据中国证券监督管理委员会2012年修订的《上市公司行业分类指引》、环境保护部2008年制定的《上市公司环保核查行业分类管理名录》以及《上市公司环境信息披露指南
````

````text
Title: ESG活动表现与企业升级
Channel: table
Page: 11
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: proof_derivation
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: did
Table design role: descriptive
Table caption: 表 6 区分不同所有制与所处城市环境规制强度的回归结果 注:本表列(1)到列(6)未控制所有制变量 soe。
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: ESG 活动表现与企业升级 > 区分不同所有制与所处城市环境规制强度

Empirical/table context:
[body:45c09bbd7ac6-body-00012 p.11 other] 表 6 的列(7)到列(10)按照陈诗一和陈登科(2018)计算方法,量化各环境规制强度(用 er 代表)。本文把大于环境规制强度均值的设为高环境规制样本,低于均值的设为低环境规制样本,表 6 的列(7)到列(8)是对高环境规制成本的回归结果,列(9)到列(10)为对低环境规制样本的回归结果,从中看到,一方面,在环境规制强度不同的城市里,ESG 活动
````

### 32. FTA环保条款异质性、内外有别与出口绿色转型

- Channel: table
- Page: 14
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.33
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.295
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.295
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: conceptual
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.162
- Document structure tags: ["case_study", "data", "estimation", "model", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 中国工业经济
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "research_gap", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 2002-2060
- Citation span: 2002;2017;2018;2020;2030;2060
- Topic: fta
- Topic tags: ["fta", "异质性", "china", "carbon", "green"]
- Attachment: GM94LHRU
- Parent attachment: 
- Record ID: 47db1c4fcc4a-table-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GM94LHRU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GM94LHRU/戴翔 et al. 2024 - FTA环保条款异质性、内外有别与出口绿色转型.pdf

Context window preview:

````text
[body:47db1c4fcc4a-body-00016 p.15 case_study] ## 七、异质性分析

前文分析了 FTA 环境保护条款对中国制造业出口绿色转型的影响,但正如前文指出,FTA 环境保护条款的实际执行效果,还会受到贸易伙伴国嵌入全球价值链位置、对环境保护的重视程度、制度质量等多种因素影响,因此,FTA 环境保护条款的出口绿色转型效应,可能由于贸易伙伴国的异质性特征而表现出差异化影响。因此,本部分在基准检验模型的基础上,进一步针对贸易伙伴国的相关异质性特征进行拓展分析,进而探寻 FTA 环境保护条款在不同异质性特征下潜在的差异化影响。①

## 1. 基于不同行业嵌入全球价值链位置的异质性检验

中国对贸易伙伴国出口贸易碳排放强度的大小受中国嵌入全球价值链中位置的影响，而对于不同制造业行业来说，由于每个行业嵌入全球价值链的分工地位存在差异，因此，不同行业对出口碳排放强度的影响不同。如果某一行业出口产品中所包含的境外增加值越多，那么便意味着该行业承担了更多的没有实际贸易利得的隐含碳排放，从这一意义上说，行业嵌入全球价值链位置越靠近上游，在获取更高附加值的同时，其
````

````text
Title: FTA环保条款异质性、内外有别与出口绿色转型
Channel: table
Page: 14
Section role: other
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表5 FTA 区域外污染密集型产品的出口转移效应
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: FTA 环保条款异质性、内外有别与出口绿色转型 > 污染密集型产品的出口转移效应

Empirical/table context:
[body:47db1c4fcc4a-body-00016 p.15 case_study] ## 七、异质性分析

前文分析了 FTA 环境保护条款对中国制造业出口绿色转型的影响,但正如前文指出,FTA 环境保护条款的实际执行效果,还会受到贸易伙伴国嵌入全球价值链位置、对环境保护的重视程度、制度质量等多种因素影响,因此,FTA 环境保护条款的出口绿色转型效应,可能由于贸易伙伴国的异质性特征而表现出差异化影响。因此,本部
````

### 33. 机构投资者绿色关注的减排作用与溢出效应

- Channel: table
- Page: 7
- Distance: strict_cache_score:11.138
- Section role: estimation
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.479
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.455
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.455
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: data
- Document structure confidence: 0.195
- Document structure tags: ["related_work", "data", "abstract", "results", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.688
- Document genre tags: ["research_article", "tutorial", "review_article"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "estimation_strategy", "empirical_finding", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "write_identification", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1917-2051
- Citation span: 1917;2000;2025;2051
- Topic: carbon
- Topic tags: ["carbon", "investors", "green", "emission", "绿色"]
- Attachment: WYVV9QRH
- Parent attachment: 
- Record ID: 53641be8a0c7-table-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WYVV9QRH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WYVV9QRH/张云 et al. 2023 - 机构投资者绿色关注的减排作用与溢出效应.pdf

Context window preview:

````text
[body:53641be8a0c7-body-00008 p.5 data] s_total)与营业收入比值衡量企业碳减排，该数值越大意味企业碳排放强度越大。企业碳排放数据来源于社会责任报告、环境报告和年度报告，在国泰安数据库基础上经手工补充整理得到。同时，本文采用经营业收入标准化后本年度与上年度碳排放量的变化值衡量企业碳排放(dCmiss)，该数值越大意味企业碳排放增量越多。在稳健性检验部分，本文也采用和讯网ESG评分中环境评分作为企业碳排放的替代指标(Cmiss_E)，该指标为企业碳排放反向指标，数值越大则意味企业碳排放越少。

3. 控制变量。结合已有文献，在企业层面，本文选取企业规模(Size)、负债水平(Lev)、现金流水平(CF)、营业收入增长率(Growth)、股权集中程度(LargeH)、总资产回报率(ROA)、董事会规模(Broad)、独立董事比例(Inde)、两职合一情况(Dual)、企业年龄(Age)、地区人均GDP(PGDP)等作为控制变量。在地区层面，本文还选取了如下控制变量：地区环境治理(Env)、人力资本(HR)、技术水平(Tech)、融资能力(Fin)
````

````text
Title: 机构投资者绿色关注的减排作用与溢出效应
Channel: table
Page: 7
Section role: estimation
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表 2 主要变量描述性统计
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 机构投资者绿色关注的减排作用与溢出效应 > (一)机构投资者绿色关注与企业碳排放的基准回归

Empirical/table context:
[body:53641be8a0c7-body-00008 p.5 data] s_total)与营业收入比值衡量企业碳减排，该数值越大意味企业碳排放强度越大。企业碳排放数据来源于社会责任报告、环境报告和年度报告，在国泰安数据库基础上经手工补充整理得到。同时，本文采用经营业收入标准化后本年度与上年度碳排放量的变化值衡量企业碳排放(dCmiss)，该数值越大意味企业碳排放增量越多。在稳健性检验部分，本文也采用和讯网ESG评分中环境评分作为企业碳排放的替代指标(Cmiss_E)，该指标为
````

### 34. 机构投资者绿色关注的减排作用与溢出效应

- Channel: table
- Page: 8
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.479
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.455
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.455
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: data
- Document structure confidence: 0.195
- Document structure tags: ["related_work", "data", "abstract", "results", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.688
- Document genre tags: ["research_article", "tutorial", "review_article"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "background_context", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_literature_review", "write_mechanism"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 3", "表3"]
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: panel_regression
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: data_source
- Citation year range: 1909-2051
- Citation span: 1909;2000;2051
- Topic: carbon
- Topic tags: ["carbon", "investors", "green", "emission", "绿色"]
- Attachment: WYVV9QRH
- Parent attachment: 
- Record ID: 53641be8a0c7-table-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WYVV9QRH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WYVV9QRH/张云 et al. 2023 - 机构投资者绿色关注的减排作用与溢出效应.pdf

Context window preview:

````text
[body:53641be8a0c7-body-00008 p.5 data] s_total)与营业收入比值衡量企业碳减排，该数值越大意味企业碳排放强度越大。企业碳排放数据来源于社会责任报告、环境报告和年度报告，在国泰安数据库基础上经手工补充整理得到。同时，本文采用经营业收入标准化后本年度与上年度碳排放量的变化值衡量企业碳排放(dCmiss)，该数值越大意味企业碳排放增量越多。在稳健性检验部分，本文也采用和讯网ESG评分中环境评分作为企业碳排放的替代指标(Cmiss_E)，该指标为企业碳排放反向指标，数值越大则意味企业碳排放越少。

3. 控制变量。结合已有文献，在企业层面，本文选取企业规模(Size)、负债水平(Lev)、现金流水平(CF)、营业收入增长率(Growth)、股权集中程度(LargeH)、总资产回报率(ROA)、董事会规模(Broad)、独立董事比例(Inde)、两职合一情况(Dual)、企业年龄(Age)、地区人均GDP(PGDP)等作为控制变量。在地区层面，本文还选取了如下控制变量：地区环境治理(Env)、人力资本(HR)、技术水平(Tech)、融资能力(Fin)
````

````text
Title: 机构投资者绿色关注的减排作用与溢出效应
Channel: table
Page: 8
Section role: other
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: concept_definition
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表 3 机构投资者绿色关注与企业碳排放的基准回归结果
Model family: panel_regression
Identification family: matching_psm
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: data_source
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description

Empirical/table context:
[body:53641be8a0c7-body-00008 p.5 data] s_total)与营业收入比值衡量企业碳减排，该数值越大意味企业碳排放强度越大。企业碳排放数据来源于社会责任报告、环境报告和年度报告，在国泰安数据库基础上经手工补充整理得到。同时，本文采用经营业收入标准化后本年度与上年度碳排放量的变化值衡量企业碳排放(dCmiss)，该数值越大意味企业碳排放增量越多。在稳健性检验部分，本文也采用和讯网ESG评分中环境评分作为企业碳排放的替代指标(Cmiss_E)，该指标为企业碳排放反向指标，数值越大则意味企业碳排放越少。

3. 控制变量。结合已有文献，在
````

### 35. 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据

- Channel: table
- Page: 11
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.405
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.421
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.421
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.242
- Document structure tags: ["data", "results", "implications", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.8
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2008-2024
- Citation span: 2008;2010;2013;2016;2024
- Topic: carbon
- Topic tags: ["carbon", "enterprises", "effect", "emission", "control"]
- Attachment: W8LY7FP4
- Parent attachment: 
- Record ID: 5792572a8c19-table-00028
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/W8LY7FP4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/W8LY7FP4/江新峰 et al. 2025 - 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据.pdf

Context window preview:

````text
[body:5792572a8c19-body-00008 p.6 other] ## （三）多期双重差分估计

为检验碳市场建立是否存在基于董事网络的低碳转型治理效果外溢，本文利用模型（1）对匹配后样本进行回归分析，结果如表4所示。其中，第（1）列与第（3）列回归未加入控制变量，第（2）列与第（4）列为控制所有变量的回归结果。可以看到，当以碳排放量LNCE作为被解释变量时，企业董事关联状态变量Connect的回归系数分别为-0.120与-0.113，各在 $1\%$ 与 5% 水平上显著，说明关联非控排企业具有相对更低的碳排放水平。对于企业碳绩效 CEPI，Connect 回归系数始终为正且均在 5% 水平上显著，表明控排企业董事关联与非控排企业碳绩效呈正相关关系。回归分析结果表明，当企业被纳入碳交易体系后，与之存在董事关联的非控排企业低碳转型水平得到提升，即碳市场建立存在基于董事网络的低碳转型溢出效应，假说 H1 得到经验证据支持。

Inline formula LaTeX: $1\%$

## （四）稳健性检验

## 1. 平行趋势检验

平行趋势是多期双重差分模型应用的重要
````

````text
Title: 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据
Channel: table
Page: 11
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表 8 影响机制检验：信息传递
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 碳市场建立能促进非控排 企业低碳转型吗 > 资源共享

Empirical/table context:
[body:5792572a8c19-body-00008 p.6 other] ## （三）多期双重差分估计

为检验碳市场建立是否存在基于董事网络的低碳转型治理效果外溢，本文利用模型（1）对匹配后样本进行回归分析，结果如表4所示。其中，第（1）列与第（3）列回归未加入控制变量，第（2）列与第（4）列为控制所有变量的回归结果。可以看到，当以碳排放量LNCE作为被解释变量时，企业董事关联状态变量Connect的回归系数分别为-0.120与-0.113，各在 $1\%$ 与 5% 水平上显著，说明关联非控排企业具有相对更低的碳排放水平。
````

### 36. 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据

- Channel: table
- Page: 13
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.405
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.421
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.421
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.242
- Document structure tags: ["data", "results", "implications", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.8
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "formalization_contribution", "research_perspective_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2016-2024
- Citation span: 2016;2020;2024
- Topic: carbon
- Topic tags: ["carbon", "enterprises", "effect", "emission", "control"]
- Attachment: W8LY7FP4
- Parent attachment: 
- Record ID: 5792572a8c19-table-00033
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/W8LY7FP4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/W8LY7FP4/江新峰 et al. 2025 - 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据.pdf

Context window preview:

````text
[body:5792572a8c19-body-00010 p.11 other] 具体而言，借鉴杨国忠和祝可可（2024）的分析思路，根据信息披露载体对企业环境信息披露水平进行赋分，若企业未披露环境相关信息则赋值为0，通过年报披露赋值为1，通过社会责任报告披露赋值为2，有单独的环境报告则赋值为3。进一步基于地区同行业企业环境信息披露水平定义变量Report，当其高于年度中值时取1，否则取0，回归结果如表8所示④。分析可知，对于以碳排放水平衡量企业低碳转型进程，董事关联和同群企业环境信息披露交乘项（Connect×Report）系数在 $1\%$ 水平上显著为正，而以碳绩效表征企业低碳转型时显著为负，即当同群企业环境信息披露水平较低时，碳市场建立基于董事网络的溢出效应表现更强，证明依托董事联结进行的绿色信息传递是促成碳市场治理效果外溢的重要途径。同时上述分析结果表明，董事网络这一非正式信息获取途径与正式信息传递机制间存在替代性，多企业兼任董事的绿色信息传递功能可有效弥补环境信息披露不足，通过缓解非控排企业知识匮乏困境助力其低碳转型水平提升，反映出董事网络的绿色信息承载作用对推动企业可持
````

````text
Title: 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据
Channel: table
Page: 13
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表 12 异质性分析：控排企业绿色信息
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 碳市场建立能促进非控排 企业低碳转型吗 > 控排企业绿色信息

Empirical/table context:
[body:5792572a8c19-body-00010 p.11 other] 具体而言，借鉴杨国忠和祝可可（2024）的分析思路，根据信息披露载体对企业环境信息披露水平进行赋分，若企业未披露环境相关信息则赋值为0，通过年报披露赋值为1，通过社会责任报告披露赋值为2，有单独的环境报告则赋值为3。进一步基于地区同行业企业环境信息披露水平定义变量Report，当其高于年度中值时取1，否则取0，回归结果如表8所示④。分析可知，对于以碳排放水平衡量企业低碳转型进程，董事关联和同群企业环境信息披露交乘项（Connect×Re
````

### 37. 气候政策不确定性与中国企业升级困境

- Channel: table
- Page: 6
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.33
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.347
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.347
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.19
- Document structure tags: ["case_study", "data", "abstract", "model", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: 财经研究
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: concept_definition
- Content role tags: ["research_question", "concept_definition", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: variable_definition
- Table spec family: iv_2sls
- Table design role: variable_definition
- Table style signature: iv_2sls|variable_definition|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 1", "表1"]
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2014-2023
- Citation span: 2014;2015;2016;2018;2020;2021;2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-table-00015
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

Context window preview:

````text
[body:6a2bbb2391dc-body-00009 p.4 other] 其中，下标 $t$ 表示年份。参考彭俞超等(2018)的做法，本文将被解释变量推后一期，被解释变量 $TFP_{t + 1}$ 表示企业在 $t + 1$ 年的全要素生产率，核心解释变量 $\mathsf{CPU\_score}_t$ 表示企业在 $t$ 年的气候政策不确定性。此外，参考盛明泉等(2018)的研究思路，本文从财务特征、公司治理以及外部因素等方面选取了控制变量。其中，财务特征方面的控制变量包括企业规模(Size)、资本结构(Lev)、固定资产比率(Fixed)、总资产净利率(Roa)、成长性(Tobinq)、现金比率(Cash)以及企业年龄(Age)，公司治理方面的控制变量包括产权属性(Soe)、董事会规模(Boardsize)、大股东持股(Share1)、机构投资者持股(Instiratio)，外部因素方面的控制变量主要是地区经济增长水平(Inc_GDP)。此外，本文还控制了年份固定效应(Year)、行业固定效应(Ind)以及公司固定效应(Firm)。为了缓解可能存在的自相关与异方差等问题
````

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: table
Page: 6
Section role: other
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财经研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: iv_2sls
Table design role: variable_definition
Table caption: 表 1 变量定义
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: 气候政策不确定性与中国企业升级困境 > (四) 描述性统计

Empirical/table context:
[body:6a2bbb2391dc-body-00009 p.4 other] 其中，下标 $t$ 表示年份。参考彭俞超等(2018)的做法，本文将被解释变量推后一期，被解释变量 $TFP_{t + 1}$ 表示企业在 $t + 1$ 年的全要素生产率，核心解释变量 $\mathsf{CPU\_score}_t$ 表示企业在 $t$ 年的气候政策不确定性。此外，参考盛明泉等(2018)的研究思路，本文从财务特征、公司治理以及外部因素等方面选取了控制变量。其中，财务特征方面的控制变量包括企业规模(Size)、资本结构(Le
````

### 38. 客户企业数字化、供应商企业ESG表现与供应链可持续发展

- Channel: table
- Page: 13
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.397
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.421
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.421
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: case_study
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: abstract
- Document structure confidence: 0.137
- Document structure tags: ["related_work", "abstract", "model", "robustness", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.846
- Document genre tags: ["research_article", "review_article"]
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
- Chinese policy discourse: True
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "research_gap", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: did
- Table design role: descriptive
- Table style signature: did|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 10", "表10"]
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: did
- Identification family: did
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "policy_variable", "control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2013-2023
- Citation span: 2013;2020;2021;2022;2023
- Topic: supply
- Topic tags: ["supply", "数字化", "供应链", "供应商", "esg"]
- Attachment: FVJUV47X
- Parent attachment: 
- Record ID: 7856f932fe41-table-00028
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FVJUV47X/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FVJUV47X/肖红军 et al. 2024 - 客户企业数字化、供应商企业ESG表现与供应链可持续发展.pdf

Context window preview:

````text
[body:7856f932fe41-body-00018 p.16 other] 表10第(1)列显示 $ESG\_hat$ 的系数在 $10\%$ 的水平上显著为负，说明客户企业数字化提升供应商企业ESG表现后可以降低供应商企业和客户企业之间的“长鞭效应”，提高了供销关系的匹配程度。第(2)列结果显示 $ESG\_hat$ 的系数在 $5\%$ 的水平上显著为负，说明客户企业数字化提升供应商企业ESG表现后可以降低供应商企业和客户企业之间供销额占比的变动，有利于供销关系的维持。第(3)列显示 $ESG\_hat$ 的系数在 $1\%$ 的水平上显著为正，说明客户企业数字化提升供应商企业ESG表现后可以提高供应链专利申请数量，即提高供应链的质量。综上，客户企业数字化提升供应商企业ESG表现后可以提高供应链韧性。

Inline formula LaTeX: $ESG\_hat$; $10\%$; $ESG\_hat$; $5\%$; $ESG\_hat$; $1\%$

## 八、结论与启示

提升供应链现代化水平、保障供应链安全稳定是经济稳定持续增长的重要条件、推动高质量发展的重要
````

````text
Title: 客户企业数字化、供应商企业ESG表现与供应链可持续发展
Channel: table
Page: 13
Section role: other
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: did
Table design role: descriptive
Model family: did
Identification family: did
Variable role: independent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 客户企业数字化、供应商企业 ESG 表现与供应链可持续发展* > (一)结构赋能效应

Empirical/table context:
[body:7856f932fe41-body-00018 p.16 other] 表10第(1)列显示 $ESG\_hat$ 的系数在 $10\%$ 的水平上显著为负，说明客户企业数字化提升供应商企业ESG表现后可以降低供应商企业和客户企业之间的“长鞭效应”，提高了供销关系的匹配程度。第(2)列结果显示 $ESG\_hat$ 的系数在 $5\%$ 的水平上显著为负，说明客户企业数字化提升供应商企业ESG表现后可以降低供应商企业和客户企业之间供销额占比的变动，有利于供销关系的维持。第(3
````

### 39. 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利

- Channel: table
- Page: 11
- Distance: strict_cache_score:11.138
- Section role: assumptions
- Section role primary: assumptions
- Section role secondary: 
- Section role tags: ["assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.402
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.389
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.389
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.311
- Document structure tags: ["data", "mechanism", "model", "abstract", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.556
- Document genre tags: ["research_article", "data_note", "commentary"]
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
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "model_setup"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "model_setup", "theoretical_assumption", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_model", "write_theory_assumptions", "position_research_gap"]
- Table role: descriptive_statistics
- Table spec family: event_study
- Table design role: descriptive
- Table style signature: event_study|descriptive|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: event_study
- Identification family: event_study
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "mechanism_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "model_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1900-2063
- Citation span: 1900;1984;2011;2021;2023;2024;2063
- Topic: 供应链
- Topic tags: ["供应链", "数字化", "转型", "企业", "carbon"]
- Attachment: X6XF4HT4
- Parent attachment: 
- Record ID: 9519fc53808f-table-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/X6XF4HT4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/X6XF4HT4/李治国 et al. 2024 - 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利.pdf

Context window preview:

````text
[body:9519fc53808f-body-00014 p.12 mechanism] ## (六)机制检验

## 1. 技术创新机制

理论分析指出，焦点企业数字化转型能够通过技术溢出路径推动供应链上下游企业技术创新水平提升，从而影响其碳排放。为此，本文从创新投入与创新产出两个方面表征供应商及客户技术创新能力。创新投入方面，选取全国税收调查数据中的研究新产品、新技术、新工艺发生的费用，外购研发和技术服务费用支出以及外购设计研发服务费用支出这三项指标衡量供应商与客户技术创新投入水平，并以这三项指标之和取对数作为创新投入(Tec)的代理变量。表5 Panel A展示了以供应链上下游企业创新投入为机制变量的检验结果，列(1)和列(4)结果表明，焦点企业数字化转型对其上下游企业创新投入的影响有所差异，表现为焦点企业数字化转型显著提升了下游客户创新投入，但对上游供应商创新投入的影响不显著，这表明客户企业受到来自消费端的绿色压力更具有强化自身创新投入的动机；而供应商则更多是被动吸收、转化焦点企业数字化转型的技术溢出。在将机制变量进一步引入基准回归模型右侧后，焦点企业数字化转型能够显著降低客
````

````text
Title: 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利
Channel: table
Page: 11
Section role: assumptions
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
Table role: descriptive_statistics
Table specification family: event_study
Table design role: descriptive
Table caption: 表 3 替换关键变量
Model family: event_study
Identification family: event_study
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 滞后项回归与缓解遗漏变量 $^{①}$ Inline formula LaTeX: $^{①}$ > 排除竞争性假说

Empirical/table context:
[body:9519fc53808f-body-00014 p.12 mechanism] ## (六)机制检验

## 1. 技术创新机制

理论分析指出，焦点企业数字化转型能够通过技术溢出路径推动供应链上下游企业技术创新水平提升，从而影响其碳排放。为此，本文从创新投入与创新产出两个方面表征供应商及客户技术创新能力。创新投入方面，选取全国税收调查数据中的研究新产品、新技术、新工艺发生的费用，外购研发和技术服务
````

### 40. 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利

- Channel: table
- Page: 12
- Distance: strict_cache_score:11.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.402
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.389
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.389
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.311
- Document structure tags: ["data", "mechanism", "model", "abstract", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.556
- Document genre tags: ["research_article", "data_note", "commentary"]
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
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "position_research_gap", "draft_intro"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 5", "表5"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "mechanism_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2013-2024
- Citation span: 2013;2014;2023;2024
- Topic: 供应链
- Topic tags: ["供应链", "数字化", "转型", "企业", "carbon"]
- Attachment: X6XF4HT4
- Parent attachment: 
- Record ID: 9519fc53808f-table-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/X6XF4HT4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/X6XF4HT4/李治国 et al. 2024 - 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利.pdf

Context window preview:

````text
[body:9519fc53808f-body-00014 p.12 mechanism] ## (六)机制检验

## 1. 技术创新机制

理论分析指出，焦点企业数字化转型能够通过技术溢出路径推动供应链上下游企业技术创新水平提升，从而影响其碳排放。为此，本文从创新投入与创新产出两个方面表征供应商及客户技术创新能力。创新投入方面，选取全国税收调查数据中的研究新产品、新技术、新工艺发生的费用，外购研发和技术服务费用支出以及外购设计研发服务费用支出这三项指标衡量供应商与客户技术创新投入水平，并以这三项指标之和取对数作为创新投入(Tec)的代理变量。表5 Panel A展示了以供应链上下游企业创新投入为机制变量的检验结果，列(1)和列(4)结果表明，焦点企业数字化转型对其上下游企业创新投入的影响有所差异，表现为焦点企业数字化转型显著提升了下游客户创新投入，但对上游供应商创新投入的影响不显著，这表明客户企业受到来自消费端的绿色压力更具有强化自身创新投入的动机；而供应商则更多是被动吸收、转化焦点企业数字化转型的技术溢出。在将机制变量进一步引入基准回归模型右侧后，焦点企业数字化转型能够显著降低客
````

````text
Title: 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利
Channel: table
Page: 12
Section role: mechanism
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
Table specification family: iv_2sls
Table design role: baseline
Model family: iv_2sls
Identification family: matching_psm
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 敏感性测试: 样本与数据 $^{②}$ Inline formula LaTeX: $^{②}$ > 技术创新机制

Empirical/table context:
[body:9519fc53808f-body-00014 p.12 mechanism] ## (六)机制检验

## 1. 技术创新机制

理论分析指出，焦点企业数字化转型能够通过技术溢出路径推动供应链上下游企业技术创新水平提升，从而影响其碳排放。为此，本文从创新投入与创新产出两个方面表征供应商及客户技术创新能力。创新投入方面，选取全国税收调查数据中的研究新产品、新技术、新工艺发生的费用，外购研发和技术服务费用支出以及外购设计研发服务费用支出这三项指标衡量供应商与客户技术创新投入
````

### 41. 金融秩序维护与企业ESG表现——来自金融司法审判的证据

- Channel: table
- Page: 11
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: False
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_data_description_context
- Table context role: table_data_description_context
- Formula context role: none
- Empirical context role: data_description
- Model family: panel_regression
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2014-2024
- Citation span: 2014;2021;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "司法", "审判", "financial", "金融"]
- Attachment: 4L888PD9
- Parent attachment: 
- Record ID: 9abfd2a41e22-table-00021
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4L888PD9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4L888PD9/魏建 et al. 2024 - 金融秩序维护与企业ESG表现——来自金融司法审判的证据.pdf

Context window preview:

````text
[body:9abfd2a41e22-body-00014 p.12 other] 由于 ESG 需要投入长期成本,因此资金获取能够对企业的 ESG 决策产生实质性影响(朱光顺、魏宁,2023),融资约束将阻碍企业提高 ESG 表现水平。金融司法审判通过清理金融乱象、维护金融市场秩序,起到了稳定资金融通、信息交互等金融功能的作用,从而确保金融市场的有效运行。进一步地,良好的市场运行机制能够优化资源流动、完善信息机制,有助于正规融资资源流向能够带来良好社会效益的项目中,从而为企业 ESG 提供更多的外部资金支持。也就是说,金融司法审判能够帮助企业获取更多外部融资,缓解融资约束,从而提高 ESG 表现水平。为了验证上述机制,本文从企业的融资约束(FinCon)和银行借款(LongLoan)进行实证检验,融资约束采用 WW 指标度量(朱光顺、魏宁,2023;吴育辉、莫一帆,2024),银行借款使用企业借款占比来衡量,相关数据来自 CSMAR。

从企业融资约束的检验结果来看,根据表6列(1)和列(2),金融司法审判的效率对企业融资约束的估计系数显著为负,上诉率对融资约束的估计系数显著为正,表
````

````text
Title: 金融秩序维护与企业ESG表现——来自金融司法审判的证据
Channel: table
Page: 11
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 表 4 其他稳健性检验
Model family: panel_regression
Identification family: matching_psm
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_data_description_context
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 金融秩序维护与企业 ESG 表现* > (一)金融司法审判与信息不对称

Empirical/table context:
[body:9abfd2a41e22-body-00014 p.12 other] 由于 ESG 需要投入长期成本,因此资金获取能够对企业的 ESG 决策产生实质性影响(朱光顺、魏宁,2023),融资约束将阻碍企业提高 ESG 表现水平。金融司法审判通过清理金融乱象、维护金融市场秩序,起到了稳定资金融通、信息交互等金融功能的作用,从而确保金融市场的有效运行。进一步地,良好的市场运行机制能够优化资源流动、完善信息机制,有助于正规融资资源流向能够带来良好社会效益的项目中,从而为企业 ESG 提供更多的外部资
````

### 42. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: table
- Page: 7
- Distance: strict_cache_score:11.138
- Section role: estimation
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.341
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.349
- Document family tertiary: case_study
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.349
- Paper shape tertiary: case_study
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.138
- Document structure tags: ["case_study", "data", "model", "related_work", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "estimation_strategy", "empirical_finding", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "write_identification", "draft_intro"]
- Table role: descriptive_statistics
- Table spec family: did
- Table design role: descriptive
- Table style signature: did|descriptive|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1986-2035
- Citation span: 1986;2017;2018;2020;2024;2025;2035
- Topic: climate
- Topic tags: ["climate", "corporate", "innovation", "异质性", "适应"]
- Attachment: CGXJE5SG
- Parent attachment: 
- Record ID: a010d82b2dc1-table-00024
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CGXJE5SG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CGXJE5SG/邹梦琪 et al. 2026 - 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验.pdf

Context window preview:

````text
[body:a010d82b2dc1-body-00010 p.8 other] ## （三）识别假定检验

## 1. 匹配可靠性验证

首先，本文对基准回归的匹配样本进行平衡性检验，满足平衡性假设。其次，为保证匹配结果稳健，本文还采用核匹配、近邻匹配、局部线性匹配方法进行匹配后重新估计。回归结果如表5所示，更换匹配方法后，City系数仍显著为正，说明基准回归匹配结果稳健③。

## 2. 平行趋势检验

为验证基准回归是否符合平行趋势，借鉴 Amore 和 Minichilli（2018）构建动态双重差分模型（2）进行检验。 $Before_{id}$ 表示试点区域内企业 i 在试点政策颁布以前的第 d 年，Current 为政策颁布当期， $After_{ik}$ 则为试点区域内企业 i 在试点政策颁布以后的第 k 年。本文以试点政策颁布前 1 年作为比较基期④。如图 2 所示， $Before_{6}$ 至 $Before_{2}$ 的系数均不显著，说明试点前实验组与对照组无明显差异，符合平行趋势假设；Current、 $After_{1}$ 的系数不显著，而 $After_{
````

````text
Title: 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验
Channel: table
Page: 7
Section role: estimation
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: did
Table design role: descriptive
Table caption: 表3 描述性统计
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: ——基于气候适应型城市建设的准自然实验* > （二）基准回归结果

Empirical/table context:
[body:a010d82b2dc1-body-00010 p.8 other] ## （三）识别假定检验

## 1. 匹配可靠性验证

首先，本文对基准回归的匹配样本进行平衡性检验，满足平衡性假设。其次，为保证匹配结果稳健，本文还采用核匹配、近邻匹配、局部线性匹配方法进行匹配后重新估计。回归结果如表5所示，更换匹配方法后，City系数仍显著为正，说明基准回归匹配结果稳健③。

## 2. 平行趋势检验

为验证基准回归是否符合平行趋势，借鉴 Amore 和 Minichilli（2018）构建动态双重差分模型（2）进行检验。 $Before_{id
````

### 43. “由外及内”:企业ESG表现风险抵御效应的动态演进逻辑

- Channel: table
- Page: 5
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.439
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.424
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.424
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.273
- Document structure tags: ["data", "model", "results", "estimation", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "commentary", "theory_article"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: theory_argument
- Content role tags: ["agenda_setting", "theory_argument", "hypothesis_development", "model_setup", "proof_derivation"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: descriptive_statistics
- Table spec family: logit_probit
- Table design role: descriptive
- Table style signature: logit_probit|descriptive|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: logit_probit
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "model_contribution", "formalization_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1958-2023
- Citation span: 1958;1988;2015;2018;2020;2021;2023
- Topic: esg
- Topic tags: ["esg", "risk", "performance", "systemic", "idiosyncratic"]
- Attachment: U4FJTXWD
- Parent attachment: 
- Record ID: aba63d18e12c-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U4FJTXWD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U4FJTXWD/杨有德 et al. 2023 - “由外及内”企业ESG表现风险抵御效应的动态演进逻辑.pdf

Context window preview:

````text
[body:aba63d18e12c-body-00010 p.6 other] Model 3 与 Model 4 分别为滞后一期与滞后两期 ESG 表现与企业风险的关系检验。在 ESG 表现与系统性风险的回归模型中，滞后一期与滞后两期的回归系数分别为 0.002、-0.002，均未通过显著性检验，即滞后一期与滞后两期的企业 ESG 表现与系统性风险并不存在显著的相关关系；而在 ESG 表现对特质性风险的回归模型中，滞后一期与滞后两期的回归系数分别为 -0.030、-0.032，且均通过了 1% 水平的显著性检验，即滞后一期与滞后两期的企业 ESG 表现能够显著抑制特质性风险。因此，从长期来看，ESG 表现对企业系统性风险的影响逐渐由最初的显著负相关变为不相关，而对企业特质性风险的影响逐渐由最初的不相关变为显著负相关，假设 H2a、H2b 得到验证。由此可见，在不考虑持续性投入的情况下，企业与利益相关者以互惠原则建立的社会交换关系会因时间的推移逐渐终止，而且随着新市场信息的不断涌入，信号传递效应也会逐渐消失，导致企业 ESG 表现难以对系统性风险冲击产生持续的抑制效应。但是在经过一段
````

````text
Title: “由外及内”:企业ESG表现风险抵御效应的动态演进逻辑
Channel: table
Page: 5
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: logit_probit
Table design role: descriptive
Table caption: 表1 变量名称及测量方式
Model family: logit_probit
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: “由外及内”：企业 ESG 表现风险抵御效应的动态演进逻辑* > （一）描述性统计

Empirical/table context:
[body:aba63d18e12c-body-00010 p.6 other] Model 3 与 Model 4 分别为滞后一期与滞后两期 ESG 表现与企业风险的关系检验。在 ESG 表现与系统性风险的回归模型中，滞后一期与滞后两期的回归系数分别为 0.002、-0.002，均未通过显著性检验，即滞后一期与滞后两期的企业 ESG 表现与系统性风险并不存在显著的相关关系；而在 ESG 表现对特质性风险的回归模型中，滞后一期与滞后两期的回归系数分别为 -0.030
````

### 44. 产业链协同视角下公共数据开放与制造业污染减排

- Channel: table
- Page: 12
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.368
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.327
- Document family tertiary: case_study
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.327
- Paper shape tertiary: case_study
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.399
- Document structure tags: ["data", "case_study", "abstract", "background", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "commentary", "method_article"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "proof_derivation"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 6", "表6"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "policy_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "formalization_contribution", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2021-2025
- Citation span: 2021;2022;2023;2024;2025
- Topic: 公共数据
- Topic tags: ["公共数据", "开放", "污染", "异质性", "reduction"]
- Attachment: DFP6W8ER
- Parent attachment: 
- Record ID: de93451eb35e-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DFP6W8ER/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DFP6W8ER/陈诗一 et al. 2025 - 产业链协同视角下公共数据开放与制造业污染减排.pdf

Context window preview:

````text
[body:de93451eb35e-body-00013 p.9 mechanism] 不同的企业规模可能对企业的污染减排效果产生影响。一方面，小型企业在环境管理上具有较高的灵活性，能够更快适应环境变化，从而提升环境绩效。另一方面，小企业在响应政策方面也表现出更高的敏感性，能够更有效地利用公共数据开放带来的政策优势。基于此，本文使用企业总资产的自然对数值来衡量企业规模，以企业规模的中位数为划分依据，将企业分为大规模和小规模两组进行分析,回归结果如表6列(1)和列(2)所示。由回归结果可知,在规模较大的企业中,公共数据开放对企业二氧化硫排放强度的降低效果并不显著,而对于规模较小的企业,公共数据开放则显著降低了污染排放强度。这表明,公共数据开放对制造业企业污染减排的助推作用具有明显的企业规模异质性,小型企业可能更易于采纳公共数据开放带来的信息和资源,从而在减排方面取得更好的成绩。

[body:de93451eb35e-body-00012 p.9 mechanism] ## (二)公共数据开放促进制造业污染减排的纵向传导机制

为深入探究公共数据开放促进上下游企业污染减排的纵向传导机制
````

````text
Title: 产业链协同视角下公共数据开放与制造业污染减排
Channel: table
Page: 12
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表 6 基于企业规模、污染密集度和 ESG 表现维度的异质性分析
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 产业链协同视角下公共数据开放与制造业污染减排* > (一)同群效应分析

Empirical/table context:
[body:de93451eb35e-body-00013 p.9 mechanism] 不同的企业规模可能对企业的污染减排效果产生影响。一方面，小型企业在环境管理上具有较高的灵活性，能够更快适应环境变化，从而提升环境绩效。另一方面，小企业在响应政策方面也表现出更高的敏感性，能够更有效地利用公共数据开放带来的政策优势。基于此，本文使用企业总资产的自然对数值来衡量企业规模，以企业规模的中位数为划分依据，将企业分为大规模和小规模两组进行分析,回归结果如表6列(1)和列(2)所示。由回归结果
````

### 45. 二代涉入影响家族企业ESG表现吗

- Channel: table
- Page: 8
- Distance: strict_cache_score:11.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.345
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.327
- Document family tertiary: case_study
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.327
- Paper shape tertiary: case_study
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.214
- Document structure tags: ["data", "case_study", "model", "related_work", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 会计研究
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: hypothesis_development
- Content role tags: ["theory_argument", "hypothesis_development", "model_setup", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "build_theory", "write_model"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 7", "表7"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: iv
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "model_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1979-2023
- Citation span: 1979;2017;2018;2019;2022;2023
- Topic: esg
- Topic tags: ["esg", "second", "generation", "涉入", "家族企业"]
- Attachment: FWRHRAKT
- Parent attachment: 
- Record ID: e16cad88f798-table-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FWRHRAKT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FWRHRAKT/吴梦云 et al. 2023 - 二代涉入影响家族企业ESG表现吗.pdf

Context window preview:

````text
[body:e16cad88f798-body-00010 p.8 mechanism] 同理，充裕的冗余资源可以帮助家族企业开发潜在的绿色市场，对 ESG 战略的执行具有正向影响。但是，过多的冗余资源会转化为企业的固定管理成本，从而阻碍 ESG 表现提升。借鉴于飞等（2019）的方法，本文设定冗余资源 = （非沉淀冗余 + 未吸收冗余）/2，其中非沉淀冗余资源用流动比率度量，未吸收冗余资源用所有者权益 / 总负债度量。为了检验冗余资源的“倒 U 型”调节作用，在回归模型中引入冗余资源的二阶调节项 $(Ry^{2} \times SFO)$ 来检验，结果如表 7 列（2）所示。结果表明，二代涉入对企业 ESG 表现的正向影响关系仍然在 1% 的水平上显著（t 值为 3.13），冗余资源的一阶调节交互项在 1% 的水平上显著为正（t 值为 2.66），冗余资源的二阶调节项在 1% 的水平上显著为负（t 值为 -3.36）。实证结果验证了冗余资源在二代涉入与企业 ESG 表现之间起倒 U 型作用，假设 H3 得到支持。

Inline formula LaTeX: $(Ry^{2} \ti
````

````text
Title: 二代涉入影响家族企业ESG表现吗
Channel: table
Page: 8
Section role: mechanism
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 7 作用机制检验：环境规制和冗余资源 注：*、**、*** 分别表示系数在 10%、5% 和 1% 的水平上显著，括号内为 t 值，下同。
Model family: iv_2sls
Identification family: iv
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 代涉入影响家族企业 ESG 表现吗* > (三) 机制分析

Empirical/table context:
[body:e16cad88f798-body-00010 p.8 mechanism] 同理，充裕的冗余资源可以帮助家族企业开发潜在的绿色市场，对 ESG 战略的执行具有正向影响。但是，过多的冗余资源会转化为企业的固定管理成本，从而阻碍 ESG 表现提升。借鉴于飞等（2019）的方法，本文设定冗余资源 = （非沉淀冗余 + 未吸收冗余）/2，其中非沉淀冗余资源用流动比率度量，未吸收冗余资源用所有者权益 / 总负债
````

### 46. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: table
- Page: 17
- Distance: strict_cache_score:10.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "method_procedure", "algorithm_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "theory_framing", "background_context"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "build_theory"]
- Table role: heterogeneity_analysis
- Table spec family: did
- Table design role: heterogeneity
- Table style signature: did|heterogeneity|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 9", "表9"]
- Context role: table_heterogeneity_context
- Table context role: table_heterogeneity_context
- Formula context role: none
- Empirical context role: heterogeneity
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "policy_variable", "moderator_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "research_perspective_contribution", "identification_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2017-2023
- Citation span: 2017;2023
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-table-00034
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

Context window preview:

````text
[body:319e7bd33d78-body-00020 p.17 other] 首先,本文以ESG评级分歧度作为信息质量的代理变量。 $^{①}$ 理论依据为,ESG评级的分歧直接反映了关于企业环境风险的信号模糊性,构成了典型的信息噪声,显著提高了投资者甄别企业真实风险暴露的信息处理成本,使市场难以在短期内形成有效共识,从而将导致气候风险的定价出现更明显的滞后。其次,以分析师覆盖度波动性作为信息供给稳定性的代理变量。 $^{②}$ 依据在于,分析师覆盖度是外部信息生产的关键稳定来源,其波动意味着信息供给的可预期性与连贯性遭到破坏。这种不稳定性阻碍了市场基于连续信息流构建并更新其估值模型,迫使投资者在每次冲击后都面临信息框架的重置成本,从而进一步放大由信息摩擦引致的定价延迟效应。表9的回归结果支持了上述理论预期。在ESG评级分歧度大或分析师覆盖波动性大的子样本中,气候物理风险对权益资本成本的提升效应均表现出统计上更显著、经济意义上更强的滞后一期特征。这表明,信息环境的优劣会系统性地调节信息摩擦渠道的传导效率。

Inline formula LaTeX: $^{①}$; $^{②}$
````

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: table
Page: 17
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: heterogeneity_analysis
Table specification family: did
Table design role: heterogeneity
Table caption: 表9 异质性分析:信息环境
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_heterogeneity_context
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > (一)资本市场定价与企业资产配置

Empirical/table context:
[body:319e7bd33d78-body-00020 p.17 other] 首先,本文以ESG评级分歧度作为信息质量的代理变量。 $^{①}$ 理论依据为,ESG评级的分歧直接反映了关于企业环境风险的信号模糊性,构成了典型的信息噪声,显著提高了投资者甄别企业真实风险暴露的信息处理成本,使市场难以在短期内形成有效共识,从而将导致气候风险的定价出现更明显的滞后。其次,以分析师覆盖度波动性作为信息供给稳定性的代理变量。 $^{②}$ 依据在于,分析师覆盖度是外部信息生产的关
````

### 47. 气候政策不确定性与中国企业升级困境

- Channel: table
- Page: 8
- Distance: strict_cache_score:10.638
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.33
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.347
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.347
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.19
- Document structure tags: ["case_study", "data", "abstract", "model", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: 财经研究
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
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: variable_definition
- Table spec family: ols_fe
- Table design role: variable_definition
- Table style signature: ols_fe|variable_definition|controls|fe|n|se|panel|latex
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
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2006-2023
- Citation span: 2006;2012;2014;2015;2016;2017;2018;2020;2021;2022;2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-table-00018
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

Context window preview:

````text
[body:6a2bbb2391dc-body-00012 p.9 case_study] ## 五、进一步分析

## (一)作用机制分析

上文研究表明，气候政策不确定性会造成企业升级困境，显著抑制企业全要素生产率提升，但尚未探讨两者之间的具体作用机制。在实物期权理论框架下，气候政策不确定性会影响企业各类投资选择的期权价值，从而影响企业的投资结构，最终影响企业全要素生产率。结合上文理论分析，本文主要从实体投资挤出、绿色创新挤出以及金融投资挤入三个方面来分析气候政策不确定性影响企业全要素生产率的机制。

参考江艇(2022)对于机制检验的建议, 本文基于实物期权理论框架, 考察了气候政策不确定性对企业投资选择的影响。基于 Richardson(2006)的投资效率模型, 本文测算了企业的实体投资不足指标, 当估计得到的残差小于零时, 企业存在投资不足(Underinv), 以此作为实体投资挤出效应的代理变量。参考刘金科和肖翊阳(2022)的做法, 本文采用当年的绿色专利申请情况来衡量企业的绿色创新(Ginno)。此外, 本文使用金融资产占比(Finratio)来衡量企业的金融化程度,
````

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: table
Page: 8
Section role: data
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财经研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: ols_fe
Table design role: variable_definition
Table caption: 续表 3 基准回归分析 注: 括号内为t值, $^{*}$ 、 $^{**}$ 和 $^{***}$ 分别表示在10%、5%和1%的水平上显著。下表同。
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
Section path: 气候政策不确定性与中国企业升级困境 > 工具变量法

Empirical/table context:
[body:6a2bbb2391dc-body-00012 p.9 case_study] ## 五、进一步分析

## (一)作用机制分析

上文研究表明，气候政策不确定性会造成企业升级困境，显著抑制企业全要素生产率提升，但尚未探讨两者之间的具体作用机制。在实物期权理论框架下，气候政策不确定性会影响企业各类投资选择的
````

### 48. 气候政策不确定性与中国企业升级困境

- Channel: table
- Page: 8
- Distance: strict_cache_score:10.638
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.33
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.347
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.347
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.19
- Document structure tags: ["case_study", "data", "abstract", "model", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.769
- Document genre tags: ["research_article", "policy_report"]
- Document language: zh
- Record language: zh
- Publication: 财经研究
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
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_measurement_index", "extract_data_sources"]
- Table role: variable_definition
- Table spec family: iv_2sls
- Table design role: variable_definition
- Table style signature: iv_2sls|variable_definition|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2006-2023
- Citation span: 2006;2012;2014;2015;2016;2017;2018;2020;2021;2022;2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-table-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

Context window preview:

````text
[body:6a2bbb2391dc-body-00012 p.9 case_study] ## 五、进一步分析

## (一)作用机制分析

上文研究表明，气候政策不确定性会造成企业升级困境，显著抑制企业全要素生产率提升，但尚未探讨两者之间的具体作用机制。在实物期权理论框架下，气候政策不确定性会影响企业各类投资选择的期权价值，从而影响企业的投资结构，最终影响企业全要素生产率。结合上文理论分析，本文主要从实体投资挤出、绿色创新挤出以及金融投资挤入三个方面来分析气候政策不确定性影响企业全要素生产率的机制。

参考江艇(2022)对于机制检验的建议, 本文基于实物期权理论框架, 考察了气候政策不确定性对企业投资选择的影响。基于 Richardson(2006)的投资效率模型, 本文测算了企业的实体投资不足指标, 当估计得到的残差小于零时, 企业存在投资不足(Underinv), 以此作为实体投资挤出效应的代理变量。参考刘金科和肖翊阳(2022)的做法, 本文采用当年的绿色专利申请情况来衡量企业的绿色创新(Ginno)。此外, 本文使用金融资产占比(Finratio)来衡量企业的金融化程度,
````

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: table
Page: 8
Section role: data
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财经研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: iv_2sls
Table design role: variable_definition
Table caption: 表 4 工具变量回归
Model family: iv_2sls
Identification family: iv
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
Section path: 气候政策不确定性与中国企业升级困境 > 工具变量法

Empirical/table context:
[body:6a2bbb2391dc-body-00012 p.9 case_study] ## 五、进一步分析

## (一)作用机制分析

上文研究表明，气候政策不确定性会造成企业升级困境，显著抑制企业全要素生产率提升，但尚未探讨两者之间的具体作用机制。在实物期权理论框架下，气候政策不确定性会影响企业各类投资选择的期权价值，从而影响企业的投资结构，最终影响企业全要素生产率。结合上文理论分析，本文主要从实体投资挤出、绿色创新挤出以及金融投资挤入三个方面来分析气候政策不确定性影响企业全
````

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.
