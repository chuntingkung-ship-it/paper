# MinerU Evidence Pack

- Query: 气候风险 极端天气 自然灾害 保险 金融 研究背景 文献述评 理论分析 研究假设 研究设计 基准回归 稳健性检验 异质性分析 机制检验 结论 政策含义
- Generated: 2026-08-21T12:47:54
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: section_or_chapter_pack
- Total hits: 96
- Unique sources: 65
- Unique titles: 65
- Unique journals: 16
- Source diversity: 0.677
- High-authority source share: 1.0
- Year range: 2023-2099
- Recent 5y share: 0.854
- Recent 10y share: 0.854
- Top-5 source share: 0.24
- Channel counts: body=96
- Document languages: zh=96
- Record languages: zh=96
- Authority tiers: zh_core=96
- Source use roles: zh_style_anchor=96
- Citation support types: citation_cluster=66, measurement_precedent=14, method_precedent=7, literature_stream=5, data_source=4
- Translated secondary text hits: 0
- Full-paper gate failures: reference_channel_missing
- Draft gate: DRAFT_BLOCKED
- Required readiness: section_or_chapter_pack
- Allowed use: section, chapter, or close-literature baseline
- Required next step: expand reference and body retrieval before full-paper writing
- Warnings: same_sources_repeat_too_often, reference_channel_missing

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: reference-channel evidence is missing, so citation lineage is not auditable; retrieval repeats the same sources too often
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 2
- Distance: strict_cache_score:18.138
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

### 2. 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究

- Channel: body
- Page: 9
- Distance: strict_cache_score:16.138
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

### 3. 逆风前行：台风灾害与银行风险行为

- Channel: body
- Page: 3
- Distance: strict_cache_score:14.638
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

### 4. 气候冲击与企业违约风险：基于物理风险的视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:14.138
- Section role: intro
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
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
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "literature_gap", "theory_argument", "hypothesis_development"]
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
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "mechanism_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1998-2025
- Citation span: 1998;2007;2014;2017;2019;2020;2021;2023;2024;2025
- Topic: risk
- Topic tags: ["risk", "climate", "corporate", "default", "风险"]
- Attachment: 5CKYBAVX
- Parent attachment: 
- Record ID: d4e1e03d1c9f-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5CKYBAVX/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5CKYBAVX/王文蔚 et al. 2025 - 气候冲击与企业违约风险：基于物理风险的视角.pdf

````text
Title: 气候冲击与企业违约风险：基于物理风险的视角
Channel: body
Page: 1
Section role: intro
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: abstract_digest
Evidence role: research_motivation
Agent use: draft_intro
Identification family: observational
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候冲击与企业违约风险：基于物理风险的视角 > 引言

# 气候冲击与企业违约风险：基于物理风险的视角

王文蔚*

内容提要 本文从理论层面上分析了气候物理冲击对于企业违约风险的影响和作用机制，认为其主要通过阻碍经营发展能力和资产价值无序重估提升企业的违约风险。在此基础上，利用2007-2019年A股上市公司的数据，本文检验了气候物理冲击对企业违约风险的影响，结果发现：气候物理冲击显著提升了企业的违约风险，与理论分析相一致，机制检验发现气候物理冲击通过影响企业的生产经营和资本市场估值两个渠道提升了企业违约风险。随着企业成本转嫁能力以及信息披露质量的提高，气候物理冲击对于企业信用风险的影响会被削弱。同时气候物理风险在转型风险较大和绿色发展能力较弱的企业中更为严峻。随着气候物理冲击提升企业的违约风险，企业的风险承担意愿受到显著的抑制，融资约束提升。企业违约风险的提升也是气候物理冲击提升银行风险的传导渠道。

关键词 物理风险 违约风险 文本分析 企业经营 价值无序重估

DOI:10.19985/j.cnki.cassjwe.2025.03.003

## 一 引言

随着全球气候变化不断加剧，极端的气候灾害事件愈加频发多发。气候灾害给实体经济的生产秩序和金融市场的稳定运行造成负面干扰。据应急管理部统计，中国2023年各类自然灾害共造成直接经济损失3454.5亿元。极端气候事件也对金融市场运行造成负面冲击，以2021年郑州特大暴雨为例，其造成的洪灾给当地上市公司的股票市场表现带来了影响,郑州煤电在洪灾发生后的七天内下跌了13.25%(李博阳等,2024)。企业是国民经济的细胞,其生产经营
````

### 5. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:13.138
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

### 6. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:12.638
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
- Distance: strict_cache_score:11.638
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

### 8. 企业数字化与ESG履责

- Channel: body
- Page: 8
- Distance: strict_cache_score:11.638
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: data
- Section role tags: ["mechanism", "data", "case_study", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.36
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.4
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.4
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.203
- Document structure tags: ["data", "model", "results", "abstract", "case_study"]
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
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "theory_argument", "hypothesis_development", "method_procedure"]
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
- Identification family: panel
- Variable role: mediator_variable
- Variable role tags: ["mediator_variable", "measurement_variable", "index_component", "robustness_measure"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2013-2023
- Citation span: 2013;2016;2020;2021;2022;2023
- Topic: esg
- Topic tags: ["esg", "enterprise", "履责", "climate", "digitalization"]
- Attachment: I2I7WF4B
- Parent attachment: 
- Record ID: 8a9e129d1898-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I2I7WF4B/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I2I7WF4B/李志军 et al. 2024 - 企业数字化与ESG履责.pdf

Inline formula LaTeX preview:

````latex
$20\%$
````

````text
Title: 企业数字化与ESG履责
Channel: body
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
Chinese policy discourse: true
Content role: research_question
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: panel
Variable role: mediator_variable
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 企业数字化与 ESG 履责* > （一）企业数字化对 ESG 履责的作用机制分析

（2）Heckman 两阶段法。企业数字化文本信息披露可能有选择性。本文采用 Heckman 两阶段法来缓解样本的自选择问题，第一阶段采用可能影响企业数字化（Digital1/

Digital2）的 Probit 模型，以此估计两个数字化变量所对应的逆米尔斯比率（IMR1/IMR2）。第二阶段将 IMR1/IMR2 加入主模型（1）中进行检验，相应的检验结果报告在表 4 的列（5）-（6），LnDT/PerDT 的回归系数显著为正，亦支持本文主要结论。

## 2. 替代变量检验

（1）企业数字化的替代变量。一是借鉴祁怀锦等（2020）、张永珅等（2021）研究，采用无形资产明细项目中与数字化相关的无形资产总额除以总资产，以此衡量企业数字化程度（Digintan）。表5的Panel A中列（1）报告了相应的结果，Digintan的回归系数显著为正，亦支持本文结论。

二是采用研发投入明细项目中与数字化相关的研发投入总额占总资产的比例（Dig
````

### 9. 碳交易管控的债券定价效应——来自中国碳排放权交易试点的经验证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:11.138
- Section role: model
- Section role primary: background
- Section role secondary: assumptions
- Section role tags: ["background", "assumptions", "model", "data"]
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "background_context", "model_setup", "theoretical_assumption"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "draft_intro", "write_model", "write_theory_assumptions"]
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
- Model family: experiment
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2013-2024
- Citation span: 2013;2014;2016;2020;2021;2022;2023;2024
- Topic: carbon
- Topic tags: ["carbon", "管控", "排放", "交易", "market"]
- Attachment: IZV89FIS
- Parent attachment: 
- Record ID: 5dbbeab4c7fb-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IZV89FIS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IZV89FIS/温慧愉 et al. 2025 - 碳交易管控的债券定价效应——来自中国碳排放权交易试点的经验证据.pdf

````text
Title: 碳交易管控的债券定价效应——来自中国碳排放权交易试点的经验证据
Channel: body
Page: 3
Section role: model
Section role primary: background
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
Content role: agenda_setting
Evidence role: data_source
Agent use: write_methods
Model family: experiment
Identification family: observational
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: ——来自中国碳排放权交易试点的经验证据 > (二)模型设定与变量定义

本文剩余部分结构安排如下:第二部分介绍研究背景,展开理论分析;第三部分阐述研究设计;第四部分进行实证分析和解读;第五部分总结研究发现并提出政策建议。

## 二、研究背景与理论分析

## (一)研究背景

充分发挥市场在温室气体排放资源配置中的决定性作用，建立将排放权利转化为生产要素的有效市场型环境规制，将碳排放负外部性内部化，引导经济主体主动减排降碳，是以较低成本实现碳治理和经济发展转型升级的必由之路。中国碳排放权交易经过了地方碳市场先行先试的渐进式分层交易实践探索。2013年，北京、天津、上海、广东、深圳五省市碳排放权交易试点正式启动；2014年，重庆和湖北的碳排放权交易市场随后启动；2016年，福建被纳入试点。在“八省市”试点宝贵实践经验的积累基础上，全国碳市场2021年在发电行业启动交易，并逐步探索市场扩容。在生态补偿资源制度逐步建立和完善的背景下，检验中国“八省市”碳排放权交易试点政策效应，有助于深刻理解碳要素影响金融市场定价和经济主体行为的内在机理，为未来交易规模、交易主体范围日益扩大的碳排放权交易市场建设提供政策启示。从实证设计来看，“八省市”碳交易试点阶段的区域市场分割为检验碳交易管控的债券定价效应及其经济机制提
````

### 10. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: body
- Page: 10
- Distance: strict_cache_score:10.638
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

### 11. 估值修复还是信息混淆?——基于多方ESG评级与股票错误定价的研究

- Channel: body
- Page: 10
- Distance: strict_cache_score:10.638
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

### 12. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 5
- Distance: strict_cache_score:10.638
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

### 13. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:10.638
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

### 14. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 4
- Distance: strict_cache_score:10.638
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

### 15. 低价发行与债券市场高质量发展——基于簿记建档新规的研究

