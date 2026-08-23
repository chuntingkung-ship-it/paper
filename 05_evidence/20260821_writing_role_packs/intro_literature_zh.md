# MinerU Evidence Pack

- Query: 气候风险 物理风险 极端降雨 财产保险 风险分担 金融稳定 保险人 承保 市场结构 研究问题 文献综述 研究缺口
- Generated: 2026-08-21T22:32:09
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: section_or_chapter_pack
- Total hits: 43
- Unique sources: 26
- Unique titles: 26
- Unique journals: 13
- Source diversity: 0.605
- High-authority source share: 1.0
- Year range: 2014-2095
- Recent 5y share: 0.581
- Recent 10y share: 0.698
- Top-5 source share: 0.372
- Channel counts: body=18, reference=18, table=3, figure=2, formula=2
- Document languages: zh=43
- Record languages: zh=43
- Authority tiers: zh_core=43
- Source use roles: zh_style_anchor=43
- Citation support types: citation_cluster=18, frontier_lineage=18, literature_stream=4, measurement_precedent=1, mechanism_support=1, method_precedent=1
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70
- Draft gate: DRAFT_BLOCKED
- Required readiness: none
- Allowed use: section, chapter, or close-literature baseline
- Required next step: expand reference and body retrieval before full-paper writing
- Warnings: not_enough_unique_sources_for_50_70_reference_paper, same_sources_repeat_too_often

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; retrieval repeats the same sources too often
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. 气候金融风险的冲击影响、风险感知与政策应对

- Channel: body
- Page: 1
- Distance: strict_cache_score:10.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references"]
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
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1958-2025
- Citation span: 1958;2018;2020;2021;2022;2023;2025
- Topic: climate
- Topic tags: ["climate", "financial", "气候", "金融风险", "risks"]
- Attachment: Z5NMD3SH
- Parent attachment: 
- Record ID: ddb134a04a70-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Z5NMD3SH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Z5NMD3SH/杨 et al. 2025 - 气候金融风险的冲击影响、风险感知与政策应对.pdf

````text
Title: 气候金融风险的冲击影响、风险感知与政策应对
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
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
Evidence role: research_motivation
Agent use: draft_intro
Identification family: matching_psm
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候金融风险的冲击影响、风险感知与政策应对 > 文献综述

# 气候金融风险的冲击影响、风险感知与政策应对

杨子晖，陈雨恬，温雪莲，周学伟

[摘要] 近年来，全球持续变暖使得气候环境不稳定性大幅提升，而极端气候事件在对实体经济产生负面冲击的同时可能导致气候风险演化为金融风险。基于此，本文采用前沿的局部投影模型、分位数Granger因果检验、倾向得分匹配等方法，全面剖析气候风险对金融稳定的冲击影响，深入探究中国低碳经济转型过程中的潜在金融风险隐患。研究结果表明，各企业物理风险的加剧、应对转型风险能力的减弱均会明显加剧金融风险积聚。进一步的分析结果显示，现阶段，中国大多数企业管理者对气候风险的风险感知与战略反应仍然不足。同时，尽管中国市场投资者在一定程度上考虑到了物理风险的负外部影响，但仍未充分重视提高应对转型风险能力对企业业绩表现的支撑作用。此外，本文还基于各类政策目标指数，结合反事实分析方法，测算政策执行力度对金融风险的调控作用。分析结果表明，中国逐步淘汰煤炭、使用清洁家用能源等大部分政策能够及时、有效地缓释气候金融风险，且提高企业应对转型风险的能力将有助于增强上述气候政策对金融风险的缓释、压降作用。最后，本文为有效应对气候风险提出了相关政策建议，从而为妥善应对全球气候变化、构建防范化解气候金融风险的长效机制提供参考依据。

[关键词] 气候金融风险；物理风险；转型风险；风险感知；反事实分析

[中图分类号] F124 [文献标识码] A [文章编号] 1006-480X(2025)04-0005-18

DOI:10
````

### 2. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:8.138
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

### 3. 气候风险会加剧中国新能源产业链风险联动吗?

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

### 4. 气候变化和金融稳定：一个理论分析框架

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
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

