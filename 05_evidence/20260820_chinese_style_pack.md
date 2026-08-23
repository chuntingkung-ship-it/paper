# MinerU Evidence Pack

- Query: 保险 气候风险 灾害 保险供给 保费 业务配置 异质性 机制
- Generated: 2026-08-20T15:53:30
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 47
- Unique sources: 21
- Unique titles: 21
- Unique journals: 16
- Source diversity: 0.447
- High-authority source share: 1.0
- Year range: 2022-2060
- Recent 5y share: 0.702
- Recent 10y share: 0.702
- Top-5 source share: 0.574
- Channel counts: body=20, reference=12, formula=6, table=6, figure=3
- Document languages: zh=47
- Record languages: zh=47
- Authority tiers: zh_core=47
- Source use roles: zh_style_anchor=47
- Citation support types: citation_cluster=23, frontier_lineage=12, data_source=3, measurement_precedent=3, mechanism_support=2, method_precedent=2
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70, top5_source_concentration_above_0_45
- Draft gate: DRAFT_BLOCKED
- Required readiness: section_or_chapter_pack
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

### 1. 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究

- Channel: body
- Page: 9
- Distance: strict_cache_score:7.638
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

### 2. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.638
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

### 3. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 14
- Distance: strict_cache_score:6.638
- Section role: other
- Section role primary: implications
- Section role secondary: conclusion
- Section role tags: ["implications", "conclusion", "other"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: measurement_design
- Content role tags: ["research_question", "measurement_design", "data_description", "identification_logic", "estimation_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "policy_implication", "conclusion_takeaway", "research_motivation"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_policy_implications", "write_conclusion", "draft_intro"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: data_source
- Citation year range: 2020-2030
- Citation span: 2020;2025;2030
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-body-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: body
Page: 14
Section role: other
Section role primary: implications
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
Content role: research_question
Evidence role: data_source
Agent use: write_methods
Model family: did
Identification family: did
Variable role: index_component
Design risk: parallel_trends_needed
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: data_source
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > 注释

## 重大选题征文

一致的结论,浅灰色柱形的长度均显著低于深灰色柱形,表明该监管框架的实施将大幅降低银行业的低碳转型风险,能够显著缓解金融脆弱性,将成为以资本充足率为核心的监管系统的有益补充。因此,加大对各银行总损失吸收能力的监管要求,将有助于提高系统重要性银行服务实体经济、抵御风险的能力,维护金融系统稳定。

## 四、结论与启示

本文基于历史数据的面板分析结果表明，从短期来看，物理风险对金融资产收益率有显著的负面影响，同时会明显加速系统性金融风险的积聚。与此同时，研究结果也显示，气候风险的冲击力度会随着地域发生显著的异质性变化，经济基础较为薄弱、自然环境相对恶劣的区域往往会受到更大的外生冲击。此外，规模、账面市值比、资产回报率等企业特征与物理风险的交乘项均在1%的显著性水平上高度显著，表明突发性的气候风险往往会严重削弱投资者的信心，从而使得账面市值比低、股价中“泡沫”成分较多的企业难以继续维系高估值，由此致使此类企业的金融资产价值出现显著下跌，并驱动风险快速积聚。进一步地，我们还发现，在气候风险爆发时，房地产、消费、工业
````

### 4. 人工智能驱动的气候金融研究：现状与展望

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.638
- Section role: other
- Section role primary: abstract
- Section role secondary: intro
- Section role tags: ["abstract", "intro", "other"]
- Research paradigm: mixed
- Research paradigm primary: application
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.195
- Document family: review
- Document family primary: review
- Document family secondary: empirical
- Document family confidence: 0.254
- Document family tertiary: methodology
- Document family quaternary: application
- Document family quinary: simulation
- Paper shape: review
- Paper shape primary: review
- Paper shape secondary: empirical
- Paper shape confidence: 0.254
- Paper shape tertiary: methodology
- Paper shape quaternary: application
- Paper shape quinary: simulation
- Document structure: limitations
- Document structure primary: limitations
- Document structure secondary: abstract
- Document structure confidence: 0.2
- Document structure tags: ["limitations", "abstract", "conclusion", "data", "future_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: zh
- Record language: zh
- Publication: 气象学报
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
- Content role tags: ["agenda_setting", "concept_definition", "theory_argument", "hypothesis_development", "model_setup"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: research_motivation
- Evidence role tags: ["abstract_summary", "research_motivation", "research_gap", "background_context", "theory_framing"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: draft_intro
- Agent use tags: ["draft_abstract", "draft_intro", "position_research_gap", "build_theory", "write_literature_review"]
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
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "mature_topic_relabeling_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2011-2025
- Citation span: 2011;2020;2023;2024;2025
- Topic: climate
- Topic tags: ["climate", "气候", "finance", "人工智能", "intelligence"]
- Attachment: LRSFSCGQ
- Parent attachment: 
- Record ID: c3a82edce053-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/LRSFSCGQ/rag_pack
- Zotero file: /Users/klause/Zotero/storage/LRSFSCGQ/姬强 et al. 2025 - 人工智能驱动的气候金融研究：现状与展望.pdf

````text
Title: 人工智能驱动的气候金融研究：现状与展望
Channel: body
Page: 1
Section role: other
Section role primary: abstract
Document structure: limitations
Document genre: research_article
Document language: zh
Record language: zh
Publication: 气象学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: abstract_summary
Agent use: draft_abstract
Model family: panel_regression
Identification family: panel
Variable role: measurement_variable
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 人工智能驱动的气候金融研究：现状与展望* > 1.1 气候风险测度

Key words Climate finance, Machine learning, Natural language processing, Generative artificial intelligence, Large language model

气候金融新的研究范式。围绕人工智能赋能气候金融的前沿研究、局限性、未来研究展望等3方面展开系统探讨。首先，对人工智能技术在气候金融研究中的应用现状进行回顾，系统梳理了人工智能赋能气候金融研究的3个前沿方向。其次，分析现有气候金融研究中应用人工智能存在的局限与面临的挑战。最后，展望了未来人工智能驱动气候金融研究的应用场景与重要方向，以期为推动该领域的理论发展和实践应用提供参考。

关键词 气候金融，机器学习，自然语言处理，生成式人工智能，大语言模型

中图法分类号 F830 P49

## 1 引言

近年来，全球气候变化日益加剧，气候变化带来的风险影响不再局限于实体经济，还开始带来金融部门的巨额损失。以保险行业为例，2024年全球因极端天气事件导致的保险损失即达1350亿美元①。与此形成鲜明对比的是，气候投资需求与融资约束的矛盾已经成为制约气候减缓与适应行动的一个重要因素(姬强等，2024)。因而，政府间气候变化专门委员会（Intergovernmental Panel on Climate Cha
````

### 5. 气候金融风险的冲击影响、风险感知与政策应对

- Channel: body
- Page: 3
- Distance: strict_cache_score:6.638
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.298
- Document family: empirical
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.259
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: methodology
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.259
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: methodology
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.222
- Document structure tags: ["model", "results", "framework", "related_work", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.692
- Document genre tags: ["research_article", "data_note", "review_article"]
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
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "reference_entry", "citation_context"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "position_research_gap"]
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
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2005-2025
- Citation span: 2005;2016;2018;2021;2022;2023;2024;2025
- Topic: climate
- Topic tags: ["climate", "financial", "气候", "金融风险", "risks"]
- Attachment: Z5NMD3SH
- Parent attachment: 
- Record ID: ddb134a04a70-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Z5NMD3SH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Z5NMD3SH/杨 et al. 2025 - 气候金融风险的冲击影响、风险感知与政策应对.pdf

````text
Title: 气候金融风险的冲击影响、风险感知与政策应对
Channel: body
Page: 3
Section role: related_work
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
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: moderation
Identification family: matching_psm
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候金融风险的冲击影响、风险感知与政策应对 > 文献综述

因此，有效防范化解气候金融风险，已成为各经济体应对气候变化挑战、实现可持续发展的关键环节。一方面，相关研究指出，企业等私营部门采取环境管理等行动，对于及时应对气候变化、充分缓释气候金融风险十分必要(Damert and Baumgartner, 2018)。具体而言，企业碳排放超标等行为会加速气候金融风险积聚，造成大量直接与间接的经济损失，如巨额罚款与清理成本、股价估值下跌等，可能使公司未来现金流与声誉出现严重恶化。这意味着，环境绩效良好的公司，其气候风险敞口往往相对较低(Huynh and Xia, 2023)，受到极端气候的外生影响也可能更小。因此，许多企业将采取一系列与可持续发展相关的措施，持续加强企业社会责任活动，以期提高气候韧性，减少转型风险造成的经济金融损失(Hossain and Masum, 2022)。然而，部分文献也发现，绿色产品创新、污染控制等环境项目通常具有较大的信息不对称与较高的不确定性，或对财务绩效产生显著的负面影响(Zhang, 2023)。此外，气候风险等自然灾害也会影响管理者的风险感知(Huang et al., 2022)，若管理者未能准确评估气候风险或进行及时的战略反应，则会对实体经济造成显著的负面冲击。另一方面，联合国政府间气候变化专门委员会发布的《第六次评估报告综合报告：气候变化2023》(AR6 Synthesis Report: Climate Change 2023)强调，协调的政策能够降低气候脆
````

### 6. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:5.638
- Section role: intro
- Section role primary: intro
- Section role secondary: assumptions
- Section role tags: ["intro", "assumptions"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "concept_definition", "measurement_design", "data_description"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "research_motivation", "research_gap", "model_setup"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "draft_intro", "position_research_gap", "write_theory_assumptions"]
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
- Identification family: panel
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "research_gap_boundary", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1900-2024
- Citation span: 1900;1998;2002;2011;2016;2018;2019;2020;2021;2022;2023;2024
- Topic: climate
- Topic tags: ["climate", "change", "脆弱性", "气候变化", "cross"]
- Attachment: GR8EUL7J
- Parent attachment: 
- Record ID: 03114dab150c-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GR8EUL7J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GR8EUL7J/李兴申 et al. 2024 - 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据.pdf

Inline formula LaTeX preview:

````latex
$50\%$
````

````text
Title: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据
Channel: body
Page: 1
Section role: intro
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
Content role: abstract_digest
Evidence role: model_derivation
Agent use: write_model
Model family: panel_regression
Identification family: panel
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据 > 引言

# 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

李兴申 谭小芬 刘子雨 $^{*}$

内容提要 气候变化风险对全球金融市场的影响愈发重要,本文基于企业逐笔跨境辛迪加贷款数据,从微观视角检验了各国气候变化脆弱性上升对企业跨境银行贷款规模的影响。研究结果表明:一国气候变化脆弱性上升将导致本国企业获得的逐笔跨境辛迪加贷款规模下降。机制分析发现,气候变化脆弱性上升造成本国借款企业的流动性水平下降、债务违约概率上升,推升了境外贷款者的信贷风险溢价补偿需求,企业获得的逐笔跨境辛迪加贷款规模随之萎缩,全球美元流动性的收紧将放大这一影响。异质性分析发现,受气候变化脆弱性影响,贷款者将收紧信贷条件,减少长期、固定期限贷款发放。债务压力更大、处于“气候变化脆弱性行业”的企业受到气候变化脆弱性影响更显著。在考虑重大气候灾害事件等影响后,基本结论依然稳健。本文为气候变化风险对跨境银行信贷活动的影响提供了微观证据,也为各国更好地应对气候变化风险提供了有益借鉴。

关键词 辛迪加贷款 跨境银行贷款 气候变化脆弱性 气候变化风险

DO
````

### 7. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:5.638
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

### 8. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:5.638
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

### 9. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 4
- Distance: strict_cache_score:5.638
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

### 10. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 19
- Distance: strict_cache_score:5.638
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

### 11. 高温冲击下的企业信用违约与宏观经济波动

- Channel: body
- Page: 1
- Distance: strict_cache_score:5.638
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

### 12. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 1
- Distance: strict_cache_score:5.638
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

### 13. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 12
- Distance: strict_cache_score:5.638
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

### 14. 东道国气候风险与中国对外直接投资

- Channel: body
- Page: 1
- Distance: strict_cache_score:5.638
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: model_setup
- Content role tags: ["abstract_digest", "model_setup", "measurement_design", "data_description", "estimation_design"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "model_setup", "measurement_design"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "draft_abstract", "write_model", "explain_formula"]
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
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "research_gap_boundary", "model_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2010-2024
- Citation span: 2010;2016;2017;2018;2020;2021;2022;2023;2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

````text
Title: 东道国气候风险与中国对外直接投资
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
Model family: panel_regression
Identification family: matching_psm
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 东道国气候风险与中国对外直接投资* > 引言

# 东道国气候风险与中国对外直接投资*

肖挺 郭娜 龙晓柏

摘要:近年来全球气候灾害事件的频繁发生一定程度上影响到了社会经济的正常运转。海外东道国的气候风险已然成为影响中国企业OFDI区位选择的重要因素。本文通过在局部均衡模型中纳入气候风险因素,预测东道国气候风险对中国企业在该国直接投资行为的影响。同时,通过匹配2010—2022年期间中国上市企业对外直接投资数据与各国气候风险数据构建动态面板并进行实证检验,估计结果表明:东道国气候风险对中国OFDI产生了显著的负面影响。这一现象在高收入国家、能源行业企业和气候风险比中国更大的样本中更加显著。从时间效应上看,气候风险对中国企业OFDI的负面影响将持续两至三年。此外,在五种典型气候灾害中,干旱和极端气温的负面影响最为突出。研究表明应进一步强化通过全球气候谈判,深化国际合作,共同构建公平合理、合作共赢的全球气候治理体系,从而完善气候风险监管和预防机制并增强气候韧性。本文为防控气候风险保障投资安全提供了有益的参考依据。

关键词: 气候风险 气候政策 对外直接投资 东道国

## 一、引言

全球气候变化对地球生态系统及人类社会的可持续发展带来了前所未有的挑战。气候灾害频繁发生，曾经被认为历史罕见的极端天气事件如今却已司空见惯，人类社会经济活动进程正遭受着前所未有的气候风险冲击。在部分地区，这种风险甚至已经渗透到国家经济发展的核心层面，威胁一国经济的安全和稳定发展。例如
````

### 15. 东道国气候风险与中国对外直接投资

- Channel: body
- Page: 14
- Distance: strict_cache_score:5.638
- Section role: implications
- Section role primary: case_study
- Section role secondary: conclusion
- Section role tags: ["case_study", "conclusion", "implications"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: model_setup
- Content role tags: ["agenda_setting", "model_setup", "method_procedure", "measurement_design", "data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "case_evidence", "conclusion_takeaway", "policy_implication"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "interpret_results", "write_conclusion", "write_policy_implications"]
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
- Identification family: panel
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "viewpoint_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2010-2024
- Citation span: 2010;2020;2022;2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-body-00018
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

````text
Title: 东道国气候风险与中国对外直接投资
Channel: body
Page: 14
Section role: implications
Section role primary: case_study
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
Content role: agenda_setting
Evidence role: data_source
Agent use: write_methods
Model family: panel_regression
Identification family: panel
Variable role: independent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Paragraph function: model_setup
Logic progression: strong
Citation support type: measurement_precedent
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 东道国气候风险与中国对外直接投资* > (二)政策建议

续表6

## (二)能源密集行业的异质性

气候转型风险主要是各国政府和国际组织在全球气候治理过程中实施的系列措施如征收碳税和控制温室气体排放等给企业带来利益损失的潜在风险。如陈德球和张雯宇(2024)研究发现，《巴黎气候协定》中降低了全球气候变暖的相关气候治理措施会显著影响能源企业(即属于能源行业的企业)的投资效率。能源行业是温室气体排放量最大的行业，据统计，能源使用排放出的温室气体总量占全球温室气体排放总量的近73%。可以想见，在气候治理过程中，能源行业面临着更大的转型风险。因此，本文对上市企业是否属于能源行业进行异质性检验，进一步说明企业的能源密集特征在东道国气候风险与企业投资之间关系中的异质性作用。结果汇报于表7，列(1)至列(3)中物理风险和转型风险的估计系数均显著为负，列(4)至列(6)估计系数均不显著表明气候风险对非能源行业并未产生显著的作用。这可能是由于政府制定的气候治理政策使企业面临着更加严格的环境监管，在能源密集型企业中，这一变化会使得其经营的风险陡增，因此，在这些行业中，东道国的气候风险将减少其对当地的直接投资，该结论符合本文预期。

## (三)不同气候灾害的
````

### 16. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: body
- Page: 1
- Distance: strict_cache_score:5.638
- Section role: other
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "literature_gap", "theory_argument", "proof_derivation"]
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
- Model family: experiment
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "formalization_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1994-2026
- Citation span: 1994;2012;2013;2014;2016;2017;2019;2020;2021;2024;2025;2026
- Topic: climate
- Topic tags: ["climate", "corporate", "innovation", "异质性", "适应"]
- Attachment: CGXJE5SG
- Parent attachment: 
- Record ID: a010d82b2dc1-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CGXJE5SG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CGXJE5SG/邹梦琪 et al. 2026 - 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验.pdf

````text
Title: 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验
Channel: body
Page: 1
Section role: other
Section role primary: intro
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
Content role: abstract_digest
Evidence role: research_motivation
Agent use: draft_intro
Model family: experiment
Identification family: matching_psm
Contribution role: author_claimed_contribution
Quality risk: claim_citation_mismatch
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: ——基于气候适应型城市建设的准自然实验* > 减缓气候变化政策与企业创新

# 适应气候变化政策能 促进企业创新吗

# ——基于气候适应型城市建设的准自然实验*

邹梦琪 程婧妍 王帆

(浙江工商大学会计学院 310018)

【摘要】在气候变化背景下，探讨适应气候变化政策对企业创新的影响具有重要意义。本文以气候适应型城市建设试点为场景，探讨中国特色的适应气候变化政策对企业创新的影响。研究发现，试点能够显著促进企业创新，主要通过降低企业环境不确定性、加大政府支持和增强企业韧性实现。且这一作用在国有、重污染、动态能力较强的企业，气候风险较大、原有适应能力不足的区域，以及地方政府财力充足、治理能力强、财政分权程度低的样本中更为显著。进一步分析表明，试点能够提升企业创新质效、生产效率与预期价值，并产生积极的区域溢出效应。本文识别了气候变化情境下影响企业创新的重要制度因素，能够为完善相关制度安排，更好适应气候变化，推动高质量发展提供经验参考。

【关键词】气候适应型城市；环境不确定性；政府支持；企业韧性；企业创新

## 一、引言

气候变化是当今人类社会面临的最紧迫和最严峻的挑战。世界气象组织（WMO）曾披露，近半个世纪以来，极端气候事件造成11778起灾害，导致约200万人死亡，经济损失达4.3万亿美元①。《中国气候变化蓝皮书（2024）》也指出，全球气候持续变暖，我国已成为气候变化敏感区，气候风险日益严峻。在此背景下，积极应对气候变化已成为我国加快
````

### 17. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: body
- Page: 2
- Distance: strict_cache_score:5.638
- Section role: other
- Section role primary: other
- Section role secondary: background
- Section role tags: ["other", "background"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: background_context
- Evidence role primary: background_context
- Evidence role secondary: research_gap
- Evidence role tags: ["background_context", "research_gap", "theory_framing", "method_design", "empirical_finding"]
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
- Model family: optimization
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2014-2025
- Citation span: 2014;2018;2020;2021;2023;2024;2025
- Topic: climate
- Topic tags: ["climate", "corporate", "innovation", "异质性", "适应"]
- Attachment: CGXJE5SG
- Parent attachment: 
- Record ID: a010d82b2dc1-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CGXJE5SG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CGXJE5SG/邹梦琪 et al. 2026 - 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验.pdf

````text
Title: 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验
Channel: body
Page: 2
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: background_context
Agent use: draft_intro
Model family: optimization
Identification family: matching_psm
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Section path: ——基于气候适应型城市建设的准自然实验* > 减缓气候变化政策与企业创新

三是在政策贡献方面，能为后续推进气候适应型城市建设，激发危机中企业创新活力提供针对性政策启示。首先，政策设计必须紧扣并强化“降低环境不确定性、加大政府支持、提升企业韧性”这一核心传导机制，通过构筑环境确定性固化预期，以财政金融协同提供精准激励，并借助公共服务提升企业在危机中进行自主创新的基础能力。其次，面对城市气候治理这一复杂系统工程，地方政府需具备相匹配的治理能力和财政资源来保障政策落地。更关键的是，由于气候变化应对的长期性与地方政府短期经济绩效目标存在张力，中央政府需建立有效激励机制，通过完善政绩考核体系、优化财政转移支付等，确保央地在气候治理目标上的一致性，形成有效协同。此外，后续政策优化应着力扩大政策受益面，重点关注如何通过差异化举措激发非国有、非重污染企业的参与动力，以及积极提升企业动态能力。

## 二、文献回顾、政策背景与假说提出

## (一) 文献回顾

## 1. 气候风险与企业创新

随着气候变化加剧，气候风险日益成为影响企业经营的重要因素。既有研究围绕气候风险与企业创新的关系展开探讨，但未形成一致结论。气候风险分为物理风险与转型风险（Stroebel 和 Wurgler，2021）。研究发现，气候变化所引致的物理冲击会扰乱企业正常经营，增加经营不确定性（Huang 等，2018），促使企业出于防御性动机储存现金，削减创新投入（Li 等，2024；葛淳棉等，2025）。但也有研究发现，气候风险会塑造企业创新方向。例如，极端气候
````

### 18. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: body
- Page: 16
- Distance: strict_cache_score:5.638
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

### 19. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:5.638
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

### 20. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 5
- Distance: strict_cache_score:5.638
- Section role: other
- Section role primary: other
- Section role secondary: data
- Section role tags: ["other", "data"]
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
- Content role: algorithm_design
- Content role primary: algorithm_design
- Content role secondary: measurement_design
- Content role tags: ["algorithm_design", "measurement_design", "data_description", "estimation_design", "empirical_result"]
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
- Model family: moderation
- Identification family: panel
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2014-2035
- Citation span: 2014;2020;2021;2022;2025;2030;2035
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $ProvDis\_count_{t}$; $ProvDis\_yon_t$; $1\%$; $\Delta Co-VaR$; $ProvDis\_count_t$; $ProvDis_{yon_{t}}$; $5\%$; $10\%$; $\mathfrak{p}$; $^{②}$
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: body
Page: 5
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
Chinese policy discourse: true
Content role: algorithm_design
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Identification family: panel
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_content_contribution
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

此外，我国温室气体排放量的预测数据源于 LIMITS 数据库（预测期为 2025~2100 年），碳排放价格数据来源于国泰安数据库 $^{①}$ 。在此基础上，本文结合碳排放数据，基于气候转型风险评估模型估计 2025~2030 年间各行业贷款违约率的变化，以计算低碳经济转型过程中，银行系统可能产生的潜在损失。根据数据的可得性，本文的样本期为 2014 年 4 月至 2022 年 2 月。

Inline formula LaTeX: $^{①}$

重大选题征文

## 三、实证结果与分析

## (一)物理气候风险对金融市场的短期冲击影响

相关研究指出，气候金融风险分为物理风险与转型风险，其中，物理风险指由自然灾害或气候剧烈变化产生的直接经济金融损失，往往会使
````

## Table evidence

### 1. 气候物理风险对实体行业与金融体系间风险交互溢出效应的影响研究

- Channel: table
- Page: 8
- Distance: strict_cache_score:7.638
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

### 2. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: table
- Page: 6
- Distance: strict_cache_score:6.638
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: variable_definition
- Table spec family: did
- Table design role: variable_definition
- Table style signature: did|variable_definition|controls|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 1", "表1"]
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2001-2060
- Citation span: 2001;2016;2017;2020;2021;2022;2030;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00011 p.5 data] 本文基于我国各省级、市级行政区自然灾害爆发数据构建气候风险指标 $^{⑧}$ ，数据来源于国泰安数据库；我国上市企业股票回报率、财务报表数据、地理位置、ESG评分、各行业营业收入、各行业贷款数据来源于国泰安和万得数据库。而银行的总资产、银行资本、风险加权资产、持有现金、短期银行间资产与负债、长期银行间资产与负债以及证券类资产等数据则源自BvD ORBIS Bank Focus数据库。变量说明见表1 $^{⑨}$ 。

Inline formula LaTeX: $^{⑧}$; $^{⑨}$

[body:a3e93f6709a5-body-00008 p.3 estimation] 其中， $y_{i,t}$ 为被解释变量，包括金融资产回报率以及金融风险指标等；而主要解释变量 $Disaster_{i,t}$ 表示物理气候风险情况。对此，本文构造了刻画企业所在地自然灾害爆发情况的4类指标，作为物理气候风险的代理变量。具体而言，我们拓展了黄和夏(2022)的研究，首先依据企业所在省级(市级)行政区当月是否发生
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: table
Page: 6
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: did
Table design role: variable_definition
Table caption: 表 1 变量说明表
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

Empirical/table context:
[body:a3e93f6709a5-body-00011 p.5 data] 本文基于我国各省级、市级行政区自然灾害爆发数据构建气候风险指标 $^{⑧}$ ，数据来源于国泰安数据库；我国上市企业股票回报率、财务报表数据、地理位置、ESG评分、各行业营业收入、各行业贷款数据来源于国泰安和万得数据库。而银行的总资产、银行资本、风险加权资产、持有现金、短期银行间资产与负债、长期银行间资产与负债以及证券类资产等数据则源自
````

### 3. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: table
- Page: 6
- Distance: strict_cache_score:6.638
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: robustness_check
- Table spec family: did
- Table design role: robustness
- Table style signature: did|robustness|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_robustness_context
- Table context role: table_robustness_context
- Formula context role: none
- Empirical context role: robustness
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2001-2060
- Citation span: 2001;2016;2017;2018;2020;2021;2022;2030;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00008 p.3 estimation] 其中， $y_{i,t}$ 为被解释变量，包括金融资产回报率以及金融风险指标等；而主要解释变量 $Disaster_{i,t}$ 表示物理气候风险情况。对此，本文构造了刻画企业所在地自然灾害爆发情况的4类指标，作为物理气候风险的代理变量。具体而言，我们拓展了黄和夏(2022)的研究，首先依据企业所在省级(市级)行政区当月是否发生自然灾害构造虚拟变量 $ProvDis\_yon_{i,t}(CityDis\_yon_{i,t})$ ；在此基础上，依据企业所在省级(市级)行政区当月物理气候风险事件发生次数，构建 $ProvDis\_count_{i,t}(CityDis\_count_{i,t})$ 指标，该指标刻画了一个月内多次发生自然灾害的叠加

Inline formula LaTeX: $y_{i,t}$; $Disaster_{i,t}$; $ProvDis\_yon_{i,t}(CityDis\_yon_{i,t})$; $ProvDis\_count_{i,t}(CityDis\_co
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: table
Page: 6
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: robustness_check
Table specification family: did
Table design role: robustness
Table caption: 表 3 物理气候风险对金融资产收益率的区域异质性影响分析
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_robustness_context
Table context role: table_robustness_context
Empirical context role: robustness
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

Empirical/table context:
[body:a3e93f6709a5-body-00008 p.3 estimation] 其中， $y_{i,t}$ 为被解释变量，包括金融资产回报率以及金融风险指标等；而主要解释变量 $Disaster_{i,t}$ 表示物理气候风险情况。对此，本文构造了刻画企业所在地自然灾害爆发情况的4类指标，作为物理气候风险的代理变量。具体而言，我们拓展了黄和夏(2022)的研究，首先依据企业所在省级(市级)行政区当月是否发生自然灾害构造虚拟变量 $ProvDis\
````

### 4. 气候风险对中国农业经济发展的影响——异质性及机制分析

- Channel: table
- Page: 6
- Distance: strict_cache_score:6.638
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

### 5. 气候金融风险建模与评估综述

- Channel: table
- Page: 10
- Distance: strict_cache_score:6.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.28
- Document family: theory
- Document family primary: theory
- Document family secondary: review
- Document family confidence: 0.29
- Document family tertiary: methodology
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: review
- Paper shape confidence: 0.29
- Paper shape tertiary: methodology
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.4
- Document structure tags: ["model", "abstract", "related_work", "conclusion", "future_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: method_article
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "method_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "hypothesis_development", "model_setup", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: heterogeneity_analysis
- Table spec family: simulation
- Table design role: heterogeneity
- Table style signature: simulation|heterogeneity|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["气候金融风险评估实践"]
- Context role: table_heterogeneity_context
- Table context role: table_heterogeneity_context
- Formula context role: none
- Empirical context role: heterogeneity
- Model family: game_theory
- Identification family: simulation
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "mature_topic_relabeling_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2017-2050
- Citation span: 2017;2020;2021;2022;2023;2024;2030;2050
- Topic: financial
- Topic tags: ["financial", "建模", "climate", "气候", "金融风险"]
- Attachment: RBYM6QIE
- Parent attachment: 
- Record ID: e521062e5df8-table-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RBYM6QIE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RBYM6QIE/姬强 et al. 2025 - 气候金融风险建模与评估综述.pdf

Context window preview:

````text
[body:e521062e5df8-body-00010 p.7 model] 不变, 作为对照基线; 转型情景用于模拟不同转型路径造成的冲击, 物理风险情景通常依赖于气候科学的预测, 根据未来极端气候事件的发生概率与强度模拟生成一系列极端气候事件作为外生冲击; NGFS 提出了 “有序转型” 和 “无序转型” 等多种情景 (NGFS, 2021, 2022). 在实际应用中, 气候金融风险评估应至少包括一个基准情景和代表不同转型策略的若干个情景, 将各个气候情景的风险敞口和预期损失进行对比来评估气候风险的潜在影响.

Battiston et al. (2017) 首次提出了基于综合评估模型和银行间网络的气候风险压力测试模型。该研究首次将 NACE 行业分类标准按与气候风险的相关程度重新映射，根据综合评估模型得到的化石能源使用量变化来估算相关行业的市场规模损失，建立了气候政策与行业风险的传导通道。随后，根据微观金融数据建立金融风险传导网络，将单个金融机构的风险累积效应向系统层面延伸，揭示出风险在系统内部扩散和传染的特征。这一方法奠定了气候金融风险评估的基础, 其中的思想随后被广泛应
````

````text
Title: 气候金融风险建模与评估综述
Channel: table
Page: 10
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: heterogeneity_analysis
Table specification family: simulation
Table design role: heterogeneity
Table caption: 表 2 气候金融风险评估实践
Model family: game_theory
Identification family: simulation
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_heterogeneity_context
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: Overview of Climate-Related Financial Risk Modeling and Assessment > 3 气候风险管理实践

Empirical/table context:
[body:e521062e5df8-body-00010 p.7 model] 不变, 作为对照基线; 转型情景用于模拟不同转型路径造成的冲击, 物理风险情景通常依赖于气候科学的预测, 根据未来极端气候事件的发生概率与强度模拟生成一系列极端气候事件作为外生冲击; NGFS 提出了 “有序转型” 和 “无序转型” 等多种情景 (NGFS, 2021, 2022). 在实际应用中, 气候金融风险评估应至少包括一个基准情景和代表不同转型策略的若干个情景, 将各个气候情景的风险敞口和预期损失进行对比来评估气候风险的潜在影响.

Batti
````

### 6. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: table
- Page: 15
- Distance: strict_cache_score:5.638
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
- Content role secondary: method_procedure
- Content role tags: ["theory_argument", "method_procedure", "measurement_design", "data_description", "measurement_validation"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "method_design", "measurement_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_model", "write_methods"]
- Table role: heterogeneity_analysis
- Table spec family: did
- Table design role: heterogeneity
- Table style signature: did|heterogeneity|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_heterogeneity_context
- Table context role: table_heterogeneity_context
- Formula context role: none
- Empirical context role: heterogeneity
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "policy_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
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
- Record ID: 319e7bd33d78-table-00030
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
Page: 15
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
Table role: heterogeneity_analysis
Table specification family: did
Table design role: heterogeneity
Table caption: 续表6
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
Context role: table_heterogeneity_context
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > (一)企业特征

Empirical/table context:
[body:319e7bd33d78-body-00020 p.17 other] 首先,本文以ESG评级分歧度作为信息质量的代理变量。 $^{①}$ 理论依据为,ESG评级的分歧直接反映了关于企业环境风险的信号模糊性,构成了典型的信息噪声,显著提高了投资者甄别企业真实风险暴露的信息处理成本,使市场难以在短期内形成有效共识,从而将导致气候风险的定价出现更明显的滞后。其次,以分析师覆盖度波动性作为信息供给稳定性的代理变量。 $^{②}$ 依据在于,分析师覆盖度是外部信息生产的关键稳定来源,其波动意味着信息供给的可预期性与连贯
````

## Formula evidence

### 1. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: formula
- Page: 6
- Distance: strict_cache_score:6.638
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "method_procedure", "algorithm_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "theory_framing", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["ProvDis_{yon_{t}}", "$ProvDis_{yon_{t}}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: moderation
- Identification family: observational
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "method_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2020-2060
- Citation span: 2020;2021;2022;2030;2035;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-formula-00108
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00012 p.5 other] 气候变暖等“绿天鹅”事件往往是不可逆的，这使得其所引发的风险隐患难以在短期内被充分缓释(博尔顿等,2020)。因此，我们应当将气候变化因素纳入政策框架，积极探索气候风险监管实践，未雨绸缪地防范由此引发的金融风险。

Inline formula LaTeX: $ProvDis\_yon_t$; $1\%$; $\Delta Co-VaR$; $ProvDis\_yon_t$; $ProvDis\_count_t$

进一步地,本文按照华北、东北、华东、华中、华南、西南、西北七大区域展开分样本回归 $^{①}$ ,对比剖析物理风险对我国不同地区的作用影响。表3表明,气候风险对股票市场的影响存在显著的区域异质性,我国东北、西北地区受自然灾害事件的影响相对较大, $ProvDis_{yon_{t}}$ 指标的系数分别达到了-0.049与-0.033,对收

Inline formula LaTeX: $^{①}$; $ProvDis_{yon_{t}}$

Inline formula LaTeX: $Prov
````

Formula LaTeX:

````latex
ProvDis_{yon_{t}}
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: formula
Page: 6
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: moderation
Identification family: observational
Variable role: index_component
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

Formula (inline):
ProvDis_{yon_{t}}

Context: 进一步地,本文按照华北、东北、华东、华中、华南、西南、西北七大区域展开分样本回归 $^{①}$ ,对比剖析物理风险对我国不同地区的作用影响。表3表明,气候风险对股票市场的影响存在显著的区域异质性,我国东北、西北地区受自然灾害事件的影响相对较大, $ProvDis_{yon_{t}}$ 指标的系数分别达到了-0.049与-0.033,对收

Formula context:
[body:a3e93f6709a5-body-00012 p.5 other] 气候变暖等“绿天鹅”事件往往是不可逆的，这使得其所引发的风险隐患难以在短期内被充分缓释(博尔顿等,2020)。因此，我们应当将气候变化因素纳入政策框架，积极探索气候风险监管实践，未雨绸缪地防范由此引发的金融风险。

Inline formula LaTeX: $ProvDis\_yon_t$;
````

### 2. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: formula
- Page: 6
- Distance: strict_cache_score:6.638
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
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "method_procedure", "algorithm_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "theory_framing", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["5\\%", "$5\\%$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: moderation
- Identification family: observational
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "method_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2020-2060
- Citation span: 2020;2021;2022;2030;2035;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-formula-00112
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00012 p.5 other] VaR$; $ProvDis\_yon_t$; $ProvDis\_count_t$

进一步地,本文按照华北、东北、华东、华中、华南、西南、西北七大区域展开分样本回归 $^{①}$ ,对比剖析物理风险对我国不同地区的作用影响。表3表明,气候风险对股票市场的影响存在显著的区域异质性,我国东北、西北地区受自然灾害事件的影响相对较大, $ProvDis_{yon_{t}}$ 指标的系数分别达到了-0.049与-0.033,对收

Inline formula LaTeX: $^{①}$; $ProvDis_{yon_{t}}$

Inline formula LaTeX: $ProvDis\_yon_t$; $ProvDis\_count_t$; $1\%$; $5\%$; $10\%$; $\mathfrak{p}$

益率的影响力度远高于其他区域 $^{①}$ 。究其原因，大量研究指出，我国不同地区的经济发展水平、经济增长速度均存在显著差异，其中，较之华东、华南等地区，东北地区和西北地区的经济基础较为薄弱
````

Formula LaTeX:

````latex
5\%
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: formula
Page: 6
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: moderation
Identification family: observational
Variable role: dependent_variable
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

Formula (inline):
5\%

Context: 表 2 物理气候风险对金融资产收益率及金融风险的影响分析 注：(1) $ProvDis\_yon_t$ 为该省份当月是否爆发自然灾害的虚拟变量， $ProvDis\_count_t$ 为该月自然灾害的爆发次数。(2)***、**、*分别代表在 $1\%$ 、 $5\%$ 、 $10\%$ 水平下显著，方括号内为 $\mathfrak{p}$ 值，均依据稳健的标准误计算。(3)为了便于阐述分析，本文基于主要解释变量与被解释变量的不同，分别以模型I等代表相关回归方程。(4)后续表3~表7与此相同，不再赘述。

Formula context:
[body:a3e93f6709a5-body-00012 p.5 other] VaR$; $ProvDis\_yon_t$; $ProvDis\_count_t$

进一步地,本文按照华北、东北、华东、华中、华南、西南、西北七大区域展开分样本回归 $^{①}$ ,对比剖析物理风险对我国不
````

### 3. 政策视角下转型气候风险对能源企业碳排放效率的影响

- Channel: formula
- Page: 1
- Distance: strict_cache_score:5.638
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.44
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.396
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.396
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: case_study
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.203
- Document structure tags: ["model", "abstract", "data", "results", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 中国软科学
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
- Content role tags: ["literature_gap", "theory_argument", "model_setup", "measurement_design", "data_description"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "theory_framing", "model_setup", "measurement_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: position_research_gap
- Agent use tags: ["explain_formula", "position_research_gap", "draft_intro", "build_theory", "write_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: index_formula
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["18\\%", "$18\\%$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: iv_2sls
- Identification family: iv
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1997-2060
- Citation span: 1997;2015;2016;2017;2020;2021;2030;2060
- Topic: energy
- Topic tags: ["energy", "efficiency", "carbon", "转型", "效率"]
- Attachment: HVBKH53K
- Parent attachment: 
- Record ID: 4686c98849fd-formula-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HVBKH53K/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HVBKH53K/夏晖 et al. 2024 - 政策视角下转型气候风险对能源企业碳排放效率的影响.pdf

Context window preview:

````text
[body:4686c98849fd-body-00004 p.1 other] this effect is significant in the electricity industry but not in other industries. The research conclusions provide theoretical references for formulating relevant environmental policies and carbon emissions reduction of energy enterprises.

Key words: climate transition risks; carbon emissions efficiency; textual analysis; super-SBM model

在全球变暖、极端天气事件日益增多的背景下，气候变化给全球经济增长，尤其是能源安全带来了严峻挑战。为减缓全球变暖的进程，各国纷纷采取减碳的气候政策，目标是将全球平均气温较前工业化时期上升幅度控制在2℃以内。中国作为负责任的大国，近些
````

Formula LaTeX:

````latex
18\%
````

````text
Title: 政策视角下转型气候风险对能源企业碳排放效率的影响
Channel: formula
Page: 1
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国软科学
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Impact of transition climate risk on carbon emission efficiency of energy enterprises from a policy perspective

Formula (inline):
18\%

Context: 在全球变暖、极端天气事件日益增多的背景下，气候变化给全球经济增长，尤其是能源安全带来了严峻挑战。为减缓全球变暖的进程，各国纷纷采取减碳的气候政策，目标是将全球平均气温较前工业化时期上升幅度控制在2℃以内。中国作为负责任的大国，近些年来积极推行节能减排政策。国务院于2016年10月27日印发并实施《“十三五”控制温室气体排放工作方案》，主要目标为到2020年，单位国内生产总值二氧化碳排放比2015年下降 $18\%$ ，碳排放总量得到有效控制，力争部分重化工业2020年前后实现率先达峰。2020年9月22日，国家主席习近平在第七十五届联合国大会一般性辩论上郑重承诺力争在2030年前实现碳达峰，在2060年前实现碳中和，极
````

### 4. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: formula
- Page: 6
- Distance: strict_cache_score:5.638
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "theory_framing", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["ProvDis\\_count_{t}", "$ProvDis\\_count_{t}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2014-2060
- Citation span: 2014;2020;2021;2022;2030;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-formula-00101
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00012 p.5 other] 的可得性，本文的样本期为 2014 年 4 月至 2022 年 2 月。

Inline formula LaTeX: $^{①}$

重大选题征文

## 三、实证结果与分析

## (一)物理气候风险对金融市场的短期冲击影响

相关研究指出，气候金融风险分为物理风险与转型风险，其中，物理风险指由自然灾害或气候剧烈变化产生的直接经济金融损失，往往会使得金融资产价值出现较大的波动；而转型风险则代表了低碳转型过程中积聚的金融风险(斯特罗贝尔、沃格勒，2021)。本文以我国4949家上市企业的股票收益率作为金融资产价值的代表变量，采用面板回归分析，深入探究物理风险对金融稳定的影响。

首先,我们考察企业所在地的气候波动对其收益率的影响。由表2的模型Ⅰ与Ⅱ可知, $ProvDis\_count_{t}$ 与

Inline formula LaTeX: $ProvDis\_count_{t}$

$ProvDis\_yon_t$ 的回归系数在 $1\%$ 水平下均显著为负，表明频繁爆发的气候风险会对企业金融资产
````

Formula LaTeX:

````latex
ProvDis\_count_{t}
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: formula
Page: 6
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: panel
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

Formula (inline):
ProvDis\_count_{t}

Context: 首先,我们考察企业所在地的气候波动对其收益率的影响。由表2的模型Ⅰ与Ⅱ可知, $ProvDis\_count_{t}$ 与

Formula context:
[body:a3e93f6709a5-body-00012 p.5 other] 的可得性，本文的样本期为 2014 年 4 月至 2022 年 2 月。

Inline formula LaTeX: $^{①}$

重大选题征文

## 三、实证结果与分析

## (一)物理气候风险对金融市场的短期冲击影响

相关研究指出，气候金融风险分为物理风险与转型风险，其中，物理风险指由自然灾害或气候剧烈变化产生的直接经济金融损失，往往会使得金融资产价值出现较大的波动；而转型风险则代表了低碳转型过程中积聚的
````

### 5. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: formula
- Page: 6
- Distance: strict_cache_score:5.638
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "theory_framing", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["ProvDis\\_yon_t", "$ProvDis\\_yon_t$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: panel
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2020-2060
- Citation span: 2020;2021;2022;2030;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-formula-00102
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00012 p.5 other] 重大选题征文

## 三、实证结果与分析

## (一)物理气候风险对金融市场的短期冲击影响

相关研究指出，气候金融风险分为物理风险与转型风险，其中，物理风险指由自然灾害或气候剧烈变化产生的直接经济金融损失，往往会使得金融资产价值出现较大的波动；而转型风险则代表了低碳转型过程中积聚的金融风险(斯特罗贝尔、沃格勒，2021)。本文以我国4949家上市企业的股票收益率作为金融资产价值的代表变量，采用面板回归分析，深入探究物理风险对金融稳定的影响。

首先,我们考察企业所在地的气候波动对其收益率的影响。由表2的模型Ⅰ与Ⅱ可知, $ProvDis\_count_{t}$ 与

Inline formula LaTeX: $ProvDis\_count_{t}$

$ProvDis\_yon_t$ 的回归系数在 $1\%$ 水平下均显著为负，表明频繁爆发的气候风险会对企业金融资产的收益率产生明显的负面冲击。究其原因，气候变化可能引发经济活动中断、企业股权价值萎缩，影响企业的未来发展趋势，市场参与者往往更偏好于气候
````

Formula LaTeX:

````latex
ProvDis\_yon_t
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: formula
Page: 6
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: panel
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

Formula (inline):
ProvDis\_yon_t

Context: $ProvDis\_yon_t$ 的回归系数在 $1\%$ 水平下均显著为负，表明频繁爆发的气候风险会对企业金融资产的收益率产生明显的负面冲击。究其原因，气候变化可能引发经济活动中断、企业股权价值萎缩，影响企业的未来发展趋势，市场参与者往往更偏好于气候条件更佳、物理风险较低的企业股票，并大幅抛售气候风险相对较高的金融资产，因此在一定程度上压低了此类企业的资产回报(黄、夏，2022)。在此基础上，我们进一步采用 VaR、MES、 $\Delta Co-VaR$ 等风险测度指标考察金融资产的风险，深入探究气候冲击对金融风险的影响方向与作用力度。表 2 的模型 III 至 VIII 显示， $ProvDis\_yon_t$ 、 $ProvDis\_count_t$ 的系
````

### 6. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: formula
- Page: 6
- Distance: strict_cache_score:5.638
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
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "measurement_design", "data_description"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "theory_framing", "measurement_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_model"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["^{①}", "$^{①}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: did
- Identification family: did
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2014-2060
- Citation span: 2014;2020;2021;2022;2025;2030;2060
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-formula-00107
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00012 p.5 other] 此外，我国温室气体排放量的预测数据源于 LIMITS 数据库（预测期为 2025~2100 年），碳排放价格数据来源于国泰安数据库 $^{①}$ 。在此基础上，本文结合碳排放数据，基于气候转型风险评估模型估计 2025~2030 年间各行业贷款违约率的变化，以计算低碳经济转型过程中，银行系统可能产生的潜在损失。根据数据的可得性，本文的样本期为 2014 年 4 月至 2022 年 2 月。

Inline formula LaTeX: $^{①}$

重大选题征文

## 三、实证结果与分析

## (一)物理气候风险对金融市场的短期冲击影响

相关研究指出，气候金融风险分为物理风险与转型风险，其中，物理风险指由自然灾害或气候剧烈变化产生的直接经济金融损失，往往会使得金融资产价值出现较大的波动；而转型风险则代表了低碳转型过程中积聚的金融风险(斯特罗贝尔、沃格勒，2021)。本文以我国4949家上市企业的股票收益率作为金融资产价值的代表变量，采用面板回归分析，深入探究物理风险对金融稳定的影响。

首先,我们
````

Formula LaTeX:

````latex
^{①}
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: formula
Page: 6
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: did
Identification family: did
Variable role: measurement_variable
Design risk: parallel_trends_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (一)物理气候风险对金融市场的短期冲击影响

Formula (inline):
^{①}

Context: 进一步地,本文按照华北、东北、华东、华中、华南、西南、西北七大区域展开分样本回归 $^{①}$ ,对比剖析物理风险对我国不同地区的作用影响。表3表明,气候风险对股票市场的影响存在显著的区域异质性,我国东北、西北地区受自然灾害事件的影响相对较大, $ProvDis_{yon_{t}}$ 指标的系数分别达到了-0.049与-0.033,对收

Formula context:
[body:a3e93f6709a5-body-00012 p.5 other] 此外，我国温室气体排放量的预测数据源于 LIMITS 数据库（预测期为 2025~2100 年），碳排放价格数据来源于国泰安数据库 $^{①}$ 。在此基础上，本文结合碳排放数据，基于气候转型风险评估模型估计 2025~2030 年间各行业贷款违约率的变化，以计算低碳经济转型过程中，银行系统可能产生的潜在损失。根据数据的可得性，本文的
````

## Figure evidence

### 1. 气候风险对中国农业经济发展的影响——异质性及机制分析

- Channel: figure
- Page: 10
- Distance: strict_cache_score:4.588
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: estimation_design
- Content role primary: estimation_design
- Content role secondary: empirical_result
- Content role tags: ["estimation_design", "empirical_result", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: estimation_strategy
- Evidence role tags: ["figure_framework", "estimation_strategy", "empirical_finding", "conceptual_framework", "contribution_boundary"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "write_methods", "write_identification", "interpret_results"]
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
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: 农业
- Topic tags: ["农业", "气候", "风险", "异质性", "经济"]
- Attachment: WG7ZT4Y9
- Parent attachment: 
- Record ID: d1f469126dd6-figure-00092
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WG7ZT4Y9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WG7ZT4Y9/丁宇刚 et al. 2022 - 气候风险对中国农业经济发展的影响——异质性及机制分析.pdf

````text
Title: 气候风险对中国农业经济发展的影响——异质性及机制分析
Channel: figure
Page: 10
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
Content role: estimation_design
Evidence role: figure_framework
Agent use: redraw_figure
Contribution role: research_content_contribution
Paragraph function: other
Section path: 气候风险对中国农业经济发展的影响 ——异质性及机制分析 > 考虑空间溢出效应后的结果

Figure caption: 图 1 不同分位区间标准化气温对农业经济发展的影响 注:此图绘制了不同分位区间标准化气温对农业经济发展的影响,黑点为估计系数,竖虚线为95%置信区间。

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WG7ZT4Y9/unzipped/images/864040ce95571f76d64f555ec0bb4722c94cab9873615f29efd9ff32422814ae.jpg
````

### 2. 气候风险、治理能力与多边开发银行的气候融资

- Channel: figure
- Page: 17
- Distance: strict_cache_score:3.088
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.292
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.274
- Document family tertiary: review
- Document family quaternary: case_study
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.274
- Paper shape tertiary: review
- Paper shape quaternary: case_study
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.48
- Document structure tags: ["data", "case_study", "conclusion", "intro", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 世界经济与政治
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
- Content role: mechanism_explanation
- Content role primary: mechanism_explanation
- Content role secondary: data_description
- Content role tags: ["mechanism_explanation", "data_description", "measurement_design", "variable_definition", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["figure_framework", "data_variable_definition", "data_source", "index_measurement", "conceptual_framework"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "write_methods", "build_measurement_index", "extract_data_sources"]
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
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "research_content_contribution", "measurement_contribution", "data_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: mechanism_support
- Citation year range: unknown-unknown
- Citation span: 
- Topic: 气候
- Topic tags: ["气候", "导向", "多边", "自助", "治理"]
- Attachment: UJYFDE3Z
- Parent attachment: 
- Record ID: 5a13707b27a8-figure-00090
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UJYFDE3Z/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UJYFDE3Z/陈云轩 et al. 2023 - 气候风险、治理能力与多边开发银行的气候融资.pdf

````text
Title: 气候风险、治理能力与多边开发银行的气候融资
Channel: figure
Page: 17
Section role: data
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济与政治
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: mechanism_explanation
Evidence role: figure_framework
Agent use: redraw_figure
Design risk: measurement_validity_needed
Contribution role: mechanism_contribution
Paragraph function: other
Citation support type: mechanism_support
Section path: 气候风险、治理能力与多边开发银行的气候融资* > (一) 因变量: 多边开发银行的气候融资规模

Figure caption: 图 1 自助导向下多边开发银行的气候融资机制及南北国家差异资料来源:笔者自制。

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UJYFDE3Z/unzipped/images/ff8d33880a9fc591ea7fb21380c8940c06a4e9e167c0fdba90dad5a9fc568cb9.jpg
````

### 3. 资本市场开放对输入性金融风险的“双刃剑”效应

- Channel: figure
- Page: 17
- Distance: strict_cache_score:2.588
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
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
- Content role: estimation_design
- Content role primary: estimation_design
- Content role secondary: mechanism_explanation
- Content role tags: ["estimation_design", "mechanism_explanation", "case_description", "qualitative_evidence", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: case_evidence
- Evidence role tags: ["figure_framework", "case_evidence", "estimation_strategy", "conceptual_framework", "empirical_finding"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "write_methods", "interpret_results", "write_identification"]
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
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "research_content_contribution", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: mechanism_support
- Citation year range: unknown-unknown
- Citation span: 
- Topic: 互联互通
- Topic tags: ["互联互通", "输入", "金融风险", "股市", "风险"]
- Attachment: S6NT828Y
- Parent attachment: 
- Record ID: 90bea9f2b58b-figure-00307
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/S6NT828Y/rag_pack
- Zotero file: /Users/klause/Zotero/storage/S6NT828Y/杨子晖 et al. 2025 - 资本市场开放对输入性金融风险的“双刃剑”效应.pdf

````text
Title: 资本市场开放对输入性金融风险的“双刃剑”效应
Channel: figure
Page: 17
Section role: case_study
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: estimation_design
Evidence role: figure_framework
Agent use: redraw_figure
Identification family: observational
Contribution role: mechanism_contribution
Paragraph function: other
Citation support type: mechanism_support
Section path: 资本市场开放对输入性金融风险的“双刃剑”效应 > (四)异质性分析

Figure caption: f. $\ln IR$ （深港通） 图4 股市互联互通机制与输入性金融风险的分组回归(行业分组)

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/S6NT828Y/unzipped/images/6a08dbe9c3495362620dd5c5068fe6be1e65b2fe12b31de1035e63895e265634.jpg
````

## Reference evidence

### 1. 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角

- Channel: reference
- Page: 15
- Distance: strict_cache_score:4.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "empirical_finding", "robustness_evidence", "case_evidence"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_heterogeneity", "interpret_results", "learn_qualitative_case_style"]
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
- Topic: 极端
- Topic tags: ["极端", "天气", "溢出", "风险", "经济波动"]
- Attachment: PETXRZ7M
- Parent attachment: 
- Record ID: 89fd826af94b-reference-entry-reference-0002-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PETXRZ7M/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PETXRZ7M/李力 et al. 2023 - 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角.pdf

````text
Title: 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角
Channel: reference
Page: 15
Section role: references
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [1]丁宇刚和孙祁祥,2022,《气候风险对中国农业经济发展的影响——异质性及机制分析》,《金融研究》第9期,第111~131页。
````

### 2. 东道国气候风险与中国对外直接投资

- Channel: reference
- Page: 17
- Distance: strict_cache_score:4.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "empirical_finding", "robustness_evidence", "case_evidence"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_heterogeneity", "interpret_results", "learn_qualitative_case_style"]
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
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-reference-entry-reference-0005-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

````text
Title: 东道国气候风险与中国对外直接投资
Channel: reference
Page: 17
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 丁宇刚 孙祁祥,2022:《气候风险对中国农业经济发展的影响——异质性及机制分析》,《金融研究》第9期。
````

### 3. 政策视角下转型气候风险对能源企业碳排放效率的影响

- Channel: reference
- Page: 7
- Distance: strict_cache_score:3.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.44
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.396
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.396
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: case_study
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.203
- Document structure tags: ["model", "abstract", "data", "results", "assumptions"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 中国软科学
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
- Evidence role tags: ["reference_entry", "citation_context", "empirical_finding", "robustness_evidence", "case_evidence"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_heterogeneity", "interpret_results", "learn_qualitative_case_style"]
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
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: energy
- Topic tags: ["energy", "efficiency", "carbon", "转型", "效率"]
- Attachment: HVBKH53K
- Parent attachment: 
- Record ID: 4686c98849fd-reference-entry-reference-0010-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HVBKH53K/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HVBKH53K/夏晖 et al. 2024 - 政策视角下转型气候风险对能源企业碳排放效率的影响.pdf

````text
Title: 政策视角下转型气候风险对能源企业碳排放效率的影响
Channel: reference
Page: 7
Section role: references
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国软科学
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [9]王群伟，周波，张成．“减规模”还是“增绿色”？异质性环保政策工具下的企业环保行为响应[J].中国管理科学，2023,31(1):256-266.
````

### 4. 东道国气候风险与中国对外直接投资

- Channel: reference
- Page: 17
- Distance: strict_cache_score:3.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Model family: experiment
- Identification family: other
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
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-reference-entry-reference-0003-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

````text
Title: 东道国气候风险与中国对外直接投资
Channel: reference
Page: 17
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: experiment
Identification family: other
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 陈德球 张雯宇,2024:《全球气温控制与企业投资效率——基于〈巴黎协定〉的准自然实验》,《中央财经大学学报》第3期。
````

### 5. 东道国气候风险与中国对外直接投资

- Channel: reference
- Page: 17
- Distance: strict_cache_score:3.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Model family: mediation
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
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-reference-entry-reference-0008-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

````text
Title: 东道国气候风险与中国对外直接投资
Channel: reference
Page: 17
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Model family: mediation
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 江艇,2022:《因果推断经验研究中的中介效应与调节效应》,《中国工业经济》第5期。
````

### 6. 东道国气候风险与中国对外直接投资

- Channel: reference
- Page: 17
- Distance: strict_cache_score:3.638
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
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
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-reference-entry-reference-0015-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

````text
Title: 东道国气候风险与中国对外直接投资
Channel: reference
Page: 17
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 张大永 陈映彤 姬强,2023:《气候风险与外商直接投资:基于城市层面的实证研究》,《财贸研究》第12期。
````

### 7. 气候政策不确定性、投资者气候风险感知与系统性金融风险

- Channel: reference
- Page: 15
- Distance: strict_cache_score:3.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Topic: 气候
- Topic tags: ["气候", "不确定性", "溢出", "风险", "政策"]
- Attachment: VGHF5JQ4
- Parent attachment: 
- Record ID: 7201ca491f4a-reference-entry-reference-0027-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VGHF5JQ4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VGHF5JQ4/胡丽宁 et al. 2024 - 气候政策不确定性、投资者气候风险感知与系统性金融风险.pdf

````text
Title: 气候政策不确定性、投资者气候风险感知与系统性金融风险
Channel: reference
Page: 15
Section role: references
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [25] 方意, 荆中博. 外部冲击下系统性金融风险的生成机制[J]. 管理世界, 2022,38(5):19-35.
````

### 8. 气候政策不确定性对企业绿色全要素生产率的影响与机制研究

- Channel: reference
- Page: 24
- Distance: strict_cache_score:3.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Topic: gtfp
- Topic tags: ["gtfp", "不确定性", "气候", "企业", "政策"]
- Attachment: AH7X6WB8
- Parent attachment: 
- Record ID: aca3d9aff256-reference-entry-reference-0020-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AH7X6WB8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AH7X6WB8/贺志芳 et al. 2026 - 气候政策不确定性对企业绿色全要素生产率的影响与机制研究.pdf

````text
Title: 气候政策不确定性对企业绿色全要素生产率的影响与机制研究
Channel: reference
Page: 24
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 姬强, 赵万里, 张大永, 郭琨, (2022). 气候风险感知对金融市场的影响——基于中国企业层面的微观证据 [J]. 计量经济学报, 2(3): 666–680.
````

### 9. 逆风前行：台风灾害与银行风险行为

- Channel: reference
- Page: 17
- Distance: strict_cache_score:3.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: 台风
- Topic tags: ["台风", "灾害", "风险", "银行", "反馈"]
- Attachment: QUDTUK93
- Parent attachment: 
- Record ID: b7da7c262b2c-reference-entry-reference-0016-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QUDTUK93/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QUDTUK93/吕勇斌 et al. 2024 - 逆风前行：台风灾害与银行风险行为.pdf

````text
Title: 逆风前行：台风灾害与银行风险行为
Channel: reference
Page: 17
Section role: references
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [14] 孙天琦和苗萌萌,2023,《金融业管理和应对气候风险的思考》,《中国金融》第16期,第12~15页。
````

### 10. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: reference
- Page: 21
- Distance: strict_cache_score:3.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: 并购
- Topic tags: ["并购", "风险", "跨境", "企业", "气候"]
- Attachment: NRC2TRDU
- Parent attachment: 
- Record ID: d2f9c5f54f01-reference-entry-reference-0005-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NRC2TRDU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NRC2TRDU/谭小芬 et al. 2026 - 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据.pdf

````text
Title: 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据
Channel: reference
Page: 21
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 财贸经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 13. 谢申祥、初虹、刘金东：《地方公共债务与企业不动产投资：效应与机制》，《经济研究》2024年第4期。
````

### 11. 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制

- Channel: reference
- Page: 14
- Distance: strict_cache_score:3.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.384
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.378
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.378
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.239
- Document structure tags: ["data", "abstract", "model", "results", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.455
- Document genre tags: ["research_article", "data_note", "commentary"]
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
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: climate
- Topic tags: ["climate", "气候", "治理", "governance", "感知"]
- Attachment: IBG85PSU
- Parent attachment: 
- Record ID: d6893db1699c-reference-entry-reference-0004-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IBG85PSU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IBG85PSU/王达 et al. 2026 - 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制.pdf

````text
Title: 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制
Channel: reference
Page: 14
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [3] 陈云轩和罗天宇, 2023, 《气候风险、治理能力与多边开发银行的气候融资》, 《世界经济与政治》第 12 期, 第 51 ~ 84 页。
````

### 12. 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制

- Channel: reference
- Page: 14
- Distance: strict_cache_score:3.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.384
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.378
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.378
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.239
- Document structure tags: ["data", "abstract", "model", "results", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.455
- Document genre tags: ["research_article", "data_note", "commentary"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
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
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: climate
- Topic tags: ["climate", "气候", "治理", "governance", "感知"]
- Attachment: IBG85PSU
- Parent attachment: 
- Record ID: d6893db1699c-reference-entry-reference-0006-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IBG85PSU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IBG85PSU/王达 et al. 2026 - 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制.pdf

````text
Title: 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制
Channel: reference
Page: 14
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- [5] 杜剑, 滕丹妮和杨杨, 2023, 《机构投资者持股能刺激企业气候转型风险信息披露吗? ——基于企业年报文本的实证分析》, 《现代财经》第6期, 第56~77页。
````


## Draft Gate Failure

DRAFT_BLOCKED: evidence pack readiness local_argument_pack is below required section_or_chapter_pack. Unique sources=21; full-paper gate failures=['unique_sources_below_50', 'source_diversity_below_0_70', 'top5_source_concentration_above_0_45']; required next step: run broader field and close-paper searches before drafting major sections.