- Channel: body
- Page: 5
- Distance: strict_cache_score:10.638
- Section role: theory
- Section role primary: model
- Section role secondary: theory
- Section role tags: ["model", "theory", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.338
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.335
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.335
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.162
- Document structure tags: ["data", "model", "abstract", "case_study", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.786
- Document genre tags: ["research_article", "data_note"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: theory_argument
- Content role tags: ["agenda_setting", "theory_argument", "hypothesis_development", "data_description", "measurement_validation"]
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
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1982-2023
- Citation span: 1982;1985;1987;1995;2004;2018;2022;2023
- Topic: market
- Topic tags: ["market", "建档", "labor", "簿记", "新规"]
- Attachment: EWF8L9G7
- Parent attachment: 
- Record ID: 7ea60ee2cd50-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/EWF8L9G7/rag_pack
- Zotero file: /Users/klause/Zotero/storage/EWF8L9G7/邓 et al. 2025 - 低价发行与债券市场高质量发展——基于簿记建档新规的研究.pdf

Inline formula LaTeX preview:

````latex
$^{④}$
````

````text
Title: 低价发行与债券市场高质量发展——基于簿记建档新规的研究
Channel: body
Page: 5
Section role: theory
Section role primary: model
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理世界
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: model_derivation
Agent use: write_model
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_data_description_context
Formula context role: formula_theory_derivation_context
Empirical context role: data_description
Section path: 低价发行与债券市场 高质量发展* ——基于簿记建档新规的研究 > (三)理论分析与研究假设

第一，在债券发行的承销商询价和簿记建档利率区间确定环节，簿记建档新规有助于引导更多的投资者参与询价，促进价格发现功能。现有研究指出，承销商的信息优势在债券发行过程中发挥重要的作用，表现为“价格发现效应”与“操纵效应”。信息有效假说(纳拉亚南等，2004；何志刚等，2018)认为，承销商良好的询价行为和市场参与行为能有效减少债券发行中的信息不对称，提升价格发现效率，减少定价偏差。相反，信息操纵假说(丁等，2022；林晚发等，2023)指出，承销商可能利用其信息优势，通过返费、自购等手段人为压低发行利率以迎合发行主体需求，这加剧了债券的低价发行问题。根据市场微观结构理论(凯尔，1985；奥哈拉，1995)，投资者广泛参与询价有助于提高市场定价效率，改善价格发现功能。具体而言，簿记建档新规要求簿记管理人应积极开展询价，并要求询价对象须覆盖银行间债券市场主要投资者类型，且询价对象应积极配合簿记管理人询价，本着客观独立的原则提供公允报价。因此，簿记建档新规规范了承销商的询价行为，促使其扩大询价范围，并覆盖更多类型的投资者，从而提高市场的透明度和投资者参与询价的积极性。理论上，投资者数量增加会增强市场的价格发现功能，进而
````

### 16. 企业数字化与ESG履责

- Channel: body
- Page: 14
- Distance: strict_cache_score:10.638
- Section role: references
- Section role primary: other
- Section role secondary: implications
- Section role tags: ["other", "implications", "conclusion", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.36
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.4
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.4
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.203
- Document structure tags: ["data", "model", "results", "abstract", "case_study"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "policy_implication", "conclusion_takeaway", "reference_entry"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_policy_implications", "write_conclusion", "trace_references"]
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
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "non_academic_expression_risk"]
- Paragraph function: contribution_statement
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2011-2024
- Citation span: 2011;2013;2016;2020;2021;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "enterprise", "履责", "climate", "digitalization"]
- Attachment: I2I7WF4B
- Parent attachment: 
- Record ID: 8a9e129d1898-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I2I7WF4B/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I2I7WF4B/李志军 et al. 2024 - 企业数字化与ESG履责.pdf

````text
Title: 企业数字化与ESG履责
Channel: body
Page: 14
Section role: references
Section role primary: other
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
Content role: citation_anchor
Evidence role: data_source
Agent use: write_methods
Identification family: observational
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: contribution_statement
Logic progression: moderate
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 企业数字化与 ESG 履责* > 主要参考文献

表 10 报告了企业数字化对 ESG 履责的溢出效应结果。列（1）-（2）为同行业企业数字化的检验结果，LnDT/PerDT 回归系数显著为正，这表明企业自身数字化促进了 ESG 履责；更为重要的是，LnDT_ind/PerDT_ind 的回归系数显著为正，说明在控制企业自身数字化效应后，同行其他企业的数字化会积极影响 ESG 履责。列（3）-（4）为同地区企业数字化的检验结果，LnDT_prov/PerDT_prov 的回归系数显著为正，说明企业数字化在同地区层面对 ESG 履责也呈现溢出效用。

综上溢出效用分析，数字化转型对同行业或同地区可比企业的 ESG 履责产生正的外部性影响，具有显著的溢出效应。这从数字化的溢出作用层面支持了本文主要结论。

## 六、结论与启示

“双碳”战略进程的新背景下，构建数字经济与ESG相融合的绿色治理机制对经济社会可持续发展和培育新质生产力具有重要意义。本文基于ESG的理论框架，以2011-2021年中国A股上市公司为样本，考察企业数字化对ESG履责的影响及作用机制。研究表明：（1）企业数字化会积极赋能ESG履责。（2）对影响机制检验发现，企业数字化通过改善绿色创新能力、社会责任契约履行和公司治理效能，进而有效促进ESG高质量履责。（3）进一步纳入微观企业气候风险、中观碳
````

### 17. 金融不确定性冲击、生产—融资网络关联与企业产出

- Channel: body
- Page: 11
- Distance: strict_cache_score:10.638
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

### 18. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: body
- Page: 2
- Distance: strict_cache_score:10.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.284
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.261
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.261
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.239
- Document structure tags: ["data", "mechanism", "theory", "model", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 世界经济研究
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
- Evidence role tags: ["data_source", "data_variable_definition", "literature_synthesis", "review_synthesis", "survey_taxonomy"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_literature_review", "map_literature_taxonomy", "trace_references"]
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
- Identification family: observational
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "sample_only_contribution_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2014-2024
- Citation span: 2014;2017;2021;2022;2023;2024
- Topic: 产业链
- Topic tags: ["产业链", "风险", "新能源", "联动", "气候"]
- Attachment: FW34FVGY
- Parent attachment: 
- Record ID: 15831f776330-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FW34FVGY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FW34FVGY/张骏 et al. 2024 - 气候风险会加剧中国新能源产业链风险联动吗.pdf

````text
Title: 气候风险会加剧中国新能源产业链风险联动吗?
Channel: body
Page: 2
Section role: related_work
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: data_source
Agent use: write_methods
Model family: index_measurement
Identification family: observational
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 气候风险会加剧中国新能源产业链风险联动吗？* > 文献综述

## 二、文献综述

气候变化和能源问题日益突出，众多学者围绕气候风险的经济后果展开了颇为深入的研究。当前研究普遍认为，气候风险已成为宏观经济和金融体系不可忽视的重要因素，其不仅涵盖了极端天气事件、自然灾害等物理风险，还包括社会向可持续发展转型过程中因政策调整、技术革新等带来的转型风险。这些风险通过影响企业生产经营、资产价值及市场情绪，直接或间接地传导至宏观经济与金融体系（杨子晖等，2024；陈东晖等，2024）。气候风险对宏观经济的影响主要体现在两个方面：一是直接影响农业生产，导致粮食减产和价格波动（刘东等，2024）；二是通过影响能源供应和基础设施建设，进而影响整个经济体系的运行（Ahmad等，2023）。例如：洪涝、干旱等极端天气事件可能破坏农业基础设施，导致农作物受灾减产；气候变化还可能引发能源危机，影响能源供应的稳定性。这些都会对宏观经济造成冲击，增加经济波动性和不确定性。金融体系作为现代经济的核心，其稳定性对经济发展至关重要。然而，气候风险对金融体系的影响也日益显著（Banerjee等，2024）。首先，气候变化可能引发自然灾
````

### 19. “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿

- Channel: body
- Page: 8
- Distance: strict_cache_score:10.138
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
- Chinese policy discourse: False
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "research_gap"]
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
- Identification family: machine_learning_prediction
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "mechanism_variable", "measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1988-2024
- Citation span: 1988;2013;2015;2020;2021;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "漂绿", "environmental", "risk", "perception"]
- Attachment: 3TAH6FG8
- Parent attachment: 
- Record ID: 4398c7b75ebd-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3TAH6FG8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3TAH6FG8/龙 et al. 2025 - “推波助澜”抑或“激浊扬清”投资者环境风险感知与企业ESG漂绿.pdf

Inline formula LaTeX preview:

````latex
$Q\_ ratio$; $D\_ IERP$; $\widehat{M}$
````

````text
Title: “推波助澜”抑或“激浊扬清”:投资者环境风险感知与企业ESG漂绿
Channel: body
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
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: machine_learning_prediction
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: “推波助澜”抑或“激浊扬清”：投资者环境风险感知与企业 ESG 漂绿* > 媒体关注

## 2. 其他稳健性检验

第一，调整样本范围。首先，剔除2015年（股灾）和2020年（新冠疫情）样本后重新回归。其次，剔除上市年龄不足三年的样本后重新回归。再次，分别针对互动易与e互动两个平台数据进行检验。最后，剔除2013年之前的样本（缺少e互动平台数据）后重新回归。第二，替换解释变量。首先，参考赵杨等（2023）的研究，使用投资者环境风险相关提问数量占总提问数量的比例（ $Q\_ ratio$ ）测度投资者环境风险感知。其次，构建投资者环境风险感知虚拟变量（ $D\_ IERP$ ）。企业当年在互动平台收到投资者有关环境风险提问时 $D\_ IERP$ 设置为1，否则为0。第三，替换被解释变量与更换回归模型。首先，将企业环境维度（E）的彭博信息披露得分与华证评分纳入模型（1），重新计算企业ESG漂绿得分（Greenwash_E）。其次
````

### 20. 排污许可监管、绿色金融创新与企业信贷融资

- Channel: body
- Page: 3
- Distance: strict_cache_score:10.138
- Section role: intro
- Section role primary: intro
- Section role secondary: background
- Section role tags: ["intro", "background", "theory", "model"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "measurement_design", "data_description"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "background_context", "theory_framing", "model_setup"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_model", "explain_formula"]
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
- Variable role: policy_variable
- Variable role tags: ["policy_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1985-2025
- Citation span: 1985;1988;2000;2007;2008;2012;2015;2016;2018;2019;2020;2022
- Topic: 排污
- Topic tags: ["排污", "许可", "企业", "高污染", "绿色"]
- Attachment: XELCV4W8
- Parent attachment: 
- Record ID: 50a702e1ffba-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/XELCV4W8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/XELCV4W8/俞中 et al. 2025 - 排污许可监管、绿色金融创新与企业信贷融资.pdf

````text
Title: 排污许可监管、绿色金融创新与企业信贷融资
Channel: body
Page: 3
Section role: intro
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
Content role: agenda_setting
Evidence role: research_motivation
Agent use: draft_intro
Identification family: observational
Variable role: policy_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 排污许可监管、绿色金融创新 与企业信贷融资 > 引言

与已有研究相比,本文的边际贡献主要表现在以下三个方面:

一是以企业是否申领到排污许可证作为外生政策冲击，考察了实施排污许可政策对企业信贷融资的影响，丰富了环境规制对企业信贷融资影响的相关研究。关于污染企业信贷融资的研究，现有文献主要集中于检验《关于落实环保政策法规防范信贷风险的意见(2007)》和《绿色信贷指引(2012)》政策对高污染企业信贷融资的“约束效应”（苏冬蔚和连莉莉，2018；郭俊杰和方颖，2022；郭俊杰和方颖，2023），少数文献关注“十一五”减排政策、设立环保法庭、环保“费改税”政策对污染企业信贷融资的抑制作用（杨冕等，2022；Wu et al., 2023；祝树金和陈贺，2024），却鲜有文献关注排污许可政策区别于其他环境规制的独特之处，即其兼具绿色治理转型和环境信息披露两大特性。此外，既有文献大多探究环境规制和金融发展如何促使生产要素和金融资源向绿色企业倾斜（丁杰等，2022；熊灵等，2023），而关于如何为污染企业提供绿色低碳转型必要的资金支持，现有研究未能做出很好的回答。本文证实了，排污许可政策有助于缓解污染企业信贷融资约束，该结论不仅为排污许可政策驱动企业绿色转型提供了新的微观证据，还为探索转型金融在中国的实践提供了重要参考。

二是从地方政府排污许可监管和商业银行绿色金融创新两个渠道，探究了排污许可政策对污染企业信贷融资的影响机制。既有文献主要关注地方政府环境监管、银行金融科技
````

### 21. ESG建设与企业共同富裕

- Channel: body
- Page: 13
- Distance: strict_cache_score:10.138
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

### 22. 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:9.638
- Section role: other
- Section role primary: other
- Section role secondary: mechanism
- Section role tags: ["other", "mechanism", "data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.383
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.455
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.455
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.188
- Document structure tags: ["mechanism", "abstract", "model", "results", "background"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: data_variable_definition
- Evidence role primary: data_variable_definition
- Evidence role secondary: formula_interpretation
- Evidence role tags: ["data_variable_definition", "formula_interpretation", "data_source", "conceptual_framework", "empirical_finding"]
- Agent use: write_variable_definition
- Agent use primary: write_variable_definition
- Agent use secondary: build_measurement_index
- Agent use tags: ["write_variable_definition", "build_measurement_index", "write_methods", "extract_data_sources", "write_mechanism"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_variable_definition_context
- Table context role: table_data_description_context
- Formula context role: formula_variable_definition_context
- Empirical context role: data_description
- Model family: experiment
- Identification family: matching_psm
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2011-2024
- Citation span: 2011;2012;2013;2014;2016;2020;2021;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "排放", "交易", "carbon", "sustainable"]
- Attachment: 4MWGZJ4S
- Parent attachment: 
- Record ID: 20a843308db9-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4MWGZJ4S/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4MWGZJ4S/温慧愉 et al. 2024 - 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据.pdf

Inline formula LaTeX preview:

````latex
$100\%$
````

````text
Title: 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据
Channel: body
Page: 3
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
Content role: agenda_setting
Evidence role: data_variable_definition
Agent use: write_variable_definition
Model family: experiment
Identification family: matching_psm
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_variable_definition_context
Table context role: table_data_description_context
Formula context role: formula_variable_definition_context
Empirical context role: data_description
Section path: 碳市场激励下的企业 ESG 表现 ——来自中国碳排放权交易试点的经验证据 > （一）中国碳排放权交易试点实践

本文剩余部分结构安排如下: 第二部分介绍制度背景并提出研究假设, 第三部分展示研究设计, 第四部分进行实证分析, 第五部分展开进一步分析, 第六部分进行稳健性检验, 第七部分总结全文。

## 二、制度背景与理论分析

## （一）中国碳排放权交易试点实践

党的十八届三中全会明确指出要“实行资源有偿使用制度和生态补偿制度”。在中国低碳进程中，碳排放权交易市场试点逐步推进：2011年10月，国家发展改革委颁布《关于开展碳排放权交易试点工作的通知》，推动探索碳排放权交易市场机制。2013年，深圳、上海、北京、广东、天津五省市碳排放权交易试点正式启动；2014年，湖北和重庆碳排放权交易试点启动；2016年，福建碳排放权交易试点启动；经过“八省市”试点宝贵实践经验的积累，2021年全国碳市场在发电行业启动上线交易。尽管
````

### 23. 绿色金融能否促进经济“脱虚向实”——基于绿色金融改革创新试验区的经验证据

- Channel: body
- Page: 7
- Distance: strict_cache_score:9.638
- Section role: robustness
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results", "other", "robustness", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.371
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.387
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.387
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.16
- Document structure tags: ["mechanism", "abstract", "background", "estimation", "model"]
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
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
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
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "control_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2000-2024
- Citation span: 2000;2012;2013;2018;2023;2024
- Topic: 脱虚向实
- Topic tags: ["脱虚向实", "real", "绿色", "structural", "economy"]
- Attachment: R75QDTFA
- Parent attachment: 
- Record ID: 8462800d00df-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/R75QDTFA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/R75QDTFA/王遥 et al. 2025 - 绿色金融能否促进经济“脱虚向实”——基于绿色金融改革创新试验区的经验证据.pdf

Inline formula LaTeX preview:

````latex
$Post \times List$; $P$; $10\%$
````

````text
Title: 绿色金融能否促进经济“脱虚向实”——基于绿色金融改革创新试验区的经验证据
Channel: body
Page: 7
Section role: robustness
Section role primary: estimation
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
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 绿色金融能否促进经济“脱虚向实” ——基于绿色金融改革创新试验区的经验证据 > 其他稳健性检验

本文还选取了其他可能影响企业“脱虚向实”程度的关键因素作为控制变量。参考孙莹等(2023)、彭俞超等(2018a)的研究，选取了企业资产规模(Size)、资产负债率(Lev)、成长能力(Growth)、总资产净利润率(ROA)、自由现金流(Cash)、上市年限(Age)以及管理层持股比例(Manager)等公司层面的控制变量。参考黄昊等(2023)的研究，选取了经济发展水平(InGDP)、财政缺口(Ficalgap)、财政支出规模(Pifts)、财政自主权(FisdeS)等城市层面控制变量 $^{2}$ 。此外，本文还控制了公司和年份固定效应，并将回归系数的标准误聚类到城市层面。

## 四、实证结果及分析

## (一) 基准回归结果

本文检验了绿色金融改革创新试验区政策对企业“脱虚向实”程度的影
````

### 24. 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角

- Channel: body
- Page: 5
- Distance: strict_cache_score:9.638
- Section role: theory
- Section role primary: model
- Section role secondary: theory
- Section role tags: ["model", "theory", "assumptions", "data", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.31
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.336
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.336
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: data
- Document structure confidence: 0.127
- Document structure tags: ["abstract", "data", "model", "related_work", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "tutorial", "review_article"]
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
- Content role tags: ["agenda_setting", "concept_definition", "hypothesis_development", "model_setup", "method_procedure"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "model_setup"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "write_variable_definition", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: table_variable_definition_context
- Formula context role: formula_theory_derivation_context
- Empirical context role: variable_definition
- Model family: iv_2sls
- Identification family: iv
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "instrumental_variable", "measurement_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2010-2023
- Citation span: 2010;2018;2021;2022;2023
- Topic: 绿色
- Topic tags: ["绿色", "green", "债券", "development", "credit"]
- Attachment: 9KWFG4UR
- Parent attachment: 
- Record ID: d76877c2c2d3-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9KWFG4UR/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9KWFG4UR/张小茜 et al. 2023 - 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角.pdf

Inline formula LaTeX preview:

````latex
$Spread_{it}$; $Bond_{i}$; $Firm_{j,t-1}$; $Macro_{c,t-1}$; $\alpha_{i}$; $\alpha_{j}$; $\alpha_{t}$; $PublicGoods_{1}$; $PublicGoods_{2}$
````

````text
Title: 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角
Channel: body
Page: 5
Section role: theory
Section role primary: model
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
Content role: agenda_setting
Evidence role: model_derivation
Agent use: write_model
Model family: iv_2sls
Identification family: iv
Variable role: control_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_variable_definition_context
Formula context role: formula_theory_derivation_context
Empirical context role: variable_definition
Section path: ——来自政府监管和环境治理的视角 > 理论分析与研究假设

企业可能通过对环境资源的消耗,增加污染排放,可能在一定程度上增加产出,但是污染物的持续累积会给整体经济产出带来负外部性。无管制的污染排放不仅不利于地区生态文明建设,也会破坏地区的经济发展,因此政府有动机进行环境治理,对重污染企业进行监管纠偏。在对环保投入较多,生态文明建设较好的地区,政府对环保更加重视,监管强度也更加强大。为缓解环境污染的负面影响,政府推出了众多环境治理政策,提高环境治理力度,严格监管也有助于改善企业的环境绩效(Chen et al., 2018; Xu and Kim, 2022)。政府加强绿色信贷监管后,未减排企业成本增加(Fan et al., 2021),挤出重污染企业信贷(Huang et al., 2023)。

重污染企业的债券市场相比非重污染企业的绿色债券市场存在一定劣势,投资者可能怀疑重污染企
````

### 25. 气温冲击、贸易网络与经济增长

- Channel: body
- Page: 10
- Distance: strict_cache_score:9.638
- Section role: other
- Section role primary: other
- Section role secondary: results
- Section role tags: ["other", "results", "case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.268
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.321
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: simulation
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.321
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: simulation
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: model
- Document structure confidence: 0.133
- Document structure tags: ["abstract", "model", "results", "framework", "case_study"]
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
- Chinese policy discourse: False
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: method_procedure
- Content role tags: ["hypothesis_development", "method_procedure", "measurement_design", "data_description", "variable_definition"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2024
- Citation span: 2009;2014;2015;2020;2022;2023;2024
- Topic: 气温
- Topic tags: ["气温", "冲击", "贸易", "网络", "溢出"]
- Attachment: 2A93XNY8
- Parent attachment: 
- Record ID: d9ce9cdce84f-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/2A93XNY8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/2A93XNY8/王群勇 et al. 2026 - 气温冲击、贸易网络与经济增长.pdf

Inline formula LaTeX preview:

````latex
$^{②}$
````

````text
Title: 气温冲击、贸易网络与经济增长
Channel: body
Page: 10
Section role: other
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: hypothesis_development
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: independent_variable
Design risk: variable_role_ambiguous
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气温冲击、贸易网络与经济增长* > (五)国家能源禀赋差异

图2(右)汇报了邻国气温冲击强度与经济增长的关系,其显示随着贸易邻国气温冲击强度增大,本国经济增长速度逐渐下降,且下降幅度较为稳定。这表明当一国发生气温冲击影响本国经济时,这一负面效应亦通过贸易网络向其贸易伙伴国溢出,对邻国经济增长带来负面影响,同时邻国气温冲击强度越大,对经济增长的负面溢出效应也越强,假说2得证。这表明,当一国发生气温冲击时,其产出减少,进而减少关键中间品出口,使得其邻国用于生产最终品的进口中间品投入减少,生产要素供给失衡,最终经济增长放缓。

根据联合国《2024年世界经济形势与展望》，美国、中国、英国、德国、法国和日本被视为世界主要经济体。本文将这6个国家受气温冲击的损失情况统计于表2，并按总效应大小排序。无论本国平均气温冲击强度还是平均直接效应，中国均在世界主要经济体中表现较优，且气温冲击的负面总效应最小。原因在于，中国在能源结构优化、绿色产业转型和生态文明制度建设方面成绩斐然，有效对冲了本国气温冲击带来的负面影
````

### 26. 产业链协同视角下公共数据开放与制造业污染减排

- Channel: body
- Page: 9
- Distance: strict_cache_score:9.638
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: data
- Section role tags: ["mechanism", "data", "case_study"]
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
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "hypothesis_development", "measurement_design"]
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
- Model family: index_measurement
- Identification family: matching_psm
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "control_variable", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "non_academic_expression_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2021-2025
- Citation span: 2021;2022;2023;2024;2025
- Topic: 公共数据
- Topic tags: ["公共数据", "开放", "污染", "异质性", "reduction"]
- Attachment: DFP6W8ER
- Parent attachment: 
- Record ID: de93451eb35e-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DFP6W8ER/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DFP6W8ER/陈诗一 et al. 2025 - 产业链协同视角下公共数据开放与制造业污染减排.pdf

Inline formula LaTeX preview:

````latex
$\mathrm{VSI} = 1 - \mathrm{VAS}$; $(88.46\mathrm{km})$; $88.46\mathrm{km}$
````

````text
Title: 产业链协同视角下公共数据开放与制造业污染减排
Channel: body
Page: 9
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
Evidence role: model_specification
Agent use: design_regression_model
Model family: index_measurement
Identification family: matching_psm
Variable role: independent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 产业链协同视角下公共数据开放与制造业污染减排* > (三)产业链协同效应的机制检验

## (二)公共数据开放促进制造业污染减排的纵向传导机制

为深入探究公共数据开放促进上下游企业污染减排的纵向传导机制，本文将围绕资金配置效应和创新驱动效应两方面展开讨论。首先，从资金配置的角度来看，公共数据在产业链的自由流动有助于企业实现资金流和物流的透明化管理，缓解因信息不对称带来的“融资难”和“融资贵”问题，帮助制造业企业实现资金减排。因此，本文参考韩宝山和李夏(2022)的做法，采用SA指数来衡量企业的融资约束，SA指数越小，企业的融资能力越高。由表3列(1)和列(3)可知，公共数据开放通过提供更开放、透明的市场环境，可以显著缓解企业面临的融资约束。这一结果验证了假说2，即焦点企业受惠于公共数据开放政策，能够降低上下游企业的融资约束，从而推动资金减排过程。其次，从创新驱动的角度来看，企业间的知识溢
````

### 27. 气候变化和金融稳定：一个理论分析框架

- Channel: body
- Page: 1
- Distance: strict_cache_score:9.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: conceptual
- Research paradigm primary: conceptual
- Research paradigm secondary: theory
- Research paradigm confidence: 0.279
- Document family: mixed
- Document family primary: theory
- Document family secondary: conceptual
- Document family confidence: 0.286
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: policy
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: conceptual
- Paper shape confidence: 0.286
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: policy
- Document structure: framework
- Document structure primary: framework
- Document structure secondary: model
- Document structure confidence: 0.2
- Document structure tags: ["framework", "model", "mechanism", "abstract", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: literature_gap
- Content role tags: ["abstract_digest", "literature_gap", "theory_argument", "empirical_result", "mechanism_explanation"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "theory_framing", "empirical_finding"]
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
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2017-2060
- Citation span: 2017;2018;2019;2020;2023;2030;2060
- Topic: 配额
- Topic tags: ["配额", "有偿", "金融", "政策", "稳定"]
- Attachment: CXZLESN3
- Parent attachment: 
- Record ID: 17697df130dc-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CXZLESN3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CXZLESN3/史永东 et al. 2025 - 气候变化和金融稳定：一个理论分析框架.pdf

````text
Title: 气候变化和金融稳定：一个理论分析框架
Channel: body
Page: 1
Section role: intro
Document structure: framework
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
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候变化和金融稳定:一个理论分析框架* > 引言

# 气候变化和金融稳定:一个理论分析框架*

史永东 邢伟泽 甄红线

内容提要:气候变化对金融稳定的影响已受到世界范围的高度重视。由于生态系统与经济社会复杂的相互作用关系和不确定性,评估气候变化对金融稳定的影响仍有许多难点。本文全面刻画气候变化的影响机理,在纳入经济和金融系统循环反馈、金融脆弱的内在积累和货币内生创造机制的框架下,研究气候变化对我国金融稳定的影响和作用路径,探讨相应的风险防范化解机制,评估不同情景下“双碳”目标的实现情况。研究发现,气候风险中物理风险将对我国金融系统产生重大且持久的影响。现行的无偿碳配额政策不会带来转型风险,对金融稳定无显著影响。若有偿碳配额收入全部用于企业绿色投资补贴,则有偿碳配额政策可以在几乎不影响金融稳定的前提下有效降低碳排放总量。适度提高碳减排力度可以减缓有偿碳配额政策对金融稳定可能的影响。不同情景下的碳排放分析表明,为实现“双碳”目标,现行的无偿碳配额政策未来需要向有偿碳配额政策转变。本研究为在更长时期内牢牢守住不发生系统性金融风险的底线、积极稳妥推进碳达峰碳中和提供了重要启示。

关键词: 气候变化 金融稳定 碳达峰 碳中和 碳配额政策

## 一、引言

随着全球气温升高，气候变化的临界点效应将可能导致生态系统连锁崩溃，这关乎人类文明的存亡(Steffen et al., 2018; Lenton et al., 2019)，气候治理行动已刻不容缓。面对气候变化的严峻挑战，中国充分体现大国担当，深度参与国际气候治理合作。习近平总书记在第75届联合国大会上庄严宣布，中国二氧化碳排放力争于2030年前达到峰值，努力争取2060年前实现碳中和。党的二十大报告再次强调“推动
````

### 28. 高温冲击下的企业信用违约与宏观经济波动

- Channel: body
- Page: 1
- Distance: strict_cache_score:9.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "assumptions", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.292
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.331
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.331
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.194
- Document structure tags: ["model", "abstract", "mechanism", "results", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.692
- Document genre tags: ["research_article", "data_note", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 管理科学学报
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
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "research_motivation", "research_gap", "literature_synthesis"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "draft_intro", "position_research_gap", "write_literature_review"]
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
- Identification family: matching_psm
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1951-2025
- Citation span: 1951;1992;2001;2004;2015;2021;2022;2023;2024;2025
- Topic: 0.5
- Topic tags: ["0.5", "circ", "高温", "极端", "extreme"]
- Attachment: 3HD4S2L6
- Parent attachment: 
- Record ID: 6a1a3854605e-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3HD4S2L6/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3HD4S2L6/陈雨恬 et al. 2025 - 高温冲击下的企业信用违约与宏观经济波动.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $0.5^{\circ} \times 0.5^{\circ}$; $^{②}$; $^{[1,2]}$; $^{[3]}$; $^{[1]}$; $^{[4]}$; $^{[5]}$
````

````text
Title: 高温冲击下的企业信用违约与宏观经济波动
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理科学学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: model_derivation
Agent use: write_model
Identification family: matching_psm
Variable role: index_component
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: 高温冲击下的企业信用违约与宏观经济波动 $^{①}$ Inline formula LaTeX: $^{①}$ > 文献综述、研究假设

doi:10.19920/j.cnki.jmsc.2025.01.007

# 高温冲击下的企业信用违约与宏观经济波动 $^{①}$

Inline formula LaTeX: $^{①}$

陈雨恬 $^{1}$ ，杨子晖 $^{2,3*}$ ，温雪莲 $^{4}$

(1. 南方科技大学商学院, 深圳 518055; 2. 上海财经大学金融学院, 上海 200433; 3. 上海财经大学滴水湖高级金融学院, 上海 200120; 4. 华南师范大学经济管理学院, 广州 510006)

摘要：随着“全球沸腾时代”的到来，如何准确剖析极端气温对我国经济金融系统的冲击影响，已成为现阶段亟待研究的重要议题。为了克服我国经纬度跨越大、气温测算难度高的局限，通过最小化距离匹配中国上市公司与 $0.5^{\circ} \times 0.5^{\circ}$ 经纬度网格节点的距离，准确测算各公司极端温度的暴露天数，构建一级、二级、三级极端高温指标。在此基础上，结合地理分区、行业分类等我国自然环境与经济社会的异质性特征，充分厘清高温暴露对
````

### 29. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 1
- Distance: strict_cache_score:9.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "measurement_design", "data_description"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "background_context", "theory_framing", "measurement_design"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_model", "build_measurement_index"]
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
- Variable role tags: ["instrumental_variable"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2018-2024
- Citation span: 2018;2020;2021;2023;2024
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: body
Page: 1
Section role: intro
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
Content role: agenda_setting
Evidence role: research_motivation
Agent use: draft_intro
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候政策不确定性与中国企业升级困境 > 引言

# 气候政策不确定性与中国企业升级困境

汪顺 $^{1}$ , 余璐 $^{2}$ , 雷玲 $^{3}$

（1. 安徽大学商学院，安徽 合肥 230601；2. 江西财经大学会计学院，江西 南昌 330013；3. 安徽大学经济学院，安徽 合肥 230601）

摘 要:随着气候变化的加剧,气候政策在中国经济系统中发挥着越来越重要的作用。现有文献已经关注到气候物理风险对企业生产率的影响,但较少考察政策维度的气候风险即气候政策不确定性对企业生产率的影响。基于此,文章构建了公司层面的气候政策不确定性指数,并考察了其对企业全要素生产率的影响效应和作用机理。研究表明,气候政策不确定性会诱发企业升级困境,显著抑制企业全要素生产率提升。气候政策不确定性指数每上升1个标准差,全要素生产率下降约5.2%个标准差。机制分析表明,气候政策不确定性会挤出实体投资和绿色创新投资,挤入金融投资,从而抑制企业全要素生产率提升。异质性分析表明,气候政策不确定性的影响在风险传导较强、风险应对较差以及政策引导比较薄弱的企业中更加显著。经济后果分析表明,气候政策不确定性所导致的企业升级困境会弱化其市场竞争力和价值链话语权。文章研究表明,政府应关注气候政策不确定性问题,通过营造更加稳定的气候政策预期来缓解企业升级困境。

关键词: 气候政策不确定性; 全要素生产率; 气候变化; 气候风险; 碳中和

中图分类号：F275

文献标
````

### 30. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:9.138
- Section role: other
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.329
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.309
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.309
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.239
- Document structure tags: ["model", "abstract", "data", "references", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "data_note"]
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
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "literature_gap", "concept_definition", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "research_motivation", "research_gap", "abstract_summary"]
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
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "viewpoint_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1974-2024
- Citation span: 1974;2008;2019;2020;2021;2022;2024
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $^{②}$
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: body
Page: 1
Section role: other
Section role primary: intro
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理世界
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: abstract_digest
Evidence role: model_specification
Agent use: design_regression_model
Identification family: machine_learning_prediction
Contribution role: author_claimed_contribution
Quality risk: claim_citation_mismatch
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > 重大选题征文

2024年第2期

# 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角

杨子晖 李东承 陈雨恬

摘要:近年来,全球气候变化日益加剧,其引发的极端天气更是对实体经济与金融市场产生了严重的负面冲击。本文结合最新发展的气候转型风险评估模型以及前沿的多重网络模型,创新性地从物理风险、转型风险两个角度全面量化“绿天鹅”风险对金融稳定的冲击影响,深入探究我国低碳经济转型过程中的潜在金融风险隐患。研究结果显示,两类风险均会明显加速系统性金融风险的积聚,且随着地域、行业、企业特征发生异质性变化;从长期来看,转型气候风险将大幅提升我国金融机构的脆弱性,加剧系统性金融风险。在得出富有启发意义结论的基础上,本文为有效应对气候风险提出了相关政策建议,从而为实现经济高质量发展、保障国家金融安全提供有益的参考依据。

关键词: 气候金融风险 物理风险 转型风险 多重网络模型 反事实分析

DOI:10.19744/j.cnki.11-1235/f.2024.0016

## 一、引言

近年来，全球气候变化日益加剧，其速度、进度以及严重程度均远超预期，引发了各国政府的普遍担忧
````

### 31. 气候政策不确定性对企业绿色全要素生产率的影响与机制研究

- Channel: body
- Page: 10
- Distance: strict_cache_score:9.138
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

### 32. 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?

- Channel: body
- Page: 9
- Distance: strict_cache_score:8.638
- Section role: robustness
- Section role primary: robustness
- Section role secondary: mechanism
- Section role tags: ["robustness", "mechanism", "case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.507
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.48
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.48
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: case_study
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.188
- Document structure tags: ["data", "related_work", "results", "abstract", "assumptions"]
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
- Content role tags: ["theory_argument", "hypothesis_development", "proof_derivation", "method_procedure", "measurement_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "robustness_evidence", "conceptual_framework", "empirical_finding"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_robustness", "write_mechanism", "interpret_results"]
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
- Variable role tags: ["dependent_variable", "independent_variable", "mechanism_variable", "control_variable", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "formalization_contribution", "identification_contribution", "measurement_contribution", "method_contribution"]
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2018-2023
- Citation span: 2018;2020;2023
- Topic: esg
- Topic tags: ["esg", "air", "pollution", "performance", "environmental"]
- Attachment: I68ST7LF
- Parent attachment: 
- Record ID: 0ee87a4ecc6b-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I68ST7LF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I68ST7LF/罗雨柯 et al. 2025 - 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现.pdf

````text
Title: 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?
Channel: body
Page: 9
Section role: robustness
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
Evidence role: data_source
Agent use: write_methods
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: mechanism_contribution
Quality risk: mature_topic_relabeling_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: measurement_precedent
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 当仁不让抑或浑水摸鱼：空气污染如何影响企业 ESG 表现？* > （三）稳健性检验

## （三）稳健性检验

1. RD 估计有效性检验。(1) 驱动变量的不可操控性检验。RD 模型的基本前提是个体无法精准操控驱动变量，为确保本文构建的 RD 模型满足前提假设，本文借鉴 Cattaneo 等（2020）的方法，基于局部多项式回归检验驱动变量（企业与秦淮线的相对距离）的密度分布函数在断点处的连续性。从图 3 可以看出，在秦淮线两侧密度估计量的 95% 置信区间存在明显重叠区域，表明密度分布不存在显著差异。并且，操纵检验的稳健统计量 T 值为 -0.123，相应的 p 值为 0.902，这表明无法拒绝样本密度分布在断点处平滑且连续的原假说。由此证明，驱动变量的选择具有随机性，几乎不存在人为操纵企业地理位置的情况。

(2) 控制变量的连续性检验。在确保驱动变量不可操控性前提下，本文采用非参数断点估计法检验控制变量在断点处的连续性。表 3 的结果显示，所有控制变量的估计系数均不显著，表明控制变量在断点处并未出现明显跳跃，符合断点处连续变化的要求，再次证实 RD 模型的有效性。

2. 带宽敏感性检验。带宽的选择可能会影响 RD 分析的结果。基准回归以秦淮线南北两侧 600 公里范围作为断点估计窗口，为了验
````

### 33. 政府环境影响评价制度与企业绿色技术创新

- Channel: body
- Page: 7
- Distance: strict_cache_score:8.638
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

### 34. 政府环境影响评价制度与企业绿色技术创新

- Channel: body
- Page: 11
- Distance: strict_cache_score:8.638
- Section role: other
- Section role primary: mechanism
- Section role secondary: other
- Section role tags: ["mechanism", "other", "implications", "conclusion"]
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
- Content role secondary: hypothesis_development
- Content role tags: ["literature_gap", "hypothesis_development", "method_procedure", "measurement_design", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "conceptual_framework", "empirical_finding", "policy_implication"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_mechanism", "interpret_results", "write_policy_implications"]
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
- Model family: mediation
- Identification family: observational
- Variable role: mediator_variable
- Variable role tags: ["mediator_variable", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: non_academic_expression_risk
- Quality risk tags: ["non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2019-2023
- Citation span: 2019;2021;2023
- Topic: 环评
- Topic tags: ["环评", "绿色", "技术创新", "政府", "企业"]
- Attachment: 7TCLE3BD
- Parent attachment: 
- Record ID: 11415482b381-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7TCLE3BD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7TCLE3BD/李哲 et al. 2024 - 政府环境影响评价制度与企业绿色技术创新.pdf

````text
Title: 政府环境影响评价制度与企业绿色技术创新
Channel: body
Page: 11
Section role: other
Section role primary: mechanism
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
Evidence role: data_source
Agent use: write_methods
Model family: mediation
Identification family: observational
Variable role: mediator_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: non_academic_expression_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: measurement_precedent
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 政府环境影响评价制度与 企业绿色技术创新 > (一)按行政层级构建政府环评指标

## (二)环境投资倾向:企业环保投资的机制检验

参考张琦等(2019)研究,为验证假设 H3,我们构建了模型(4)检验企业环保投资是否会对上述两者关系产生影响从而检验该机制是否成立:

其中，Green_Inv 为环保投资，将在建工程明细表中与污染预防、生态环境治理、绿色生产等相关的投资支出项加总处理，取得企业当年的环保投资支出数据，并除以期末总资产进行标准化处理。检验结果如表 4 所示：第(1)列表示政府环评对企业环保投资在 1% 的水平上正向显著，表明政府环评的第三方机构的咨询和报告使得企业环保投资增多，增强环境治理动力。第(2)至(4)列表示政府环评、环保投资和绿色专利质量的回归结果。检验结果可知政府环评在 1% 的水平上对绿色技术创新有显著的促进作用，同时中介变量回归结果全部显著为正。这表明，政府环评能够通过提高企业环保投资水平从而促进企业的绿色技术创新。检验结果支持假设 H3。

## (三)公众关注效应:公共环境关注度的机制检验

参考李万利等(2023)研究,
````

### 35. 数字化转型如何赋能企业绿色创新发展

- Channel: body
- Page: 5
- Distance: strict_cache_score:8.638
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

### 36. 企业数字化转型、策略性绿色创新与企业环境表现

- Channel: body
- Page: 2
- Distance: strict_cache_score:8.638
- Section role: intro
- Section role primary: intro
- Section role secondary: theory
- Section role tags: ["intro", "theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.411
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.358
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.358
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.368
- Document structure tags: ["data", "abstract", "case_study", "model", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.625
- Document genre tags: ["research_article", "tutorial"]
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
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "formal_proposition"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "theory_framing", "model_setup", "theoretical_assumption"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_model", "explain_formula"]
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
- Identification family: theory_model
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "formalization_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_not_systematic_risk
- Quality risk tags: ["citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 2008-2024
- Citation span: 2008;2015;2021;2022;2023;2024
- Topic: 绿色
- Topic tags: ["绿色", "green", "development", "企业", "数字化"]
- Attachment: H2QLJ43X
- Parent attachment: 
- Record ID: 4b45f0d2c151-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H2QLJ43X/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H2QLJ43X/王镝 et al. 2024 - 企业数字化转型、策略性绿色创新与企业环境表现.pdf

````text
Title: 企业数字化转型、策略性绿色创新与企业环境表现
Channel: body
Page: 2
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
Content role: agenda_setting
Evidence role: research_motivation
Agent use: draft_intro
Model family: moderation
Identification family: theory_model
Variable role: measurement_variable
Contribution role: research_gap_boundary
Quality risk: citation_not_systematic_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: literature_stream
Section path: 企业数字化转型、策略性绿色创新与企业环境表现* > 引言

此外，数字技术在金融领域的应用，促进了绿色金融的发展。作为现代环境治理的重要政策工具，绿色金融既具备市场型环境规制的特征，又兼具金融部门的资源配置功能，发挥着政府激励作用(黄秀路等，2023)。但由于环境治理、低碳转型等存在的短期经济效益较低、投资成本高、投资回报周期长等特点，如何实行有效的政策激励成为难点。世界银行指出，更可预测的监管环境以及更好的市场准入和融资渠道对中国实现碳中和至关重要。在金融政策中，绿色金融等市场化政策工具逐步成为政府治理污染、调节企业行为的重要方式(何德旭和程贵，2022)，而绿色债券，即为环境友好型项目提供金融支持的债券类型(Flammer,2021)，已成为绿色金融体系中最为重要的政策工具之一。自2015年国家发展改革委颁布《绿色债券发行指引》以来，绿色债券在我国发挥的职能愈发重要，绿色债券的市场规模也保持逐年高速增长趋势。截至2022年，根据气候债券倡议组织(Climate Bonds Initiative，CBI)统计，被纳入CBI绿色债券数据库的中国绿色债券达854亿美元，中国已经成为世界上最大的绿色债券发行市场，并在2023年继续保持世界第一的市场地位。在此背景下，绿色债券作为市场化的融资工具，能够较为有效地将改善环境带来的长期收益贴现至当期，为绿色创新发展提供有力的资金支持。目前，已有一些文献讨论了绿色债券对绿色创新的影响，多数研究认为绿色债券能够显著提升发行主体的绿色创新水平。
````

### 37. 排污许可监管、绿色金融创新与企业信贷融资

- Channel: body
- Page: 16
- Distance: strict_cache_score:8.638
- Section role: robustness
- Section role primary: robustness
- Section role secondary: mechanism
- Section role tags: ["robustness", "mechanism"]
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
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "measurement_design", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "robustness_evidence", "conceptual_framework", "empirical_finding"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_robustness", "write_mechanism", "interpret_results"]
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
- Model family: panel_regression
- Identification family: observational
- Variable role: policy_variable
- Variable role tags: ["policy_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2013-2025
- Citation span: 2013;2014;2017;2018;2021;2022;2023;2025
- Topic: 排污
- Topic tags: ["排污", "许可", "企业", "高污染", "绿色"]
- Attachment: XELCV4W8
- Parent attachment: 
- Record ID: 50a702e1ffba-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/XELCV4W8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/XELCV4W8/俞中 et al. 2025 - 排污许可监管、绿色金融创新与企业信贷融资.pdf

````text
Title: 排污许可监管、绿色金融创新与企业信贷融资
Channel: body
Page: 16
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
Evidence role: data_source
Agent use: write_methods
Model family: panel_regression
Identification family: observational
Variable role: policy_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 排污许可监管、绿色金融创新 与企业信贷融资 > (二)稳健性检验

世界经济 * 2025年第5期 · 104

4. 排除其他政策的影响。在样本期间，除了排污许可政策，排污企业信贷融资还可能受到其他绿色金融政策和环境规制的影响。为了尽可能缓解其他政策和冲击对本文研究结论的干扰，本文还进行了以下稳健性检验。

第一,2017年以来,福建、浙江和江苏等地相继出台以绿色信贷贴息政策为代表的绿色金融激励政策,旨在通过由地方政府承担部分或者全部利息以鼓励银行开展绿色信贷业务。本文参考洪祥骏等(2023)的做法构建绿色信贷贴息政策冲击(gloan),并与排污许可政策变量permit同时纳入模型(1)中进行回归检验。表5第(1)-(3)列结果显示,permit的回归系数均未发生显著改变,而gloan的回归系数不显著,表明排污许可政策对污染企业信贷融资的促进作用不受绿色信贷贴息政策的影响。

第二，2017年6月，国务院常务会议选取湖州市、衢州市、广州市、哈密市、昌吉州、克拉玛依市、江西省赣江新区、贵州省贵安新区等5省(自治区)8个地区建设绿色金融改革创新试验区。试验区通过强化绿色信贷政策激励约束、创新绿色金融产品和服务，促进
````

### 38. 绿色信贷政策能够促进企业绿色创新吗?——基于政策效应分化的视角

- Channel: body
- Page: 7
- Distance: strict_cache_score:8.638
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

### 39. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 12
- Distance: strict_cache_score:8.638
- Section role: references
- Section role primary: other
- Section role secondary: implications
- Section role tags: ["other", "implications", "conclusion", "references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "policy_implication"]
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
- Identification family: matching_psm
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "internal_draft_tone_risk"]
- Paragraph function: contribution_statement
- Logic progression: strong
- Citation support type: data_source
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

Inline formula LaTeX preview:

````latex
$t + 1$; $(CPU\_ score_t)$; $_{t + 1}$; $1\%$
````

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: body
Page: 12
Section role: references
Section role primary: other
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财经研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: model_specification
Agent use: design_regression_model
Identification family: matching_psm
Variable role: index_component
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: contribution_statement
Logic progression: strong
Citation support type: data_source
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气候政策不确定性与中国企业升级困境 > 参考文献：

## 4. 其他进一步分析

第一，行业碳密集度的影响。行业碳密集度是气候政策作用效果的重要影响因素。本文根据行业的碳密集度，将样本划分为高碳行业企业和低碳行业企业，考察了气候政策不确定性对这两类企业的异质性影响。表7结果显示，对于高碳行业企业，气候政策不确定性的负面影响更加显著。

第二，气候政策风险 vs 气候物理风险。不确定性不仅可能来自政策层面，还可能来自物理层面。根据现有文献，经常遭受自然

灾害冲击的公司往往更容易受到气候变化的不利影响。参考 He 等(2023)的研究设计思路，本文构建了 A 股上市公司的气候物理风险指标，并借鉴 Horse-race 赛马模型的思路，将各变量进行均值为 0、标准差为 1 的标准化处理，得到标准化的气候政策风险指标和气候物理风险指标。表 8 结果显示，气候政策风险指标(Crisk_pol1 和 Crisk_pol2)的系数绝对值显著大于气候物理风险(Crisk_phy)的系数绝对值。这在一定程度上表明，即使企业面临的外
````

### 40. 企业数字化与ESG履责

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.638
- Section role: theory
- Section role primary: intro
- Section role secondary: theory
- Section role tags: ["intro", "theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.36
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.4
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.4
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.203
- Document structure tags: ["data", "model", "results", "abstract", "case_study"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: literature_gap
- Content role tags: ["abstract_digest", "literature_gap", "theory_argument", "measurement_design", "data_description"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "theory_framing", "model_setup", "theoretical_assumption"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_model", "explain_formula"]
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
- Model family: optimization
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "model_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise"]
- Paragraph function: abstract_purpose
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2011-2024
- Citation span: 2011;2018;2019;2020;2021;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "enterprise", "履责", "climate", "digitalization"]
- Attachment: I2I7WF4B
- Parent attachment: 
- Record ID: 8a9e129d1898-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I2I7WF4B/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I2I7WF4B/李志军 et al. 2024 - 企业数字化与ESG履责.pdf

````text
Title: 企业数字化与ESG履责
Channel: body
Page: 1
Section role: theory
Section role primary: intro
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
Content role: abstract_digest
Evidence role: research_motivation
Agent use: draft_intro
Model family: optimization
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: claim_citation_mismatch
Paragraph function: abstract_purpose
Logic progression: list_like
Citation support type: citation_cluster
Section path: 企业数字化与 ESG 履责* > 理论分析与研究假说

# 企业数字化与 ESG 履责*

李志军 $^{1}$ 耿末 $^{1}$ 耀友福 $^{2}$

(1. 湖南工商大学会计学院 410205; 2. 贵州财经大学会计学院 550025)

【摘要】数字技术进步赋予了企业绿色转型和气候风险管理的新动能。本文基于 ESG 理论框架，以 2011-2021 年中国 A 股上市公司为样本，探究企业数字化对 ESG 履责的赋能影响。研究表明，企业数字化能够显著促进 ESG 履责表现。机制检验发现，企业数字化通过改善绿色创新能力、社会责任契约履行和公司治理效能来有效赋能 ESG 履责。进一步纳入微观企业气候风险、中观碳行业、宏观气候政策的异质性分析显示，企业数字化对 ESG 履责的积极影响在企业气候风险较高、高碳行业和非低碳试点建设地区的情景中更明显。最后从数字化的溢出效应层面，数字化赋能的企业 ESG 履责表现在同行业、同地区中存在溢出效用。本文将数字技术进步的红利效应纳入企业 ESG 管理和气候风险治理层面，是对数字经济与气候经济学理论的有益融合创新，同时对强化企业 ESG 履责和加快培育企业绿色生产力具有重要意义。

【关键词】企业数字化；ESG履责；气候风险；溢出效应

## 一、引言

数字技术进步是推动经济绿色转型和发展新质生产力的重要力量。党的二十大报告指出，“加快发展数字经济，促进数字经济和实体经济深度融合”。再到2024年1月31日，习近平总书记在中共中央政治局第十一次集
````

### 41. 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利

- Channel: body
- Page: 12
- Distance: strict_cache_score:8.638
- Section role: other
- Section role primary: mechanism
- Section role secondary: other
- Section role tags: ["mechanism", "other"]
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
- Content role tags: ["literature_gap", "theory_argument", "measurement_design", "data_description", "estimation_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "conceptual_framework", "empirical_finding", "research_gap"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_mechanism", "interpret_results", "position_research_gap"]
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
- Model family: panel_regression
- Identification family: matching_psm
- Variable role: mechanism_variable
- Variable role tags: ["mechanism_variable", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_perspective_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2008-2024
- Citation span: 2008;2015;2020;2022;2023;2024
- Topic: 供应链
- Topic tags: ["供应链", "数字化", "转型", "企业", "carbon"]
- Attachment: X6XF4HT4
- Parent attachment: 
- Record ID: 9519fc53808f-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/X6XF4HT4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/X6XF4HT4/李治国 et al. 2024 - 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利.pdf

````text
Title: 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利
Channel: body
Page: 12
Section role: other
Section role primary: mechanism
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
Evidence role: data_source
Agent use: write_methods
Model family: panel_regression
Identification family: matching_psm
Variable role: mechanism_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 敏感性测试: 样本与数据 $^{②}$ Inline formula LaTeX: $^{②}$ > 进一步分析:经济后果检验

## (六)机制检验

## 1. 技术创新机制

理论分析指出，焦点企业数字化转型能够通过技术溢出路径推动供应链上下游企业技术创新水平提升，从而影响其碳排放。为此，本文从创新投入与创新产出两个方面表征供应商及客户技术创新能力。创新投入方面，选取全国税收调查数据中的研究新产品、新技术、新工艺发生的费用，外购研发和技术服务费用支出以及外购设计研发服务费用支出这三项指标衡量供应商与客户技术创新投入水平，并以这三项指标之和取对数作为创新投入(Tec)的代理变量。表5 Panel A展示了以供应链上下游企业创新投入为机制变量的检验结果，列(1)和列(4)结果表明，焦点企业数字化转型对其上下游企业创新投入的影响有所差异，表现为焦点企业数字化转型显著提升了下游客户创新投入，但对上游供应商创新投入的影响不显著，这表明客户企业受到来自消费端的绿色压力更具有强化自身创新投入的动机；而供应商则更多是被动吸收、转化焦点企业数字化转型的技术溢出。在
````

### 42. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 7
- Distance: strict_cache_score:8.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.329
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.309
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.309
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.239
- Document structure tags: ["model", "abstract", "data", "references", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "data_note"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "research_gap"]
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
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "index_component"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2020-2060
- Citation span: 2020;2021;2022;2030;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $^{②}$; $^{⑥}$; $ESG_{3}$; $ESG_{2}$; $ESG \times Policy$
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: body
Page: 7
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理世界
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: independent_variable
Design risk: parallel_trends_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (二)转型气候风险对金融市场的短期冲击影响

与此同时,最新研究发现,物理风险往往会在行业层面对相关企业产生异质性的影响,不同行业的金融资产估值通常会对气候风险产生不同的反应(克鲁格等,2020)。因此,本文结合分样本回归的方法,进一步考察

了自然灾害的爆发对不同行业金融资产收益率的影响。由表5,我们可以清楚地发现,在大部分模型中,City-Dis_countt指标的系数均显著为负,物理风险易对房地产、消费、工业、信息技术等行业的资产价格产生明显的负面冲击,这可能是由于自然灾害爆发会影响当地居民的消费倾向、大幅提升未来经济的不确定性,从而在一定程度上明显抑制当地的消费水平,并加速房地产、商业地产等固定资产的贬值。此外,飓风、洪水、热浪、雷暴等物理风险的频繁爆发往往会对数据中心与基础设施的安全产生直接冲击,从而导致信

## 重大选题征文

息技术服务中断。这表明，我们必须持续推进金融创新，大力发展普惠金融，在推动绿色金
````

### 43. 气候物理冲击与企业金融资产配置：来自异常降水的证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.638
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: literature_gap
- Content role tags: ["abstract_digest", "literature_gap", "concept_definition", "theory_argument", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "research_motivation", "research_gap", "abstract_summary"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect", "instrumental_variable", "measurement_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check", "measurement_validity_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "weak_policy_background", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1998-2025
- Citation span: 1998;2012;2014;2016;2021;2022;2023;2025
- Topic: 气候
- Topic tags: ["气候", "金融资产", "物理", "climate", "企业"]
- Attachment: CWP5U9K8
- Parent attachment: 
- Record ID: c0ccdbf47a0c-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CWP5U9K8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CWP5U9K8/宁博 et al. 2025 - 气候物理冲击与企业金融资产配置：来自异常降水的证据.pdf

Inline formula LaTeX preview:

````latex
$^{③}$
````

````text
Title: 气候物理冲击与企业金融资产配置：来自异常降水的证据
Channel: body
Page: 1
Section role: intro
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: abstract_digest
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: fixed_effect
Design risk: weak_instrument_check
Contribution role: author_claimed_contribution
Quality risk: pseudo_novelty_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: 气候物理冲击与企业金融资产配置：来自异常降水的证据 > 引言

# 气候物理冲击与企业金融资产配置：来自异常降水的证据

宁 博 汤旭东 梁师赫 纪翔阁*

内容提要 气候风险作为阻碍人类社会可持续发展的重要因素,成为政府部门和市场各方共同关注的热点话题。本文以异常降水(降水的标准差)测度气候物理冲击,深入考察气候物理冲击对企业金融资产投资的潜在影响。结果显示,气候物理冲击越大,实体企业配置在金融资产上的份额越高,该结论在使用气象学Nino指数作为工具变量等一系列稳健性检验后依然成立。机理分析显示,企业做出前述投资组合调整主要是为了规避气候物理冲击导致的实物投资损失。进一步的研究发现,当企业的主营业务更加脆弱、市场套利空间更大以及企业所在地的金融市场化程度更高时,气候物理冲击对企业金融资产投资的影响更加明显;此外本研究还发现,城市具有更强的气候物理风险应对能力有助于削弱前述影响。本文深化了气候风险与经济学的跨学科交叉研究内涵,有利于市场各方更加全面地洞悉实体企业投资金融资产背后的影响因素,为政府部门审视和应对气候风险提供了证据支持。

关键词 气候风险 气候物理冲击 异常降水 金融资产投资

DOI:10.19985/j.cnki.cassjwe.2025.02.004

## 一
````

### 44. 气候物理冲击与企业金融资产配置：来自异常降水的证据

- Channel: body
- Page: 9
- Distance: strict_cache_score:8.638
- Section role: model
- Section role primary: model
- Section role secondary: data
- Section role tags: ["model", "data", "other"]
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
- Content role tags: ["agenda_setting", "literature_gap", "hypothesis_development", "measurement_design", "data_description"]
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
- Model family: index_measurement
- Identification family: qualitative_case
- Variable role: control_variable
- Variable role tags: ["control_variable", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2006-2025
- Citation span: 2006;2016;2018;2019;2021;2025
- Topic: 气候
- Topic tags: ["气候", "金融资产", "物理", "climate", "企业"]
- Attachment: CWP5U9K8
- Parent attachment: 
- Record ID: c0ccdbf47a0c-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CWP5U9K8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CWP5U9K8/宁博 et al. 2025 - 气候物理冲击与企业金融资产配置：来自异常降水的证据.pdf

Inline formula LaTeX preview:

````latex
$fin\_asset = 100 \times (\text{交易性金融资产} + \text{可供出售金融资产净额} + \text{买入返售金融资产净额} + \text{持有至到期投资净额} + \text{投资性房地产净额} + \text{发放贷款及垫款净额}) / \text{总资产}$; $^{②}$
````

````text
Title: 气候物理冲击与企业金融资产配置：来自异常降水的证据
Channel: body
Page: 9
Section role: model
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
Evidence role: model_specification
Agent use: design_regression_model
Model family: index_measurement
Identification family: qualitative_case
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气候物理冲击与企业金融资产配置：来自异常降水的证据 > (二)模型与变量

综上,本文提出以下假说:

假说: 当企业所在地区面临气候物理冲击时, 企业会更多地投资金融资产。

世界经济 * 2025年第2期 · 204 ·

## 三 研究设计

## (一)样本与数据

本文选取2006-2019年A股非金融上市公司作为初始样本，其原因为2006年上市公司股权分置改革基本完成，至2019年结束则是为了避免全球性公共卫生事件对企业投资活动的可能影响。我们对初始样本进行了如下筛选：(1)剔除资不抵债的企业样本；(2)剔除上市之前年度的企业样本；(3)剔除数据缺失的样本，最终获得32206例“公司-年度”观测值。本文计算异常降水所需的气象站日度观测数据来自中国国家气象科学数据中心(http://data.cma.cn/)，上市公司的财务数据和其他数据来自国泰安金融数据库(CSMAR)与万得数据库(Wind)。

## (二)模型与变量

为检验研
````

### 45. 金融不确定性、企业违约风险与宏观经济下行

- Channel: body
- Page: 8
- Distance: strict_cache_score:8.638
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

### 46. 绿色债券发行对承销商的溢出效应

- Channel: body
- Page: 3
- Distance: strict_cache_score:8.638
- Section role: background
- Section role primary: background
- Section role secondary: intro
- Section role tags: ["background", "intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.349
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.356
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.356
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: related_work
- Document structure confidence: 0.167
- Document structure tags: ["model", "related_work", "abstract", "data", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "commentary", "review_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "hypothesis_development", "method_procedure"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "background_context"]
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
- Variable role: independent_variable
- Variable role tags: ["independent_variable"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "mechanical_rewrite_risk", "indicator_first_prose_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2005-2099
- Citation span: 2005;2008;2015;2016;2019;2020;2021;2022;2099
- Topic: green
- Topic tags: ["green", "绿色", "承销商", "bond", "underwriters"]
- Attachment: BC72IX6K
- Parent attachment: 
- Record ID: cc4604be626b-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BC72IX6K/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BC72IX6K/杨博文 et al. 2023 - 绿色债券发行对承销商的溢出效应.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $^{②}$
````

````text
Title: 绿色债券发行对承销商的溢出效应
Channel: body
Page: 3
Section role: background
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: independent_variable
Design risk: parallel_trends_needed
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 绿色债券发行对承销商的溢出效应 > 中国绿色债券市场背景和现状

本文以中国2016-2021年发行的1695只非政府绿色债券为样本，研究绿色债券的发行对承销商未来在省份(行业)内承销业绩的影响即溢出效应。本文采用PSM-DID、考虑溢出效应的影响范围、替换解释变量、删除敏感样本等一系列方法来检验溢出效应的稳健性。此外，本文从传递承销商业务能力和绿色形象信号的角度，分析了溢出效应的影响路径。本文还在区分绿色债券的承销形式、债券特征和发行人特征后，对绿色债券发行的溢出效应进行异质性分析。最后，本文从绿色债券发行公告对上市承销商股价的公告效应和绿色债券发行对证券公司承销商分类评级的影响入手，进一步讨论绿色债券发行对于承销商的经济影响。

本文的贡献主要包括三个方面:第一,本文从承销商角度拓展了绿色债券市场发展的相关研究。已有研究提出绿色债券的定价优势(Zerbib, 2019; Larcker and Watts, 2020; 张丽宏等, 2021; Baker et al
````

### 47. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: body
- Page: 10
- Distance: strict_cache_score:8.638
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

### 48. 市场型环境规制与金融资源配置——来自碳排放权交易市场的证据

- Channel: body
- Page: 7
- Distance: strict_cache_score:8.638
- Section role: other
- Section role primary: other
- Section role secondary: robustness
- Section role tags: ["other", "robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.435
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.455
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.455
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: data
- Document structure confidence: 0.152
- Document structure tags: ["related_work", "data", "abstract", "results", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.643
- Document genre tags: ["research_article", "commentary", "review_article"]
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
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "robustness_evidence", "research_gap", "theory_framing"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_robustness", "position_research_gap", "draft_intro"]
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
- Model family: panel_regression
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "control_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1908-2023
- Citation span: 1908;2006;2009;2014;2021;2022;2023
- Topic: carbon
- Topic tags: ["carbon", "firms", "green", "market", "ets"]
- Attachment: 5XIMHKR8
- Parent attachment: 
- Record ID: d80fe60e3a2c-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5XIMHKR8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5XIMHKR8/陕晨煜 et al. 2025 - 市场型环境规制与金融资源配置——来自碳排放权交易市场的证据.pdf

````text
Title: 市场型环境规制与金融资源配置——来自碳排放权交易市场的证据
Channel: body
Page: 7
Section role: other
Document structure: related_work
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
Evidence role: data_source
Agent use: write_methods
Model family: panel_regression
Identification family: matching_psm
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: mature_topic_relabeling_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 市场型环境规制与金融资源配置 ——来自碳排放权交易市场的证据 > （二）碳交易与环境表现

## （二）稳健性检验

为增强研究结论的可靠性,本文进行以下稳健性检验:(1)替换因变量,即将因变量替换为财务费用与总负债的比值以及财务费用与长短期负债的均值之比;(2)排除其他政策干扰项,即分别控制了绿色金融、环境保护以及信息披露三类政策/事件的影响,具体政策包括《绿色信贷指引》与《中国银行业绿色信贷共同承诺》、《环境保护法(2014年修订)》以及《上市公司环境信息披露指南(征求意见稿)》；(3)排除并购影响渠道，即剔除了碳交易政策后实施并购的企业；(4)增加控制变量，即在基准回归中加入了固定资产占总资产比例(PPEA)，企业年龄(ln(Age))，企业营业收入(ln(Revenue))作为控制变量；(5)采用匹配样本回归；(6)将样本限定于受碳交易政策影响较大的样本，即制造业样本。以上稳健性检验均与基准回归结果一致，限于篇幅，未在正文列示，参见附录。

## 五、机制检验

## （一）碳交易与信息披露

厘清碳交易影响债务融资成本的多重机制，是理解环境政策与金融政策如何衔接的关键。随着环境风险受
````

### 49. 企业ESG表现与创新——来自A股上市公司的证据

- Channel: body
- Page: 2
- Distance: strict_cache_score:8.638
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

### 50. 行政手段与市场机制：中国气候政策碳减排效果的比较

- Channel: body
- Page: 17
- Distance: strict_cache_score:8.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: estimation
- Section role tags: ["mechanism", "estimation", "results", "case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.418
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.366
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.366
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: case_study
- Document structure: estimation
- Document structure primary: estimation
- Document structure secondary: mechanism
- Document structure confidence: 0.167
- Document structure tags: ["estimation", "mechanism", "abstract", "theory", "case_study"]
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
- Content role secondary: data_description
- Content role tags: ["method_procedure", "data_description", "measurement_validation", "estimation_design", "empirical_result"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "robustness_evidence", "empirical_table", "conceptual_framework"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_robustness", "interpret_results"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_robustness_context
- Formula context role: formula_regression_model_context
- Empirical context role: robustness
- Model family: panel_regression
- Identification family: observational
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "measurement_variable"]
- Design risk: identification_unclear
- Design risk tags: ["identification_unclear"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2021-2024
- Citation span: 2021;2022;2024
- Topic: carbon
- Topic tags: ["carbon", "试点", "低碳", "based", "省市"]
- Attachment: NCXW6R3D
- Parent attachment: 
- Record ID: 1bd3ceeda25f-body-00018
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NCXW6R3D/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NCXW6R3D/林鹏昇 et al. 2024 - 行政手段与市场机制：中国气候政策碳减排效果的比较.pdf

Inline formula LaTeX preview:

````latex
$\mu_{r}$; $\tau_{w}$; $\rho$; $\psi$; $r$; $\mu_r$; $\mu_r'$; $w$; $\tau_w$; $\tau_w''$; $= 1.2$; $= 0.8$; $= 4.6$; $= 5.1$
````

````text
Title: 行政手段与市场机制：中国气候政策碳减排效果的比较
Channel: body
Page: 17
Section role: mechanism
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
Identification family: observational
Variable role: dependent_variable
Design risk: identification_unclear
Contribution role: research_content_contribution
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_robustness_context
Formula context role: formula_regression_model_context
Empirical context role: robustness
Section path: 行政手段与市场机制： 中国气候政策碳减排效果的比较 > (二)机制分析

说明:实心点是非参事件分析法的估计系数 $\mu_{r}$ 或 $\tau_{w}$ ，空心点是系数的95%置信区间。虚线刻画了参数事件分析法估计的碳排放总量的事前趋势，并与非参事件分析法的估计水平对应。

Inline formula LaTeX: $\mu_{r}$; $\tau_{w}$

图2展示了低碳省市试点和碳交易试点政策对碳排放量的影响，同时包括了非参估计和参数估计下的事件分析法估计结果。我们绘制了基于非参事件分析法估计的系数 $\mu_{r}$ 或 $\tau_{w}$ 及其置信区间(方程(5))，以及参数事件分析法估计的事前线性趋势 $\rho$ 或 $\psi$ (方程(6)或(7))。由图2可见，碳交易试点对碳排放量的影响存在明显的事前趋势，因此非参事件分析法的估计结果存在偏误；而线性函数较好地拟合了碳排放量的事前变动趋势，可以估计出没有试点实施的反事实结
````

### 51. 低碳城市政策、企业债务融资与环保实践：基于政企互动的视角

- Channel: body
- Page: 12
- Distance: strict_cache_score:8.138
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

### 52. 绿色金融政策抑制了企业的环境违规吗?——基于绿色金融改革创新试验区的一项准自然实验

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
- Section role: intro
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.33
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.333
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.333
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: assumptions
- Document structure primary: assumptions
- Document structure secondary: data
- Document structure confidence: 0.172
- Document structure tags: ["assumptions", "data", "related_work", "abstract", "experiment"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.818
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
- Chinese policy discourse: True
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "literature_synthesis", "review_synthesis", "survey_taxonomy"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "write_literature_review", "map_literature_taxonomy", "trace_references"]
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
- Model family: did
- Identification family: did
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2000-2023
- Citation span: 2000;2014;2015;2016;2019;2021;2022;2023
- Topic: 违规
- Topic tags: ["违规", "pilot", "试点", "测试", "环境"]
- Attachment: MUTDUJ6Y
- Parent attachment: 
- Record ID: 5c3c01efb29f-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/MUTDUJ6Y/rag_pack
- Zotero file: /Users/klause/Zotero/storage/MUTDUJ6Y/杜兴强 et al. 2024 - 绿色金融政策抑制了企业的环境违规吗——基于绿色金融改革创新试验区的一项准自然实验.pdf

````text
Title: 绿色金融政策抑制了企业的环境违规吗?——基于绿色金融改革创新试验区的一项准自然实验
Channel: body
Page: 1
Section role: intro
Document structure: assumptions
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: research_motivation
Agent use: draft_intro
Model family: did
Identification family: did
Variable role: fixed_effect
Design risk: parallel_trends_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 绿色金融政策抑制了企业的环境违规吗？基于绿色金融改革创新试验区的一项准自然实验 > 引言

# 绿色金融政策抑制了企业的环境违规吗？基于绿色金融改革创新试验区的一项准自然实验

杜兴强 谢裕慧 曾泉

(厦门大学会计发展研究中心, 福建厦门 361005; 厦门大学会计学系, 福建厦门 361005)

摘 要: 本文基于绿色金融改革创新试验区试点政策(简称试点政策)准自然实验,以2014—2019年A股上市公司为研究对象,采用双重差分模型,分析试点政策对企业环境违规的影响。研究发现:处于试验区的上市公司,环境违规概率显著更低,表明试点政策有效抑制了企业环境违规;试点政策对企业环境违规的抑制作用,在污染行业中更突出。在以企业违规程度进行敏感性测试、采纳倾向得分匹配法控制样本的平衡性和使用公司固定效应回归控制潜在的遗漏变量后,上述结论依然稳健。机制检验显示,试点政策能通过公司绿色转型、超额融资约束(非财务特征决定的融资约束)和金融机构的环境监管(金融机构对污染企业实施的审核、评级、退出等监管措施)等机制影响企业环境违规行为。分组检验表明,试点政策对环境违规的抑制作用,在规模较小、媒体关注度较低和处于空气污染严重地区的企业中更突出。本文的发现,可为评价绿色金融改革创新试验区试点政策效果提供参考。

关键词: 绿色金融改革创新试验区试点政策; 企业环境违规; 污染行业; 准自然实验

JEL 分类号: G38,
````

### 53. 气候变化关注、风险对冲需求与股票超额收益

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.463
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.435
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.435
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: case_study
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: data
- Document structure confidence: 0.152
- Document structure tags: ["mechanism", "data", "model", "abstract", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.75
- Document genre tags: ["research_article", "data_note"]
- Document language: zh
- Record language: zh
- Publication: 管理科学学报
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
- Model family: index_measurement
- Identification family: observational
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1992-2025
- Citation span: 1992;2011;2015;2020;2021;2025
- Topic: 气候变化
- Topic tags: ["气候变化", "change", "climate", "attention", "关注"]
- Attachment: M6WPWIE6
- Parent attachment: 
- Record ID: 6b0b3d63d0e3-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/M6WPWIE6/rag_pack
- Zotero file: /Users/klause/Zotero/storage/M6WPWIE6/刘元月 et al. 2025 - 气候变化关注、风险对冲需求与股票超额收益.pdf

Inline formula LaTeX preview:

````latex
$^{①}$
````

````text
Title: 气候变化关注、风险对冲需求与股票超额收益
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理科学学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: model_specification
Agent use: design_regression_model
Model family: index_measurement
Identification family: observational
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: sample_only_contribution_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: 气候变化关注、风险对冲需求与股票超额收益 $^{①}$ Inline formula LaTeX: $^{①}$ > 文献回顾

doi:10.19920/j.cnki.jmsc.2025.09.011

# 气候变化关注、风险对冲需求与股票超额收益 $^{①}$

Inline formula LaTeX: $^{①}$

刘元月 $^{1}$ ，陈国进 $^{2,3*}$ ，赵向琴 $^{2}$

(1. 重庆大学管理科学与房地产学院, 重庆 400044; 2. 厦门大学经济学院, 厦门 361005; 3. 厦门大学王亚南经济研究院, 厦门 361005)

摘要：近年来全球气候变化的日益加剧引起了广泛关注。本研究首先将气候变化关注引入基于消费的资本资产定价框架，通过理论建模分析投资者的气候变化关注如何影响个股预期回报；然后基于气候变化相关关键词的百度资讯和百度指数构建气候变化关注指标，从影响效应和作用机制两个角度对中国A股市场上市企业进行实证检验。主要
````

### 54. 绿色金融能否促进经济“脱虚向实”——基于绿色金融改革创新试验区的经验证据

- Channel: body
- Page: 5
- Distance: strict_cache_score:8.138
- Section role: theory
- Section role primary: model
- Section role secondary: theory
- Section role tags: ["model", "theory", "assumptions", "data", "estimation"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.371
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.387
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.387
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.16
- Document structure tags: ["mechanism", "abstract", "background", "estimation", "model"]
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
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "hypothesis_development", "model_setup"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "model_setup"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "write_variable_definition", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: table_variable_definition_context
- Formula context role: formula_theory_derivation_context
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "treatment_variable", "moderator_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2023
- Citation span: 2009;2011;2015;2017;2018;2019;2021;2022;2023
- Topic: 脱虚向实
- Topic tags: ["脱虚向实", "real", "绿色", "structural", "economy"]
- Attachment: R75QDTFA
- Parent attachment: 
- Record ID: 8462800d00df-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/R75QDTFA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/R75QDTFA/王遥 et al. 2025 - 绿色金融能否促进经济“脱虚向实”——基于绿色金融改革创新试验区的经验证据.pdf

Inline formula LaTeX preview:

````latex
$1\%$
````

````text
Title: 绿色金融能否促进经济“脱虚向实”——基于绿色金融改革创新试验区的经验证据
Channel: body
Page: 5
Section role: theory
Section role primary: model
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
Content role: agenda_setting
Evidence role: model_derivation
Agent use: write_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_variable_definition_context
Formula context role: formula_theory_derivation_context
Empirical context role: variable_definition
Section path: 绿色金融能否促进经济“脱虚向实” ——基于绿色金融改革创新试验区的经验证据 > (二) 理论分析与研究假设

基于企业外部视角，绿色金融改革创新试验区政策通过强化机构投资者的绿色关注，引导资本流向实体经济。随着环境议题在全球治理中重要性提升，投资者环境责任意识持续深化（姜广省等，2021）。作为我国绿色金融体系创新的重要载体，试验区政策通过构建绿色项目认证标准、完善环境信息披露机制、建立绿色信用评估体系等措施，为机构投资者搭建了兼具规范性和可操作性的投资决策框架，有效提升其对绿色资产的识别能力与配置意愿，进一步强化了其绿色关注的政策驱动力。既有研究总结了机构投资者提高绿色关注的三类动机：一是合法性动机驱使其遵循日趋严格的环境监管要求（蔡贵龙和张亚楠，2023；Starks，2023）；二是风险管理动机促使其规避环境违规引发的资产估值下行风险（史永东和王淏淼，2023；Ho
````

### 55. 暴雨如何冲击城市——来自极端降水与城投债信用利差的证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
- Section role: intro
- Section role primary: intro
- Section role secondary: theory
- Section role tags: ["intro", "theory", "model", "assumptions"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: data_description
- Content role tags: ["literature_gap", "data_description", "mechanism_explanation", "research_question", "background_context"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "theory_framing", "model_setup", "theoretical_assumption"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_model", "explain_formula"]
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
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "research_content_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "claim_citation_mismatch", "citation_not_systematic_risk", "weak_policy_background"]
- Paragraph function: realistic_problem
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2009-2023
- Citation span: 2009;2015;2016;2018;2019;2020;2021;2022;2023
- Topic: chengtou
- Topic tags: ["chengtou", "极端", "投债", "bonds", "降水"]
- Attachment: IQMR53YY
- Parent attachment: 
- Record ID: d40933828761-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IQMR53YY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IQMR53YY/纪 et al. 2025 - 暴雨如何冲击城市——来自极端降水与城投债信用利差的证据.pdf

````text
Title: 暴雨如何冲击城市——来自极端降水与城投债信用利差的证据
Channel: body
Page: 1
Section role: intro
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: research_motivation
Agent use: draft_intro
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: realistic_problem
Logic progression: moderate
Citation support type: citation_cluster
Section path: 暴雨如何冲击城市 > 引言

本文的贡献主要体现在以下三个方面：第一，关于气候风险与城市治理问题，现有研究主要聚焦于环境污染、环保政策与城市环境（邓辉等，2021；潘郭钦等，2023；王欢欢等，2023），以年度数据的分析为主，对于极端气候的关注较少。本文则重点考虑极端气候，并讨论了当地水利设施建设情况在应对极端气候事件冲击时发挥的作用，为应对气候风险、提高城市治理水平提供经验证据。第二，对于气候风险，现有研究主要讨论了其对经济增长、企业经营、商业银行信用风险、房地产价值等方面的影响（Garmaise and Moskowitz，2009；Ortega and Taspinar，2018；Hong et al.，2019；Engle et al.，2020；Choi et al.，2020；刘波等，2021；潘敏等，2022），鲜有文献探究极端气候事件对中国城市经济、风险的影响。在全球变暖的背景下，极端天气越加频发，理解本地经济所受影响、分析应对策略，是应对气候变化、实现双碳目标的重要基础。本文的分析表明，长期来看，提高城市对突发自然灾害的处置能力，能有效降低极端降水的冲击。本文结论为促进城市发展、防范城市风险提供相应策略。第三，关于影响城投债发行信用利差的因素，现有研究多从经济环境、土地财政、政府担保、官员更替等因素展开讨论（罗党论和佘国满，2015；汪莉和陈诗一，2015；钟辉勇等，2016；罗荣华和刘劲劲，2016；张莉等，2018；朱莹和王健，2018；刘晓蕾等，2021）。本文从气候风险角度出发，考虑极端降水事件对城投债发行成本的影响，丰富了城投债定价机制的研究。化解地方政府债务风险是防范系统性金融风险的重要一环，本文以城投债溢价信息为切入点，评估极端降水事件对城投债信用风险的影响，为厘清气候风险与地方债
````

### 56. 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
- Section role: intro
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.31
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.336
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.336
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: data
- Document structure confidence: 0.127
- Document structure tags: ["abstract", "data", "model", "related_work", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "tutorial", "review_article"]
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
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "theory_argument", "hypothesis_development"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "background_context", "literature_synthesis", "survey_taxonomy"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "write_literature_review", "map_literature_taxonomy", "build_theory"]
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
- Design risk tags: ["weak_instrument_check"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2010-2060
- Citation span: 2010;2016;2019;2020;2021;2022;2023;2030;2060
- Topic: 绿色
- Topic tags: ["绿色", "green", "债券", "development", "credit"]
- Attachment: 9KWFG4UR
- Parent attachment: 
- Record ID: d76877c2c2d3-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9KWFG4UR/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9KWFG4UR/张小茜 et al. 2023 - 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角.pdf

````text
Title: 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角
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
Content role: agenda_setting
Evidence role: research_motivation
Agent use: draft_intro
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Section path: ——来自政府监管和环境治理的视角 > 引言

# 绿色债券有利于降低企业融资成本吗

# ——来自政府监管和环境治理的视角

张小茜 王志伟 (浙江大学经济学院, 浙江杭州 310058)

摘 要:基于2010～2021年发行的公司债、企业债、中期票据和短期融资券数据,本文探讨绿色债券是否存在“绿色溢价”及其对企业融资成本的影响。研究发现,债券的绿色属性使企业融资成本显著降低6.7-16.3个基点,减少三废排放和提高绿色创新能力更有助于增强绿色债券降低融资成本的信号作用。本文揭示了政府监管和环境治理的纠偏效果:在政府监管强、环保投入高、环境污染少的地区,重污染企业发行绿色债券更受投资者认可、降低融资成本作用更强;进一步研究显示,可视型公共品(城市的建成区绿化覆盖率和建成区绿地率)有利于公司发行绿色债券、降低融资成本。本文从绿色债券发行角度丰富了绿色金融的微观经济效益,支持“有为政府”在促进企业绿色转型和经济高质量发展的积极作用,为完善绿色金融体系提供有益参考。

关键词: 绿色债券; 企业融资成本; 公共品; 多维工具变量

JEL 分类号: G32, G38 文献标识码: A 文章编号: 1002-7246(2023)09-0094-18

## 一、引言

党的二十大报告指出推动经济社会发展绿色化、低碳化是实现高质量发展的关键环节。中国自2016年加入《巴黎协定》成为缔约国之一，2020年明确提出2030年“碳达峰”、2060
````

### 57. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: body
- Page: 7
- Distance: strict_cache_score:7.638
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

### 58. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 13
- Distance: strict_cache_score:7.638
- Section role: references
- Section role primary: case_study
- Section role secondary: other
- Section role tags: ["case_study", "other", "implications", "conclusion", "references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "case_evidence"]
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
- Identification family: observational
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: contribution_statement
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2011-2081
- Citation span: 2011;2081
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Inline formula LaTeX preview:

````latex
$33^{\circ}$; $1\%$
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: body
Page: 13
Section role: references
Section role primary: case_study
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
Content role: citation_anchor
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Identification family: observational
Variable role: index_component
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: contribution_statement
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 参考文献

Inline formula LaTeX: $33^{\circ}$

## 4.4 异质性分析

此部分从金融发展水平、教育水平和医疗服务水平的角度, 分析极端气温对商业健康保险市场发展影响的异质性, 以检验假设 2、假设 3 和假设 4.

## 4.4.1 金融发展水平

本文通过分组回归的方式, 分析在不同金融发展水平的地区, 健康险保险市场对温度变化反应的差异. 本文参考相关文献, 以金融机构贷款余额除以 GDP 的比值作为衡量金融发展程度 (FinDev) 的指标 (杨友才, 2011). 若每年地级市金融发展程度高于该年全国中位数, 则定义为
````

### 59. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 7
- Distance: strict_cache_score:7.638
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

### 60. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 9
- Distance: strict_cache_score:7.638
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

### 61. 地方绿色信贷贴息政策效果研究——基于财政与金融政策协调视角

- Channel: body
- Page: 9
- Distance: strict_cache_score:7.638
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

### 62. 数字化转型如何赋能企业绿色创新发展

- Channel: body
- Page: 4
- Distance: strict_cache_score:7.638
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "data"]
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
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: model_setup
- Content role tags: ["literature_gap", "model_setup", "method_procedure", "measurement_design", "data_description"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "theory_framing"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "write_variable_definition", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: table_variable_definition_context
- Formula context role: formula_theory_derivation_context
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2007-2023
- Citation span: 2007;2011;2012;2020;2021;2023
- Topic: enterprises
- Topic tags: ["enterprises", "数字化", "转型", "绿色", "digital"]
- Attachment: AKNGUPY7
- Parent attachment: 
- Record ID: 49cf4fc2a6b2-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AKNGUPY7/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AKNGUPY7/王海 et al. 2023 - 数字化转型如何赋能企业绿色创新发展.pdf

Inline formula LaTeX preview:

````latex
$1\%$
````

````text
Title: 数字化转型如何赋能企业绿色创新发展
Channel: body
Page: 4
Section role: theory
Document structure: related_work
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
Evidence role: model_derivation
Agent use: write_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_variable_definition_context
Formula context role: formula_theory_derivation_context
Empirical context role: variable_definition
Section path: 数字化转型如何赋能企业绿色创新发展* > (二)理论分析

再次，数字化转型将吸引政府财政支持，助力绿色创新活动开展。传统经济环境中存在的信息不对称问题使得政府难以精准识别资金支持对象。这就容易使得企业因政府支持力度不足而缺乏绿色创新动力，而数字化转型能够通过大数据等数字技术提高企业信息透明度，促使企业向政府决策部门发送较为真实的绿色发展信息，由此降低政府与企业之间的沟通成本、畅通政企间信息传递渠道，从而加强政府利用税收优惠政策支持企业绿色创新发展的意愿。此时，政府在税收优惠等方面的支持不仅会增加企业营运资本、拓宽企业现金流、降低绿色创新成本（Acemoglu et al, 2012；王海、尹俊雅, 2021），还将释放出基于政府信用的技术认证和监管认证双重信号，促使社会资本加大对企业绿色创新的资金支持，由此缓解企业绿色创新资金匮乏等问题。

最后，数字化转型将提升企业融资能力，缓解企业绿色融资难题。受制于企业环境信息披露不完善以及资金使用流向监管难等问题
````

### 63. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 2
- Distance: strict_cache_score:7.638
- Section role: theory
- Section role primary: intro
- Section role secondary: theory
- Section role tags: ["intro", "theory", "model", "assumptions", "data"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "research_motivation", "research_gap", "theory_framing"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "draft_intro", "position_research_gap", "build_theory"]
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
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2008-2023
- Citation span: 2008;2012;2014;2015;2017;2018;2019;2021;2022;2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: body
Page: 2
Section role: theory
Section role primary: intro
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
Content role: agenda_setting
Evidence role: data_source
Agent use: write_methods
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 气候政策不确定性与中国企业升级困境 > 理论分析与研究假设

第三，揭示了气候政策不确定性抑制企业全要素生产率的机制，为政府部门制定积极稳妥的气候政策并适度保持政策稳定性提供了理论依据。异质性分析发现，在知识产权保护制度和绿色金融支持制度比较完善的样本中，气候政策不确定性的生产率抑制效应得到一定程度的缓解。这揭示了可能的纾困机制，即可以通过其他配套政策工具（如绿色金融支持、创新研发支持等），减弱气候政策不确定性对企业投资、绿色创新等活动的冲击，最终缓解企业升级困境。

## 二、理论分析与研究假设

气候政策不确定性如何影响企业的全要素生产率?实物期权理论认为,面对不确定的环境,企业会调整自身的投资组合以获得最大的期权价值(Kellogg, 2014)。但不同的投资组合往往会对企业生产率产生差异化的影响(Bloom 等, 2019)。基于这一理论框架,本文将两者之间的作用渠道归纳为实体投资挤出、绿色创新挤出以及金融投资挤入三条。

从实体投资活动来看，由于这类生产性投资会受到气候政策的直接影响，在政策不确定性的冲击下，其沉没成本较高(Fuss等，2008)。根据实物期权理论，较低的灵活性会降低实体投资的期权价值。不仅如此，面对不确定的政策，投资者信心也会随之下降，支付溢价的意愿减弱，实体投资的期权价值会进一步下降。但同时，实体投资的等待期权价值会增加，延迟决策等待确定的政策信息成为更优选择(刘贯春等，2019)，最终导致管理者趋于风险规避，挤出实体投资
````

### 64. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 9
- Distance: strict_cache_score:7.638
- Section role: case_study
- Section role primary: case_study
- Section role secondary: mechanism
- Section role tags: ["case_study", "mechanism"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "case_evidence"]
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
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2006-2023
- Citation span: 2006;2012;2015;2017;2018;2021;2022;2023
- Topic: 气候
- Topic tags: ["气候", "不确定性", "政策", "异质性", "生产率"]
- Attachment: HUBJQASI
- Parent attachment: 
- Record ID: 6a2bbb2391dc-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HUBJQASI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HUBJQASI/汪顺 et al. 2024 - 气候政策不确定性与中国企业升级困境.pdf

Inline formula LaTeX preview:

````latex
$p$; $1\%$; $2b$
````

````text
Title: 气候政策不确定性与中国企业升级困境
Channel: body
Page: 9
Section role: case_study
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财经研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Identification family: observational
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 气候政策不确定性与中国企业升级困境 > 风险传导异质性

## 五、进一步分析

## (一)作用机制分析

上文研究表明，气候政策不确定性会造成企业升级困境，显著抑制企业全要素生产率提升，但尚未探讨两者之间的具体作用机制。在实物期权理论框架下，气候政策不确定性会影响企业各类投资选择的期权价值，从而影响企业的投资结构，最终影响企业全要素生产率。结合上文理论分析，本文主要从实体投资挤出、绿色创新挤出以及金融投资挤入三个方面来分析气候政策不确定性影响企业全要素生产率的机制。

参考江艇(2022)对于机制检验的建议, 本文基于实物期权理论框架, 考察了气候政策不确定性对企业投资选择的影响。基于 Richardson(2006)的投资效率模型, 本文测算了企业的实体投资不足指标, 当估计得到的残差小于零时, 企业存在投资不足(Underinv), 以此作为实体投资挤出效应的代理变量。参考刘金科和肖翊阳(2022)的做法, 本文采用当年的绿色专利申请情况来衡量企业的绿色创新(Ginno)。此外, 本文使用金融资产
````

### 65. 企业大数据应用对ESG评价的影响

- Channel: body
- Page: 10
- Distance: strict_cache_score:7.638
- Section role: assumptions
- Section role primary: assumptions
- Section role secondary: data
- Section role tags: ["assumptions", "data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.439
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.389
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.389
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.287
- Document structure tags: ["data", "related_work", "estimation", "abstract", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.846
- Document genre tags: ["research_article", "review_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "concept_definition", "hypothesis_development"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "model_setup"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "write_variable_definition", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: table_variable_definition_context
- Formula context role: formula_theory_derivation_context
- Empirical context role: variable_definition
- Model family: panel_regression
- Identification family: panel
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1995-2024
- Citation span: 1995;2014;2017;2019;2020;2021;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "big", "use", "企业", "应用"]
- Attachment: YJF5M52U
- Parent attachment: 
- Record ID: 83baa57810a6-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YJF5M52U/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YJF5M52U/柏淑嫄 et al. 2024 - 企业大数据应用对ESG评价的影响.pdf

Inline formula LaTeX preview:

````latex
$1\%$
````

````text
Title: 企业大数据应用对ESG评价的影响
Channel: body
Page: 10
Section role: assumptions
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: model_derivation
Agent use: write_model
Model family: panel_regression
Identification family: panel
Variable role: index_component
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_variable_definition_context
Formula context role: formula_theory_derivation_context
Empirical context role: variable_definition
Section path: 企业大数据应用对 ESG 评价的影响 > （二）研究假设

假设3:位于传统文化影响深厚地区的企业,大数据应用对ESG评价的影响更显著。

第二，环境规制情境下企业大数据应用对企业ESG评价的影响。首先，环境规制能促进企业大数据应用。根据波特假说，严格且合适的环境规制能促进企业技术创新（Porter and Van der Linde，1995）。有研究发现严格的环境规制能促进企业环境资本和研发资本积累，而过于宽松的环境规制会导致环境研发投入产生挤出效应(刘金科和肖翊阳，2022)。故严格的环境规制能倒逼企业借助大数据技术，在行业绿色创新竞争中占据领先地位，凭借绿色创新成果规避行业环境规制成本，从而获得市场竞争的绝对优势。其次，环境规制能强化企业大数据应用对企业ESG表现的影响。一方面，严格的环境规制通过提高环保监管标准，增加污染行业环境治理成本，迫使市场淘汰绿色技术落后的企业，间接提高行业整体技术创新效率(李青原和肖泽华，2020)。由此可见，严格的环境规制增加了重污染行业企业面临的市场竞争压力，逼迫企业依靠大数据技术对行业和地
````

### 66. 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:7.638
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

### 67. 企业数字化与ESG履责

- Channel: body
- Page: 3
- Distance: strict_cache_score:7.638
- Section role: other
- Section role primary: other
- Section role secondary: model
- Section role tags: ["other", "model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.36
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.4
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.4
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.203
- Document structure tags: ["data", "model", "results", "abstract", "case_study"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: concept_definition
- Content role tags: ["research_question", "concept_definition", "theory_argument", "hypothesis_development", "model_setup"]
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
- Model family: index_measurement
- Identification family: observational
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "measurement_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2010-2023
- Citation span: 2010;2011;2021;2022;2023
- Topic: esg
- Topic tags: ["esg", "enterprise", "履责", "climate", "digitalization"]
- Attachment: I2I7WF4B
- Parent attachment: 
- Record ID: 8a9e129d1898-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I2I7WF4B/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I2I7WF4B/李志军 et al. 2024 - 企业数字化与ESG履责.pdf

Inline formula LaTeX preview:

````latex
$(LnDT)$; $\times 100$; $(PerDT)$; $LnDT/PerDT$; $t + 1$; $t$; $\alpha_{1}$
````

````text
Title: 企业数字化与ESG履责
Channel: body
Page: 3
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
Content role: research_question
Evidence role: model_specification
Agent use: design_regression_model
Model family: index_measurement
Identification family: observational
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 企业数字化与 ESG 履责* > （一）描述性统计分析

假说 1b：其他条件不变情况下，企业数字化不利于增进 ESG 履责。

## 三、研究设计

## （一）样本选择与数据来源

考虑到我国企业数字化转型趋势主要呈现于2010年之后（袁淳等，2021），本文以2011-2021年中国A股上市公司为研究样本。企业ESG履责数据采用华证ESG评级来测度，该评级数据来自Wind数据库；企业数字化数据、其他财务数据来自CSMAR数据库。本文研究中剔除了金融业和财务数据缺失的样本，最后获得28633个有效公司样本。

## （二）主要变量定义

## 1. 企业 ESG 履责的测度

借鉴方先明和胡丁（2023）、李甜甜和李金甜（2023）研究，本文采用华证 ESG 评级来刻画企业 ESG 履责（ESG）。华证 ESG 评级由上海华证指数信息服务有限公司开发和构建，其是以 ESG 理论框架和实践经验为基础，结合我国国情和资本市场的实际情况构建的企业 ESG 评价指标。并且，华
````

### 68. 东道国气候风险与中国对外直接投资

- Channel: body
- Page: 8
- Distance: strict_cache_score:7.638
- Section role: other
- Section role primary: other
- Section role secondary: model
- Section role tags: ["other", "model", "data", "mechanism"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: concept_definition
- Content role tags: ["agenda_setting", "concept_definition", "hypothesis_development", "model_setup", "measurement_design"]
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
- Model family: logit_probit
- Identification family: fixed_effects
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2024
- Citation span: 2009;2010;2014;2018;2020;2021;2022;2023;2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

Inline formula LaTeX preview:

````latex
$*$; $10\%$; $5\%$; $1\%$; $^{②}$; $\beta_{k}$
````

````text
Title: 东道国气候风险与中国对外直接投资
Channel: body
Page: 8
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
Content role: agenda_setting
Evidence role: model_specification
Agent use: design_regression_model
Model family: logit_probit
Identification family: fixed_effects
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 东道国气候风险与中国对外直接投资* > 调整固定效应

Inline formula LaTeX: $*$; $*$; $*$; $10\%$; $5\%$; $1\%$

## (二)稳健性检验

## 1. 调整固定效应

本文在基准回归中控制了国家、企业和年份固定效应，但考虑到企业特征可能对投资行为产生影响，若不对其加以控制，则可能遗漏企业层面随时间和国家而变化的重要因素。虽然可以通过加入控制变量排除部分企业层面因素的影响，但为避免由于存在缺失值导致样本量损失，此处参考Bai(2009)的做法，在基准回归的基础上加入企业一国家、企业一年份交叉固定效应，进一步控制企业层面随国家、时间而变化的不可观测变量的影响，回归结果表明， $^{②}$ 在进一步控制交叉固定效应后，核心解释变量系数仍显著为负,与基准回归结果保持一致。

Inline formula LaTeX: $^{②}$

## 2. 替换核心解释变量

本文通过替换核心解释变量进行稳健性检验，此处参考Chen et al
````

### 69. 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角

- Channel: body
- Page: 5
- Distance: strict_cache_score:7.638
- Section role: estimation
- Section role primary: data
- Section role secondary: estimation
- Section role tags: ["data", "estimation", "results"]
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
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "hypothesis_development", "model_setup"]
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
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2002-2023
- Citation span: 2002;2003;2005;2019;2021;2022;2023
- Topic: green
- Topic tags: ["green", "外部性", "绿色", "innovation", "异质性"]
- Attachment: YCGQJLXI
- Parent attachment: 
- Record ID: 91e25a9d6b89-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YCGQJLXI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YCGQJLXI/王辉 et al. 2024 - 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角.pdf

Inline formula LaTeX preview:

````latex
$Y_{it}$; $coope_{it}$; $\beta_{1}$; $X_{it}$; $\mu_{i}$; $\sigma_{t}$; $\varepsilon_{it}$
````

````text
Title: 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角
Channel: body
Page: 5
Section role: estimation
Section role primary: data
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
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 公共科研机构绿色研发介入与企业绿色创新 ——基于环境外部性视角 > 基准回归

(2)基于绿色技术研发领域的异质性分析。随着环境领域研发重点的转移,绿色技术研发重点领域也随之改变(Venselaar et al., 2005),实现该领域技术突破有助于企业把握市场机会、培育竞争优势(陈诗一和祁毓, 2022)。具体而言:一是重点关注的绿色技术更加符合市场需求和绿色低碳转型的需要,是社会迫切关注的技术领域,其发展环境较好,政策支持力度较大,更能获得外部资源支持(于亚卓等, 2021);二是重点关注的绿色技术应用潜力大、推广价值高、成果转化率高,更加符合环境政策要求和环保导向。合作研发此类技术是企业履行社会责任的表现,能够向外界释放积极信号,更易获得外界支持,从而更有利于企业绿色创新。因此,选择绿色技术重点领域进行研发合作,其绿色创新驱动效果可能更强。

(3)基于企业绿色研发基础的异质性分析。企业知识
````

### 70. 碳排放权交易机制的供应链传导效应——基于供应商绿色创新的视角

- Channel: body
- Page: 6
- Distance: strict_cache_score:7.638
- Section role: robustness
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results", "robustness", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.456
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.439
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.439
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: case_study
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: data
- Document structure confidence: 0.233
- Document structure tags: ["mechanism", "data", "model", "case_study", "robustness"]
- Document genre: commentary
- Document genre primary: commentary
- Document genre secondary: research_article
- Document genre confidence: 0.417
- Document genre tags: ["commentary", "research_article", "review_article"]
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
- Content role tags: ["agenda_setting", "literature_gap", "hypothesis_development", "method_procedure", "data_description"]
- Evidence role: estimation_strategy
- Evidence role primary: estimation_strategy
- Evidence role secondary: data_source
- Evidence role tags: ["estimation_strategy", "data_source", "data_variable_definition", "empirical_finding", "robustness_evidence"]
- Agent use: write_identification
- Agent use primary: write_identification
- Agent use secondary: explain_formula
- Agent use tags: ["write_identification", "explain_formula", "write_methods", "extract_data_sources", "interpret_results"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_estimator_context
- Table context role: table_data_description_context
- Formula context role: formula_estimator_context
- Empirical context role: data_description
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2016-2024
- Citation span: 2016;2019;2023;2024
- Topic: green
- Topic tags: ["green", "innovation", "carbon", "mechanisms", "supply"]
- Attachment: KXREJS9E
- Parent attachment: 
- Record ID: 96b3c6c247e5-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KXREJS9E/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KXREJS9E/李颖 et al. 2025 - 碳排放权交易机制的供应链传导效应——基于供应商绿色创新的视角.pdf

Inline formula LaTeX preview:

````latex
$Treat \times Time$; $TIME_{T}$; $1\%$
````

````text
Title: 碳排放权交易机制的供应链传导效应——基于供应商绿色创新的视角
Channel: body
Page: 6
Section role: robustness
Section role primary: estimation
Document structure: mechanism
Document genre: commentary
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: estimation_strategy
Agent use: write_identification
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: mechanical_rewrite_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: method_precedent
Context role: formula_estimator_context
Table context role: table_data_description_context
Formula context role: formula_estimator_context
Empirical context role: data_description
Section path: ——基于供应商绿色创新的视角* > 稳健性检验

## （三）基准回归

客户被纳入碳排放权交易试点对供应商绿色创新的基准回归结果如表3所示。在列（1）中，回归模型控制了上文提及的控制变量，同时加入年度固定效应，可以发现 $Treat \times Time$ 的系数为0.023，在10%水平上显著，表明考虑时变差异后，本文的假说成立。在第（2）列中，模型进一步控制个体固定效应，此时 $Treat \times Time$ 的系数为0.051，在1%水平上显著，表明基准回归结果并非由于忽略个体层面非时变因素的影响所形成。而且 $Treat \times Time$ 提高1个单位标准差，供应商绿色创新平均提高2.43%，具有统计显著性和经济显著性。综上，客户被纳入碳排放权交易试点后会显著增强供应商的绿色创新水平，本文提出的研究假说得到验证。

Inline formula LaTeX: $Treat \times Time$; $Treat \ti
````

### 71. 金融秩序维护与企业ESG表现——来自金融司法审判的证据

- Channel: body
- Page: 6
- Distance: strict_cache_score:7.638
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

### 72. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: body
- Page: 16
- Distance: strict_cache_score:7.638
- Section role: references
- Section role primary: references
- Section role secondary: abstract
- Section role tags: ["references", "abstract"]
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
- Chinese policy discourse: True
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "abstract_summary", "research_gap", "index_measurement"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "draft_abstract", "position_research_gap", "draft_intro"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: citation_support_logic
- Contribution role tags: ["citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2016-2026
- Citation span: 2016;2019;2020;2021;2023;2024;2025;2026
- Topic: climate
- Topic tags: ["climate", "corporate", "innovation", "异质性", "适应"]
- Attachment: CGXJE5SG
- Parent attachment: 
- Record ID: a010d82b2dc1-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CGXJE5SG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CGXJE5SG/邹梦琪 et al. 2026 - 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验.pdf

````text
Title: 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验
Channel: body
Page: 16
Section role: references
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: moderation
Variable role: index_component
Contribution role: citation_support_logic
Quality risk: claim_citation_mismatch
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: ——基于气候适应型城市建设的准自然实验* > 主要参考文献

## 六、研究结论

生态兴，则文明兴。应对气候变化已成为我国经济高质量发展的关键议题。与减缓气候变化相比，适应气候变化于当前而言更为现实和紧迫。本文以我国气候适应型城市建设试点为研究场景，考察了适应气候变化政策对企业创新的影响。研究发现，试点能够显著提升企业创新水平。且这一发现经过一系列稳健性检验后依然成立。其主要通过降低企业面临的环境不确定性、加大政府支持和增强企业韧性来实现。这一促进作用在国有企业、重污染企业和动态能力较强的企业，气候风险较大、原有适应能力不足的区域，以及地方政府财力充足、治理能力强、财政分权程度低的样本中更为显著。进一步分析显示，试点能够提升企业创新质效，提高企业生产效率与预期价值，并产生积极的区域溢出效应。

## 基于上述发现，本文有如下研究建议：

第一，应充分认识气候适应型城市建设在推动高质量发展中的重要作用，推动其纵深发展。气候适应型城市建设不仅是应对全球气候变化、保障城市可持续发展的关键举措，更是促进绿色低碳转型、提升城市综合竞争力的重要途径。研究发现，气候适应型城市建设能够有效激发企业创新。因此，建议进一步深化试点，全面提升城市气候适应能力，为企业等市场主体的高质量发展夯实环境基础，推动应对气候变化与经济高质量发展协同并进。

第二，在深化气候适应型城市建设，促进企业高质量发展的过程中，为确保各项措施有效实施和持续推进，必须重视并解决以下关键问题：

一是从地方财力保障、治理能力与央地协同入手，保障政策稳步推进。
````

### 73. 绿色金融助推企业绿色技术创新的演化博弈动态分析和实证研究

- Channel: body
- Page: 11
- Distance: strict_cache_score:7.638
- Section role: results
- Section role primary: results
- Section role secondary: assumptions
- Section role tags: ["results", "assumptions", "model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.268
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.271
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.271
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.25
- Document structure tags: ["model", "results", "related_work", "abstract", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "review_article"]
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
- Content role tags: ["research_question", "agenda_setting", "literature_map", "literature_gap", "concept_definition"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "empirical_finding"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "write_variable_definition", "extract_data_sources"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: table_variable_definition_context
- Formula context role: formula_theory_derivation_context
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "moderator_variable", "control_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 2007-2023
- Citation span: 2007;2018;2019;2020;2021;2022;2023
- Topic: green
- Topic tags: ["green", "绿色", "innovation", "development", "finance"]
- Attachment: YRQQTJ42
- Parent attachment: 
- Record ID: aa692dc06f0a-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YRQQTJ42/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YRQQTJ42/周肖肖 et al. 2023 - 绿色金融助推企业绿色技术创新的演化博弈动态分析和实证研究.pdf

Inline formula LaTeX preview:

````latex
$1\%$; $treated_{i} \times time_{t}^{②}$; $X_{it}$; $^{①}$
````

````text
Title: 绿色金融助推企业绿色技术创新的演化博弈动态分析和实证研究
Channel: body
Page: 11
Section role: results
Document structure: model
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
Evidence role: model_derivation
Agent use: write_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: frontier_map
Quality risk: sample_only_contribution_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: literature_stream
Context role: formula_theory_derivation_context
Table context role: table_variable_definition_context
Formula context role: formula_theory_derivation_context
Empirical context role: variable_definition
Section path: 绿色金融助推企业绿色技术创新的 演化博弈动态分析和实证研究 > 政策作用结果分析

假说2:流动性债务融资和企业利润是《指引》激励污染企业进行绿色技术创新重要的正向传

导机制。

尽管理论模型中仅明确从是否污染的异质性区分不同企业的创新行为差异，然而，在模型设计中，本文指出企业规模及其产权性质都对企业绿色创新行为产生影响(见假设7)，同时也影响企业的绿色创新风险。接下来，本文对企业所有制和规模的异质性展开进一步分析。由于企业所有制的区别，承担更多国家政策导向型任务的国有企业相较于民营企业的融资约束更小，拥有更加丰富的创新资源，易形成比民营企业更多的创新产出(于连超等，2019)；民营企业由于绿色技术创新的不确定性，以及面临更大的融资约束和收益不确定性风险，导致其为确保企业收益降低研发支出，从而削弱其绿色产出。关于企业规模差异，规模大的企业具有较强的抗风险能力和研发实力，其融资方式更灵活，有利于企业绿色技术创新；而规模较小的企业出于风险
````

### 74. 碳中和管理的绿色创新效应研究——来自中国上市公司的经验证据

- Channel: body
- Page: 12
- Distance: strict_cache_score:7.638
- Section role: references
- Section role primary: data
- Section role secondary: references
- Section role tags: ["data", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.466
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.213
- Document structure tags: ["data", "model", "results", "abstract", "case_study"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.75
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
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
- Variable role tags: ["dependent_variable", "independent_variable", "moderator_variable", "control_variable", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: non_academic_expression_risk
- Quality risk tags: ["non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: measurement_precedent
- Citation year range: 1984-2024
- Citation span: 1984;2021;2022;2023;2024
- Topic: carbon
- Topic tags: ["carbon", "neutrality", "green", "碳中", "innovation"]
- Attachment: DLEDFNHT
- Parent attachment: 
- Record ID: b2b93fc12e0e-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DLEDFNHT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DLEDFNHT/耀友福 et al. 2024 - 碳中和管理的绿色创新效应研究——来自中国上市公司的经验证据.pdf

Inline formula LaTeX preview:

````latex
$CNP\_res$; $CNP\_adj$
````

````text
Title: 碳中和管理的绿色创新效应研究——来自中国上市公司的经验证据
Channel: body
Page: 12
Section role: references
Section role primary: data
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
Content role: citation_anchor
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: identification_contribution
Quality risk: non_academic_expression_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: ——来自中国上市公司的经验证据* > 主要参考文献

## 1. 内生性控制

（1）工具变量法。在碳中和管理影响的情景下，可能还存在某些不可观测的因素或互为因果关系问题，本文尝试采用工具变量来克服这一内生性。借鉴张兵兵等（2024）的研究基础上，采用1984年我国各城市的邮电数据作为企业碳中和管理的工具变量。同时考虑到历史邮电数据为截面数据，不能直接用于面板数据的工具变量检验分析，因此借鉴肖土盛等（2022）的研究方法，通过引入一个时间序列变量（即企业最早一期碳中和管理）与各城市邮电数据的交互项来构建面板工具变量（CNP_IV）。采用该工具变量控制内生性后，主要结论亦稳健。

(2）Heckman两阶段法。碳中和管理事项披露可能具有选择性，因此采用Heckman两阶段法来缓解可能存在的样本选择性偏差。具体在第一阶段中，以碳中和管理
````

### 75. 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究

- Channel: body
- Page: 11
- Distance: strict_cache_score:7.638
- Section role: robustness
- Section role primary: robustness
- Section role secondary: mechanism
- Section role tags: ["robustness", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.382
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.394
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.394
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.203
- Document structure tags: ["mechanism", "abstract", "data", "model", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "review_article"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: theory_argument
- Content role tags: ["concept_definition", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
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
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "mechanism_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: robustness_logic
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2025
- Citation span: 2009;2011;2012;2015;2017;2020;2021;2023;2025
- Topic: 退市
- Topic tags: ["退市", "delisting", "risk", "战略", "企业"]
- Attachment: 7RBAL545
- Parent attachment: 
- Record ID: c364cc86dac2-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7RBAL545/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7RBAL545/熊 et al. 2026 - 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究.pdf

Inline formula LaTeX preview:

````latex
$t+1$; $t+2$; $^{①}$
````

````text
Title: 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究
Channel: body
Page: 11
Section role: robustness
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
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
Design risk: possible_collinearity_stack
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: robustness_logic
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 退市风险与企业战略选择 > 稳健性检验①

由于选取的2个工具变量均为省级层面的指标,因此本文在回归模型中加入省级层面的固定效应来剔除省级层面不可观测变量对回归结果的影响。回归结果显示,第一阶段工具变量回归的F统计量均大于10,并且通过了弱工具变量检验和不可识别检验,说明工具变量的有效性。第二阶段回归结果显示,退市风险和退市风险程度对企业战略激进度的影响均在1%的水平上显著为正,与基准回归的研究结论一致。

(3)替换自变量的衡量方式。本文主要根据退市指标来衡量上市公司退市风险和退市风险程度,这部分稳健性检验将交易类退市指标的触及规则放宽,将基准变量定义中股票成交量指标改变为连续30个交易日累计股票成交量低于对应规模的股数、股票收盘价改变为当期出现过股票收盘价低于股票面值或者1元的情况、股票市值指标变化为当期出现过股票收盘市值低于3亿元等条件,形成指标Risk1和Riskc1,代入式(1)重新回归。结果显示,Risk1和Riskc1的回
````

### 76. 政策试点不确定性与绿色差异化创新——基于碳交易政策试点的经验证据

- Channel: body
- Page: 8
- Distance: strict_cache_score:7.638
- Section role: other
- Section role primary: other
- Section role secondary: case_study
- Section role tags: ["other", "case_study", "data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.242
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.291
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.291
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.217
- Document structure tags: ["data", "model", "theory", "related_work", "experiment"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.846
- Document genre tags: ["research_article", "review_article"]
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
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "proof_derivation"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "case_evidence"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "extract_data_sources", "interpret_results"]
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
- Model family: did
- Identification family: did
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "treatment_variable", "index_component"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "formalization_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1980-2024
- Citation span: 1980;2019;2020;2021;2022;2023;2024
- Topic: 试点
- Topic tags: ["试点", "institutional", "innovation", "policy", "政策"]
- Attachment: XAQZXYUM
- Parent attachment: 
- Record ID: c7796e135c91-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/XAQZXYUM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/XAQZXYUM/樊燕萍 et al. 2024 - 政策试点不确定性与绿色差异化创新——基于碳交易政策试点的经验证据.pdf

Inline formula LaTeX preview:

````latex
$F\_Patecite$
````

````text
Title: 政策试点不确定性与绿色差异化创新——基于碳交易政策试点的经验证据
Channel: body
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
Content role: agenda_setting
Evidence role: model_derivation
Agent use: write_model
Model family: did
Identification family: did
Variable role: independent_variable
Design risk: parallel_trends_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_data_description_context
Formula context role: formula_theory_derivation_context
Empirical context role: data_description
Section path: ——基于碳交易政策试点的经验证据* > （一）行业竞争程度

本文采用未来一期的绿色发明专利被引用次数作为变量（ $F\_Patecite$ ），表5第（3）列的结果表明，绿色差异化创新与未来一期绿色专利被引用次数呈显著正相关关系，表明本文指标能有效识别具有实质性、影响力的绿色创新。

Inline formula LaTeX: $F\_Patecite$

## 2. 变量替换

## (1) 词频衡量偏误的处理

本文对解释变量进行以下替换：①Z-Score 标准化处理（Green_DSTR2）。借鉴张德涛等（2024）的做法，采用 Z-Score 标准化法对“绿色技术”与“差异化战略”总词频数与年报总词数的比值标准化，以消除量纲的影响。②词频的对数化处理（Green_DSTR3）。借鉴李志军等（2024）的做法，对“绿色技术”与“差异化战略”总词频数加 1 取自然对数，以缓解极端值影响。表 6 中 PanelA 第（1）、（2）列的结果表明，解释变量
````

### 77. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:7.638
- Section role: theory
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "theory", "model", "assumptions"]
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
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: method_procedure
- Content role tags: ["literature_gap", "method_procedure", "measurement_design", "data_description", "identification_logic"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "literature_synthesis", "review_synthesis", "survey_taxonomy"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "write_literature_review", "map_literature_taxonomy", "build_theory"]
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
- Model family: optimization
- Identification family: matching_psm
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "non_academic_expression_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2007-2025
- Citation span: 2007;2010;2014;2015;2017;2020;2021;2023;2024;2025
- Topic: 并购
- Topic tags: ["并购", "风险", "跨境", "企业", "气候"]
- Attachment: NRC2TRDU
- Parent attachment: 
- Record ID: d2f9c5f54f01-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NRC2TRDU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NRC2TRDU/谭小芬 et al. 2026 - 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据.pdf

````text
Title: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据
Channel: body
Page: 3
Section role: theory
Section role primary: intro
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财贸经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: research_motivation
Agent use: draft_intro
Model family: optimization
Identification family: matching_psm
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据* > 理论模型与研究假说

本文使用2007—2024年Wind数据库的公司财务数据、汤森路透和BvD数据库的跨境并购数据，结合企业及目标公司的物理风险指标，实证检验双边气候风险对企业跨境并购的影响。研究发现，企业物理风险上升显著提高其向低气候风险目标跨境并购的概率，降低向高气候风险目标的并购倾向。影响机制结果表明，实物期权机制下，物理风险上升加剧营业成本压力、削弱经营稳定性从而降低企业投资能力，促使企业在并购中优先削减对高风险东道国的投资，增加向低风险目标的并购以进行风险对冲。资产不可转移程度越高、城市气候韧性越强，实物期权机制的约束效应就越强。增长期权机制下，物理风险上升通过强化管理层气候风险感知，促使其向低风险目标企业跨境并购来优化全球投资组合。高成长性企业受到物理风险冲击后的气候风险感知更强。在识别两种机制的相对重要性上，本文发现增长期权机制占主导。

异质性分析表明,物理风险对低气候风险型跨境并购的推动作用在东部地区、市场化程度更高、开放水平更高的地区、气候脆弱性行业,以及东道国气候风险抵御能力更强时表现得更为显著。经济后果检验发现,向低风险目标并购可提升企业ESG表现、降低未来盈利波动性并改善长期绩效。此外,物理风险会重塑企业的境内外投资选择,不仅驱动跨境并购,还
````

### 78. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: body
- Page: 9
- Distance: strict_cache_score:7.638
- Section role: model
- Section role primary: data
- Section role secondary: model
- Section role tags: ["data", "model"]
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: hypothesis_development
- Content role tags: ["agenda_setting", "hypothesis_development", "model_setup", "method_procedure", "measurement_design"]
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
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_not_systematic_risk
- Quality risk tags: ["citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 1991-2024
- Citation span: 1991;2006;2007;2021;2023;2024
- Topic: 并购
- Topic tags: ["并购", "风险", "跨境", "企业", "气候"]
- Attachment: NRC2TRDU
- Parent attachment: 
- Record ID: d2f9c5f54f01-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NRC2TRDU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NRC2TRDU/谭小芬 et al. 2026 - 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据.pdf

Inline formula LaTeX preview:

````latex
$1\%$; $66.80\%$; $(cpri)$; $10\%$; $90\%$; $95\%$; $5\%$; $cpri$; $gcpri$; $lowforeign$
````

````text
Title: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据
Channel: body
Page: 9
Section role: model
Section role primary: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财贸经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: model_specification
Agent use: design_regression_model
Identification family: matching_psm
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_not_systematic_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: literature_stream
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据* > 模型设定

由此,本文提出如下假说3。

假说3:企业的成长性越强,实物期权效应越弱,物理风险上升对其跨境并购低气候风险企业的推动作用就越强。

## 四、研究方法与数据说明

## (一)数据来源及样本处理

本文选取沪深两市A股上市公司2007—2024年的数据作为研究样本。起始年份为2007年，一是因为中国在2007年使用了新的会计准则，与2006年及之前的财务指标不一致(谢申祥等,2024)；二是基于数据可得性，衡量东道国转型风险的气候变化绩效指数的公布始于2007年。气候数据来自美国国家海洋和大气管理局（NOAA）。公司层面的财务数据来自Wind数据库，本文做以下处理：(1)剔除ST、PT和*ST企业；(2)剔除财务指标特殊的金融行业企业；(3)剔除存在控制变量缺失值的企业样本；(4)对所有连续
````

### 79. 金融错配与经济低碳转型

- Channel: body
- Page: 11
- Distance: strict_cache_score:7.638
- Section role: data
- Section role primary: data
- Section role secondary: estimation
- Section role tags: ["data", "estimation", "results", "mechanism"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.478
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.434
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.434
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.224
- Document structure tags: ["model", "abstract", "theory", "results", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 经济科学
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
- Variable role tags: ["dependent_variable", "independent_variable", "mechanism_variable", "control_variable", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2003-2024
- Citation span: 2003;2010;2011;2012;2019;2021;2024
- Topic: 错配
- Topic tags: ["错配", "misallocation", "financial", "energy", "carbon"]
- Attachment: UZW86PHA
- Parent attachment: 
- Record ID: d3fbe82c6e9d-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UZW86PHA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UZW86PHA/张帅 et al. 2025 - 金融错配与经济低碳转型.pdf

Inline formula LaTeX preview:

````latex
$* * * p < 0.01$; $* * p < 0.05$; $* p < 0.1$; $FM\_1$
````

````text
Title: 金融错配与经济低碳转型
Channel: body
Page: 11
Section role: data
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济科学
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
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
Section path: 金融错配与经济低碳转型* > （二）变量、样本与数据描述

中介机制变量。绿色创新是提升绿色技术、降低能耗的主要手段，因此本文选取工业行业绿色发明专利作为中介机制变量。参考王镝和章扬（2024）做法，绿色创新分为绿色发明专利和绿色实用新型专利，前者属于实质性绿色创新而后者是策略性技术创新，实质性绿色创新与降低能耗的关系更密切。金融错配会通过影响绿色创新质量这一中介机制影响能耗强度。

其他控制变量。首先，所有权结构是影响企业信贷获取能力的重要因素。当所在行业的国内（控股）规模以上企业较多时，该行业的整体信贷利率往往较低。本文使用国家资本占比（国家资本占实收资本的比例，STA）变量来控制所有权结构。劳动人数代表行业在就业方面的重要性，本文采用该年雇佣工人总数（L）和占工业部门总劳动人数的比值（rL）表示。同样，经营状态也会影响信贷，盈利水平更好的行业会更容易获取借款，因此本文采用亏损企业亏损额与行业利润总额的比值（LOS）控制行业亏损比。本文同样控制了另一个禀赋结构变量，即流动资产占总资产的比值（LIQ），表征行业的资产结构特征
````

### 80. 气候冲击与企业违约风险：基于物理风险的视角

- Channel: body
- Page: 6
- Distance: strict_cache_score:7.638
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

### 81. 二代涉入影响家族企业ESG表现吗

- Channel: body
- Page: 6
- Distance: strict_cache_score:7.638
- Section role: other
- Section role primary: model
- Section role secondary: other
- Section role tags: ["model", "other", "mechanism"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "method_procedure", "measurement_design", "data_description"]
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
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "treatment_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: list_like_prose_risk
- Quality risk tags: ["list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: list_like
- Citation support type: measurement_precedent
- Citation year range: 1979-2023
- Citation span: 1979;2014;2018;2022;2023
- Topic: esg
- Topic tags: ["esg", "second", "generation", "涉入", "家族企业"]
- Attachment: FWRHRAKT
- Parent attachment: 
- Record ID: e16cad88f798-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FWRHRAKT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FWRHRAKT/吴梦云 et al. 2023 - 二代涉入影响家族企业ESG表现吗.pdf

Inline formula LaTeX preview:

````latex
$\sum$; $\alpha_{1}$; $10\%$; $5\%$; $1\%$; $1:1$
````

````text
Title: 二代涉入影响家族企业ESG表现吗
Channel: body
Page: 6
Section role: other
Section role primary: model
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: hypothesis_development
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: mechanism_contribution
Quality risk: list_like_prose_risk
Paragraph function: model_setup
Logic progression: list_like
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 代涉入影响家族企业 ESG 表现吗* > 倾向匹配得分法

## （四）模型构建

本文分别设计了如下的计量回归模型（1）、模型（2）与模型（3）以检验本文的三个研究假设：

其中，ESG 表示企业 ESG 表现，SFO 表示二代涉入情况，Er 表示环境规制行为，Ry 表示冗余资源情况， $\sum$ Controls 代表一系列控制变量。本文主要关注二代涉入如何影响 ESG 表现，若模型（1）中 SFO 的回归系数 $\alpha_{1}$ 显著为正，则假设 H1 得以证实。此外本文对所有回归分析得到的 t 值进行异方差调整，并控制了行业与年度固定效应，同时对所有连续变量进行上下 1% 水平的缩尾处理。

Inline formula LaTeX: $\sum$; $\alpha_{1}$

## 四、实证结果与分析

## （一）基准回归结果

表 3 报告了二代涉入对企业 ESG 表现的总体检验结果。第（1）列为只加入核心解
````

### 82. 从“以商促投”到负责任投资：环境类负面报道下的海外并购

- Channel: body
- Page: 14
- Distance: strict_cache_score:7.638
- Section role: assumptions
- Section role primary: assumptions
- Section role secondary: estimation
- Section role tags: ["assumptions", "estimation", "results", "robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.361
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.361
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.361
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: assumptions
- Document structure confidence: 0.116
- Document structure tags: ["abstract", "assumptions", "data", "model", "related_work"]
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
- Chinese policy discourse: True
- Content role: research_question
- Content role primary: research_question
- Content role secondary: theory_argument
- Content role tags: ["research_question", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "data_source", "data_variable_definition", "model_setup"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "write_methods", "extract_data_sources", "write_theory_assumptions"]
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
- Identification family: panel
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "moderator_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: empirical_finding
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2024
- Citation span: 2009;2017;2019;2020;2021;2023;2024
- Topic: investment
- Topic tags: ["investment", "chinese", "以商促", "负面", "companies"]
- Attachment: 9ARMUH4E
- Parent attachment: 
- Record ID: e78f6475d407-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9ARMUH4E/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9ARMUH4E/陈 et al. 2024 - 从“以商促投”到负责任投资：环境类负面报道下的海外并购.pdf

Inline formula LaTeX preview:

````latex
$1\%$; $5\%$; $39\%$; $21\%$; $^{①}$; $^{②}$; $^{③}$; $News \times EC$
````

````text
Title: 从“以商促投”到负责任投资：环境类负面报道下的海外并购
Channel: body
Page: 14
Section role: assumptions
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
Content role: research_question
Evidence role: model_derivation
Agent use: write_model
Model family: logit_probit
Identification family: panel
Variable role: independent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: empirical_finding
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Table context role: table_data_description_context
Formula context role: formula_theory_derivation_context
Empirical context role: data_description
Section path: 从“以商促投”到负责任投资：环境类负面报道下的海外并购 > (一)以商促投假说检验

进一步，本文研究了不同类别媒体环境类负面报道的作用。我们将负面报道分为国际报道、国家报道和地方报道3个类别。表2第(2)-(4)列依次报告了国际、国家和地方环境类负面报道对中国企业海外并购合法性构建影响的回归结果。从中可知，国际、国家和地方环境类负面报道的回归系数分别为-0.489、-0.232和-0.237，且分别在 $1\%$ 、 $5\%$ 和 $5\%$ 水平上显著。这表明，以上3类环境类负面报道对中国企业海外并购均有显著负面影响，且国际媒体报道的影响更为显著。与未发生环境类负面报道的企业相比，发生国际、国家和地方环境类负面报道的中国企业海外并购成功率分别降低 $39\%$ 、 $21\%$ 和 $21\%$ 。此外，表3结果显示，国际、国家和地方环境类负面报道数量、程度的系数显著为负。并且，在将核心解释
````

### 83. 节能目标约束与供应链碳减排

- Channel: body
- Page: 8
- Distance: strict_cache_score:7.638
- Section role: robustness
- Section role primary: conclusion
- Section role secondary: other
- Section role tags: ["conclusion", "other", "robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.354
- Document family: mixed
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.326
- Document family tertiary: methodology
- Document family quaternary: application
- Document family quinary: theory
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.326
- Paper shape tertiary: methodology
- Paper shape quaternary: application
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.281
- Document structure tags: ["case_study", "data", "mechanism", "abstract", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.545
- Document genre tags: ["research_article", "commentary", "data_note"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: hypothesis_development
- Content role tags: ["theory_argument", "hypothesis_development", "model_setup", "formal_proposition", "method_procedure"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "conclusion_takeaway"]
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
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "formalization_contribution", "identification_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1993-2025
- Citation span: 1993;2008;2009;2010;2011;2014;2015;2024;2025
- Topic: 规制
- Topic tags: ["规制", "异质性", "供应链", "低碳", "企业"]
- Attachment: DXN2GZ64
- Parent attachment: 
- Record ID: f97210a480d7-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DXN2GZ64/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DXN2GZ64/屠西伟 et al. 2025 - 节能目标约束与供应链碳减排.pdf

Inline formula LaTeX preview:

````latex
$95\%$
````

````text
Title: 节能目标约束与供应链碳减排
Channel: body
Page: 8
Section role: robustness
Section role primary: conclusion
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: control_variable
Design risk: parallel_trends_needed
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 节能目标约束与供应链碳减排* > (三)稳健性检验

## 四、实证结果分析

## (一)基准结论分析

表1第(1)、(2)列汇报了节能减排政策对规制企业碳排放的影响,第(1)列仅控制了固定效应。回归结果表明,《万家企业节能低碳行动实施方案》显著抑制了规制企业的碳排放,降碳效应显著。考虑到可能存在的遗漏变量等内生性问题,加入控制变量后,第(2)列系数估计结果依然显著为负,并在1%的水平上高度显著。当控制其他变量不变时,企业节能目标量每提高1%,相比于非规制企业,政策实施后规制企业碳排放量显著降低约0.0450%。既有相关研究也表明节能减排政策可以抑制企业能源消费(Chen et al., 2025)、降低化学需氧量和二氧化硫排放(Shao et al., 2024)。表1第(3)、(4)列汇报了节能减排政策对规制企业上游供应商碳排放的影响。第(3)列控制了固定效应,回归结果显示估计系数显著为负;第(4)列在第(3)列的基础上加入了控制变量,估计系数
````

### 84. ESG评级重述能提升股票定价效率吗

- Channel: body
- Page: 14
- Distance: strict_cache_score:7.138
- Section role: references
- Section role primary: other
- Section role secondary: references
- Section role tags: ["other", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.382
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.406
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.406
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: model
- Document structure confidence: 0.138
- Document structure tags: ["related_work", "model", "results", "data", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "review_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "reference_entry", "citation_context", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "trace_references", "match_citations"]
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
- Identification family: machine_learning_prediction
- Variable role: moderator_variable
- Variable role tags: ["moderator_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: citation_support
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2018-2025
- Citation span: 2018;2019;2023;2025
- Topic: esg
- Topic tags: ["esg", "efficiency", "information", "rating", "重述"]
- Attachment: N6QQ547Y
- Parent attachment: 
- Record ID: 0743037e2d3c-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/N6QQ547Y/rag_pack
- Zotero file: /Users/klause/Zotero/storage/N6QQ547Y/刘同州 et al. 2026 - ESG评级重述能提升股票定价效率吗.pdf

Inline formula LaTeX preview:

````latex
$Treat \times Post \times Neg \times IndRet$; $GW_{i,t + 1}$; $\beta_{3}$
````

````text
Title: ESG评级重述能提升股票定价效率吗
Channel: body
Page: 14
Section role: references
Section role primary: other
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Identification family: machine_learning_prediction
Variable role: moderator_variable
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: citation_support
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: ESG 评级重述能提升 股票定价效率吗* > 主要参考文献

回归结果发现，衡量评级重述对投资机会恶化时投资反应敏感性影响的交互项 $Treat \times Post \times Neg \times IndRet$ 的系数在 5% 水平上显著为正。这表明了新的 ESG 评级信息可以阻止管理者在投资机会恶化时，仍进行过度的投资。因为股票定价效率的提升有助于管理者从股价中了解市场的投资信号，从而做出更合理的投资决策。

Inline formula LaTeX: $Treat \times Post \times Neg \times IndRet$

## 2. 对 “漂绿” 的治理

“漂绿”体现了公司管理者当下的决策行为，也反映了管理层对市场的判断。同样的，高效的股票定价有助于缓解信息不对称和代理问题，便于投资者监督公司ESG信息披露行为，进而降低“漂绿”。在此使用模型（7）检验在ESG评级重述后，公司ESG披露的“漂绿”程度是否发生变化，变量 $GW_{i,t + 1}$ 表示未来一期公司的“漂绿”程度。参考Hu等（2023）的研
````

### 85. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: body
- Page: 1
- Distance: strict_cache_score:7.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.284
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.261
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.261
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.239
- Document structure tags: ["data", "mechanism", "theory", "model", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 世界经济研究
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
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "literature_synthesis", "review_synthesis", "survey_taxonomy"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "write_literature_review", "map_literature_taxonomy", "trace_references"]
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
- Model family: optimization
- Identification family: observational
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2014-2024
- Citation span: 2014;2023;2024
- Topic: 产业链
- Topic tags: ["产业链", "风险", "新能源", "联动", "气候"]
- Attachment: FW34FVGY
- Parent attachment: 
- Record ID: 15831f776330-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FW34FVGY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FW34FVGY/张骏 et al. 2024 - 气候风险会加剧中国新能源产业链风险联动吗.pdf

````text
Title: 气候风险会加剧中国新能源产业链风险联动吗?
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: research_motivation
Agent use: draft_intro
Model family: optimization
Identification family: observational
Variable role: measurement_variable
Design risk: avoid_cross_paradigm_transfer
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候风险会加剧中国新能源产业链风险联动吗？* > 文献综述

# 气候风险会加剧中国新能源产业链风险联动吗？*

张骏 $^{1}$ 陈东晖 $^{2}$ 郭娜 $^{2}$

摘要 经济社会绿色转型离不开新能源产业的平稳健康发展，在全球气候变化问题日趋严峻的背景下，研究气候风险对中国新能源产业链风险联动的影响对于防范化解潜在风险、提升新能源产业链韧性与安全水平具有重要意义。文章引入 TVP-VAR 动态溢出指数方法测度中国新能源产业链风险联动水平，基于自然灾害、能源转型以及气候政策不确定性多维视角，实证研究了气候风险对中国新能源产业链风险联动的影响及其时变机制。研究发现：第一，中国新能源产业链中存在显著的风险联动效应，风险传染源主要来自产业链中下游，其中储能产业和新能源汽车产业是主要的“风险驱动者”，而产业链上游的水电产业和核能产业是主要的“风险接受者”；第二，中国新能源产业链风险溢出呈现“同一环节弱、不同环节强”的典型特征，产业链上游环节内部的关联性较弱，而产业链上游与中下游之间的关联性较强；第三，自然灾害、能源转型以及气候政策不确定性均可加剧新能源产业链风险联动，且均表现出随时间变化的动态特征，在自然灾害频发、能源转型加速、气候政策不确定性显著增强时期，新能源产业链对气候风险冲击更为敏感；第四，与自然灾害
````

### 86. 气候变化和金融稳定：一个理论分析框架

- Channel: body
- Page: 19
- Distance: strict_cache_score:7.138
- Section role: implications
- Section role primary: implications
- Section role secondary: conclusion
- Section role tags: ["implications", "conclusion", "references"]
- Research paradigm: conceptual
- Research paradigm primary: conceptual
- Research paradigm secondary: theory
- Research paradigm confidence: 0.279
- Document family: mixed
- Document family primary: theory
- Document family secondary: conceptual
- Document family confidence: 0.286
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: policy
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: conceptual
- Paper shape confidence: 0.286
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: policy
- Document structure: framework
- Document structure primary: framework
- Document structure secondary: model
- Document structure confidence: 0.2
- Document structure tags: ["framework", "model", "mechanism", "abstract", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: conceptual_framework
- Evidence role primary: conceptual_framework
- Evidence role secondary: empirical_finding
- Evidence role tags: ["conceptual_framework", "empirical_finding", "policy_implication", "conclusion_takeaway", "reference_entry"]
- Agent use: write_mechanism
- Agent use primary: write_mechanism
- Agent use secondary: interpret_results
- Agent use tags: ["write_mechanism", "interpret_results", "write_policy_implications", "write_conclusion", "trace_references"]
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
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: citation_support_logic
- Contribution role tags: ["citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: citation_support
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2030-2060
- Citation span: 2030;2060
- Topic: 配额
- Topic tags: ["配额", "有偿", "金融", "政策", "稳定"]
- Attachment: CXZLESN3
- Parent attachment: 
- Record ID: 17697df130dc-body-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CXZLESN3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CXZLESN3/史永东 et al. 2025 - 气候变化和金融稳定：一个理论分析框架.pdf

````text
Title: 气候变化和金融稳定：一个理论分析框架
Channel: body
Page: 19
Section role: implications
Document structure: framework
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
Evidence role: conceptual_framework
Agent use: write_mechanism
Contribution role: citation_support_logic
Quality risk: claim_citation_mismatch
Paragraph function: citation_support
Logic progression: moderate
Citation support type: method_precedent
Table context role: table_mechanism_context
Empirical context role: mechanism
Section path: 气候变化和金融稳定:一个理论分析框架* > 结论与启示

① 本文研究了补贴率对政策减排效果的影响,结果表明,以100%补贴率有偿碳配额情景为基准,150%(50%)补贴率政策会降低(提高)碳排放,但从政策介入至降低(提高)5%碳排放,需要20年左右的前期积累,5%的政策效果在此后维持约35年后逐步下降。因篇幅所限,相关内容详见本刊网站登载的附录。

本文研究结论如下:第一,气候风险中的物理风险将对中国金融系统产生重大且持久的影响,主要原因是气候风险将通过多种渠道影响企业经营,提高企业贷款的违约概率,最终威胁金融系统的稳定。第二,无偿碳配额政策不会带来转型风险,对金融稳定无显著影响,这主要是由于碳配额全部免费发放。第三,有偿碳配额政策带来的转型风险取决于有偿碳配额收入的投向。如有偿碳配额收入全部用于企业绿色投资补贴,政策对金融稳定的影响有限;如有偿碳配额收入仅部分用于企业绿色投资补贴,政策可能会削弱金融稳定。第四,适度提高碳减排力度可能会降低有偿碳配额政策对金融稳定的影响,这主要是由于碳减排力度提高加速了企业绿色转型,降低了有偿碳配额政策对企业财务状况的影响。第五,无偿和有偿碳配额政策都可以降低经济社会的碳排放,但有偿碳配额政策的减排效果显著优于无偿碳配额政策,为如期实现“双碳”目标,未来碳配额政策有必要由无偿向有偿转变。

本文的研究是探究气候变化对中国金融稳定影响的一个有益尝试。气候变化是全人类共同面对的难题，金融系统也将受到气候变化的深刻影响，量化剖析这种影响，对我国在更长期内牢牢
````

### 87. 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据

- Channel: body
- Page: 8
- Distance: strict_cache_score:7.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.383
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.455
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.455
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.188
- Document structure tags: ["mechanism", "abstract", "model", "results", "background"]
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
- Content role tags: ["literature_gap", "hypothesis_development", "measurement_design", "data_description", "estimation_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "research_gap"]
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
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2021-2024
- Citation span: 2021;2022;2024
- Topic: esg
- Topic tags: ["esg", "排放", "交易", "carbon", "sustainable"]
- Attachment: 4MWGZJ4S
- Parent attachment: 
- Record ID: 20a843308db9-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4MWGZJ4S/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4MWGZJ4S/温慧愉 et al. 2024 - 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据.pdf

Inline formula LaTeX preview:

````latex
$DID_{i,t-1}$; $ESG\_score_{i,t} \times DID_{i,t-1}$
````

````text
Title: 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据
Channel: body
Page: 8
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
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: matching_psm
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: mechanical_rewrite_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 碳市场激励下的企业 ESG 表现 ——来自中国碳排放权交易试点的经验证据 > 生产价值效应

## (二) 碳排放权交易试点提升企业 ESG 表现的机制检验

## 1. 生产价值效应

碳交易机制使得碳排放权成为影响企业经济价值创造的生产要素，增加企业碳排放的机会成本和减排的潜在收益。这种生产价值效应可能激励企业将碳管理作为追求良好财务绩效的重要环节，进而促进企业改善ESG绩效。第一，碳排放权价格直观反映碳排放权交易机制下碳排放的机会成本，当碳排放权价格较高时，在生产活动中减排降碳能通过节约买碳成本或出售多余配额获得较大的潜在收益，因此碳排放权交易机制对企业改善环境表现的激励效应更强。第二，由于绿色生产存在路径依赖，需要一定技术储备，在碳交易政策启动前未形成绿色生产方式的企业，往往在政策实施后面临更大的生产活动制约，低碳管理的强化更为迫切。第三，对于融资约束程度较高的管控企业，需要以较高成本获得融资来应对碳排放权交易机制带来
````

### 88. 国家级金融改革试验区如何影响碳生产率

- Channel: body
- Page: 1
- Distance: strict_cache_score:7.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.388
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.4
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.4
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.163
- Document structure tags: ["data", "results", "abstract", "background", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.706
- Document genre tags: ["research_article", "data_note"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "literature_gap", "hypothesis_development", "method_procedure"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "background_context", "theory_framing"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "draft_abstract", "build_theory", "write_mechanism"]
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
- Model family: did
- Identification family: did
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "mechanism_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2001-2060
- Citation span: 2001;2008;2009;2010;2011;2012;2013;2014;2015;2016;2017;2018
- Topic: financial
- Topic tags: ["financial", "试验区", "carbon", "reform", "industry"]
- Attachment: UTSK9TTZ
- Parent attachment: 
- Record ID: 22981dc7e3f6-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UTSK9TTZ/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UTSK9TTZ/刘秉镰 et al. 2022 - 国家级金融改革试验区如何影响碳生产率.pdf

````text
Title: 国家级金融改革试验区如何影响碳生产率
Channel: body
Page: 1
Section role: intro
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
Content role: abstract_digest
Evidence role: research_motivation
Agent use: draft_intro
Model family: did
Identification family: did
Variable role: instrumental_variable
Design risk: parallel_trends_needed
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 国家级金融改革试验区如何影响碳生产率* > 引言

# 国家级金融改革试验区如何影响碳生产率*

刘秉镰 孙鹏博

摘要: 在“双碳”约束日益紧迫和经济复苏乏力的现实背景下,需要金融业发挥示范带头作用实现经济绿色低碳的高质量发展。本文将为金融供给侧结构性改革“蹚水探路”的重要抓手——国家级金融改革试验区建设作为准自然实验,采用渐进式DID和DDD方法,使用城市碳污染、税源调查数据库、工业企业数据库以及匹配的企业专利数据,实证检验了非绿色国家级金融改革试验区对城市碳生产率的影响及其内在机制。研究发现:(1)国家级金融改革试验区的设立显著地提升了城市的碳生产率,这一结论在以通商口岸作为工具变量的一系列稳健性检验中均成立;(2)金融改革试验区实现了金融供给定向释放,降低了要素错配、强化行业内竞争,推动了技术创新和产业结构转型,从而提升了城市碳生产率;(3)异质性分析发现国家级金融改革试验区更多地提升了工业依赖型、经济发展滞后以及中小城市的碳生产率。以上结论为实现金融业与社会经济绿色高质量协同发展提供了现实依据,为如何通过金融供给侧结构性改革实现“六稳、六保”工作与“双碳”目标的双赢提供了有益借鉴。

关键词:金融改革试验区 碳生产率 双重差分模型 三重差分模型

## 一、引言

近年来，绿色发展逐渐成为重要的全球共识。特别是在2015年达成《巴黎协定》后，各国承诺为应对气候变化开始采取各种政策措施。2020年9月22日，国家主席习近平在第七十五
````

### 89. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 4
- Distance: strict_cache_score:7.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "other"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "literature_synthesis", "review_synthesis", "survey_taxonomy"]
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
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2012-2025
- Citation span: 2012;2017;2022;2023;2024;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

Inline formula LaTeX preview:

````latex
$(T = 0)$; $(T = 1)$; $(T = 2)$; $T = 0$; $T = 1$; $\rho_0\in [0,1]$; $\theta$; $\rho_0(\theta)$; $B$; $T = 2$; $\rho$; $\rho_{1}$; $S = c$; $f(B|S = c) = \alpha_c / B^{\alpha_c + 1}$; $B\geqslant 1,\alpha_c > 2$; $\alpha_{c}$; $\alpha_{c} > 2$; $S = e$; $f(B|S = e) = \alpha_e / B^{\alpha_e + 1}$; $\alpha_{e} > \alpha_{c} > 2$
````

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 4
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
Content role: citation_anchor
Evidence role: model_specification
Agent use: design_regression_model
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > (二)气候物理风险与资本市场定价的文献回顾

中国是世界上受极端天气影响最大的国家之一，同时拥有全球第二大资本市场，但国内关于气候物理风险与资本市场定价的研究明显偏少。与转型风险的研究进展及金融实践相比，气候物理风险的定价机制尚未得到充分研究。杜剑等(2023)通过提取中国上市公司年报中的气候风险词频进行研究发现，物理风险对权益资本成本的影响并不显著。但陈雨恬等(2025)以及王文蔚(2025)在检验气候物理冲击影响企业违约风险的机制时发现，物理风险在一定程度上能够被市场主体所感知。从机制上看，气候物理风险可通过直接冲击与间接传导两条路径影响资产定价。首先，极端天气事件会直接造成企业固定资产损毁、生产中断，进而降低短期盈利能力并放大现金流波动风险(Clò et al., 2024)。理论上，这种基本面冲击本应通过盈利预期下调传导至资产价格。但动态能力理论认为，企业会主动采取适应性策略应对风险，以增强经营韧性(宁博等, 2025)。此外，政府干预在一定程度上也能缓解企业财务困境，降低实际灾害损失对企业价值的冲击(Collier & Ellis, 2024)。这种现实条件可能使得风险难以通过基本面渠道传导至资产价格。其次，气候物理风险的“厚尾特征”会加剧投资者对资产未来收益的不确定性预期，理论上应促使其要求更高的风险溢价(Balvers et al., 2017)。但现实中，认知偏差会显著抑制这一传导过程，即投资者倾向于将单次极端气候
````

### 90. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 11
- Distance: strict_cache_score:7.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: data
- Section role tags: ["mechanism", "data"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: model_setup
- Content role tags: ["theory_argument", "model_setup", "measurement_design", "data_description", "identification_logic"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "conceptual_framework", "empirical_finding", "index_measurement"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_mechanism", "interpret_results", "build_measurement_index"]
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
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "fixed_effect", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "internal_draft_tone_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 2010-2025
- Citation span: 2010;2019;2020;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 11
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
Content role: theory_argument
Evidence role: data_source
Agent use: write_methods
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: model_contribution
Quality risk: claim_citation_mismatch
Paragraph function: model_setup
Logic progression: strong
Citation support type: literature_stream
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > (二)风险信念更新机制

(2) 使用灾害损失统计数据。本文进一步利用历史洪涝灾害损失统计数据进行补充验证。首先，基于水利部每年公布的《中国水旱灾害防御公报》，整理得到我国历年各省洪涝灾害直接经济损失(单位为亿元)、受灾人口(单位为万人)。随后,进一步搜集各省年度统计公报,整理得到各省洪涝、地质灾害和台风受灾面积(单位为千公顷),由此得到三种不同类型的区域灾情统计情况(经济损失、受灾人口和受灾面积)。将其分别加1后取自然对数作为新的核心解释变量,并将其当期值和滞后一期值同时纳入基准回归。结果表明,三类灾害损失统计指标的方向与显著性均与基准结论保持一致,基准结果稳健。

(3) 使用文本分析数据。参考现有研究(王文蔚,2025)做法,以企业年报“管理层分析与讨论”部分中气候物理风险相关词频作为核心解释变量的度量指标,并重新纳入基准模型进行回归。结果显示,滞后一期的核心解释变量系数为正但不显著。这可能源于文本风险信息与客观风险敞口在资产定价中的作用差异。前者内生于公司治理与信息披露策略,可能受管理层动机等因素影响,信号噪声较高;后者则由企业无法控制的地理与气候条件决定,为市场提供了更客观的风险评估基础。

## 2. 更换被解释变量度量方式
````

### 91. 绿色金融与生物多样性——基于中国观鸟数据的考察

- Channel: body
- Page: 10
- Distance: strict_cache_score:7.138
- Section role: other
- Section role primary: other
- Section role secondary: implications
- Section role tags: ["other", "implications", "limitations"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.444
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.376
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.376
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: case_study
- Document structure confidence: 0.198
- Document structure tags: ["related_work", "case_study", "abstract", "data", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "review_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "conceptual_framework", "empirical_finding", "policy_implication"]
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
- Model family: moderation
- Identification family: qualitative_case
- Variable role: moderator_variable
- Variable role tags: ["moderator_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2000-2030
- Citation span: 2000;2007;2013;2017;2018;2021;2023;2030
- Topic: 绿色
- Topic tags: ["绿色", "green", "多样性", "finance", "异质性"]
- Attachment: DG837SX7
- Parent attachment: 
- Record ID: 4d71b90d8221-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DG837SX7/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DG837SX7/刘钊 et al. 2025 - 绿色金融与生物多样性——基于中国观鸟数据的考察.pdf

Inline formula LaTeX preview:

````latex
$(GI)$; $(\ln SO_2)$; $(\ln CO_2)$; $ZB$
````

````text
Title: 绿色金融与生物多样性——基于中国观鸟数据的考察
Channel: body
Page: 10
Section role: other
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Identification family: qualitative_case
Variable role: moderator_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_mechanism_context
Formula context role: formula_regression_model_context
Empirical context role: mechanism
Section path: 绿色金融与生物多样性 > （二）工业绿色转型

## 五、机制检验

## （一）农业绿色发展

在现代化农业发展过程中，化肥、农药以及农业机械的大规模使用，虽然短期提高了农业生产率，但同时也带来一定的环境损害而导致生物多样性减少等问题(李周，2023)。加快推进农业绿色发展迫在眉睫，而绿色金融可以为农业绿色发展提供资金支持与保障。考虑到农业绿色发展数据的可得性，以及农药、化肥使用在农业生态系统中是导致生物多样性锐减的直接原因(Mozumder and Berrens，2007)，本文使用化肥、农药使用量(Infer)的减少衡量农业绿色发展，以此来分析绿色金融在促进农业绿色发展中的作用。化肥、农药使用量来自《中国区域经济统计年鉴》及各省统计年鉴。回归结果见表5，结果显示，在使用三种方法控制了试验区设立非随机性问题后，试点政策交互项的系数显著为负，这说明绿色金融改革创新试验区的设立，有效降低了试验区内化肥和农药的使用量，推动了试验区内农业的绿色发展。由于农药、化肥使用量
````

### 92. 气候政策不确定性、投资者气候风险感知与系统性金融风险

- Channel: body
- Page: 2
- Distance: strict_cache_score:7.138
- Section role: theory
- Section role primary: model
- Section role secondary: other
- Section role tags: ["model", "other", "theory"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.244
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.255
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.255
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: mechanism
- Document structure confidence: 0.224
- Document structure tags: ["model", "mechanism", "related_work", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 世界经济研究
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
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "theory_argument", "model_setup", "formal_proposition"]
- Evidence role: model_setup
- Evidence role primary: model_setup
- Evidence role secondary: theory_framing
- Evidence role tags: ["model_setup", "theory_framing", "research_gap", "background_context", "literature_synthesis"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: explain_formula
- Agent use tags: ["write_model", "explain_formula", "build_theory", "draft_intro", "position_research_gap"]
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
- Identification family: theory_model
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "model_contribution", "formalization_contribution", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2016-2024
- Citation span: 2016;2017;2019;2020;2021;2022;2023;2024
- Topic: 气候
- Topic tags: ["气候", "不确定性", "溢出", "风险", "政策"]
- Attachment: VGHF5JQ4
- Parent attachment: 
- Record ID: 7201ca491f4a-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VGHF5JQ4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VGHF5JQ4/胡丽宁 et al. 2024 - 气候政策不确定性、投资者气候风险感知与系统性金融风险.pdf

````text
Title: 气候政策不确定性、投资者气候风险感知与系统性金融风险
Channel: body
Page: 2
Section role: theory
Section role primary: model
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: model_setup
Agent use: write_model
Model family: index_measurement
Identification family: theory_model
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候政策不确定性、投资者气候风险感知与系统性金融风险* > 理论分析

## 二、文献综述与理论分析

## 1. 文献综述

## (1) 系统性金融风险的测度与影响因素研究

关于系统性金融风险研究,学者们已经积累了充足的经验,研究的维度主要从系统性金融风险的测度与相关影响因素展开。系统性风险最初由在险价值(VaR)测度,在此基础上提出预期损失(ES)指标。VaR指标能够使用不同的金融工具有效测量系统性风险,因此被广泛使用。但是由于VaR指标不能够测度极端状态下的预期损失,无法捕捉风险变化的方向,不易于监管部门对系统性风险进行防控。鉴于此,大量研究开始将金融机构与系统风险的关联互动纳入金融系统性风险的考量,提高了金融系统性风险测量的有效性和普适度。目前,主流的研究方法有条件风险价值CoVaR(Adrian和Brunnermeier,

2016)、边际期望损失 MES(Acharya 等,2017)、系统性风险指数 SRISK(Brownlees 和 Engle,2017)。对于系统性金融风险的影响因素研究主要从宏观视角出发,集中于国际与国内外部冲击、宏观经济政策及金融机构关联等方面(Wiersema 等,2023;杨子晖等,2020;方意和荆中博,2022;李政等,2024)。杨子晖等(2023)通过极值定理(Extreme Value T
````

### 93. 低碳城市和企业绿色技术创新

- Channel: body
- Page: 15
- Distance: strict_cache_score:7.138
- Section role: references
- Section role primary: other
- Section role secondary: implications
- Section role tags: ["other", "implications", "conclusion", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.367
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.37
- Document family tertiary: theory
- Document family quaternary: application
- Document family quinary: methodology
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.37
- Paper shape tertiary: theory
- Paper shape quaternary: application
- Paper shape quinary: methodology
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: model
- Document structure confidence: 0.242
- Document structure tags: ["case_study", "model", "results", "theory", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.692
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
- Chinese policy discourse: True
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "policy_implication"]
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
- Model family: qualitative_case
- Identification family: qualitative_case
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: contribution_statement
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2005-2060
- Citation span: 2005;2015;2030;2060
- Topic: policy
- Topic tags: ["policy", "carbon", "pilot", "green", "innovation"]
- Attachment: WNGM3S77
- Parent attachment: 
- Record ID: 72f14643a176-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WNGM3S77/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WNGM3S77/徐佳 et al. 2020 - 低碳城市和企业绿色技术创新.pdf

Inline formula LaTeX preview:

````latex
$\ln loan_{ct}$; $c$; $t$; $\ln loan\_city_{ct}$
````

````text
Title: 低碳城市和企业绿色技术创新
Channel: body
Page: 15
Section role: references
Section role primary: other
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
Content role: citation_anchor
Evidence role: model_specification
Agent use: design_regression_model
Model family: qualitative_case
Identification family: qualitative_case
Variable role: index_component
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: contribution_statement
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 低碳城市和企业绿色技术创新 > [参考文献]

其中， $\ln loan_{ct}$ 为城市 $c$ 金融机构各项贷款余额在 $t$ 年末的对数值。此外，本文也用 $\ln loan\_city_{ct}$ 进行了检验， $\ln loan\_city_{ct}$ 为年末市辖区金融机构各项贷款余额的对数值。

Inline formula LaTeX: $\ln loan_{ct}$; $c$; $t$; $\ln loan\_city_{ct}$; $\ln loan\_city_{ct}$

回归结果如表8所示。可以发现，三重差分项的系数在第(1)—(6)列中均显著为负，这表明低碳城市试点政策并没有通过提升城市层面的整体贷款余额来促进企业绿色技术创新；相反，信贷政策对于企业绿色技术创新行为起到了一定的阻碍作用。可能的原因为，试点地区在各自低碳城市规划方案中所提出的绿
````

### 94. 供应商ESG评级分歧何以影响企业运营韧性

- Channel: body
- Page: 15
- Distance: strict_cache_score:7.138
- Section role: references
- Section role primary: case_study
- Section role secondary: implications
- Section role tags: ["case_study", "implications", "conclusion", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.527
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.488
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.488
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.131
- Document structure tags: ["data", "model", "results", "abstract", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.75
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "case_evidence", "policy_implication", "conclusion_takeaway"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "interpret_results", "write_policy_implications", "write_conclusion"]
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
- Model family: mediation
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: contribution_statement
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2024
- Citation span: 2009;2019;2020;2022;2023;2024
- Topic: esg
- Topic tags: ["esg", "operational", "firms", "resilience", "focal"]
- Attachment: PK885CMB
- Parent attachment: 
- Record ID: 8ccd9b3cde77-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PK885CMB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PK885CMB/赵云辉 et al. 2024 - 供应商ESG评级分歧何以影响企业运营韧性.pdf

````text
Title: 供应商ESG评级分歧何以影响企业运营韧性
Channel: body
Page: 15
Section role: references
Section role primary: case_study
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: data_source
Agent use: write_methods
Model family: mediation
Identification family: matching_psm
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: contribution_statement
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 供应商 ESG 评级分歧何以影响企业运营韧性 > 〔参考文献〕

(3)市场竞争程度异质性。本文采用行业赫芬达尔指数的中位数作为划分标准，将样本企业分为高市场竞争和低市场竞争两个子样本，以分析市场竞争程度对供应商ESG评级分歧与企业运营韧性关系的影响。表8第(5)、(6)列回归结果显示，处于高市场竞争行业中的企业，其运营韧性更易受到供应商ESG评级分歧的负面影响。在竞争激烈的市场中，企业为维持生存和竞争优势，需高度重视声誉管理和形象维护。随着供应链企业的关联日益紧密，企业不仅会受到自身行为的影响，还容易受到供应商行为的影响。在企业社会责任受到日渐重视的商业环境中，供应商ESG评级分歧产生的潜在风险会通过供应链快速传导至焦点企业，导致其声誉和利益相关者信任受损，从而加剧企业运营中的不确定性和中断风险。因此，供应商ESG评级分歧在高竞争市场中引发的负面效应更加显著，进一步削弱了企业的运营韧性。

## 六、结论与启示

本文通过匹配2009—2022年中国上市公司及其供应商的数据，探究了供应商ESG评级分歧对焦点企业运营韧性的影响。研究结果表明：①供应商ESG评级分歧降低了焦点企业运营韧性，证实了ESG评级分歧在供应链中的负面溢出效应。经过一系列内生性和稳健性检验后，该结论依然成立。②机制分析表明，供应商ESG评级分歧主要通过声誉风险、资源获取和关系稳
````

### 95. 资本市场开放对输入性金融风险的“双刃剑”效应

- Channel: body
- Page: 13
- Distance: strict_cache_score:7.138
- Section role: robustness
- Section role primary: robustness
- Section role secondary: case_study
- Section role tags: ["robustness", "case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.393
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.393
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.253
- Document structure tags: ["mechanism", "abstract", "case_study", "model", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "data_note", "review_article"]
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
- Content role secondary: method_procedure
- Content role tags: ["research_question", "method_procedure", "measurement_design", "data_description", "identification_logic"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "policy_variable", "control_variable", "instrumental_variable", "sample_restriction"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2025-2025
- Citation span: 2025
- Topic: 互联互通
- Topic tags: ["互联互通", "输入", "金融风险", "股市", "风险"]
- Attachment: S6NT828Y
- Parent attachment: 
- Record ID: 90bea9f2b58b-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/S6NT828Y/rag_pack
- Zotero file: /Users/klause/Zotero/storage/S6NT828Y/杨子晖 et al. 2025 - 资本市场开放对输入性金融风险的“双刃剑”效应.pdf

Inline formula LaTeX preview:

````latex
$(SHHK_{i,q - 1})$; $(SZHK_{i,q - 1})$; $(\ln SL_{iq})$; $(\ln IR_{iq})$; $(CommonBeta_{iq})$; $(SZHK_{i,q-1})$; $(SHHK_{i,q-1})$; $10\%$; $\ln IR$; $\ln SL$
````

````text
Title: 资本市场开放对输入性金融风险的“双刃剑”效应
Channel: body
Page: 13
Section role: robustness
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: model_specification
Agent use: design_regression_model
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 资本市场开放对输入性金融风险的“双刃剑”效应 > (三)内生性问题与稳健性检验

表3 Panel A和B分别展示了沪港通、深港通对输入性风险的2SLS回归结果。在表3的所有回归中，一阶段回归的F值都大于10,C-D Wald F统计量大于经验临界值，且一阶段工具变量的回归系数都显著，说明不存在弱工具变量问题。而在二阶段回归中，沪港通 $(SHHK_{i,q - 1})$ 和深港通 $(SZHK_{i,q - 1})$ 系数的回归结果与表2基本一致。沪港通 $(SHHK_{i,q - 1})$ 、深港通 $(SZHK_{i,q - 1})$ 在大部分回归中与贝塔（CommonBetaiq）、系统性关联 $(\ln SL_{iq})$ 显著正相关，而与个体尾部风险 $(\ln IR_{iq})$ 显著负相关。这意味着，在缓解了内生性问题后，股市互联互通机制对各类输入性风险成分的影响仍保持稳健。

Inline formula LaTeX: $(SHHK_{i,q - 1})
````

### 96. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: body
- Page: 5
- Distance: strict_cache_score:7.138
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

## Table evidence

No hits.

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.
