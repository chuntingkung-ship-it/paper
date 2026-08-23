# MinerU Evidence Pack

- Query: 保险 风险分担 可保性 风险承接 保险保障 研究背景
- Generated: 2026-08-21T12:50:37
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 20
- Unique sources: 17
- Unique titles: 17
- Unique journals: 6
- Source diversity: 0.85
- High-authority source share: 1.0
- Year range: 2023-2060
- Recent 5y share: 0.65
- Recent 10y share: 0.65
- Top-5 source share: 0.4
- Channel counts: body=20
- Document languages: zh=20
- Record languages: zh=20
- Authority tiers: zh_core=20
- Source use roles: zh_style_anchor=20
- Citation support types: citation_cluster=16, data_source=1, measurement_precedent=1, mechanism_support=1, method_precedent=1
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

### 1. 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:3.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: empirical_finding
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1961-2060
- Citation span: 1961;2004;2018;2020;2021;2022;2030;2060
- Topic: 极端
- Topic tags: ["极端", "气候", "承担", "风险", "financial"]
- Attachment: KKKX2ICP
- Parent attachment: 
- Record ID: b5c6800f4d53-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KKKX2ICP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KKKX2ICP/潘敏 et al. 2022 - 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据.pdf

````text
Title: 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据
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
Content role: theory_argument
Evidence role: research_motivation
Agent use: draft_intro
Identification family: observational
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: empirical_finding
Logic progression: strong
Citation support type: citation_cluster
Section path: 极端气候对商业银行风险承担的影响 ——来自中国地方性商业银行的经验证据 > 引言

# 极端气候对商业银行风险承担的影响 ——来自中国地方性商业银行的经验证据

潘敏 刘红艳 程子帅

(武汉大学经济发展研究中心/武汉大学经济与管理学院, 湖北武汉 430072; 上海财经大学金融学院, 上海 200433)

摘 要:深化对气候相关金融风险的认识,对于促进绿色低碳发展,防范系统性金融风险具有重要意义。本文以2004—2018年期间281家中国地方性商业银行为样本,实证检验了极端气候对银行风险承担的影响及其机制。研究发现,极端强降水气候显著提升了银行风险承担,极端高温和极端低温气候对银行风险承担不存在明显影响。极端强降水主要通过给银行信贷主体带来经济损失,影响违约概率和银行信贷资产质量,进而影响银行风险承担水平;提高灾前的保险保障水平、强化碳减排机制以及确保银行资本的充足性均有利于弱化极端气候对银行风险承担的影响;相较于以地级和省会城市工商业和居民为主要服务对象的地方性商业银行,极端强降水对以“三农”为主要服务对象的县域地方性商业银行风险承担的影响更大。因此,提升商业银行应对极端气候风险意识,提高气候灾害保险保障水平,强化碳减排机制和银行资本充足管理,均有利于降低极端气候对银行风险的影响。

关键词: 气候相关金融风险; 极端气候; 地方性商业银行; 风险承担

JEL 分类号: Q51, Q54, G21 文献标识码: A 文章编号: 1002-7246(2022)10-0039-19

##
````

### 2. 气温冲击、贸易网络与经济增长

- Channel: body
- Page: 3
- Distance: strict_cache_score:3.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Chinese policy discourse: True
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "hypothesis_development", "model_setup", "method_procedure"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "background_context", "theory_framing", "model_setup"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "build_theory", "write_mechanism", "write_model"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "citation_cluster_risk", "citation_not_systematic_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2012-2024
- Citation span: 2012;2015;2016;2018;2020;2021;2023;2024
- Topic: 气温
- Topic tags: ["气温", "冲击", "贸易", "网络", "溢出"]
- Attachment: 2A93XNY8
- Parent attachment: 
- Record ID: d9ce9cdce84f-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/2A93XNY8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/2A93XNY8/王群勇 et al. 2026 - 气温冲击、贸易网络与经济增长.pdf

````text
Title: 气温冲击、贸易网络与经济增长
Channel: body
Page: 3
Section role: intro
Document structure: abstract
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
Model family: panel_regression
Identification family: matching_psm
Variable role: index_component
Contribution role: research_gap_boundary
Quality risk: sample_only_contribution_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 气温冲击、贸易网络与经济增长* > 引言

贸易网络作为世界经济的重要传导渠道在既有文献中已得到充分论证。一方面，贸易网络有助于一国企业提高产能利用率(毛其淋等，2024)，推动经济增长；但另一方面，外部冲击可能借由地区和行业间贸易联系传导，进而对未受到直接冲击的地区和行业产生影响(Carvalho et al., 2021)。具体来看，网络关联是经济波动的关键驱动因素，能够放大负面冲击的范围和强度(Carvalho et al., 2021)。当供应商遭受的气温冲击超过下游客户预期时，供应链中断的概率大幅上升(Pankratz & Schiller, 2024)，不仅增加上游供应商成本，降低产出，而且沿着贸易网络传播给下游客户造成巨大产出损失(Barrot & Sauvagnat, 2016)。