### 5. 气候变化和金融稳定：一个理论分析框架

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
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
- Chinese policy discourse: False
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: measurement_design
- Content role tags: ["concept_definition", "measurement_design", "mechanism_explanation", "research_question", "literature_gap"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "theory_framing", "background_context", "measurement_design"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_literature_review", "build_measurement_index"]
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
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "research_content_contribution"]
- Quality risk: list_like_prose_risk
- Quality risk tags: ["list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk", "weak_policy_background", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: list_like
- Citation support type: measurement_precedent
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: 配额
- Topic tags: ["配额", "有偿", "金融", "政策", "稳定"]
- Attachment: CXZLESN3
- Parent attachment: 
- Record ID: 17697df130dc-body-00005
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
Content role: concept_definition
Evidence role: research_motivation
Agent use: draft_intro
Model family: index_measurement
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: list_like_prose_risk
Paragraph function: literature_gap
Logic progression: list_like
Citation support type: measurement_precedent
Section path: 气候变化和金融稳定:一个理论分析框架* > 引言

有鉴于此,本文引入一个包含生态系统、金融系统的宏观经济模型DEFINE(Dafermos & Nikolaidi, 2021),将其演进为两地区模型CHN-DEFINE,根据中国金融体系重构了模型金融系统,使模型可以在全球气候变化和资源流动的背景下,研究气候变化和我国金融系统间的动态作用过程。该模型的特点如下:首先,不同于以往研究框架中气候变化直接影响新古典生产函数决定的产出,本模型中气候变化会影响更底层的资本、劳动力数量和生产率,并影响家庭和企业的信心,进而影响家庭和企业行为模式。如此可以更全面客观地分析物理风险和转型风险的耦合作用。其次,准确刻画了气候变化和金融系统相互作用机制,包含了金融系统和实体经济之间的反馈回路,明确纳入了气候风险“循环反馈”特征。再次,区分了传统、绿色投资和资本,资源充足情况下产出水平由需求决定,进一步纳入了经济社会低碳转型中新增绿色需求的扩张效用。最后,包含了严谨的内生货币创造机制,考虑了金融系统脆弱性的内在积累机制,纳入了气候风险对金融系统的长期侵蚀效用。综上,该模型可以有效解决气候风险量化中“耦合放大”和“循环反馈”等难题,克服以往研究框架忽略绿色需求和金融脆弱内在积累机制的缺陷,更为准确地分析测度气候变化对我国金融系统造成的损害。
````

### 6. 气候转型风险与宏观经济政策调控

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

### 7. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: body
- Page: 2
- Distance: strict_cache_score:6.138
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

### 8. 创新内含碳中和目标的结构性货币政策

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: intro
- Section role tags: ["other", "intro"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: theory
- Research paradigm confidence: 0.25
- Document family: theory
- Document family primary: theory
- Document family secondary: review
- Document family confidence: 0.295
- Document family tertiary: policy
- Document family quaternary: conceptual
- Document family quinary: empirical
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: review
- Paper shape confidence: 0.295
- Paper shape tertiary: policy
- Paper shape quaternary: conceptual
- Paper shape quinary: empirical
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: theory
- Document structure confidence: 0.19
- Document structure tags: ["abstract", "theory", "related_work", "data", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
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
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "theory_argument", "measurement_design"]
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
- Model family: moderation
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "measurement_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "weak_policy_background", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 1970-2060
- Citation span: 1970;2008;2013;2019;2020;2021;2022;2030;2060
- Topic: 结构性
- Topic tags: ["结构性", "货币政策", "碳中", "carbon", "转型"]
- Attachment: Q2KPJDQA
- Parent attachment: 
- Record ID: bd66ae51d868-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Q2KPJDQA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Q2KPJDQA/朱民 et al. 2022 - 创新内含碳中和目标的结构性货币政策.pdf

````text
Title: 创新内含碳中和目标的结构性货币政策
Channel: body
Page: 1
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
Content role: agenda_setting
Evidence role: research_motivation
Agent use: draft_intro
Model family: moderation
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: literature_stream
Section path: 创新内含碳中和目标的结构性货币政策 > （一）结构性货币政策

# 创新内含碳中和目标的结构性货币政策

朱民 彭道菊

(清华大学国家金融研究院, 北京 100083 首都经济贸易大学国际经济管理学院, 北京 100026)

摘 要:2020年9月,我国提出努力争取2060年前实现碳中和,宣示了向低碳经济转型的战略。在实现碳中和目标过程中,货币政策起着极其重要的金融稳定、风险防控、融资引导作用,也将在其间经历相应调整。本文归纳总结了目前国内外对结构性货币政策的理论探讨和政策实践,分析了构建与碳中和一致的结构性货币政策的必要性,提出在碳中和目标下货币政策应采取更为积极的立场主动促进经济低碳转型,走向包含碳中和目标的结构性货币政策。本文同时讨论了构建与碳中和一致的结构性货币政策框架面临的理论和政策挑战,并提出了相关政策建议。

关键词: 碳中和; 结构货币政策; 市场中性

JEL 分类号: Q54, E50, E59, A11 文献标识码: A 文章编号: 1002-7246(2022)06-0001-15

## 一、引言

气候变化正成为全世界面临的重要风险，并对世界经济造成了重大损失。世界气象组织2021年发布的报告显示，1970—2019年间，全球范围内与天气、气候或水患有关的灾害数量增加了5倍，造成了3.64万亿美元的损失。由于气候变化带来的不可估量的损失，各国政府在《巴黎协定》的基础上达成共识，应采取积极措施管理气候风险，促进经济向低碳转型。中国将成为其中的重要力量。2020年9月，中国向世界作出庄严承诺，二氧化碳排放力争于2030年前达到峰值，努力争取2060年前实现碳中和。

气候变化以及伴随的碳中和转型直
````

### 9. 气候冲击与企业违约风险：基于物理风险的视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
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

### 10. 气候政策、银行风险与宏观审慎监管创新

- Channel: body
- Page: 1
- Distance: strict_cache_score:6.138
- Section role: intro
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references", "model"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: theory
- Research paradigm confidence: 0.264
- Document family: theory
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.257
- Document family tertiary: empirical
- Document family quaternary: methodology
- Document family quinary: conceptual
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.257
- Paper shape tertiary: empirical
- Paper shape quaternary: methodology
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: mechanism
- Document structure confidence: 0.239
- Document structure tags: ["model", "mechanism", "abstract", "data", "simulation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.444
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
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 2017-2023
- Citation span: 2017;2018;2019;2020;2021;2023
- Topic: 气候
- Topic tags: ["气候", "因子", "风险", "审慎", "转型"]
- Attachment: K7EKQWQS
- Parent attachment: 
- Record ID: ed639291605a-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/K7EKQWQS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/K7EKQWQS/陈国进 et al. 2023 - 气候政策、银行风险与宏观审慎监管创新.pdf

````text
Title: 气候政策、银行风险与宏观审慎监管创新
Channel: body
Page: 1
Section role: intro
Document structure: model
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
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: literature_stream
Section path: 气候政策、银行风险与宏观审慎监管创新 > 引言与文献综述

# 气候政策、银行风险与宏观审慎监管创新

陈国进 丁赛杰 赵向琴 (厦门大学经济学院, 福建厦门 361005)

摘 要:在气候政策大力推进经济绿色转型的背景下,金融监管如何有效应对气候转型风险进而保证我国金融稳定值得深入研究。本文首先采用文本数据分析方法构建气候政策力度指数,考察气候政策对银行风险的影响,讨论现有宏观审慎监管政策应对气候转型风险的效果;然后通过构建银行风险承担基准模型对经验事实进行理论解释;最后通过拓展基准模型讨论有效应对气候转型风险的新型宏观审慎监管方式。研究发现,气候政策的大幅调整会通过增大绿色信贷泡沫的作用路径显著提高银行风险水平,提高银行面临的气候转型风险。未将气候风险因素纳入考量的宏观审慎监管框架难以有效防范气候转型风险。计算风险加权资产时仅上调“棕色惩罚因子”可能放大气候转型风险,同时渐进微调“棕色惩罚因子”和“绿色支持因子”的动态宏观审慎监管方式能够在促进绿色金融发展的同时,降低银行面临的气候转型风险。

关键词:气候政策;银行风险;转型风险;宏观审慎监管

JEL 分类号: E58, G21, G28 文献标识码: A 文章编号: 1002-7246(2023)09-0038-20

## 一、引言与文献综述

党的二十大报告强调要防范化解重大金融风险，牢牢守住不发生系统性风险的底线。并明确提出加强和完善现代金融监管，强化金融稳定保障体系。气候风险可能成为引发系统性金融风险的重要原因，如何有效应对气候风险以维持宏观金融稳定引起各国央行的广泛重视(陈雨露,2020;Bolton et al.,2020)。中国人民银行从2017年开始，将绿色金融纳入银行业存款类金融机构的宏观审
````

### 11. 系统风险核心问题、形成机制及中国特色化解方案——实体经济与虚拟经济视角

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

### 12. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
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

### 13. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: measurement_design
- Content role tags: ["theory_argument", "measurement_design", "data_description", "identification_logic", "empirical_result"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "theory_framing", "measurement_design", "index_measurement"]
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
- Model family: none
- Identification family: none
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "claim_citation_mismatch", "citation_not_systematic_risk"]
- Paragraph function: empirical_finding
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2022-2025
- Citation span: 2022;2024;2025
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00005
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
Content role: theory_argument
Evidence role: research_motivation
Agent use: draft_intro
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: empirical_finding
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > 引言

国内文献多基于风险承担视角,研究了气候风险对金融体系稳定(杨子晖等,2024;史永东等,2025)或实体企业经营(宁博等,2025;陈雨恬等,2025)的影响。这些研究表明,气候风险已成为威胁我国经济与金融安全的重大风险来源。同时,相较于转型风险,物理风险会对我国经济产生更重大且持久的影响(史永东等,2025),其强度会随地域、行业以及企业自身特征而发生显著变化(杨子晖等,2024),这意味着经济系统必须尽快建立能够识别并响应这种异质性、精细化风险的监测与应对机制。本文进一步从风险应对的视角出发,探究资本市场能否及如何将实体经济面临的气候物理风险内化为价格信号,为引导其更好服务实体经济高质量发展提供理论依据。为清晰刻画其微观定价机制,本文以权益资本成本作为主要观测变量。原因在于,权益资本成本本质上是投资者要求的最低回报率,直接反映了市场对公司未来风险和现金流的综合预期(蔡贵龙等,2022)。相较于已实现的收益率或单一价格指标,它更能前瞻性地捕捉投资者对气候风险这类长期、不确定性风险的评估与定价。通过分析该变量在气候物理冲击前后的变动程度,可有效刻画资本市场的定价效率。
````

### 14. 环境灾害冲击对银行违约率的影响效应研究：理论与实证分析

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: intro
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.359
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.31
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: simulation
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.31
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: simulation
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.252
- Document structure tags: ["data", "model", "theory", "mechanism", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "commentary", "data_note"]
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
- Content role tags: ["literature_gap", "theory_argument", "method_procedure", "measurement_design", "data_description"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "theory_framing", "method_design", "measurement_design"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_model", "write_methods"]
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
- Model family: simulation
- Identification family: simulation
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_perspective_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2011-2021
- Citation span: 2011;2012;2013;2014;2020;2021
- Topic: 灾害
- Topic tags: ["灾害", "违约", "环境", "environmental", "disasters"]
- Attachment: 65R2MTLK
- Parent attachment: 
- Record ID: 43e68ee90efa-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/65R2MTLK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/65R2MTLK/王遥 et al. 2021 - 环境灾害冲击对银行违约率的影响效应研究：理论与实证分析.pdf

````text
Title: 环境灾害冲击对银行违约率的影响效应研究：理论与实证分析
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
Content role: literature_gap
Evidence role: research_motivation
Agent use: draft_intro
Model family: simulation
Identification family: simulation
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: stale_literature_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 环境灾害冲击对银行违约率的影响效应研究: 理论与实证分析 > 引言

# 环境灾害冲击对银行违约率的影响效应研究: 理论与实证分析

王遥 王文蔚

(中央财经大学绿色金融国际研究院/财经研究院, 北京 100081; 中央财经大学金融学院, 北京 102206)

摘 要: 本文通过模型模拟和基于中国数据的实证检验, 分析了环境灾害损失冲击对于银行违约率的影响。本文模型模拟的结果显示, 环境灾害冲击会显著提升银行体系的违约率水平, 同时伴随着企业融资溢价水平的提升以及整个经济活动的萎缩; 实证研究发现: 环境灾害损失冲击会导致银行违约率水平显著提升。且与理论分析一致, 本文实证发现宏观经济不确定性水平、企业的资本折损以及全要素生产率的下降在环境灾害影响银行违约率的过程中发挥了显著的传导作用。进一步研究发现, 环境灾害冲击及其导致的银行违约率上升还会降低银行的风险偏好水平, 降低放贷规模和主动风险承担, 并反作用于实体企业, 提升企业的融资约束和成本。本文的研究结论丰富了基于中国视角的环境物理风险研究, 刻画了环境灾害损失对于银行风险的影响及其后续效应, 为政策部门防范气候环境风险提供了借鉴。

关键词: 环境灾害; 物理风险; 银行违约率; 金融风险

JEL 分类号: E32, G21, Q54 文献标识码: A 文章编号: 1002-7246(2021)12-0038-19

## 一、引言

中国环境灾害频发
````

### 15. 绿色PPP项目组合的最优契约：经济与环境效应的福利视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: intro
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
- Research paradigm: review
- Research paradigm primary: review
- Research paradigm secondary: theory
- Research paradigm confidence: 0.243
- Document family: theory
- Document family primary: theory
- Document family secondary: review
- Document family confidence: 0.3
- Document family tertiary: methodology
- Document family quaternary: simulation
- Document family quinary: application
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: review
- Paper shape confidence: 0.3
- Paper shape tertiary: methodology
- Paper shape quaternary: simulation
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.196
- Document structure tags: ["model", "abstract", "related_work", "framework", "implications"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: commentary
- Document genre confidence: 0.429
- Document genre tags: ["theory_article", "commentary", "review_article"]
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
- Model family: game_theory
- Identification family: simulation
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "non_academic_expression_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2016-2035
- Citation span: 2016;2017;2018;2019;2022;2035
- Topic: ppp
- Topic tags: ["ppp", "契约", "green", "绿色", "激励"]
- Attachment: 5ID5IIRV
- Parent attachment: 
- Record ID: 69e98653f777-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/5ID5IIRV/rag_pack
- Zotero file: /Users/klause/Zotero/storage/5ID5IIRV/魏晓云 et al. 2022 - 绿色PPP项目组合的最优契约：经济与环境效应的福利视角.pdf

````text
Title: 绿色PPP项目组合的最优契约：经济与环境效应的福利视角
Channel: body
Page: 1
Section role: intro
Document structure: model
Document genre: theory_article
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
Model family: game_theory
Identification family: simulation
Contribution role: frontier_map
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 绿色 PPP 项目组合的最优契约: 经济与环境效应的福利视角 > 引言

# 绿色 PPP 项目组合的最优契约: 经济与环境效应的福利视角

魏晓云 韩立岩

(首都经济贸易大学统计学院, 北京 100070; 北京航空航天大学经济管理学院, 北京 100191)

摘 要: 绿色 PPP 搭配高收益项目的激励方式是吸引社会资本参与环境治理的举措之一。本文基于经济与环境的双重福利效应，从理论上研究了该激励方式的契约设计问题，阐释了博弈均衡的存在性以及最优特许期的形成逻辑和关键决定因素。研究表明: 第一, 绿色 PPP 搭配高收益项目能够提高企业利润, 激发社会资本参与环境治理来应对环境风险。第二, 政企双方博弈决策模式决定了契约能否订立。如果独立决策, 使企业利润最大的特许期也能够带来最高的环境效益, 但此时博弈结果展现为“刀刃上的均衡”, 契约难以建立; 如果合作博弈, 双方最优特许期选择达成一致, 契约得以订立, 政府向企业让渡经济利润而收获环境效益, 最终实现经济与环境福利的双赢。第三, 绿色 PPP 搭配高收益项目优于传统政府补贴的激励方式, 在收获同等环境效益的基础上, 能够带动社会总福利的提升。研究结论为绿色 PPP 搭配高收益项目激励方式的推广实施、从而助力实现碳达峰和碳中和战略目标提供了契约设计理论依据和相关框架。

关键词: 绿色 PPP 项目; 公私合作制; 最优特许期; 绿色金融; 环境风险

JEL 分类号: G28, Q58, D61 文献标识码: A 文章编号: 1002-7246(2022)03-0060-19

## 一、引言

近年来我国
````

### 16. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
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

### 17. 气候政策不确定性、投资者气候风险感知与系统性金融风险

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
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

### 18. 资产泡沫及其政策应对：一个文献综述

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: review
- Research paradigm primary: review
- Research paradigm secondary: policy
- Research paradigm confidence: 0.368
- Document family: review
- Document family primary: review
- Document family secondary: methodology
- Document family confidence: 0.438
- Document family tertiary: policy
- Document family quaternary: empirical
- Document family quinary: theory
- Paper shape: review
- Paper shape primary: review
- Paper shape secondary: methodology
- Paper shape confidence: 0.438
- Paper shape tertiary: policy
- Paper shape quaternary: empirical
- Paper shape quinary: theory
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: abstract
- Document structure confidence: 0.34
- Document structure tags: ["related_work", "abstract", "identification", "conclusion", "intro"]
- Document genre: review_article
- Document genre primary: review_article
- Document genre secondary: research_article
- Document genre confidence: 0.778
- Document genre tags: ["review_article", "research_article"]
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
- Content role tags: ["abstract_digest", "agenda_setting", "literature_map", "literature_gap", "theory_argument"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "background_context", "literature_synthesis"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "draft_abstract", "write_literature_review", "map_literature_taxonomy"]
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
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "frontier_map", "research_gap_boundary"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2008-2023
- Citation span: 2008;2011;2015;2018;2021;2023
- Topic: 泡沫
- Topic tags: ["泡沫", "资产", "bubbles", "asset", "政策"]
- Attachment: 8I2IVICP
- Parent attachment: 
- Record ID: 84fd9e38b8ab-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8I2IVICP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8I2IVICP/陆毅 et al. 2024 - 资产泡沫及其政策应对：一个文献综述.pdf

````text
Title: 资产泡沫及其政策应对：一个文献综述
Channel: body
Page: 1
Section role: intro
Document structure: related_work
Document genre: review_article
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
Model family: moderation
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 资产泡沫及其政策应对:一个文献综述 > 引言

# 资产泡沫及其政策应对:一个文献综述

陆 毅 董 丰 王思卿 孙浩宁*

内容提要 自2008年全球金融危机以来,资产泡沫引发了学术界和政策制定者的高度关注。资产泡沫不仅是国内外宏观金融领域的前沿学术课题之一,还是中国经济发展面临的重要现实议题。本文全面梳理了资产泡沫相关前沿文献,讨论各种资产泡沫理论模型,厘清了资产泡沫的形成机制与宏观影响。本文还逐步深入现实问题和政策应用过程,综合比较资产泡沫的识别以及房地产、股票、债券3类重要资产泡沫的形成原因与特征,分析资产泡沫与宏观波动、经济增长及金融风险的关系,并探讨相应的政策应对。

关键词 资产泡沫 宏观波动 经济增长 金融风险 政策应对

## 引言

自2008年全球金融危机以来，国际形势复杂多变，中国经济金融风险逐渐凸显，需要警惕资产泡沫引发的系统性风险。党中央高度重视金融风险问题，在十九大和二十大报告中连续强调深化金融体制改革，健全金融监管体系，守住不发生系统性风险底线。2015年中央经济工作会议对中国宏观经济结构存在“脱实向虚”的潜在趋势做出判断，指出“大量资金流向虚拟经济，使资产泡沫膨胀，金融风险逐步显现，社会再生产中的生产、流通、分配、消费整体循环不畅”。资产泡沫是重要的潜在风险来源,与之相随的脱实向虚更会影响国民经济循环畅通和高质量发展。对此,早在第五次全国金融工作会议上,党中央就明确了服务实体经济、防控金融风险、深化金融改革3项任务,强调要推进构建现代金融监管框架,保障国家金融安全,促进经济和金融良性循环、健康发展。防控金融风险、维护金融稳定、处理好稳增长和防风险的关系,是近年中国宏观经济战略部署的
````

## Table evidence

### 1. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: table
- Page: 4
- Distance: strict_cache_score:6.138
- Section role: assumptions
- Section role primary: assumptions
- Section role secondary: 
- Section role tags: ["assumptions"]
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
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "model_setup", "theoretical_assumption", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_model", "write_theory_assumptions", "draft_intro"]
- Table role: variable_definition
- Table spec family: did
- Table design role: variable_definition
- Table style signature: did|variable_definition|controls|fe
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_variable_definition_context
- Table context role: table_variable_definition_context
- Formula context role: none
- Empirical context role: variable_definition
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "sample_only_contribution_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2007-2025
- Citation span: 2007;2013;2014;2016;2017;2018;2020;2021;2023;2024;2025
- Topic: climate
- Topic tags: ["climate", "corporate", "innovation", "异质性", "适应"]
- Attachment: CGXJE5SG
- Parent attachment: 
- Record ID: a010d82b2dc1-table-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CGXJE5SG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CGXJE5SG/邹梦琪 et al. 2026 - 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验.pdf

Context window preview:

````text
[body:a010d82b2dc1-body-00008 p.5 other] 快速将资本、人力与技术配置至高潜力的创新领域，实现生存保障到创新驱动的价值跃迁。在压缩学习曲线方面，具备韧性的企业能够凭借开放的决策机制、灵活的组织结构和容错文化，在冲击中打破常规学习路径，快速试错迭代新技术、新模式。这种将危机周期压缩为密集能力内化过程的学习方式，使企业能快速掌握创新所需的关键技能，缩短从技术开发到创新应用的周期，增强企业将外部挑战转化为系统创新突破的核心能力。在强化知识积累方面，韧性建设推动企业建立开放、抗脆弱的组织学习系统，不仅将危机中获得的应急决策、跨界协作等隐性经验编码为可复用的结构化知识资产，更通过生态化知识网络吸纳外部前沿认知，形成持续拓展创新边界的学习共同体。可见，气候适应型城市建设能够通过提升企业韧性，重构创新发生条件与过程，使企业能够将外部冲击转化为系统化、持续性的创新动力，推动企业创新。

鉴于此，本文提出如下假说：

H1: 气候适应型城市建设能够显著促进企业创新。

## 三、研究设计

## （一）研究样本与数据来源

本文以 2007 年至 2023 年沪深
````

````text
Title: 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验
Channel: table
Page: 4
Section role: assumptions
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
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: variable_definition
Table specification family: did
Table design role: variable_definition
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: parallel_trends_needed
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_variable_definition_context
Table context role: table_variable_definition_context
Empirical context role: variable_definition
Section path: ——基于气候适应型城市建设的准自然实验* > (三) 假说提出

Empirical/table context:
[body:a010d82b2dc1-body-00008 p.5 other] 快速将资本、人力与技术配置至高潜力的创新领域，实现生存保障到创新驱动的价值跃迁。在压缩学习曲线方面，具备韧性的企业能够凭借开放的决策机制、灵活的组织结构和容错文化，在冲击中打破常规学习路径，快速试错迭代新技术、新模式。这种将危机周期压缩为密集能力内化过程的学习方式，使企业能快速掌握创新所需的关键技能，缩短从技术开发到创新应用的周期，增强企业将外部挑战转化为系统创新突破的核心能力。在强化知识积累方面，韧性建设推动
````

### 2. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: table
- Page: 6
- Distance: strict_cache_score:6.138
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
- Distance: strict_cache_score:6.138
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

## Formula evidence

### 1. 气候变化和金融稳定：一个理论分析框架

- Channel: formula
- Page: 12
- Distance: strict_cache_score:6.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: model_setup
- Content role tags: ["agenda_setting", "model_setup", "measurement_design", "data_description", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "model_setup", "measurement_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "write_model", "build_measurement_index"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: constraint
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["1.74\\%", "$1.74\\%$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_content_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2005-2095
- Citation span: 2005;2013;2017;2020;2021;2022;2024;2025;2026;2030;2031;2033
- Topic: 配额
- Topic tags: ["配额", "有偿", "金融", "政策", "稳定"]
- Attachment: CXZLESN3
- Parent attachment: 
- Record ID: 17697df130dc-formula-00030
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CXZLESN3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CXZLESN3/史永东 et al. 2025 - 气候变化和金融稳定：一个理论分析框架.pdf

Context window preview:

````text
[body:17697df130dc-body-00014 p.12 other] 响,结果表明物理风险将显著且持续影响金融稳定。图5(a)中有气候损害时银行部门资本充足率明显低于无气候损害情景,该差值在2059年达到峰值1.85%,此时气候风险造成的银行资本量损失高达13.66万亿元。

银行部门资本充足率在2030年前保持上升态势，但在2033年后逐步降低，且降低速率逐步加快，到2060年左右跌破8%的监管标准，金融系统陷入困境。模型设定此时政府部门将提供紧急救助，救助金额为资本充足率维持8%所需最小值。金融系统失衡的后果重大且持久，政府部门提供紧急救助后银行部门仍在监管红线附近艰难维持，近20年后才逐步复苏。

造成金融系统失衡的根源在于企业贷款违约率持续升高。如图5(b)所示，在物理风险影响下企业贷款违约率逐年升高，从2017年的 $1.74\%$ 上涨至2064年 $4\%$ 以上。气候变化造成的气候损害是企业贷款违约率增高的主要原因之一。如图5(b)所示，气候损害显著提升了企业贷款违约率，且提升幅度逐渐增大。在无气候损害情景下，企业贷款违约率在2070年达到峰值 $3.63
````

Formula LaTeX:

````latex
1.74\%
````

````text
Title: 气候变化和金融稳定：一个理论分析框架
Channel: formula
Page: 12
Section role: other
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
Content role: agenda_setting
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 气候变化和金融稳定:一个理论分析框架* > 基准情景下的碳排放

Formula (inline):
1.74\%

Context: 造成金融系统失衡的根源在于企业贷款违约率持续升高。如图5(b)所示，在物理风险影响下企业贷款违约率逐年升高，从2017年的 $1.74\%$ 上涨至2064年 $4\%$ 以上。气候变化造成的气候损害是企业贷款违约率增高的主要原因之一。如图5(b)所示，气候损害显著提升了企业贷款违约率，且提升幅度逐渐增大。在无气候损害情景下，企业贷款违约率在2070年达到峰值 $3.63\%$ 并逐步下降，而在有气候损害情景下企业贷款违约率持续升高，在2054年超过无气候损害情景的峰值 $3.63\%$ ，2095年达到 $4.35\%$ 后逐步下降。综上，物理风险不仅提高了企业贷款违约率，还大大延长了贷款违约率处于高位的时间，对金融系统造成了严重且持久的冲击。因此，在低碳转型和实现“双碳”目标的过程中，需要将金融稳定放到更重要的位置，着重关注气候变化对企业经营状况的影响，及时缓解气候变化对金融系统的影响。

Formula context:
[body:17697df130dc-body
````

### 2. 气候变化和金融稳定：一个理论分析框架

- Channel: formula
- Page: 19
- Distance: strict_cache_score:6.138
- Section role: implications
- Section role primary: implications
- Section role secondary: conclusion
- Section role tags: ["implications", "conclusion"]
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
- Chinese policy discourse: False
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "hypothesis_development", "assumption_setup", "method_procedure"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: policy_implication
- Evidence role tags: ["formula_interpretation", "policy_implication", "conclusion_takeaway", "research_motivation", "research_gap"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_policy_implications
- Agent use tags: ["explain_formula", "write_policy_implications", "write_conclusion", "draft_intro", "position_research_gap"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: hypothesis
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["^{①}", "$^{①}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2023-2083
- Citation span: 2023;2041;2046;2077;2081;2083
- Topic: 配额
- Topic tags: ["配额", "有偿", "金融", "政策", "稳定"]
- Attachment: CXZLESN3
- Parent attachment: 
- Record ID: 17697df130dc-formula-00048
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CXZLESN3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CXZLESN3/史永东 et al. 2025 - 气候变化和金融稳定：一个理论分析框架.pdf

Context window preview:

````text
[body:17697df130dc-body-00018 p.17 other] .有偿碳配额政策的成本收益分析

有偿碳配额政策的核心目标是加速企业绿色转型，降低经济社会碳排放总量，但与此同时政策也可能带来一定转型风险和施政成本，因此有必要对政策实施的成本收益进行分析。

100% 补贴率有偿碳配额政策可以有效降低碳排放总量,减排效果可以如期实现碳达峰碳中和目标。由于政府部门碳配额收入全额用于企业绿色投资补贴,政策对金融稳定的影响有限,不会带来转型风险。同时,绿色补贴均来自企业购买碳配额的支出,不会对财政造成额外负担。

50% 补贴率有偿碳配额政策同样可以有效降低碳排放总量,减排效果可以如期实现碳达峰碳中和目标,但相比 100% 补贴率政策会提高碳排放量,提高量逐年增大,2046—

2083年碳排放量将提高5.06%—6.96%。 $^{①}$ 由于仅部分碳配额收入用于企业绿色投资补贴，政策会加重企业财务负担，提高贷款违约率，削弱金融稳定，最高会降低银行部门资本充足率0.33%—0.61%。同时，碳配额收入仅部分用于补贴会增加政府部门收入，降低财政负担，增加的收入先增后减，中碳
````

Formula LaTeX:

````latex
^{①}
````

````text
Title: 气候变化和金融稳定：一个理论分析框架
Channel: formula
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
Content role: research_question
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 气候变化和金融稳定:一个理论分析框架* > 结论与启示

Formula (inline):
^{①}

Context: 2083年碳排放量将提高5.06%—6.96%。 $^{①}$ 由于仅部分碳配额收入用于企业绿色投资补贴，政策会加重企业财务负担，提高贷款违约率，削弱金融稳定，最高会降低银行部门资本充足率0.33%—0.61%。同时，碳配额收入仅部分用于补贴会增加政府部门收入，降低财政负担，增加的收入先增后减，中碳强度下降目标情景中，2041—2077年增加收入占当年GDP总量的0.10%—0.16%。

Formula context:
[body:17697df130dc-body-00018 p.17 other] .有偿碳配额政策的成本收益分析

有偿碳配额政策的核心目标是加速企业绿色转型，降低经济社会碳排放总量，但与此同时政策也可能带来一定转型风险和施政成本，因此有必要对政策实施的成本收益进行分析。

100% 补贴率有偿碳配额政策可以有效降低碳排放总量,减排效果可以如期实现碳达峰碳中和目标。由于政府部门碳配额收入全额用于企业绿色投资补贴,政策对金融稳定的影响有限,不会带来转型风险。同时,绿色补贴均来自企业购买碳配额的支出,不会对财政造成额外负担。

50% 补贴率有偿碳配额政策同样可以有效降低碳排放总量,减排效果可以如期实现碳达峰碳中和目标,但相比 100% 补贴率政
````

## Figure evidence

### 1. 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角

- Channel: figure
- Page: 2
- Distance: strict_cache_score:0.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "background_context", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: research_motivation
- Evidence role tags: ["figure_framework", "research_motivation", "research_gap", "background_context", "conceptual_framework"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "draft_intro", "position_research_gap", "audit_novelty"]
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
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "context_contribution", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2093-2093
- Citation span: 2093
- Topic: green
- Topic tags: ["green", "外部性", "绿色", "innovation", "异质性"]
- Attachment: YCGQJLXI
- Parent attachment: 
- Record ID: 91e25a9d6b89-figure-00059
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YCGQJLXI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YCGQJLXI/王辉 et al. 2024 - 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角.pdf

````text
Title: 公共科研机构绿色研发介入与企业绿色创新——基于环境外部性视角
Channel: figure
Page: 2
Section role: intro
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: figure_framework
Agent use: redraw_figure
Contribution role: research_gap_boundary
Paragraph function: other
Citation support type: literature_stream
Section path: 公共科研机构绿色研发介入与企业绿色创新 ——基于环境外部性视角 > 引言

Figure caption: 图 2 绿色授权专利和非绿色授权专利前十名微观主体中科研机构数量 图 3 绿色授权专利和非绿色授权专利前十名微观主体中科研机构授权专利数占比

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YCGQJLXI/unzipped/images/4f92093dadd3378fbb1b3d388bc64d091d3b63e29a69a76307ee163a37434e62.jpg
````

### 2. 碳中和目标下的能源经济转型路径与政策研究

- Channel: figure
- Page: 11
- Distance: strict_cache_score:0.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.248
- Document family: theory
- Document family primary: theory
- Document family secondary: conceptual
- Document family confidence: 0.327
- Document family tertiary: methodology
- Document family quaternary: empirical
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: conceptual
- Paper shape confidence: 0.327
- Paper shape tertiary: methodology
- Paper shape quaternary: empirical
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: related_work
- Document structure confidence: 0.36
- Document structure tags: ["model", "related_work", "abstract", "discussion", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "review_article"]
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
- Content role secondary: visual_framework
- Content role tags: ["literature_gap", "visual_framework", "literature_map", "evidence_synthesis"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: research_gap
- Evidence role tags: ["figure_framework", "research_gap", "conceptual_framework", "literature_synthesis", "survey_taxonomy"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "position_research_gap", "draft_intro", "write_literature_review"]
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
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "research_perspective_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2060-2060
- Citation span: 2060
- Topic: 碳中
- Topic tags: ["碳中", "能源经济", "2060", "能源", "转型"]
- Attachment: JIFYJ46B
- Parent attachment: 
- Record ID: b7262c83ba53-figure-00197
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/JIFYJ46B/rag_pack
- Zotero file: /Users/klause/Zotero/storage/JIFYJ46B/张希良 et al. 2022 - 碳中和目标下的能源经济转型路径与政策研究.pdf

````text
Title: 碳中和目标下的能源经济转型路径与政策研究
Channel: figure
Page: 11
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
Content role: literature_gap
Evidence role: figure_framework
Agent use: redraw_figure
Contribution role: frontier_map
Paragraph function: other
Citation support type: literature_stream
Section path: 碳中和目标下的能源经济转型路径与政策研究* > (七)达峰前减排由能效提升主导,达峰后能源替代与碳捕集减排贡献显著

Figure caption: 图 15 2060 碳中和情景下主要因素的排放影响 图 16 2060 碳中和情景下主要减排因素的减排贡献度

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/JIFYJ46B/unzipped/images/f1ee89888da30e553dccbc0c5ca3883856fdaed334ef00950431d8956562bae7.jpg
````

## Reference evidence

### 1. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: reference
- Page: 16
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: 产业链
- Topic tags: ["产业链", "风险", "新能源", "联动", "气候"]
- Attachment: FW34FVGY
- Parent attachment: 
- Record ID: 15831f776330-reference-entry-reference-0047-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FW34FVGY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FW34FVGY/张骏 et al. 2024 - 气候风险会加剧中国新能源产业链风险联动吗.pdf

````text
Title: 气候风险会加剧中国新能源产业链风险联动吗?
Channel: reference
Page: 16
Section role: references
Document structure: data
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

- [4] 齐绍洲, 张倩, 王班班. 新能源企业创新的市场化激励——基于风险投资和企业专利数据的研究 [1]. 中国工业经济, 2017(12): 95-112.
````

### 2. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: reference
- Page: 16
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: 产业链
- Topic tags: ["产业链", "风险", "新能源", "联动", "气候"]
- Attachment: FW34FVGY
- Parent attachment: 
- Record ID: 15831f776330-reference-entry-reference-0063-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FW34FVGY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FW34FVGY/张骏 et al. 2024 - 气候风险会加剧中国新能源产业链风险联动吗.pdf

````text
Title: 气候风险会加剧中国新能源产业链风险联动吗?
Channel: reference
Page: 16
Section role: references
Document structure: data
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

- [19] 张柳钦, 李建生, 孙伟增. 制度创新、营商环境与城市创业活力——来自中国自由贸易试验区的证据 [Ⅱ]. 数量经济技术经济研究, 2023(10): 93-114.
````

### 3. 气候变化和金融稳定：一个理论分析框架

- Channel: reference
- Page: 21
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Citation year range: 2020-2020
- Citation span: 2020
- Topic: 配额
- Topic tags: ["配额", "有偿", "金融", "政策", "稳定"]
- Attachment: CXZLESN3
- Parent attachment: 
- Record ID: 17697df130dc-reference-entry-reference-0011-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CXZLESN3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CXZLESN3/史永东 et al. 2025 - 气候变化和金融稳定：一个理论分析框架.pdf

````text
Title: 气候变化和金融稳定：一个理论分析框架
Channel: reference
Page: 21
Section role: references
Document structure: framework
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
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

- 王为东、王冬、卢娜，2020：《中国碳排放权交易促进低碳技术创新机制的研究》，《中国人口·资源与环境》第2期。
````

### 4. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: reference
- Page: 21
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-reference-entry-reference-0005-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: reference
Page: 21
Section role: references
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
Evidence role: reference_entry
Agent use: trace_references
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 胡国建、陆玉麒、钟业喜，2024：《上市公司（总部）地理位置的分歧——兼论企业位置标准与区位理论发展创新》，《经济地理》第1期。
````

### 5. 气候政策不确定性、投资者气候风险感知与系统性金融风险

- Channel: reference
- Page: 15
- Distance: strict_cache_score:2.138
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Record ID: 7201ca491f4a-reference-entry-reference-0035-001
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

- [33] 王纲金，徐梓双，谢赤. 中国金融机构关联性与系统性风险贡献研究——基于尾部风险溢出网络视角[J]. 管理科学学报，2022，25(5):109-126.
````

### 6. 资产泡沫及其政策应对：一个文献综述

- Channel: reference
- Page: 26
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: review
- Research paradigm primary: review
- Research paradigm secondary: policy
- Research paradigm confidence: 0.368
- Document family: review
- Document family primary: review
- Document family secondary: methodology
- Document family confidence: 0.438
- Document family tertiary: policy
- Document family quaternary: empirical
- Document family quinary: theory
- Paper shape: review
- Paper shape primary: review
- Paper shape secondary: methodology
- Paper shape confidence: 0.438
- Paper shape tertiary: policy
- Paper shape quaternary: empirical
- Paper shape quinary: theory
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: abstract
- Document structure confidence: 0.34
- Document structure tags: ["related_work", "abstract", "identification", "conclusion", "intro"]
- Document genre: review_article
- Document genre primary: review_article
- Document genre secondary: research_article
- Document genre confidence: 0.778
- Document genre tags: ["review_article", "research_article"]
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: 泡沫
- Topic tags: ["泡沫", "资产", "bubbles", "asset", "政策"]
- Attachment: 8I2IVICP
- Parent attachment: 
- Record ID: 84fd9e38b8ab-reference-entry-reference-0005-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8I2IVICP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8I2IVICP/陆毅 et al. 2024 - 资产泡沫及其政策应对：一个文献综述.pdf

````text
Title: 资产泡沫及其政策应对：一个文献综述
Channel: reference
Page: 26
Section role: references
Document structure: related_work
Document genre: review_article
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
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 陈小亮、刘玲君、陈彦斌(2022):《创新和完善宏观调控的整体逻辑:宏观政策“三策合一”的视角》,《改革》第3期。
````

### 7. 东道国气候风险与中国对外直接投资

- Channel: reference
- Page: 17
- Distance: strict_cache_score:2.138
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-reference-entry-reference-0011-001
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

- 王巍 姜智鑫,2023:《通向可持续发展之路:数字化转型与企业异地合作创新》,《财经研究》第1期。
````

### 8. 气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据

- Channel: reference
- Page: 21
- Distance: strict_cache_score:2.138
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Record ID: d2f9c5f54f01-reference-entry-reference-0008-001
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

- 16. 余静文、李媛媛：《海外直接投资与美国货币政策不确定性传导——基于创新行为的视角》，《中国工业经济》2024年第5期。
````

### 9. 气候冲击与企业违约风险：基于物理风险的视角

- Channel: reference
- Page: 18
- Distance: strict_cache_score:2.138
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: risk
- Topic tags: ["risk", "climate", "corporate", "default", "风险"]
- Attachment: 5CKYBAVX
- Parent attachment: 
- Record ID: d4e1e03d1c9f-reference-entry-reference-0016-001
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
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- 孟庆斌、侯粲然、鲁冰(2019):《企业创新与违约风险》,《世界经济》第10期。
````

### 10. 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制

- Channel: reference
- Page: 15
- Distance: strict_cache_score:2.138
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Record ID: d6893db1699c-reference-entry-reference-0022-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/IBG85PSU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/IBG85PSU/王达 et al. 2026 - 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制.pdf

````text
Title: 公司治理水平与企业气候风险感知偏差——兼论气候误判的双重矫正机制
Channel: reference
Page: 15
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

- [20] 袁显平和李盼, 2023, 《高管环保认知、研发投入与企业绿色创新绩效》, 《财会月刊》第 18 期, 第 20 ~ 27 页。
````

### 11. 历史气候风险对企业合作创新的影响及机制研究——基于社会信任中介作用的分析

- Channel: reference
- Page: 17
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.586
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.531
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.531
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.156
- Document structure tags: ["data", "abstract", "implications", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.812
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 科研管理
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: historical
- Topic tags: ["historical", "corporate", "collaborative", "climate", "risks"]
- Attachment: Y9HLITKY
- Parent attachment: 
- Record ID: e0ea7a957bdc-reference-entry-reference-0009-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Y9HLITKY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Y9HLITKY/许为宾 et al. 2025 - 历史气候风险对企业合作创新的影响及机制研究——基于社会信任中介作用的分析.pdf

````text
Title: 历史气候风险对企业合作创新的影响及机制研究——基于社会信任中介作用的分析
Channel: reference
Page: 17
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 科研管理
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

- [8]王雨飞,王云辉,许可.高铁连通对企业跨区域合作创新的影响及作用机制[J].中国人口·资源与环境,2024,34(05):149-161.
````

### 12. 历史气候风险对企业合作创新的影响及机制研究——基于社会信任中介作用的分析

- Channel: reference
- Page: 19
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.586
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.531
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.531
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.156
- Document structure tags: ["data", "abstract", "implications", "mechanism", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.812
- Document genre tags: ["research_article", "commentary"]
- Document language: zh
- Record language: zh
- Publication: 科研管理
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: historical
- Topic tags: ["historical", "corporate", "collaborative", "climate", "risks"]
- Attachment: Y9HLITKY
- Parent attachment: 
- Record ID: e0ea7a957bdc-reference-entry-reference-0038-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Y9HLITKY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Y9HLITKY/许为宾 et al. 2025 - 历史气候风险对企业合作创新的影响及机制研究——基于社会信任中介作用的分析.pdf

````text
Title: 历史气候风险对企业合作创新的影响及机制研究——基于社会信任中介作用的分析
Channel: reference
Page: 19
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 科研管理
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

- [35]王文凯,高德步.非正式制度与民营企业创新——基于宗族文化的视角[J].南开经济研究,2022,(08):63-83.
````

### 13. 多维财税优惠政策激励创新会产生合成谬误吗

- Channel: reference
- Page: 17
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.343
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.36
- Document family tertiary: case_study
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.36
- Paper shape tertiary: case_study
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.284
- Document structure tags: ["data", "case_study", "model", "results", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "empirical_finding", "robustness_evidence"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "write_heterogeneity"]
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
- Topic: 政策
- Topic tags: ["政策", "创新", "财税", "异质性", "innovation"]
- Attachment: GV78ZQ2S
- Parent attachment: 
- Record ID: feeaf8267927-reference-entry-reference-0005-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GV78ZQ2S/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GV78ZQ2S/徐咏仪 et al. 2023 - 多维财税优惠政策激励创新会产生合成谬误吗.pdf

````text
Title: 多维财税优惠政策激励创新会产生合成谬误吗
Channel: reference
Page: 17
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

- 5. 冯海波、刘胜：《所得课税、风险分担异质性与创新》，《中国工业经济》2017年第8期。
````

### 14. 气候风险对中国农业经济发展的影响——异质性及机制分析

- Channel: reference
- Page: 19
- Distance: strict_cache_score:2.088
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Citation year range: 2014-2014
- Citation span: 2014
- Topic: 农业
- Topic tags: ["农业", "气候", "风险", "异质性", "经济"]
- Attachment: WG7ZT4Y9
- Parent attachment: 
- Record ID: d1f469126dd6-reference-entry-reference-0011-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WG7ZT4Y9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WG7ZT4Y9/丁宇刚 et al. 2022 - 气候风险对中国农业经济发展的影响——异质性及机制分析.pdf

````text
Title: 气候风险对中国农业经济发展的影响——异质性及机制分析
Channel: reference
Page: 19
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

- [10] 姚延婷、陈万明和李晓宁, 2014, 《环境友好农业技术创新与农业经济增长关系研究》, 《中国人口·资源与环境》第9期, 第122~130页。
````

### 15. 节能减排的绿色创新效应

- Channel: reference
- Page: 17
- Distance: strict_cache_score:0.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.388
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.387
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.387
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.157
- Document structure tags: ["data", "case_study", "model", "abstract", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: green
- Topic tags: ["green", "创新", "绿色", "成本", "异质性"]
- Attachment: QV5Q4JAY
- Parent attachment: 
- Record ID: 09b38b832db8-reference-entry-reference-0023-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QV5Q4JAY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QV5Q4JAY/董照樱子 et al. 2025 - 节能减排的绿色创新效应.pdf

````text
Title: 节能减排的绿色创新效应
Channel: reference
Page: 17
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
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

- [21] 李磊、刘常青、韩民春，“信息化建设能够提升企业创新能力吗？——来自‘两化融合试验区’的证据”，《经济学》（季刊），2022年第3期，第1079—1100页。
````

### 16. 节能减排的绿色创新效应

- Channel: reference
- Page: 17
- Distance: strict_cache_score:0.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.388
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.387
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.387
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.157
- Document structure tags: ["data", "case_study", "model", "abstract", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: green
- Topic tags: ["green", "创新", "绿色", "成本", "异质性"]
- Attachment: QV5Q4JAY
- Parent attachment: 
- Record ID: 09b38b832db8-reference-entry-reference-0033-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QV5Q4JAY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QV5Q4JAY/董照樱子 et al. 2025 - 节能减排的绿色创新效应.pdf

````text
Title: 节能减排的绿色创新效应
Channel: reference
Page: 17
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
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

- [31] 齐绍洲、林屾、崔静波，“环境权益交易市场能否诱发绿色创新？——基于我国上市公司绿色专利数据的证据”，《经济研究》，2018年第12期，第129—143页。
````

### 17. 节能减排的绿色创新效应

- Channel: reference
- Page: 18
- Distance: strict_cache_score:0.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.388
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.387
- Document family tertiary: case_study
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.387
- Paper shape tertiary: case_study
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: case_study
- Document structure confidence: 0.157
- Document structure tags: ["data", "case_study", "model", "abstract", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic: green
- Topic tags: ["green", "创新", "绿色", "成本", "异质性"]
- Attachment: QV5Q4JAY
- Parent attachment: 
- Record ID: 09b38b832db8-reference-entry-reference-0039-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QV5Q4JAY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QV5Q4JAY/董照樱子 et al. 2025 - 节能减排的绿色创新效应.pdf

````text
Title: 节能减排的绿色创新效应
Channel: reference
Page: 18
Section role: references
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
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

- [36] 陶锋、赵锦瑜、周浩，“环境规制实现了绿色技术创新的‘增量提质’吗——来自环保目标责任制的证据”，《中国工业经济》，2021年第2期，第136—154页。
````

### 18. 新能源电力的经济和碳排放效应分析——基于量化空间模型的研究

- Channel: reference
- Page: 17
- Distance: strict_cache_score:0.138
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "research_gap", "citation_support", "paper_structure"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "position_research_gap", "draft_intro", "audit_citation_logic"]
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
- Topic tags: ["energy", "new", "generation", "real", "新能源"]
- Attachment: AV4996ZY
- Parent attachment: 
- Record ID: 0b674f13454f-reference-entry-reference-0011-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AV4996ZY/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AV4996ZY/段玉婉 et al. 2025 - 新能源电力的经济和碳排放效应分析——基于量化空间模型的研究.pdf

````text
Title: 新能源电力的经济和碳排放效应分析——基于量化空间模型的研究
Channel: reference
Page: 17
Section role: references
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理世界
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

- (10)孙传旺、占妍泓：《电价补贴对新能源制造业企业技术创新的影响——来自风电和光伏装备制造业的证据》，《数量经济技术经济研究》，2023年第2期。
````
