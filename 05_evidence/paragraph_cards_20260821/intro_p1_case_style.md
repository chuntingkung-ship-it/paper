# MinerU Evidence Pack

- Query: 气候风险 极端天气 自然灾害 金融风险 研究背景 问题提出
- Generated: 2026-08-21T12:50:36
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 20
- Unique sources: 13
- Unique titles: 13
- Unique journals: 9
- Source diversity: 0.65
- High-authority source share: 1.0
- Year range: 2023-2060
- Recent 5y share: 0.7
- Recent 10y share: 0.7
- Top-5 source share: 0.6
- Channel counts: body=20
- Document languages: zh=20
- Record languages: zh=20
- Authority tiers: zh_core=20
- Source use roles: zh_style_anchor=20
- Citation support types: citation_cluster=17, method_precedent=2, data_source=1
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70, reference_channel_missing, top5_source_concentration_above_0_45
- Draft gate: DRAFT_BLOCKED
- Required readiness: local_argument_pack
- Allowed use: local paragraph, subsection, or narrow design comparison
- Required next step: run broader field and close-paper searches before drafting major sections
- Warnings: not_enough_unique_sources_for_50_70_reference_paper, same_sources_repeat_too_often, top5_sources_too_concentrated, reference_channel_missing

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; reference-channel evidence is missing, so citation lineage is not auditable; retrieval repeats the same sources too often; top sources are over-concentrated; imitation would be noisy or narrow
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. 气候变化和金融稳定：一个理论分析框架

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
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

### 2. 高温冲击下的企业信用违约与宏观经济波动

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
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

### 3. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:8.138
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

### 4. 暴雨如何冲击城市——来自极端降水与城投债信用利差的证据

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

### 5. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: body
- Page: 10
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

### 6. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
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

### 7. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: body
- Page: 2
- Distance: strict_cache_score:6.138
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

### 8. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: body
- Page: 4
- Distance: strict_cache_score:6.138
- Section role: model
- Section role primary: mechanism
- Section role secondary: model
- Section role tags: ["mechanism", "model"]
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
- Chinese policy discourse: False
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "theory_argument", "method_procedure"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "conceptual_framework", "empirical_finding", "model_setup"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_mechanism", "interpret_results", "write_model"]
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
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2012-2024
- Citation span: 2012;2014;2019;2022;2023;2024
- Topic: 产业链
- Topic tags: ["产业链", "风险", "新能源", "联动", "气候"]
- Attachment: FW34FVGY
- Parent attachment: 
- Record ID: 15831f776330-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FW34FVGY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FW34FVGY/张骏 et al. 2024 - 气候风险会加剧中国新能源产业链风险联动吗.pdf

````text
Title: 气候风险会加剧中国新能源产业链风险联动吗?
Channel: body
Page: 4
Section role: model
Section role primary: mechanism
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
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
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 气候风险会加剧中国新能源产业链风险联动吗？* > (1) 基于 TVP-VAR 模型的溢出指数方法

2) 跨行业风险传染机制。新能源产业链的发展不仅受到本行业内部因素的影响，还受到其他相关行业的影响。例如：电力行业的政策调整、交通行业的电动化趋势、建筑行业的绿色建筑标准等，都将对新能源产业链产生直接或间接的影响。这些相关行业的变化将引发新能源产业链中相关企业的股价波动，形成跨行业风险传染。股票市场中的跨行业风险传染机制表现为新能源产业链相关企业与相关行业企业之间的股价联动（杨子晖等，2023）。当相关行业遭遇不利因素时，新能源产业链相关企业将受到波及，股价下跌；当相关行业迎来利好因素时，新能源产业链相关企业也将受益，股价上涨。

3) 市场情绪与预期的影响。市场情绪和投资者预期是影响股市波动的重要因素，对于新能源产业链股市风险联动同样具有重要影响。当市场对新能源产业链的发展前景持乐观态度时，投资者将积极买入相关股票，推动股价上涨；反之，当市场持悲观态度时，投资者将抛售相关股票，导致股价下跌（黄贤环等，2022）。在新能源产业链中，由于各产业之间的相互关联和相互影响，市场情绪和投资者预期的变化将引
````

### 9. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 19
- Distance: strict_cache_score:6.138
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

### 10. 数字技术赋能与中国绿色金融高质量发展