少数文献的观点与本文相似。Neal(2023)将各国气温的平均值视为一国受到的外部气温冲击，并基于 Dell et al.(2012) 中的面板模型估计外部气温冲击效应，发现外部气温冲击亦能显著降低一国经济增长水平，若仅考虑本国气温冲击时则会低估经济损失。Bilal & Känzig(2024) 基于一国的贸易伙伴份额占比构建了外部加权气温冲击指标，发现外部气温冲击对一国经济的负面溢出效应远小于本国气温冲击的直接效应。然而，这些文献存在两个关键缺陷：其一，均使用面板线性回归模型考察气温冲击对经济增长的影响，虽然模型设定简单直观，但完全忽略了国家之间的相互依赖，无法识别贸易网络对气温冲击的
````

### 3. 气候金融风险的冲击影响、风险感知与政策应对

- Channel: body
- Page: 1
- Distance: strict_cache_score:3.138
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

### 4. 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径

- Channel: body
- Page: 10
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.29
- Document family: mixed
- Document family primary: policy
- Document family secondary: empirical
- Document family confidence: 0.244
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: policy
- Paper shape secondary: empirical
- Paper shape confidence: 0.244
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: related_work
- Document structure confidence: 0.242
- Document structure tags: ["abstract", "related_work", "implications", "intro", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "review_article"]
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
- Content role tags: ["literature_gap", "theory_argument", "measurement_design", "empirical_result", "mechanism_explanation"]
- Evidence role: measurement_design
- Evidence role primary: measurement_design
- Evidence role secondary: index_measurement
- Evidence role tags: ["measurement_design", "index_measurement", "research_gap", "theory_framing", "empirical_finding"]
- Agent use: build_measurement_index
- Agent use primary: build_measurement_index
- Agent use secondary: validate_measurement
- Agent use tags: ["build_measurement_index", "validate_measurement", "position_research_gap", "draft_intro", "build_theory"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_measurement_context
- Table context role: none
- Formula context role: formula_measurement_context
- Empirical context role: none
- Model family: optimization
- Identification family: matching_psm
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "research_perspective_contribution", "research_content_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2025-2025
- Citation span: 2025
- Topic: capital
- Topic tags: ["capital", "耐心", "资本", "新质", "new"]
- Attachment: S8MEJXJ3
- Parent attachment: 
- Record ID: dfb6b4bbed48-body-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/S8MEJXJ3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/S8MEJXJ3/丁 et al. 2025 - 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径.pdf

Inline formula LaTeX preview:

````latex
$^{①}$; $^{②}$
````

````text
Title: 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径
Channel: body
Page: 10
Section role: other
Document structure: abstract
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
Evidence role: measurement_design
Agent use: build_measurement_index
Model family: optimization
Identification family: matching_psm
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_measurement_context
Formula context role: formula_measurement_context
Section path: 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径* > 耐心资本赋能新质生产力的实践路径

## (三)壮大耐心资本是提高资本市场运行效率的有效途径

壮大耐心资本这一重要实践，深刻体现了习近平总书记关于“深化金融供给侧结构性改革，增强金融服务实体经济能力” $^{①}$ 的战略部署。耐心资本的发展重构了资本市场的价值导向和运行逻辑，在资本市场运行效率的提高、资源配置效率的优化、资本市场稳定性的提高、资本市场的国际竞争力的增强等方面发挥着关键作用，不仅是提高资本市场运行效率的有效途径，更是推动落实资本市场枢纽功能的重要措施。

Inline formula LaTeX: $^{①}$

第一，耐心资本的发展，有助于优化资源配置效率，践行“增强资本市场枢纽功能”要求。耐心资本以服务国家战略为导向，凭借长期性、战略性和价值导向性等核心特征，突破市场资本的短期逐利局限，将资本配置聚焦于科技创新、产业升级、绿色升级等关键核心领域。习近平总书记强调，“资本市场在金融运行中具有牵一发而动全身的作用”， $^{②}$ 耐心资本通过建立“长期价值评估、战略需求匹配、动态跟踪调整”的资源配置机制，
````

### 5. 碳交易管控的债券定价效应——来自中国碳排放权交易试点的经验证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:2.138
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

### 6. 绿色PPP项目组合的最优契约：经济与环境效应的福利视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:2.138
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

### 7. 全国碳市场的碳排放权配额管理机制设计——基于碳交易和风险对冲的视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:2.138
- Section role: intro
- Section role primary: intro
- Section role secondary: other
- Section role tags: ["intro", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.412
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.363
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.363
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: model
- Document structure confidence: 0.257
- Document structure tags: ["mechanism", "model", "abstract", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.333
- Document genre tags: ["research_article", "theory_article", "tutorial"]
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
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "method_procedure"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "background_context", "theory_framing", "method_design"]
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
- Model family: moderation
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk", "undefined_indicator_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2004-2023
- Citation span: 2004;2016;2018;2019;2020;2021;2022;2023
- Topic: 配额
- Topic tags: ["配额", "cea", "carbon", "trading", "inline"]
- Attachment: HYQB845J
- Parent attachment: 
- Record ID: 7e8f668bbe6f-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HYQB845J/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HYQB845J/赵思琦 et al. 2023 - 全国碳市场的碳排放权配额管理机制设计——基于碳交易和风险对冲的视角.pdf

````text
Title: 全国碳市场的碳排放权配额管理机制设计——基于碳交易和风险对冲的视角
Channel: body
Page: 1
Section role: intro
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
Evidence role: research_motivation
Agent use: draft_intro
Model family: moderation
Design risk: avoid_cross_paradigm_transfer
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 全国碳市场的碳排放权配额管理机制设计 ——基于碳交易和风险对冲的视角 > 引言

# 全国碳市场的碳排放权配额管理机制设计 ——基于碳交易和风险对冲的视角

赵思琦 刘庆富 杨金强 李源

(复旦大学经济学院, 上海 200433; 上海财经大学金融学院, 上海 200433)

摘 要:在全国碳市场运行初期,相关风险的对冲工具不足,本文通过构建理论模型论证了,交易平台根据经济环境进行碳配额管理能产生以下作用:第一,增加高碳排放企业投资碳配额、进行碳价格风险对冲的渠道,降低企业的低碳转型成本。第二,为低碳企业卖出富余碳配额、更好地管理碳配额的价格风险提供了方便,从而有助于提高碳市场的流动性,夯实碳市场的价格发现功能。第三,碳配额管理下的碳排放稳态水平约束了发电行业碳排放总量,碳排放的动态演化为“碳达峰”动态路径提供参考。研究表明,在碳配额管理机制下,加大逆周期财政支持力度、开发碳衍生品、推动减排技术突破,都是缓解碳配额价格风险和实现“双碳”目标的有效手段。本文为研究碳配额管理的机制设计及影响提供了新的分析框架,同时也给出碳市场助力推动经济发展方式“绿色转型”的可行措施。

关键词: 碳交易; 机制设计; 风险分担; 绿色金融

JEL 分类号: D81, O44, Q58 文献标识码: A 文章编号: 1002-7246(2023)12-0074-20

## 一、引言

以较低的社会减排成本实现中国“碳达峰碳中和”的国际承诺,是全国碳排放权配额交易市场(以下简称碳市场)的使命,也是当前绿色金融学的前沿议题。2022年
````

### 8. 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径

- Channel: body
- Page: 1
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: intro
- Section role secondary: related_work
- Section role tags: ["intro", "related_work", "references"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.29
- Document family: mixed
- Document family primary: policy
- Document family secondary: empirical
- Document family confidence: 0.244
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: policy
- Paper shape secondary: empirical
- Paper shape confidence: 0.244
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: related_work
- Document structure confidence: 0.242
- Document structure tags: ["abstract", "related_work", "implications", "intro", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "review_article"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_motivation
- Evidence role tags: ["formula_interpretation", "research_motivation", "research_gap", "literature_synthesis", "review_synthesis"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "draft_intro", "position_research_gap", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: optimization
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "claim_citation_mismatch", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: mechanism_support
- Citation year range: 2024-2024
- Citation span: 2024
- Topic: capital
- Topic tags: ["capital", "耐心", "资本", "新质", "new"]
- Attachment: S8MEJXJ3
- Parent attachment: 
- Record ID: dfb6b4bbed48-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/S8MEJXJ3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/S8MEJXJ3/丁 et al. 2025 - 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径.pdf

Inline formula LaTeX preview:

````latex
$^{①}$
````

````text
Title: 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径
Channel: body
Page: 1
Section role: related_work
Section role primary: intro
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学动态
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: formula_interpretation
Agent use: explain_formula
Model family: optimization
Design risk: avoid_cross_paradigm_transfer
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: mechanism_support
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径* > 文献综述

·习近平经济思想研究专题·

# 耐心资本赋能新质生产力的理论逻辑、作用机制与实践路径*

丁任重 麻潘婷

摘要: 耐心资本是专注于长期投资的资本形式, 是培育新质生产力的关键制度工具。本文归纳了耐心资本的五大特征矩阵: 长期性、风险性、战略性、支撑性与宏观性, 揭示了耐心资本通过要素引导、风险共担及政策协同机制, 构建了对新质生产力的系统性支撑。在作用机制方面, 本文论述了耐心资本通过推动创新型国家建设、促进产业升级转型、提高资本市场运行效率从而促进新质生产力的发展。目前, 耐心资本的发展面临着长期投资激励不足与短期套利冲动、承担社会效益外溢与资本逐利性、战略目标引导与市场自发配置的错配等矛盾, 基于此, 本文提出“制度供给+生态培育”双轮驱动方案, 一方面, 要发挥新型举国体制优势, 依靠政府投资基金的战略锚定引导与风险分担机制, 使耐心资本植入国家现代化的治理中; 另一方面, 要加速要素市场化配置的改革, 激发社会资本参与到长期价值创造的投资领域中。通过“有效市场”与“有为政府”的有机结合, 为耐心资本的培育和发展提供坚实的制度保障和实践路径, 从而助力新质生产力的发
````

### 9. ESG信息披露与ESG评级分歧：众口一词还是莫衷一是?——兼论中国ESG的制度规范

- Channel: body
- Page: 10
- Distance: strict_cache_score:1.138
- Section role: case_study
- Section role primary: case_study
- Section role secondary: other
- Section role tags: ["case_study", "other"]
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
- Chinese policy discourse: False
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: measurement_design
- Content role tags: ["theory_argument", "measurement_design", "data_description", "measurement_validation", "estimation_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "case_evidence", "theory_framing", "measurement_design"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "interpret_results", "build_theory", "write_model"]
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
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: identification_contribution
- Contribution role tags: ["identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2006-2023
- Citation span: 2006;2007;2008;2012;2017;2021;2022;2023
- Topic: esg
- Topic tags: ["esg", "rating", "information", "disclosure", "评级"]
- Attachment: 4QYBKEKU
- Parent attachment: 
- Record ID: 0e52da46120c-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4QYBKEKU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4QYBKEKU/冯钰婷 et al. 2024 - ESG信息披露与ESG评级分歧：众口一词还是莫衷一是——兼论中国ESG的制度规范.pdf

````text
Title: ESG信息披露与ESG评级分歧：众口一词还是莫衷一是?——兼论中国ESG的制度规范
Channel: body
Page: 10
Section role: case_study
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
Identification family: observational
Variable role: dependent_variable
Design risk: measurement_validity_needed
Contribution role: identification_contribution
Quality risk: claim_citation_mismatch
Paragraph function: data_method
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_data_description_context
Empirical context role: data_description
Section path: ESG 信息披露与 ESG 评级分歧：众口一词还是莫衷一是？ > 上市公司规模异质性研究

表 7 是 ESG 信息披露的细分程度与 ESG 评级分歧的回归结果，在第一列中，环境、社会和治理维度的回归系数均为正且在 1% 的水平上显著，表明了 ESG 所有维度信息披露水平的增加都会加剧 ESG 评级结果的分歧程度。此外，环境维度信息披露水平对环境维度评级分歧的回归系数不显著，而社会和治理维度的回归系数均为正且在 1% 的水平上显著。与理论分析一致，环境维度有更多可以精准度量的指标，使不同评级机构更容易达成一致意见，而社会和治理维度有更多的 “软信息”，因而更容易产生差异化的解读，从而增加了社会和治理维度的评级分歧。

## 2. 上市公司所有权性质异质性研究

根据上市公司的所有权性质，将上市公司分为国有企业、私有企业和外资企业，异质性检验结果见表8。在前3列中，ESG信息披露程度与ESG评级分歧之间的正向关系在所有子样本中都显著，说明了国内外ESG评级机构对于国有、私有和外资企业都存在信息主观解读差异。第（4）至（6）列和第（7）至（9）列的被解释变量是国外和国内的ESG评级分歧，回归结果仅在私有企业的样本中显著。其原因在于：不同于其他企业的逐利性，国有企业是政府参与经济的手段，由于其社会主义
````

### 10. 官方环保表态能否提升碳信息披露企业股价？——来自“双碳”目标提出的证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:1.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: assumptions
- Section role tags: ["related_work", "assumptions", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.526
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.561
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.561
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: conceptual
- Document structure: mechanism
- Document structure primary: mechanism
- Document structure secondary: abstract
- Document structure confidence: 0.239
- Document structure tags: ["mechanism", "abstract", "estimation", "related_work", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.75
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
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "model_setup", "theoretical_assumption"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "write_model", "write_theory_assumptions", "trace_references"]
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
- Identification family: observational
- Variable role: mechanism_variable
- Variable role tags: ["mechanism_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1970-2024
- Citation span: 1970;1990;1994;2005;2009;2010;2011;2012;2014;2016;2017;2018
- Topic: 披露
- Topic tags: ["披露", "信息", "企业", "双碳", "social"]
- Attachment: HBSF8Z3S
- Parent attachment: 
- Record ID: 0ea473f734a9-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HBSF8Z3S/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HBSF8Z3S/邹静娴 et al. 2024 - 官方环保表态能否提升碳信息披露企业股价？——来自“双碳”目标提出的证据.pdf

````text
Title: 官方环保表态能否提升碳信息披露企业股价？——来自“双碳”目标提出的证据
Channel: body
Page: 3
Section role: related_work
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
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: mediation
Identification family: observational
Variable role: mechanism_variable
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 官方环保表态能否 提升碳信息披露企业股价？ > 文献综述与研究假说

## 二、文献综述与研究假说

与本文相关的一支文献为评估 ESG 体系带来的企业价值。早期,ESG 被视为企业的成本、责任,对企业成长可能产生一定阻碍,因而更多被视为企业一个“不得不”承受的负担(Friedman,1970)。后续,学者发现 ESG 可以从多渠道为企业价值带来积极影响,是企业降低风险、寻求利润增长的新方式。其一,从信号传递理论来说,当存在信息不对称情形时,在 ESG 方面有优势(如:更好的环保技术、更强的内部管理能力)的企业有动机通过披露 ESG 信息以起到释放信号、以区别于“差”企业的动机。大量研究已经证明了企业社会责任信息报告或是 ESG 报告有助于企业改善财务表现,体现为降低融资成本、缓解融资约束、降低财务风险、提升股市表现等(Dhaliwal et al.,2011;Clarkson et al.,2019;史永东和王淏淼,2023)。此外,ESG 信息披露还可以显著提高企业的市场和分析师关注度,并由此强化企业监督,吸引机构投资者增持,提供企业信息透明度,改善经营效率,缓解委托—代理问题(Dhaliwal et al.,2011;李慧云等,2016)。其二,基于利益相关者理论(Freeman and Evan,1990),企业 ESG 履责行为可以促进企业和利益相关方的有效沟通和良性互动,提高企业声誉和抗风险能
````

### 11. 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?

- Channel: body
- Page: 4
- Distance: strict_cache_score:1.138
- Section role: data
- Section role primary: data
- Section role secondary: estimation
- Section role tags: ["data", "estimation"]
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: model_setup
- Content role tags: ["concept_definition", "model_setup", "method_procedure", "measurement_design", "data_description"]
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
- Model family: rdd
- Identification family: rdd
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2023
- Citation span: 2009;2012;2013;2014;2019;2022;2023
- Topic: esg
- Topic tags: ["esg", "air", "pollution", "performance", "environmental"]
- Attachment: I68ST7LF
- Parent attachment: 
- Record ID: 0ee87a4ecc6b-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I68ST7LF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I68ST7LF/罗雨柯 et al. 2025 - 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现.pdf

Inline formula LaTeX preview:

````latex
$\mathrm{PM}_{2.5}$; $PM_{2.5}$; $\mathrm{O}_3$; $1\%$; $99\%$
````

````text
Title: 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?
Channel: body
Page: 4
Section role: data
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
Model family: rdd
Identification family: rdd
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_regression_model_context
Table context role: table_variable_definition_context
Formula context role: formula_regression_model_context
Empirical context role: variable_definition
Section path: 当仁不让抑或浑水摸鱼：空气污染如何影响企业 ESG 表现？* > （二）样本选择与数据来源

H1: 空气污染会削弱企业的 ESG 表现。

## 三、变量、数据与实证设计

## （一）变量选取与说明

1. 被解释变量：企业 ESG 表现。企业 ESG 表现旨在衡量企业在环境保护、社会责任和公司治理方面的综合协调能力。本文借鉴方先明和胡丁（2023）的研究，采用华证 ESG 评级来评估企业 ESG 表现。华证指数从 2009 年开始对 A 股进行 ESG 表现评估，是国内市场上可回溯时间最长的 ESG 评级体系，且已覆盖全部 A 股上市公司。该评价体系在国际公认的 ESG 评级框架内，考虑中国特色及具体实践经验，自上而下构建四级指标，涵盖环境、社会与公司治理三大支柱及近 80 个四级基础指标。在此基础上，鉴于不同行业在 ESG 方面的诉求和要求存在差异，本文对企业 ESG 评级进行了行业标准化处理。具体而言，本文将企业 ESG 评级减去年度行业均值并除以行业标准差，从而计算得到标准化后的企业
````

### 12. 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?

- Channel: body
- Page: 15
- Distance: strict_cache_score:1.138
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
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
- Chinese policy discourse: True
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: method_procedure
- Content role tags: ["literature_gap", "method_procedure", "data_description", "estimation_design", "mechanism_explanation"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: research_gap
- Evidence role tags: ["abstract_summary", "research_gap", "method_design", "data_source", "data_variable_definition"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_abstract", "position_research_gap", "draft_intro", "write_methods", "extract_data_sources"]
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
- Model family: rdd
- Identification family: rdd
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: abstract_purpose
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2018-2023
- Citation span: 2018;2019;2020;2022;2023
- Topic: esg
- Topic tags: ["esg", "air", "pollution", "performance", "environmental"]
- Attachment: I68ST7LF
- Parent attachment: 
- Record ID: 0ee87a4ecc6b-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I68ST7LF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I68ST7LF/罗雨柯 et al. 2025 - 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现.pdf

````text
Title: 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?
Channel: body
Page: 15
Section role: abstract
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
Content role: literature_gap
Evidence role: abstract_summary
Agent use: draft_abstract
Model family: rdd
Identification family: rdd
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: list_like
Citation support type: citation_cluster
Section path: Abstract

第二，企业应采取策略应对空气污染加剧带来的企业成本压力和高管短视。在应对成本压力方面，企业可对应建立 ESG 成本效益评估团队，对外部环境风险造成的各项成本以及 ESG 战略实施的长期收益进行详细核算和评估，制定分阶段 ESG 实施计划，合理安排投资进度。同时，可积极拓展绿色金融渠道，引入社会责任投资，探索政府补贴、绿色债券发行、与环保基金合作、供应链金融等多元化融资渠道。此外，企业可以通过购买环境污染责任保险，建立风险预警机制来进行风险管理。而针对高管短视行为，企业需为管理者提供更全面健康管理服务，加强工作环境中的空气污染防护措施；同时，还应建立 ESG 决策支持系统，开展 ESG 培训和教育活动，提高管理者可持续发展意识和决策能力。此外，企业可建立与 ESG 表现挂钩的激励机制，加强内部监督和审计，确保 ESG 战略有效实施，接受社会监督。

第三，政府应采取多种措施鼓励和支持企业提升 ESG 表现。首先，政府应实施多元化的经济激励措施。一方面，为 ESG 表现突出的企业提供税收减免和资金补贴，覆盖环保技术研发、员工福利改善、社区建设等多维度的 ESG 活动。另一方面，在金融市场中出台鼓励性政策，支持金融机构扩大 ESG 投资，对相关项目提供专项信贷支持，并建立表彰机制，促进 ESG 投资的发展。其次，政府应强化对企业 ESG 责任的监管。通过完善企业在环境、社会责任和公司治理方面的监管框架，制定相关法规和指引，明确企业在 ESG 领域的责任和标准，规范企业 ESG 行为。在此基础上，健全企业 ESG 信息披露制度，建立公开平台向公众发布相关信
````

### 13. 气候变化和金融稳定：一个理论分析框架

- Channel: body
- Page: 19
- Distance: strict_cache_score:1.138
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

### 14. 绿色金融创新、金融资源配置与企业污染减排

- Channel: body
- Page: 2
- Distance: strict_cache_score:1.138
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

### 15. 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据

- Channel: body
- Page: 5
- Distance: strict_cache_score:1.138
- Section role: model
- Section role primary: data
- Section role secondary: model
- Section role tags: ["data", "model", "estimation", "results"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "method_procedure", "measurement_design", "data_description"]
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
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "fixed_effect", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: data_source
- Citation year range: 2009-2023
- Citation span: 2009;2013;2017;2020;2023
- Topic: esg
- Topic tags: ["esg", "排放", "交易", "carbon", "sustainable"]
- Attachment: 4MWGZJ4S
- Parent attachment: 
- Record ID: 20a843308db9-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4MWGZJ4S/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4MWGZJ4S/温慧愉 et al. 2024 - 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据.pdf

Inline formula LaTeX preview:

````latex
$ESG\_score_{i,t}$; $DID_{i,t-1}$; $Treated_{i} \times Post_{c,t}$; $Treated_{i}$; $0^{2}$; $Post_{c,t}$; $\beta_{1}$; $\delta_{i}$; $\delta_{t}$
````

````text
Title: 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据
Channel: body
Page: 5
Section role: model
Section role primary: data
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: hypothesis_development
Evidence role: model_specification
Agent use: design_regression_model
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: mechanism_contribution
Quality risk: mechanical_rewrite_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: data_source
Context role: formula_regression_model_context
Table context role: table_data_description_context
Formula context role: formula_regression_model_context
Empirical context role: data_description
Section path: 碳市场激励下的企业 ESG 表现 ——来自中国碳排放权交易试点的经验证据 > （二）双重差分模型构建与指标选取

## 三、研究设计

## (一) 样本选取和数据来源

本研究基于中国碳排放权交易试点逐步设立的准自然实验，识别碳排放权交易机制对上市公司ESG表现的影响。中国自2013年开始先后在八个省市建立碳交易所开展试点交易，考虑到碳排放权交易试点省市不是随机选择的 $^{1}$ ，本文在主要回归结果中使用限定在碳排放权试点所在省市的上市公司范围内进行匹配的样本，以缓解位于试点省市和非试点省市企业的 ESG 表现由于难以观测的固有差异导致的估计偏误。基于以上分析，本文选取中国 2009—2020 年位于试点省市的上市公司年度面板数据作为主要研究样本 $^{1}$ 。

被纳入碳排放权交易试点管控的企业名单根据各试点省市发展改革委或生态环境局公布的碳排放配额管理名单手工整理得到。上市公司的 ESG 评级来自 Wind
````

### 16. 企业数字化转型与绿色协同创新行为

- Channel: body
- Page: 2
- Distance: strict_cache_score:1.138
- Section role: other
- Section role primary: other
- Section role secondary: theory
- Section role tags: ["other", "theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.471
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.431
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.431
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.189
- Document structure tags: ["case_study", "data", "mechanism", "abstract", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.818
- Document genre tags: ["research_article", "review_article"]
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
- Content role tags: ["research_question", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_motivation", "research_gap"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_theory_assumptions", "draft_intro"]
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
- Identification family: qualitative_case
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "non_academic_expression_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2011-2023
- Citation span: 2011;2013;2016;2018;2019;2020;2021;2022;2023
- Topic: 创新
- Topic tags: ["创新", "绿色", "协同", "green", "innovation"]
- Attachment: 23TTTP5C
- Parent attachment: 
- Record ID: 21baa0e33bb6-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/23TTTP5C/rag_pack
- Zotero file: /Users/klause/Zotero/storage/23TTTP5C/杨志红 et al. 2024 - 企业数字化转型与绿色协同创新行为.pdf

````text
Title: 企业数字化转型与绿色协同创新行为
Channel: body
Page: 2
Section role: other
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
Evidence role: theory_framing
Agent use: build_theory
Model family: optimization
Identification family: qualitative_case
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 企业数字化转型与绿色协同创新行为* > (三)企业数字化转型对协同创新的影响研究

产业组织和产业结构视角的研究表明，企业数字化转型降低了交易成本，通过促进企业开展产学研合作，提高绿色技术创新水平(郭丰等，2023)；还有学者基于具体案例，探讨了企业数字化转型引发的分工演化，如数字平台、智能集群生态等新产业组织特征的出现与演化对绿色创新的影响过程与机理(曹裕等，2023；解学梅、韩宇航，2022)。企业数字化转型还将产生溢出效应，通过供应链的知识溢出推动产业结构升级，激发数字技术与绿色技术融合创新，形成新模式新业态(史丹，2022)。

宏观视角的文献主要关注技术创新的路径依赖与路径改变。从路径依赖理论出发，认为受既有资金和技术路径依赖的影响，企业数字化转型的动机较弱，更倾向于沿用已有的技术和生产方式，或者搭便车获得其他企业数字化转型的正外部性(Acemoglu et al., 2016)。在这一行为的导向下，产业数字化也将保持在较低水平。相应地，通过企业数字化转型创造的绿色创新增量也较小。也有文献从数字技术和数据要素与经济增长质量的关联出发，把绿色技术创新视为数字经济推动高质量发展的关键机制之一(Ma & Zhu, 2022)，即数字技术的创造性破坏力量引发了绿色偏向型技术进步，这会改变企业的创新路径依赖，使创新向绿色转型。

## (二)合作创新、协同创新与绿色创新的关系研究

由于现有研究并未严格区分协同创新与合作创新、合作研发、研发联盟等概念的差异,本文也梳理了关于合作创新与绿色创新关系的文献。

## 1. 合作创新与绿色创新的关系研究

部
````

### 17. ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应

- Channel: body
- Page: 1
- Distance: strict_cache_score:1.138
- Section role: other
- Section role primary: other
- Section role secondary: intro
- Section role tags: ["other", "intro", "related_work", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.427
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.428
- Document family tertiary: theory
- Document family quaternary: case_study
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.428
- Paper shape tertiary: theory
- Paper shape quaternary: case_study
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.135
- Document structure tags: ["data", "mechanism", "abstract", "case_study", "estimation"]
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
- Model family: mediation
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1970-2060
- Citation span: 1970;1978;1984;2004;2006;2007;2009;2010;2011;2012;2013;2015
- Topic: esg
- Topic tags: ["esg", "流动性", "创造", "投资", "studies"]
- Attachment: FPA4NIXK
- Parent attachment: 
- Record ID: 28e93c6eaf6a-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FPA4NIXK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FPA4NIXK/宋科 et al. 2022 - ESG投资能够促进银行创造流动性吗——兼论经济政策不确定性的调节效应.pdf

````text
Title: ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应
Channel: body
Page: 1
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
Content role: citation_anchor
Evidence role: research_motivation
Agent use: draft_intro
Model family: mediation
Identification family: panel
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: ——兼论经济政策不确定性的调节效应

# ESG 投资能够促进银行创造流动性吗？

# ——兼论经济政策不确定性的调节效应

宋科徐蕾李振王芳

(中国人民大学财政金融学院, 北京 100872; 复旦大学大数据学院, 上海 200433)

摘 要: 当前在我国致力于实现 “碳达峰、碳中和” 目标的大背景下, 银行能否通过 ESG 投资促进流动性创造, 进而推动高质量发展具有重大战略意义。本文利用 2009 年第一季度至 2020 年第二季度中国 36 家上市银行的面板数据, 实证分析 ESG 投资对银行流动性创造的影响, 并将其置于经济政策不确定性条件下予以讨论。研究发现: 第一, ESG 投资整体上促进流动性创造, 表现为对资产端和负债端流动性创造的促进作用, 以及对表外流动性创造的抑制作用。从 ESG 投资结构看, 环境保护投资和社会责任投资均抑制流动性创造, 而公司治理投资则促进流动性创造。异质性分析表明, 地方性银行和资本短缺银行的 ESG 投资对流动性创造具有更强的促进作用。第二, 中介机制分析发现, ESG 投资主要通过 “盈利” 和 “风险” 渠道促进流动性创造。第三, 在经济政策不确定性上升时期, ESG 投资对流动性创造的促进作用更加显著。从 ESG 投资分项看, 经济政策不确定性会增强环境保护投资和社会责任投资对流动性创造的抑制作用, 以及公司治理投资对流动性创造的促进作用。本文结论为充分发挥 ESG 投资作用并以此推动高质量发展提供了政策启示。

关键词: ESG 投资; 银行流动性创造 “风险” 渠道 “盈利”
````

### 18. 共同机构持股与企业ESG表现

- Channel: body
- Page: 1
- Distance: strict_cache_score:1.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.393
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.37
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.37
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.327
- Document structure tags: ["data", "related_work", "abstract", "estimation", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.529
- Document genre tags: ["research_article", "commentary", "tutorial", "review_article"]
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
- Content role tags: ["abstract_digest", "agenda_setting", "literature_gap", "theory_argument", "method_procedure"]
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
- Identification family: none
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2007-2060
- Citation span: 2007;2011;2013;2015;2016;2018;2019;2020;2021;2022;2023;2030
- Topic: esg
- Topic tags: ["esg", "共同", "机构", "企业", "持股"]
- Attachment: CGTBS4B2
- Parent attachment: 
- Record ID: 2be797650601-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CGTBS4B2/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CGTBS4B2/雷 et al. 2023 - 共同机构持股与企业ESG表现.pdf

````text
Title: 共同机构持股与企业ESG表现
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
Variable role: index_component
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 共同机构持股与企业 ESG 表现* > 引言

# 共同机构持股与企业 ESG 表现*

雷 雷 张大永 姬 强

内容提要: 企业的环境、社会与公司治理(ESG)表现正在成为全球主流投资策略, 然而其背后的投资机理尚未形成共识。本文将企业 ESG 投入引入生产决策模型, 从共同机构持股的微观视角提出可能存在企业协同治理和合谋舞弊两种对立的机制, 利用 2007—2019 年中国 A 股 2371 家上市企业的数据对上述机制进行了验证。结果表明, 共同机构持股会显著降低企业的 ESG 表现, 从而支持合谋舞弊的观点, 其背后的原因是共同机构持股会提升企业市场垄断地位, 减弱企业 ESG 投入的内生动力和压力。研究还发现, 共同机构持股对企业 ESG 的负向影响主要由主动型机构投资者中的基金驱动, 而长期机构投资者对企业 ESG 表现无显著影响。最后, 共同机构持股对 ESG 表现的负面效应主要通过环境、公司治理以及产品三个维度呈现。本文不仅为 ESG 投资提供了一个理论框架, 也同时在反垄断与资本市场如何助力企业可持续发展方面具有重要的政策参考意义。

关键词: 共同机构持股 ESG 企业社会责任 协同治理 反垄断

## 一、引言

气候变化及环境问题对全球经济、社会的影响日益显著，受到各国政府的广泛关注。中国政府在2020年9月的联合国大会上提出了力争在2030年前实现碳达峰，在2060年前实现碳中和的“双碳”目标，这是我国为推动经济结构转型、实现可持续发展的重大战略决策。2021年9月，《中共中央、国务院关于完整准确全面贯彻新发展理念做好碳达峰碳中和工作的意见》提出，要积极发展绿色金融、有序推进绿色低碳金融产品和服
````

### 19. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 1
- Distance: strict_cache_score:1.138
- Section role: intro
- Section role primary: abstract
- Section role secondary: intro
- Section role tags: ["abstract", "intro"]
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
- Content role secondary: estimation_design
- Content role tags: ["agenda_setting", "estimation_design", "abstract_digest", "research_question", "literature_gap"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: research_motivation
- Evidence role tags: ["abstract_summary", "research_motivation", "research_gap", "background_context", "estimation_strategy"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: draft_intro
- Agent use tags: ["draft_abstract", "draft_intro", "position_research_gap", "write_methods", "write_identification"]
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
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "claim_citation_mismatch", "citation_not_systematic_risk", "weak_policy_background"]
- Paragraph function: abstract_purpose
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1990-2035
- Citation span: 1990;2013;2018;2020;2021;2024;2035
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-body-00003
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: body
Page: 1
Section role: intro
Section role primary: abstract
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
Evidence role: abstract_summary
Agent use: draft_abstract
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: moderate
Citation support type: citation_cluster
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 引言

气候变化所致健康问题越来越突出, 世界卫生组织于 2021 年发布了《气候变化与健康特别报告》, 提出全球气候变化导致极端天气事件频发, 会直接或间接地对人群健康产生广泛而复杂的影响. 气候变化可通过增加疾病风险等多种复杂路径对人群健康产生不利影响, 甚至导致急性伤害或过早死亡. 据估计, 我国在 1990 年到 2020 年期间, 与高温 (气候风险的主要表现之一) 相关的死亡率就上升了 4 倍 (Cai et al., 2018), 可见气候风险对居民健康的影响越来越严重. 气候变化给我国带来的严重不利影响正在不断向经济社会系统蔓延渗透, 自 2013 年发布《国家适应气候变化战略》以来, 我国逐步搭建了适应气候变化的政策体系. 《国家适应气候变化战略 2035》指出与高温热浪等极端天气气候事件相关的健康风险持续增加, 并提出了一系列气候变化健康适应专项行动. 《中国应对气候变化的政策与行动》2024 年度报告也提出要 “开展中国气候健康风险及应对措施研究”.
````

### 20. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 2
- Distance: strict_cache_score:1.138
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

## Table evidence

No hits.

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.
