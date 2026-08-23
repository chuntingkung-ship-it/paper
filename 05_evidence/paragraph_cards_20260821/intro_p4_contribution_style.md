# MinerU Evidence Pack

- Query: 本文研究 研究发现 边际贡献 实证结果 研究设计
- Generated: 2026-08-21T12:50:38
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 20
- Unique sources: 20
- Unique titles: 20
- Unique journals: 9
- Source diversity: 1.0
- High-authority source share: 1.0
- Year range: 2023-2060
- Recent 5y share: 0.8
- Recent 10y share: 0.8
- Top-5 source share: 0.25
- Channel counts: body=20
- Document languages: zh=20
- Record languages: zh=20
- Authority tiers: zh_core=20
- Source use roles: zh_style_anchor=20
- Citation support types: citation_cluster=15, literature_stream=2, measurement_precedent=1, mechanism_support=1, method_precedent=1
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, reference_channel_missing
- Draft gate: DRAFT_BLOCKED
- Required readiness: local_argument_pack
- Allowed use: local paragraph, subsection, or narrow design comparison
- Required next step: run broader field and close-paper searches before drafting major sections
- Warnings: not_enough_unique_sources_for_50_70_reference_paper, reference_channel_missing

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; reference-channel evidence is missing, so citation lineage is not auditable
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. 金融强监管、短贷长投与企业债务风险：来自《资管新规》的证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "assumptions", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.368
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.374
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.374
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.129
- Document structure tags: ["data", "model", "related_work", "results", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Agent use tags: ["draft_intro", "position_research_gap", "write_literature_review", "map_literature_taxonomy", "write_model"]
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
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1977-2024
- Citation span: 1977;2016;2018;2019;2020;2021;2022;2023;2024
- Topic: 贷长
- Topic tags: ["贷长", "资管", "新规", "strict", "financial"]
- Attachment: MFWSB3GH
- Parent attachment: 
- Record ID: 797ce571e57f-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/MFWSB3GH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/MFWSB3GH/杨 et al. 2024 - 金融强监管、短贷长投与企业债务风险：来自《资管新规》的证据.pdf

````text
Title: 金融强监管、短贷长投与企业债务风险：来自《资管新规》的证据
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 国际金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: research_motivation
Agent use: draft_intro
Model family: optimization
Identification family: matching_psm
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 金融强监管、短贷长投与企业债务风险:来自《资管新规》的证据* > 文献回顾和研究假设

# 金融强监管、短贷长投与企业债务风险:来自《资管新规》的证据*

杨 青 田汝彦 孙飞帆

内容摘要：金融强监管旨在防范和化解系统性金融风险，进而推动实体经济高质量发展。本文以《资管新规》的实施作为准自然实验，以2016—2022年中国A股非金融、非房地产类上市公司半年度数据为样本，考察金融强监管对企业债务风险的影响。研究发现：《资管新规》的实施加剧了短贷长投企业的债务违约风险，且这一影响在非国有企业、低成长型企业和银行竞争水平较低的地区表现更加明显。机制分析表明，这一影响由企业外部融资环境变化和债务偿还压力共同作用实现，实施《资管新规》引致的影子银行业务收紧加剧了短贷长投企业的债务偿还压力，最终导致其债务风险上升。进一步研究发现，《资管新规》对企业债务违约风险的影响是多方面的，若短贷长投由过度投资所致，则《资管新规》的影响主要体现为治理效应和缓解债务风险；若短贷长投由长期融资约束所致，则《资管新规》的影响主要体现为流动性效应和加剧债务风险。本文从企业债务风险的角度拓展了《资管新规》的政策效应研究，为优化强监管政策提供经验参考。

关键词：金融强监管 短贷长投 债务风险

中图分类号：F832

文献标识码：A

DOI:10.16475/j.cnki.1006-1029.2024.04.005

## 引言

党的二十大报告指出：“高质量发展是全面建设社会主义现
````

### 2. 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "internal_draft_tone_risk", "weak_policy_background"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2019-2024
- Citation span: 2019;2020;2021;2023;2024
- Topic: esg
- Topic tags: ["esg", "air", "pollution", "performance", "environmental"]
- Attachment: I68ST7LF
- Parent attachment: 
- Record ID: 0ee87a4ecc6b-body-00003
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I68ST7LF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I68ST7LF/罗雨柯 et al. 2025 - 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现.pdf

````text
Title: 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?
Channel: body
Page: 1
Section role: related_work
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
Content role: citation_anchor
Evidence role: research_motivation
Agent use: draft_intro
Model family: optimization
Identification family: observational
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: method_precedent
Section path: 当仁不让抑或浑水摸鱼：空气污染如何影响企业 ESG 表现？* > (一) 文献回顾

相较以往研究，本文边际贡献体现在以下三个方面：第一，拓展了地区空气污染影响微观企业行为的研究视角。现有关于地区空气污染对微观企业行为的研究主要聚焦于以下两个方面：一是探讨地区空气污染如何影响企业的生产率、劳动力成本、投资行为和经济效益等传统生产经营环节（沈永建等，2019；谢珺和林小冲，2020；Fu等，2021；Xue等，2021）；二是分析空气污染引发的利益相关者压力如何驱动企业履行环境责任（潘玉坤和郭萌萌，2023；蔡庆丰等，2024），但是对于空气污染如何影响企业ESG表现尚未形成一致结论。本文从企业内部影响机制出发，探讨空气污染对企业ESG行为的全面影响，为理解地区空气污染对企业可持续发展的作用机制提供微观经验证据。第二，强化了研究设计的因果识别能力，精准评估了空气污染对企业ESG表现的影响效果。现有考察空气污染下企业行为决策的相关研究大多采用传统的多元线性回归方法，这可能导致反向因果和遗漏变量等内生性问题。为克服这些局限，本文以秦岭淮河分界线作为南北空气质量差异的自然断点，结合RD分析和PSM方法进行实证检验。通过将断点视为局部随机试验，精确识别空气污染对企业ESG表现的影响，为深入理解两者之间的因果关系提供更为可靠的实证依据。第三，揭示了空气污染影响企业ESG表现的内在传导机制。现有研究主要聚焦于空气污染带来的外部压力及其引发的经营环境不确定性，进而影响企业可持续发展战略的制定。本文从公司成本和高管治理视角出发，研究
````

### 3. 环境规制的减污降碳协同效应——来自清洁生产标准实施的准自然实验

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: background
- Section role tags: ["other", "background"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.348
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.387
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.387
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: case_study
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.114
- Document structure tags: ["model", "abstract", "background", "experiment", "results"]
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
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: research_question
- Content role tags: ["abstract_digest", "research_question", "agenda_setting", "literature_gap", "theory_argument"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "background_context", "abstract_summary", "research_motivation"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "draft_intro", "draft_abstract"]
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
- Model family: structural_model
- Identification family: structural
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "model_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1995-2024
- Citation span: 1995;1997;2001;2013;2014;2015;2017;2018;2019;2020;2021;2022
- Topic: so
- Topic tags: ["so", "mathrm", "减污降", "co", "reduction"]
- Attachment: HPIC67HB
- Parent attachment: 
- Record ID: 7eb1fcaa8fca-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HPIC67HB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HPIC67HB/孙博文 et al. 2024 - 环境规制的减污降碳协同效应——来自清洁生产标准实施的准自然实验.pdf

Inline formula LaTeX preview:

````latex
$\mathrm{SO}_2$; $\mathrm{CO}_2$; $CO_{2}$; $NO_{x}$; $SO_{2}$; $PM_{2.5}$
````

````text
Title: 环境规制的减污降碳协同效应——来自清洁生产标准实施的准自然实验
Channel: body
Page: 1
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: abstract_digest
Evidence role: model_specification
Agent use: design_regression_model
Model family: structural_model
Identification family: structural
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: 环境规制的减污降碳协同效应 ——来自清洁生产标准实施的准自然实验 > 问题的提出

# 环境规制的减污降碳协同效应 ——来自清洁生产标准实施的准自然实验

孙博文 郑世林 $^{*}$

摘要：本文研究了清洁生产环境规制的减污降碳协同效应及其内在机制。研究发现，清洁生产标准实施具有显著的减污降碳协同效应。生产全过程控制视角下，规制通过源头预防、过程控制和末端治理发挥作用，源头预防环节，显著抑制了 $\mathrm{SO}_2$ 及 $\mathrm{CO}_2$ 产生，但未通过“激进式减产”渠道发挥作用；过程控制环节，通过改善能源利用效率、激发“波特效应”、发挥资源再配置效应起效；末端治理环节，通过增加脱硫设备数量、提升设备脱硫能力促进 $\mathrm{SO}_2$ 处置。结论具有异质性特征，还存在显著的非对称政策效应及行业差异。

Inline formula LaTeX: $\mathrm{SO}_2$; $\mathrm{CO}_2$; $\mathrm{SO}_2$

关键词：环境规制；减污降碳协同效应；清洁生产标准实施

DOI: 10.13821/j.cnki.ceq.2024.02.17

## 一、问题的提出

“十四五”及未来更长一段时期，中国环境治理将从重点关注减
````

### 4. 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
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

### 5. 企业数字化与ESG履责

- Channel: body
- Page: 3
- Distance: strict_cache_score:6.138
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

### 6. 绿色金融助推企业绿色技术创新的演化博弈动态分析和实证研究

- Channel: body
- Page: 11
- Distance: strict_cache_score:6.138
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

### 7. 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究

- Channel: body
- Page: 3
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: True
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_map
- Content role tags: ["research_question", "literature_map", "literature_gap", "theory_argument", "method_procedure"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: literature_synthesis
- Evidence role tags: ["research_motivation", "literature_synthesis", "survey_taxonomy", "review_synthesis", "research_gap"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1994-2024
- Citation span: 1994;1998;1999;2001;2012;2014;2016;2018;2019;2020;2021;2023
- Topic: 退市
- Topic tags: ["退市", "delisting", "risk", "战略", "企业"]
- Attachment: 7RBAL545
- Parent attachment: 
- Record ID: c364cc86dac2-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7RBAL545/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7RBAL545/熊 et al. 2026 - 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究.pdf

````text
Title: 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究
Channel: body
Page: 3
Section role: other
Document structure: mechanism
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
Evidence role: research_motivation
Agent use: draft_intro
Model family: optimization
Identification family: matching_psm
Variable role: index_component
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 退市风险与企业战略选择 > 退市制度的渐进式改革

本文可能的边际贡献主要有以下三个方面:①丰富了退市风险经济后果的相关文献。当前研究大多聚焦单一年份退市制度改革对具有退市风险的公司具体行为的影响,如林乐和郑登津(2016)、许文静等(2018)、王跃堂等(2024)重点关注2012年和2020年的退市制度改革。本文基于退市制度渐进式改革中退市指标的变化,构造了退市风险与退市风险程度指标,并立足于企业战略管理理论中的战略选择问题,剖析了退市风险与企业行为之间的深层联系,为退市风险经济后果的研究提供了新的视角。②拓展了企业战略选择的影响因素研究。现有文献主要从宏观环境和产业环境角度探讨企业战略选择的影响因素(孟庆斌等,2019;张焰朝等,2021),较少关注资本市场环境的作用。本文以退市风险作为资本市场监管压力的重要体现为切入点,从资本市场环境角度探讨了企业战略选择的影响因素,为企业战略选择的研究提供了新视角。③深化了对退市压力下企业战略管理理论的认识。本文不仅验证了退市风险对企业战略选择的总体影响,还通过机制检验揭示出政府补贴、管理层风险承担及领导层变更等关键路径,并进一步从战略类型转换、政策演进效应、企业异质性等角度系统地拓展了该关系的边界条件与经济后果。本文研究不仅拓展了退市压力下企业战略管理理论的研究范畴,还为深入理解资本市场制度改革成效提供了有力依据,并为完善中国资本市场基础制度建设提供了参考。

## 二、制度背景与文献综述

## 1. 退市制度的渐进式改革

退市制度是
````

### 8. 碳效益与绿色溢价——来自绿色债券市场的经验证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: intro
- Section role primary: intro
- Section role secondary: background
- Section role tags: ["intro", "background"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.418
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.415
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.415
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.21
- Document structure tags: ["data", "model", "results", "background", "estimation"]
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
- Content role secondary: research_question
- Content role tags: ["abstract_digest", "research_question", "agenda_setting", "literature_gap", "theory_argument"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "background_context", "abstract_summary", "theory_framing"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect", "instrumental_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "viewpoint_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk"]
- Paragraph function: abstract_purpose
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2004-2060
- Citation span: 2004;2016;2018;2019;2020;2021;2022;2023;2030;2060
- Topic: carbon
- Topic tags: ["carbon", "green", "bonds", "benefit", "greenium"]
- Attachment: IPTUIQSG
- Parent attachment: 
- Record ID: d39e3eda2fe2-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IPTUIQSG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IPTUIQSG/吕怀立 et al. 2022 - 碳效益与绿色溢价——来自绿色债券市场的经验证据.pdf

````text
Title: 碳效益与绿色溢价——来自绿色债券市场的经验证据
Channel: body
Page: 1
Section role: intro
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
Model family: iv_2sls
Identification family: iv
Variable role: fixed_effect
Design risk: weak_instrument_check
Contribution role: author_claimed_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: abstract_purpose
Logic progression: list_like
Citation support type: citation_cluster
Section path: ——来自绿色债券市场的经验证据* > 引言

# 碳效益与绿色溢价

# ——来自绿色债券市场的经验证据*

吕怀立 徐思 黄珍 倪中新

(上海大学管理学院 200444；华南师范大学经济与管理学院 510006;

西北工业大学管理学院 710072；上海大学经济学院 200444)

【摘要】基于我国非金融企业发行的绿色企业债和公司债数据，并与相同特征的普通债券进行匹配，本文研究绿色债券降低二氧化碳排放这一碳效益对于债券收益率利差的影响。实证发现相比于普通债券，绿色债券的碳效益可以显著降低其收益率利差，表现为二氧化碳减排量越高，绿色债券的收益率利差越低，即产生负的绿色溢价，这一结果也通过了多种内生性检验。机制检验表明碳效益的绿色溢价源于债券投资者的亲环境偏好，以及绿色债券的正外部性转变为经济价值的能力。进一步检验发现当碳效益的地区贡献度越大、地方政府面临的碳减排压力越大，或者存在地方碳排放权交易市场时，碳效益产生的负的绿色溢价越明显。本研究对于理解二氧化碳减排等碳效益如何影响绿色溢价具有重要的理论价值，也为绿色债券市场助力实现“双碳”目标提供实践指导意义。

【关键词】绿色债券；碳效益；二氧化碳减排；绿色溢价

## 一、引言

气候变化和可持续发展议题受到国际社会的广泛关注。为了应对全球气候变化、推动我国低碳绿色发展，2020年9月，习近平总书记在第七十五届联合国大会上提出中国二氧化碳排放力争于2030年前达到峰值，
````

### 9. 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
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

### 10. 二代涉入影响家族企业ESG表现吗

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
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
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: literature_gap
- Content role tags: ["abstract_digest", "literature_gap", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "theory_framing", "measurement_design"]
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
- Model family: optimization
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "mechanism_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk"]
- Paragraph function: abstract_purpose
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 1950-2023
- Citation span: 1950;2000;2012;2013;2016;2018;2019;2021;2022;2023
- Topic: esg
- Topic tags: ["esg", "second", "generation", "涉入", "家族企业"]
- Attachment: FWRHRAKT
- Parent attachment: 
- Record ID: e16cad88f798-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FWRHRAKT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FWRHRAKT/吴梦云 et al. 2023 - 二代涉入影响家族企业ESG表现吗.pdf

````text
Title: 二代涉入影响家族企业ESG表现吗
Channel: body
Page: 1
Section role: other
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
Identification family: observational
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: pseudo_novelty_risk
Paragraph function: abstract_purpose
Logic progression: list_like
Citation support type: citation_cluster
Section path: 代涉入影响家族企业 ESG 表现吗* > 家族企业 ESG 表现及其影响因素研究

# 二代涉入影响家族企业 ESG 表现吗*

吴梦云 $^{1,2}$ 朱俞青 $^{2}$ 朱佳立 $^{3}$ 张林荣 $^{4,2}$

(1. 上海立信会计金融学院会计学院 201620; 2. 江苏大学财经学院 212013;

3. 南京理工大学经济管理学院 210014; 4. 同济大学经济与管理学院 200092)

【摘要】ESG不仅与“双碳”目标及绿色发展理念高度一致，更是攸关家族企业长期价值创造和高质量发展的重要议题。本文利用进入代际传承期的家族上市公司2018-2022年相关数据，实证检验二代涉入对家族企业ESG表现的影响。研究表明：二代涉入可以提升企业ESG表现，环境规制和冗余资源会影响二代涉入的ESG提升作用。异质性分析显示，当企业政商关系“既亲且清”、行业竞争度高、二代具有海外经历背景、二代涉入时企业处于生命周期中的成长期和成熟期时，二代涉入对ESG表现的促进作用更为凸显。进一步分析发现，相比于环境（E）维度，二代涉入对社会责任（S）维度、公司治理（G）维度的提升作用更为明显。研究还发现，E、S、G各子维度对企业价值的提升存在不同程度的差异性。研究为赋能家族企业高质量发展、助力“双碳”目标实现提供对策借鉴。

【关键词】家族企业；ESG 表现；二代涉入；环境规制；冗余资源

## 一、引言

在全球各国
````

### 11. 中国A股市场的风险-收益关系：基于隔夜和日内两时段的研究

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: intro
- Section role primary: abstract
- Section role secondary: intro
- Section role tags: ["abstract", "intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.47
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.428
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.428
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.425
- Document structure tags: ["data", "abstract", "model", "related_work", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.786
- Document genre tags: ["research_article", "commentary"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: research_question
- Content role tags: ["abstract_digest", "research_question", "agenda_setting", "literature_gap", "method_procedure"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: research_motivation
- Evidence role tags: ["abstract_summary", "research_motivation", "research_gap", "background_context", "method_design"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: draft_intro
- Agent use tags: ["draft_abstract", "draft_intro", "position_research_gap", "write_methods", "build_measurement_index"]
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
- Identification family: observational
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "viewpoint_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: moderate
- Citation support type: measurement_precedent
- Citation year range: 2012-2024
- Citation span: 2012;2024
- Topic: 时段
- Topic tags: ["时段", "risk", "收益", "beta", "风险"]
- Attachment: BJYSA353
- Parent attachment: 
- Record ID: ee3c68aa2f97-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BJYSA353/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BJYSA353/高雅 et al. 2024 - 中国A股市场的风险-收益关系：基于隔夜和日内两时段的研究.pdf

````text
Title: 中国A股市场的风险-收益关系：基于隔夜和日内两时段的研究
Channel: body
Page: 1
Section role: intro
Section role primary: abstract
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
Content role: abstract_digest
Evidence role: abstract_summary
Agent use: draft_abstract
Model family: experiment
Identification family: observational
Variable role: measurement_variable
Contribution role: author_claimed_contribution
Quality risk: claim_citation_mismatch
Paragraph function: abstract_purpose
Logic progression: moderate
Citation support type: measurement_precedent
Section path: The Return-risk Relationship in China's A-share Market: A Study Based on Overnight and Intraday Periods > 引言

doi: 10.12012/CJoE2024-0232

# 中国 A 股市场的风险-收益关系: 基于隔夜和日内两时段的研究

高雅 $^{1}$ ，任慧婷 $^{1}$ ，熊熊 $^{2,3}$

(1. 大连理工大学经济管理学院, 大连 116024; 2. 天津大学复杂管理系统实验室, 天津 300072; 3. 天津大学管理与经济学部, 天津 300072)

摘要 自资本资产定价模型提出以来, 资产回报的风险收益关系一直是学术研究的重点问题, 但当前关于 CAPM 模型有效性的争论仍在继续且结论并不统一. 本文在已有研究的基础上, 综合考虑中国 A 股市场隔夜与日内时段在交易机制、交易特征和投资者类型等方面的差异, 创新性地将整日时段分解为隔夜和日内两部分, 并采用分组构建投资组合及 Fama-MacBeth 回归分析手段, 分时段检验了 Beta 系数代表的系统性风险与个股收益间的关系, 得出了时段异质性对 A 股市场风险-收益关系检验的影响. 实证结果表明: 整日时段和日内时段 Beta 系统性风险与收益正相关, 而这一现象在隔夜时段并不存在, 甚至
````

### 12. “以行定类”:基于持股偏好的投资者分类

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.361
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.399
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.399
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: robustness
- Document structure confidence: 0.2
- Document structure tags: ["data", "robustness", "results", "abstract", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.385
- Document genre tags: ["research_article", "commentary", "tutorial", "review_article"]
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
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "concept_definition", "theory_argument"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "background_context", "theory_framing", "index_measurement"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_literature_review", "write_model"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "theory_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1952-2025
- Citation span: 1952;1964;1981;1998;2008;2009;2011;2016;2017;2020;2021;2022
- Topic: 偏好
- Topic tags: ["偏好", "micro", "投资者", "level", "regulatory"]
- Attachment: 8DZW52DP
- Parent attachment: 
- Record ID: 0b145207d09d-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8DZW52DP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8DZW52DP/熊 et al. 2025 - “以行定类”基于持股偏好的投资者分类.pdf

````text
Title: “以行定类”:基于持股偏好的投资者分类
Channel: body
Page: 1
Section role: intro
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
Evidence role: research_motivation
Agent use: draft_intro
Model family: experiment
Identification family: other
Variable role: index_component
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: “以行定类”:基于持股偏好的投资者分类 > 引言

# “以行定类”:基于持股偏好的投资者分类

熊 熊 陈若鑫 孟永强 高 雅 林 牲

(天津大学管理与经济学部/复杂管理系统实验室, 天津 300072;

大连理工大学经济管理学院,辽宁大连 116024)

摘 要:本文基于“投资者类型取决于其行为”的逻辑,利用2016—2021年间近十万个个体投资者账户数据,从持股偏好角度对投资者进行分类与差异性分析。研究发现,在单一特征中,股票价格是个体投资者内部偏好分歧最大的指标,分化了不同类型投资者的持仓。进一步通过特征重要性筛选、属性重叠简化及主成分分析,提取出反映个体投资者偏好的两个关键维度:股价关注度与壳价值。结合投资者基础标签与行为模式的分析表明,不同持股偏好的投资者难以通过单一标签或行为加以区分,其行为特征呈现出较高的多样性。本文研究为理解资本市场参与者结构提供了可行的技术路径,有助于推进差异性行为建模与海量参与者下的微观金融监管实践。

关键词:个体投资者;投资者分类;持股偏好

JEL 分类号: G10, G11, G14 文献标识码: A 文章编号: 1002-7246(2025)11-0170-19

## 一、引言

金融创新与数字化进程对监管能力提出更高要求,而监管科技的进步、微观行为数据的积累以及人工智能技术的应用,为实施更高效的微观监管创造了条件。与此同时,风险监管问题也从“如何监管”向“监管投入产出效率”转变:若对全部市场参与者实行实时监测,将导致算力资源浪费与边际收益递减。因此,亟须建立有
````

### 13. ESG信息披露与ESG评级分歧：众口一词还是莫衷一是?——兼论中国ESG的制度规范

- Channel: body
- Page: 2
- Distance: strict_cache_score:4.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.314
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.292
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.292
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.297
- Document structure tags: ["data", "case_study", "model", "related_work", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.722
- Document genre tags: ["research_article", "commentary", "review_article"]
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
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1984-2023
- Citation span: 1984;2002;2017;2020;2022;2023
- Topic: esg
- Topic tags: ["esg", "rating", "information", "disclosure", "评级"]
- Attachment: 4QYBKEKU
- Parent attachment: 
- Record ID: 0e52da46120c-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4QYBKEKU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4QYBKEKU/冯钰婷 et al. 2024 - ESG信息披露与ESG评级分歧：众口一词还是莫衷一是——兼论中国ESG的制度规范.pdf

````text
Title: ESG信息披露与ESG评级分歧：众口一词还是莫衷一是?——兼论中国ESG的制度规范
Channel: body
Page: 2
Section role: related_work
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
Evidence role: literature_synthesis
Agent use: write_literature_review
Identification family: observational
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Section path: ESG 信息披露与 ESG 评级分歧：众口一词还是莫衷一是？ > （一）文献综述

## 本文的理论贡献和现实价值包括：

第一，立足中国资本市场情景，综合国内外主流 ESG 评级机构的结果，拓展了上市公司 ESG 绩效评级的研究视角，并形成了创新性结论。已有关于上市公司 ESG 评级影响因素和经济后果的研究（朱康和唐勇，2022；陈若鸿等，2022；李增福和冯柳华，2022；王禹等，2022；方先明和胡丁，2023），均选取单一评级机构出具的 ESG 评级结果进行实证分析，忽略了不同评级机构之间结果的差异。本文基于 ESG 评级分歧的研究视角，重点考察了上市公司 ESG 信息披露程度对评级分歧的影响，填补了已有研究空白，打开了 ESG 分歧产生原因的黑箱。基于中国资本市场情景，验证了信息不对称缓解观和信息主观解读差异观在我国 A 股市场的适用性，提供了新的理论观点与研究发现。

第二，从上市公司和 ESG 评级机构两个方面，揭示了 ESG 评级分歧产生的原因。本文区分了上市公司 ESG 信息披露的程度和质量，发现更高的 ESG 信息披露程度会造成更大的分歧，只有高质量的信息披露才能有效缓解信息不对称。鉴于中国 A 股市场在全球的重要性日益增强，具有国际影响力的评级机构均将我国 A 股上市公司纳入评级，本文研究发现由于地理邻近和本土政策优势，评级机构的地域属性是影响其评级结果的重要因素，因而评级分歧主要产生在国内与国外 ESG 评级机构之间。本文的研究结论有助于从上市公司端和评级机构端理解中国 A 股市场 E
````

### 14. 绿色金融创新、金融资源配置与企业污染减排

- Channel: body
- Page: 2
- Distance: strict_cache_score:4.138
- Section role: theory
- Section role primary: intro
- Section role secondary: background
- Section role tags: ["intro", "background", "theory", "model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.325
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.365
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.365
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: background
- Document structure confidence: 0.129
- Document structure tags: ["data", "background", "model", "results", "abstract"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "data_description", "empirical_result", "mechanism_explanation"]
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
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2001-2023
- Citation span: 2001;2008;2013;2014;2015;2016;2017;2019;2021;2023
- Topic: green
- Topic tags: ["green", "finance", "reform", "china", "high"]
- Attachment: VVPMAEWK
- Parent attachment: 
- Record ID: 19a4770992af-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VVPMAEWK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VVPMAEWK/崔惠玉 et al. 2023 - 绿色金融创新、金融资源配置与企业污染减排.pdf

````text
Title: 绿色金融创新、金融资源配置与企业污染减排
Channel: body
Page: 2
Section role: theory
Section role primary: intro
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: research_motivation
Agent use: draft_intro
Identification family: matching_psm
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Section path: 绿色金融创新、金融资源配置与企业污染减排 > 理论分析

本文的边际贡献在于:①考察了绿色金融改革对企业污染排放的影响,回应了发展绿色金融能否促进企业污染减排这一基本问题。尽管既有研究已经分析了命令型环境规制(包群等,2013;席鹏辉等,2017;郭月梅和薛景文,2021)、排污费(Dasgupta et al.,2001;郭俊杰等,2019;陈诗一等,2021)、排污权交易制度(李永友和沈坤荣,2008;涂正革和谌仁俊,2015;斯丽娟和曹昊煜,2021)对企业污染排放的影响。但传统命令型环境规制以及排污费等市场型环境规制本质上还是依靠政府部门直接下达行政命令或者行使收费权、制定排污权的方式抑制企业污染排放。绿色金融改革是对传统环境规制制度的重要延伸与创新,其主要通过重塑金融机构的投融资机制,将企业的“绿色”表现纳入金融机构的投融资决策当中,在政府部门之外的金融市场通过金融资源重新配置促进企业污染减排。绿色金融改革与传统环境规制制度在政策内容及目标、政策工具、政策强制性、政策效果显现周期、执行部门等方面存在较大差异。①这会导致绿色金融改革与传统环境规制的污染减排效果及减排机制存在显著差别,有待单独考察。②从金融资源配置视角,丰富了绿色金融改革促进企业污染减排的作用机制。研究发现,短期内绿色金融改革通过金融资源的重新配置,缩减了重污染企业的生产规模,进而实现了污染减排的政策效果,即在短期内并未产生“波特效应”。这一结果表明,在绿色金融改革过程中要注意金融资源的重新配置给重污染企业造成的巨大冲击,尽量减少改革产生的不利影响。③关于企业污染排放的既有研究
````

### 15. 行政手段与市场机制：中国气候政策碳减排效果的比较

- Channel: body
- Page: 21
- Distance: strict_cache_score:4.138
- Section role: other
- Section role primary: case_study
- Section role secondary: other
- Section role tags: ["case_study", "other", "implications", "conclusion"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "theory_argument", "hypothesis_development", "method_procedure"]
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
- Identification family: panel
- Variable role: moderator_variable
- Variable role tags: ["moderator_variable", "control_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2007-2024
- Citation span: 2007;2013;2020;2021;2023;2024
- Topic: carbon
- Topic tags: ["carbon", "试点", "低碳", "based", "省市"]
- Attachment: NCXW6R3D
- Parent attachment: 
- Record ID: 1bd3ceeda25f-body-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NCXW6R3D/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NCXW6R3D/林鹏昇 et al. 2024 - 行政手段与市场机制：中国气候政策碳减排效果的比较.pdf

Inline formula LaTeX preview:

````latex
$CO_{2}$; $94.00\times2.67\%\times51\times7-56.88\times10000\times3.87\%$; $56.88\times10000\times3.13\%-94.00\times0.93\%\times51\times7$
````

````text
Title: 行政手段与市场机制：中国气候政策碳减排效果的比较
Channel: body
Page: 21
Section role: other
Section role primary: case_study
Document structure: estimation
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
Model family: moderation
Identification family: panel
Variable role: moderator_variable
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 行政手段与市场机制： 中国气候政策碳减排效果的比较 > (四)成本收益分析

说明:根据2007年碳排放量进行分样本回归时,控制变量不包含2007年碳排放水平与年份虚拟变量的交互项,其余与基准回归一致。其他回归的控制变量与基准回归一致。

低碳省市试点作为行政手段型气候政策，其执行效果的主要影响因素是官员激励，与试点地区的初始碳排放条件应当没有必然联系。表5面板A的第(1)-(4)列结果体现了间接性的支持证据。无论按照初始碳排放量还是初始碳排放强度划分样本，每个子样本回归中，低碳省市试点都显著降低了碳排放量。然而，由于低碳省市试点主要通过压缩产出来实现总量减排，区县的初始经济条件很可能影响低碳省市试点的减排效果。正如面板A第(5)(6)列所示，低地区生产总值子样本的减排效果明显强于高地区生产总值子样本。这可能是因为，经济较落后地区进行低碳减排的机会成本比较低，因此这些试点地区有更强的激励通过压缩产出来实现减排。

表5面板B汇报了不同子样本中碳交易试点的减排效果，碳交易试点增
````

### 16. 基于Copula模型的中国碳市场叠加风险度量

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: related_work
- Section role primary: model
- Section role secondary: intro
- Section role tags: ["model", "intro", "related_work"]
- Research paradigm: review
- Research paradigm primary: review
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.274
- Document family: mixed
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.295
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.295
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: conceptual
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: model
- Document structure confidence: 0.301
- Document structure tags: ["related_work", "model", "abstract", "results", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.833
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "theory_argument", "measurement_design"]
- Evidence role: model_setup
- Evidence role primary: model_setup
- Evidence role secondary: research_motivation
- Evidence role tags: ["model_setup", "research_motivation", "research_gap", "literature_synthesis", "review_synthesis"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: explain_formula
- Agent use tags: ["write_model", "explain_formula", "draft_intro", "position_research_gap", "write_literature_review"]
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
- Identification family: simulation
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1986-2023
- Citation span: 1986;2005;2007;2008;2010;2015;2017;2018;2019;2020;2021;2022
- Topic: 风险
- Topic tags: ["风险", "市场", "叠加", "流动性", "试点"]
- Attachment: FF4XETA9
- Parent attachment: 
- Record ID: 293e99f91d31-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FF4XETA9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FF4XETA9/曾诗鸿 et al. 2023 - 基于Copula模型的中国碳市场叠加风险度量.pdf

````text
Title: 基于Copula模型的中国碳市场叠加风险度量
Channel: body
Page: 1
Section role: related_work
Section role primary: model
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
Content role: agenda_setting
Evidence role: model_setup
Agent use: write_model
Model family: optimization
Identification family: simulation
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 基于 Copula 模型的 中国碳市场叠加风险度量 > (二)碳市场的市场风险研究综述

# 基于 Copula 模型的 中国碳市场叠加风险度量

曾诗鸿 贾婧敏 姚树洁 韦开蕾 钟震

(北京工业大学经济与管理学院, 北京 100124; 中国工商银行甘肃省分行, 甘肃兰州 730046; 辽宁大学李安民经济研究院, 辽宁沈阳 110036; 海南大学管理学院, 海南海口 570228; 国务院发展研究中心发展战略和区域经济研究部, 北京 100011)

摘 要:中国碳排放权交易市场(简称碳市场)流动性风险与市场风险交互联动,形成中国碳市场的叠加风险。本文将流动性风险纳入中国碳市场风险管理范围之内,构建中国碳市场叠加风险的评估模型,并以深圳、北京、广东、湖北和福建五个试点碳市场(简称碳试点)为样本进行实证研究。结果表明:中国碳试点流动性风险与市场风险的相关性为负,流动性溢价理论适用于中国碳市场,因此,忽略风险因子间的风险依赖,会导致碳试点的总体风险被高估,从而增加风险管理成本。在叠加风险的度量中,碳试点的叠加风险存在一定的区域差异,此外,实证结果还表明:中国碳市场的流动性风险处于主导地位,不应被忽视。本文在理论上丰富了碳市场风险的研究,在实践上为中国碳市场多种风险管理政策的制定提供依据,并为市场参与者的投资决策提供参考。

关键词: 碳排放权交易市场(碳市场
````

### 17. 高技术企业研发费用加计扣除政策的激励效应——基于扩展的“反事实”模型

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.265
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.264
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.264
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.25
- Document structure tags: ["data", "model", "abstract", "background", "theory"]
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
- Model family: optimization
- Identification family: machine_learning_prediction
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "mechanism_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2000-2023
- Citation span: 2000;2002;2008;2010;2012;2013;2014;2015;2016;2017;2018;2019
- Topic: 加计
- Topic tags: ["加计", "政策", "扣除", "new", "研发"]
- Attachment: XNSC6E4F
- Parent attachment: 
- Record ID: 2b99cfb55b2a-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/XNSC6E4F/rag_pack
- Zotero file: /Users/klause/Zotero/storage/XNSC6E4F/朱平芳 et al. 2024 - 高技术企业研发费用加计扣除政策的激励效应——基于扩展的“反事实”模型.pdf

````text
Title: 高技术企业研发费用加计扣除政策的激励效应——基于扩展的“反事实”模型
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
Model family: optimization
Identification family: machine_learning_prediction
Variable role: measurement_variable
Design risk: avoid_cross_paradigm_transfer
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 高技术企业研发费用加计扣除政策的激励效应* > 引言

# 高技术企业研发费用加计扣除政策的激励效应*

——基于扩展的“反事实”模型

朱平芳 纪园园 姚琦伟 王永水

内容提要:长期以来,中国借鉴众多国家发展经验对高技术产业的研发活动实施了一系列科技激励政策,研发费用加计扣除是其中的代表性政策之一,本文聚焦评估其对非国有高技术产业的宽度与深度激励效应。在研究设计中,本文注意到常用的“反事实”分析框架面对只有处理组而缺乏对照组的方法困境,尝试性地利用“政策无关和结果相关”变量筛选原则进行探索研究。研究发现,加计扣除政策对非国有高技术产业研发经费投入与专利产出的规模扩张产生了显著宽度效应;政策对投入与专利产出的结构优化和新产品销售收入相对增速提升这些显示创新质量的深度效应存在但较弱。采用多种方法进行检验表明,主要研究结果稳健。本文进一步对主要发现的内在动因与发展逻辑进行了探讨,并据此提出对策建议。

关键词:非国有高技术产业 加计扣除政策 “反事实”分析 宽度效应 深度效应

## 一、引言

中国历来高度重视非国有经济的发展，其在推动创新驱动发展、增加就业、促进市场竞争以及融入全球市场等发挥了重要作用，为中国式现代化发展做出了重要贡献。党的二十届三中全会提出：“要毫不动摇巩固和发展公有制经济，毫不动摇鼓励、支持、引导非公有制经济发展
````

### 18. 系统风险核心问题、形成机制及中国特色化解方案——实体经济与虚拟经济视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.271
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.32
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.32
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: application
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: related_work
- Document structure confidence: 0.314
- Document structure tags: ["mechanism", "related_work", "abstract", "theory", "intro"]
- Document genre: commentary
- Document genre primary: commentary
- Document genre secondary: review_article
- Document genre confidence: 0.417
- Document genre tags: ["commentary", "review_article", "research_article"]
- Document language: zh
- Record language: zh
- Publication: 南开经济研究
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
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: mechanism_support
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: risk
- Topic tags: ["risk", "风险", "虚拟", "经济", "financial"]
- Attachment: 6TAQV64V
- Parent attachment: 
- Record ID: 2cd1a7a40dc3-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6TAQV64V/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6TAQV64V/刘晓欣 et al. 2024 - 系统风险核心问题、形成机制及中国特色化解方案——实体经济与虚拟经济视角.pdf

````text
Title: 系统风险核心问题、形成机制及中国特色化解方案——实体经济与虚拟经济视角
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
Document structure: mechanism
Document genre: commentary
Document language: zh
Record language: zh
Publication: 南开经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: research_motivation
Agent use: draft_intro
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: mechanism_support
Section path: 系统风险核心问题、形成机制及 中国特色化解方案 ——实体经济与虚拟经济视角 > 文献综述

DOI:10.14116/j.nkes.2024.05.003

# 系统风险核心问题、形成机制及 中国特色化解方案 ——实体经济与虚拟经济视角

刘晓欣 李军帅 刘莲*

摘要：走中国特色金融发展之路，防范化解金融风险，是中国经济稳健高质量发展的保障。本文基于实体经济与虚拟经济视角探讨系统风险核心问题、形成机制及中国特色化解方案，以期完善金融风险防范和处置机制。通过研究发现：首先，系统风险的核心问题在于虚拟经济领域不良资产不断积累。借贷资本在实体经济与虚拟经济之间运行具有不同规律，虚拟经济领域自我循环引发的庞氏债务膨胀及其违约成为系统风险更加重要的风险源。其次，系统风险的形成机制源于个别风险系统化。本文从金融风险管理视角揭示了金融创新工具对冲或回避个别风险而导致风险在系统中寄存和持续积累的过程，其会加速债务违约泛化，引发金融危机。最后，中国金融风险处置实践彰显了中国特色社会主义制度优势，未来导向应在宏观上坚持金融服务实体经济，在微观上避免风险对冲的创新技术泛化，风险处置目标坚持风险化解与经济增长同步，风险处置方式强调政策性与市场化相结合。

关键词：系统风险；不良资产；实体经济；虚拟经济；中国方案

## 一、引言

目前，国内外经济金融环境复杂多变，金融风险诱因和形态愈发复杂。需求收缩、供给冲击和预期转弱三重压力可能引发资产价格杠杆断裂，导致前期积累的债务资本无法退出而面临严重违约风险，不良资产和系统风险隐患增加。因此，正确认识和把握系统风险核心问题和形成机制，强化金融
````

### 19. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:4.138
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

### 20. 中国的低碳交通建设：整合性治理框架下的减碳实践

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: intro
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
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
- Chinese policy discourse: True
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: research_question
- Content role tags: ["abstract_digest", "research_question", "agenda_setting", "literature_gap", "method_procedure"]
- Evidence role: estimation_strategy
- Evidence role primary: estimation_strategy
- Evidence role secondary: research_motivation
- Evidence role tags: ["estimation_strategy", "research_motivation", "research_gap", "abstract_summary", "background_context"]
- Agent use: write_identification
- Agent use primary: write_identification
- Agent use secondary: explain_formula
- Agent use tags: ["write_identification", "explain_formula", "draft_intro", "position_research_gap", "draft_abstract"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_estimator_context
- Table context role: none
- Formula context role: formula_estimator_context
- Empirical context role: none
- Model family: did
- Identification family: did
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1998-2060
- Citation span: 1998;2008;2010;2011;2013;2018;2020;2021;2022;2023;2030;2060
- Topic: carbon
- Topic tags: ["carbon", "transport", "低碳", "交通", "low"]
- Attachment: TEL5HBCM
- Parent attachment: 
- Record ID: 364b38ac61ad-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/TEL5HBCM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/TEL5HBCM/姚洪江 et al. 2023 - 中国的低碳交通建设：整合性治理框架下的减碳实践.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $^{②}$
````

````text
Title: 中国的低碳交通建设：整合性治理框架下的减碳实践
Channel: body
Page: 1
Section role: intro
Document structure: estimation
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
Evidence role: estimation_strategy
Agent use: write_identification
Model family: did
Identification family: did
Variable role: fixed_effect
Design risk: parallel_trends_needed
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_estimator_context
Formula context role: formula_estimator_context
Section path: 中国的低碳交通建设:整合性治理框架下的 减碳实践 > 引言

DOI:10.19985/j.cnki.cassjwe.2023.06.004

# 中国的低碳交通建设:整合性治理框架下的 减碳实践

姚洪江 王昆仑*

内容提要 交通部门的低碳化改造是降低碳排放、实现“双碳”目标的重要方面。本文关注了一项综合考虑了需求侧与供给侧因素的整合性交通治理政策——低碳交通运输体系建设，利用该政策试点这一准实验，探究了低碳交通运输体系建设与碳排放的因果关系。经验分析结果显示，低碳交通建设使得碳排放下降1.9%，相当于每年减少大约36.7万吨标准煤。机制分析表明，减排的路径包括交通能源结构的清洁化以及公共交通对私人出行的替代作用；同时，低碳交通方式的供给以及综合考虑不同交通模式的衔接关系有助于充分发挥交通部门的减排潜力。本文建议，低碳交通政策应考虑供需因素协同，基于全局视角设计与落实政策。

关键词 低碳交通建设 碳排放 清洁能源

## 一 引言

全球平均气温持续上升,热浪、干旱和热带气旋等极端天气现象频发,而这主要源于人类活动所带来的二氧化碳排放。为了促进经济转型、积极展现负责任大国的形象,中国政府于2020年9月明确提出“碳达峰,碳中和”的双碳目标,即
````

## Table evidence

No hits.

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.