- Channel: body
- Page: 3
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: data
- Section role tags: ["other", "data", "mechanism"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.281
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.265
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.265
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: algorithm
- Document structure confidence: 0.167
- Document structure tags: ["abstract", "algorithm", "data", "theory", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.444
- Document genre tags: ["research_article", "tutorial", "method_article"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "method_procedure", "algorithm_design", "data_description"]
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
- Model family: moderation
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_perspective_contribution", "identification_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2018-2025
- Citation span: 2018;2020;2021;2022;2023;2024;2025
- Topic: 范式
- Topic tags: ["范式", "赋能", "困境", "绿色", "金融"]
- Attachment: 8HZQI3U8
- Parent attachment: 
- Record ID: 34da13c0f1ad-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8HZQI3U8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8HZQI3U8/丁赛杰 et al. 2025 - 数字技术赋能与中国绿色金融高质量发展.pdf

Inline formula LaTeX preview:

````latex
$5\%$; $^{①}$
````

````text
Title: 数字技术赋能与中国绿色金融高质量发展
Channel: body
Page: 3
Section role: other
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 国际金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: moderation
Identification family: machine_learning_prediction
Design risk: avoid_cross_paradigm_transfer
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_mechanism_context
Formula context role: formula_regression_model_context
Empirical context role: mechanism
Section path: 数字技术赋能与中国绿色金融高质量发展* > （二）效率困境

## 一、绿色金融高质量发展的现实困境

绿色金融高质量发展不仅需要规模增长，更强调效率、公平、稳定与可持续性。绿色金融的自身属性与金融市场存在的结构性矛盾导致绿色金融高质量发展主要面临四类现实困境。

## （一）信息困境

信息困境主要表现为环境信息披露质量不足和漂绿风险显现，这导致绿色金融的融资成本优势有所折扣。一方面，环境信息披露质量不一直接推高了风险溢价与认证成本。中国绿色资产的定价机制由政府引导和市场调节构成，由于环境信息披露质量不一，易引发市场疑虑，提高认证成本。2025年中诚信绿金发布的《2024年上市公司可持续（ESG）信息披露与评级表现分析》指出，ESG信息披露质量逐年提升，但审验占比仍不足 $5\%$ 。另一方面，漂绿风险行为为企业提供了监管套利空间。理论上，中国的绿色金融政策可以为绿色投资提供定向融资支持，激励绿色低碳转型（陈国进等，2021a；郭俊杰和方颖，2022；房芳和郭晔
````

### 11. 气候政策不确定性、投资者气候风险感知与系统性金融风险

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "method_procedure", "measurement_design", "data_description"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "background_context", "method_design"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "draft_abstract", "write_methods", "build_measurement_index"]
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
- Model family: event_study
- Identification family: observational
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "research_gap_boundary", "viewpoint_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "undefined_indicator_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2015-2060
- Citation span: 2015;2017;2020;2022;2023;2024;2030;2060
- Topic: 气候
- Topic tags: ["气候", "不确定性", "溢出", "风险", "政策"]
- Attachment: VGHF5JQ4
- Parent attachment: 
- Record ID: 7201ca491f4a-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VGHF5JQ4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VGHF5JQ4/胡丽宁 et al. 2024 - 气候政策不确定性、投资者气候风险感知与系统性金融风险.pdf

````text
Title: 气候政策不确定性、投资者气候风险感知与系统性金融风险
Channel: body
Page: 1
Section role: other
Section role primary: intro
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
Content role: abstract_digest
Evidence role: research_motivation
Agent use: draft_intro
Model family: event_study
Identification family: observational
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: author_claimed_contribution
Quality risk: claim_citation_mismatch
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候政策不确定性、投资者气候风险感知与系统性金融风险* > (1) 系统性金融风险的测度与影响因素研究

# 气候政策不确定性、投资者气候风险感知与系统性金融风险*

胡丽宁

摘要 21 世纪人类面临的最大问题之一是气候变化,气候变化对宏观经济与金融稳定产生重要影响。在此背景下,文章通过 GE-VaR 模型测度气候政策不确定性与金融市场风险极端状态,并在此基础上基于 TVP-VAR-DY 模型探究了气候政策不确定性与中国金融市场(股票、债券、外汇和商品期货市场)的静态与动态极端风险溢出效应,最后结合投资者气候风险感知视角通过分位数对分位数方法(QQA)探究气候政策不确定性对金融系统性风险的影响及其传导机制。实证结果表明:第一,在不确定性状态下,股票市场的极端风险溢出水平最高,期货市场的极端风险溢出水平次之,外汇市场的极端风险溢出水平最低;第二,气候政策不确定性与中国金融市场间存在显著的正向风险溢出效应,且股票市场是风险净输出方,而其他 3 个子市场是风险的净接受方,气候政策不确定性与中国金融市场间的溢出效应存在显著的时变特征,并对极端事件十分敏感;第三,气候政策不确定性对中国金融系统的冲击总体上是正向且不对称的,当金融系统和气候政策不确定性处于极端状态时,气候政策不确定性对金融市场的冲击力度最强,此外,投资者气候风险
````

### 12. 气候政策不确定性、投资者气候风险感知与系统性金融风险

- Channel: body
- Page: 2
- Distance: strict_cache_score:6.138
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

### 13. 气候政策不确定性、投资者气候风险感知与系统性金融风险

- Channel: body
- Page: 6
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: comparative_statics
- Content role tags: ["theory_argument", "comparative_statics", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_source", "data_variable_definition", "theory_framing"]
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
- Identification family: none
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: formalization_contribution
- Contribution role tags: ["formalization_contribution", "measurement_contribution", "method_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2000-2024
- Citation span: 2000;2006;2015;2019;2021;2022;2023;2024
- Topic: 气候
- Topic tags: ["气候", "不确定性", "溢出", "风险", "政策"]
- Attachment: VGHF5JQ4
- Parent attachment: 
- Record ID: 7201ca491f4a-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VGHF5JQ4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VGHF5JQ4/胡丽宁 et al. 2024 - 气候政策不确定性、投资者气候风险感知与系统性金融风险.pdf

Inline formula LaTeX preview:

````latex
$2000\sim 2022$; $r_{i,t}=\ln\left(\frac{p_{i,t}}{p_{i,t-1}}\right)\times100$; $r_{i,t}$; $p_{i,t}$; $p_{i,t-1}$
````

````text
Title: 气候政策不确定性、投资者气候风险感知与系统性金融风险
Channel: body
Page: 6
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: model_specification
Agent use: design_regression_model
Model family: index_measurement
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: formalization_contribution
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 气候政策不确定性、投资者气候风险感知与系统性金融风险* > 气候政策不确定性与金融市场间极端风险溢出的静态分析

## 4. 变量选取与变量说明

## (1) 风险溢出

气候政策不确定性是指与气候政策各个方面相关的不确定性，包括负责政策制定的实体、发布时间、政策内容以及实施气候政策的后果(MA等,2023;张大永等,2023)。对于气候政策不确定性，本文采用MA等(2023)构建的国家层面气候政策不确定性指数(CPU)予以度量。该指数基于 $2000\sim 2022$ 年中国6家主流新闻报道数据，结合人工审计和深度学习算法MacBERT模型，首次综合构建了中国国家、省份及城市不同层面的气候政策不确定性指数，数据来源于国际能源转型学会能源金融专业委员会(IEFN)网站。②对于金融市场，参考周开国等(2021)的方法，本文选取股票市场(STOCK)、债券市场(BOND)、外汇市场(FX)和商品期货市场(COM)作为金融市场的代表性子市场。关于具体指标的选取，本文分别以沪深300指数、中证全债净
````

### 14. 当前全球中央银行研究的若干重点问题

- Channel: body
- Page: 8
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: theory
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: policy
- Document family secondary: theory
- Document family confidence: 0.282
- Document family tertiary: review
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: policy
- Paper shape secondary: theory
- Paper shape confidence: 0.282
- Paper shape tertiary: review
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: implications
- Document structure confidence: 0.308
- Document structure tags: ["abstract", "implications", "intro", "references", "theory"]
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
- Content role tags: ["literature_gap", "hypothesis_development", "assumption_setup", "formal_proposition", "data_description"]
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
- Model family: theory_model
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "formalization_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1992-2050
- Citation span: 1992;2005;2009;2012;2014;2015;2016;2017;2018;2019;2050
- Topic: 中央银行
- Topic tags: ["中央银行", "全球", "利率政策", "new", "气候变化"]
- Attachment: CWAGVXTW
- Parent attachment: 
- Record ID: 835985bf89e7-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CWAGVXTW/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CWAGVXTW/陈雨露 et al. 2020 - 当前全球中央银行研究的若干重点问题.pdf

Inline formula LaTeX preview:

````latex
$2^{\circ}\mathrm{C}$; $35\%$; $52\%$; $88\%$
````

````text
Title: 当前全球中央银行研究的若干重点问题
Channel: body
Page: 8
Section role: other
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
Content role: literature_gap
Evidence role: model_derivation
Agent use: write_model
Model family: theory_model
Identification family: theory_model
Design risk: avoid_cross_paradigm_transfer
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: 当前全球中央银行研究的若干重点问题 > 气候相关宏观金融风险主要类型

1992年《联合国气候变化框架公约》通过后，联合国气候谈判的金融议题主要是发达国家资金如何向贫穷国家转移。2009年哥本哈根谈判失败以后，金融部门在绿色发展中的作用逐渐成为各方关注的重点，成为引领全球金融发展的新理念。2015年底《巴黎气候协定》签署以来，各国开始重视气候变化中的金融风险问题。2016年4月，法国建议金融稳定理事会(FSB)研究全球变暖对金融发展的影响，并在2017年由法国央行牵头成立了包括各国央行和金融监管当局在内的央行与监管机构绿色金融合作网络（NGFS），目前该网络已发展成为覆盖40多个国家和地区的绿色金融国际合作平台，中国央行也是创始成员之一。IMF、BIS等国际组织也高度重视气候变化问题，2019年10月，IMF秋季年会还将气候变化作为重要议题之一，2019年10月发布的最新一期《全球金融稳定报告》也深入探讨了气候变化与金融稳定之间的关系。

## 2. 气候相关宏观金融风险主要类型

气候相关宏观金融风险一般可分为两类: 一是物理风险, 即未能有效解决气候变化问题所带来的金融风险; 二是转型风险, 即公共或私人部门为控制气候变化采取的有效政策及行动所带来的金融体系不适应性风险。这两
````

### 15. 极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角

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

### 16. 气候转型风险与宏观经济政策调控

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: review
- Research paradigm confidence: 0.485
- Document family: policy
- Document family primary: policy
- Document family secondary: review
- Document family confidence: 0.324
- Document family tertiary: empirical
- Document family quaternary: theory
- Document family quinary: simulation
- Paper shape: policy
- Paper shape primary: policy
- Paper shape secondary: review
- Paper shape confidence: 0.324
- Paper shape tertiary: empirical
- Paper shape quaternary: theory
- Paper shape quinary: simulation
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: implications
- Document structure confidence: 0.138
- Document structure tags: ["abstract", "implications", "theory", "mechanism", "related_work"]
- Document genre: commentary
- Document genre primary: commentary
- Document genre secondary: research_article
- Document genre confidence: 0.375
- Document genre tags: ["commentary", "research_article", "review_article"]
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
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2017-2060
- Citation span: 2017;2020;2021;2030;2060
- Topic: 转型
- Topic tags: ["转型", "政策", "碳税", "carbon", "气候"]
- Attachment: U89N84E5
- Parent attachment: 
- Record ID: 8b0886da05c5-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U89N84E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U89N84E5/陈 et al. 2023 - 气候转型风险与宏观经济政策调控.pdf

````text
Title: 气候转型风险与宏观经济政策调控
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
Document structure: abstract
Document genre: commentary
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: research_motivation
Agent use: draft_intro
Model family: game_theory
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: method_precedent
Section path: 气候转型风险与宏观经济政策调控* > 文献综述

# 气候转型风险与宏观经济政策调控*

陈国进 陈凌凌 金昊 赵向琴

内容提要:如何用好宏观经济政策进行气候治理并化解经济绿色转型带来的金融风险是平稳实现“双碳”目标的重要政策议题。本文构建了包含企业碳排放环境外部性和金融部门摩擦的新凯恩斯环境动态随机一般均衡模型(NK-E-DSGE)，评估了碳税和绿色再贷款政策对宏观经济和金融稳定的影响及其作用机制，并进一步分析了对棕色和绿色资产的差异化宏观审慎监管在缓解气候转型风险中的作用。研究发现:(1)碳税政策有助于减少排放,推动产业低碳转型,但在短期可能引发“滞胀”,同时会大幅冲击棕色资产价格,威胁金融稳定,存在一定的转型风险;(2)绿色再贷款政策的减排效果弱于碳税,但有助于引导产业结构转型,刺激产出和投资,改善银行资产负债表,不易引发显著的转型风险;(3)碳税政策配合“棕色惩罚”和“绿色支持”的宏观审慎监管能够降低银行的气候风险敞口,有效缓解碳税引发的转型风险;(4)金融摩擦以及名义价格粘性是气候政策影响宏观经济和金融稳定的关键机制,金融摩擦越大、价格粘性越小,气候政策导致的宏观经济波动和转型风险越大;(5)碳税和绿色再贷款协调使用的效果优于单一政策,而宏观审慎监管能够进一步提高社会福利。

关键词: 气候转型风险 碳税 绿色再贷款 宏观审慎

## 一、引言

随着现代工业社会的不断发展，在创造巨大物质财富的同时也大量排放了二氧化碳等各类温室气体，排放带来的全球变暖导致海平面上升、诱发干旱、暴雨等极端天气，严重威胁人类的生存和发展。切实采取行动减少温室气体排放，
````

### 17. 东道国气候风险与中国对外直接投资

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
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

### 18. 东道国气候风险与中国对外直接投资

- Channel: body
- Page: 5
- Distance: strict_cache_score:6.138
- Section role: model
- Section role primary: model
- Section role secondary: data
- Section role tags: ["model", "data"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: data_description
- Content role tags: ["hypothesis_development", "data_description", "variable_definition", "identification_logic", "estimation_design"]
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
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "citation_support_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1900-2024
- Citation span: 1900;2021;2023;2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

Inline formula LaTeX preview:

````latex
$f(z)=v_{i}b_{i}^{v_{i}}/z^{v+1}$; $OFDI_{i}$; $\sigma>1$; $\sigma-v_{i}<1$; $\partial OFDI_{i}/\partial E(f_{i})<0$; $E(f_{i})$; $v_{i}>0$; $\partial OFDI_{i}/\partial E(r_{i})<0$; $E(r_{i})$; $v_{i}>2$; $ofdi_{itf}$; $CD_{i,t-1}$; $IEA_{i,t-1}$; $\varepsilon_{itf}$
````

````text
Title: 东道国气候风险与中国对外直接投资
Channel: body
Page: 5
Section role: model
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: hypothesis_development
Evidence role: model_specification
Agent use: design_regression_model
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 东道国气候风险与中国对外直接投资* > (一)基准实证模型

其中 $f(z)=v_{i}b_{i}^{v_{i}}/z^{v+1}$ 为单位排放产出的密度函数， $OFDI_{i}$ 是目标国家接收的外国直接投资流入的总额。当跨国公司在目标市场投资时，则OFDI可以简化为：

Inline formula LaTeX: $f(z)=v_{i}b_{i}^{v_{i}}/z^{v+1}$; $OFDI_{i}$

由于弹性 $\sigma>1$ 且 $\sigma-v_{i}<1$ ，根据式(7)，进而有 $\partial OFDI_{i}/\partial E(f_{i})<0$ 。据此本文推出如下假说：

Inline formula LaTeX: $\sigma>1$; $\sigma-v_{i}<1$; $\partial OFDI_{i}/\partial E(f_{i})<0$

假说1:目标市场地区异常气候风险(即东道国气候物
````

### 19. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 3
- Distance: strict_cache_score:6.138
- Section role: model
- Section role primary: estimation
- Section role secondary: results
- Section role tags: ["estimation", "results", "model", "data"]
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
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "hypothesis_development", "method_procedure"]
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
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "policy_variable", "control_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2008-2023
- Citation span: 2008;2017;2021;2022;2023
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Inline formula LaTeX preview:

````latex
$y_{i,t}$; $Disaster_{i,t}$; $ProvDis\_yon_{i,t}(CityDis\_yon_{i,t})$; $ProvDis\_count_{i,t}(CityDis\_count_{i,t})$; $^{④}$; $L_{ij}$; $F_{ij}$; $r_{j}$; $A_{j}$; $\chi$; $u_{mpst}$; $A_{j}/\delta=1, r_{j}=0, \chi=1$; $u_{mpst} = \frac{Y_{mpst}^{*} - Y_{st}^{*}}{Y_{st}^{*}}$; $Y_{st}^{*}$; $Y_{mpst}^{*}$; $\Delta CP$; $Revenue_{j}$; $CI_{j}$; $\Delta EBIT_{CP,j}$; $\Delta EBIT_{MS,j}$
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: body
Page: 3
Section role: model
Section role primary: estimation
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
Model family: panel_regression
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
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (二)气候转型风险的评估方法

其中， $y_{i,t}$ 为被解释变量，包括金融资产回报率以及金融风险指标等；而主要解释变量 $Disaster_{i,t}$ 表示物理气候风险情况。对此，本文构造了刻画企业所在地自然灾害爆发情况的4类指标，作为物理气候风险的代理变量。具体而言，我们拓展了黄和夏(2022)的研究，首先依据企业所在省级(市级)行政区当月是否发生自然灾害构造虚拟变量 $ProvDis\_yon_{i,t}(CityDis\_yon_{i,t})$ ；在此基础上，依据企业所在省级(市级)行政区当月物理气候风险事件发生次数，构建 $ProvDis\_count_{i,t}(CityDis\_count_{i,t})$ 指标，该指标刻画了一个月内多次发生自然灾害的叠加

Inline formula
````

### 20. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: body
- Page: 5
- Distance: strict_cache_score:6.138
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

No hits.

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.
