# MinerU Evidence Pack

- Query: 气候风险 气候变化 物理风险 转型风险 急性灾害 慢性风险 保险需求 保险供给 可保性 赔付 承保 风险转移 市场总量 市场结构 组合调整 文献综述 研究缺口
- Generated: 2026-08-21T22:33:26
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 37
- Unique sources: 22
- Unique titles: 22
- Unique journals: 9
- Source diversity: 0.595
- High-authority source share: 1.0
- Year range: 2016-2030
- Recent 5y share: 0.703
- Recent 10y share: 0.946
- Top-5 source share: 0.432
- Channel counts: body=24, formula=4, table=4, reference=3, figure=2
- Document languages: zh=37
- Record languages: zh=37
- Authority tiers: zh_core=37
- Source use roles: zh_style_anchor=37
- Citation support types: citation_cluster=20, literature_stream=5, claim_support=3, frontier_lineage=3, mechanism_support=3, none=3
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70
- Draft gate: DRAFT_BLOCKED
- Required readiness: none
- Allowed use: local paragraph, subsection, or narrow design comparison
- Required next step: run broader field and close-paper searches before drafting major sections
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
- Page: 3
- Distance: strict_cache_score:10.138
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

### 2. 气候转型风险与宏观经济政策调控

- Channel: body
- Page: 2
- Distance: strict_cache_score:8.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references"]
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
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "reference_entry", "citation_context"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "validate_measurement"]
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
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2010-2023
- Citation span: 2010;2011;2012;2013;2014;2015;2016;2017;2019;2021;2023
- Topic: 转型
- Topic tags: ["转型", "政策", "碳税", "carbon", "气候"]
- Attachment: U89N84E5
- Parent attachment: 
- Record ID: 8b0886da05c5-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U89N84E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U89N84E5/陈 et al. 2023 - 气候转型风险与宏观经济政策调控.pdf

````text
Title: 气候转型风险与宏观经济政策调控
Channel: body
Page: 2
Section role: related_work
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
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: optimization
Identification family: simulation
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Section path: 气候转型风险与宏观经济政策调控* > 文献综述

本文余下的安排如下:第二部分围绕宏观经济政策如何支持绿色转型并化解相关转型风险对已有文献进行了梳理;第三部分构建一个包含环境因素、金融摩擦与宏观审慎监管政策的 NK-E-DSGE 模型;第四部分利用中国宏观经济数据和相关文献,对模型参数和变量稳态值进行校准;第五部分模拟了碳税和绿色再贷款对宏观经济和金融稳定的短期和长期影响,分析了棕色资产和绿色资产差异化的宏观审慎监管是否有助于防范和化解气候政策实施引发的转型风险,并对气候政策引发宏观经济波动和转型风险的关键机制进行分析;第六部分从社会福利角度出发,探讨碳税、绿色再贷款和宏观审慎监管的最优政策组合问题;第七部分归纳总结并提出相应的政策建议。

## 二、文献综述

随着气候变化问题在国际社会受到越来越多的关注,关于宏观经济政策如何支持绿色转型的研究受到了广泛的关注(张雪兰和何德旭,2010),特别是通过将环境因素纳入传统的宏观经济理论模型,发展出用于研究宏观环境经济问题的 E-DSGE(Environmental-DSGE)分析框架,涌现出大量关于宏观经济政策气候治理的有效性和最优政策选择的研究。目前文献中应对气候变化的宏观经济政策评估主要集中在财政政策、货币政策和宏观审慎政策三个方面,其中,财政政策和货币政策是主要的气候治理手段,而宏观审慎政策主要服务于气候治理过程中的转型风险管理。

(1)财政政策。从各国的政策实践看,通过碳税或碳排放权交易(碳市场)形成碳定价机制,将碳排放的负外部性反映至碳价,以减少能源使用和碳排放,是
````

### 3. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:6.138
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

### 4. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:6.138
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
- Chinese policy discourse: False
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
- Model family: none
- Identification family: none
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "weak_policy_background"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2019-2024
- Citation span: 2019;2021;2023;2024
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00007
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
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Variable role: index_component
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > (二)气候物理风险与资本市场定价的文献回顾

作为一类系统性风险，气候风险理论上会通过影响企业未来现金流稳定性、破产概率及投资者风险预期，最终体现在股票收益率、债券利差、融资成本等定价指标中（陈国进等，2023）。已有研究表明，发达国家的资本市场对气候转型风险已形成基本定价能力，其基础源于长期的气候政策实践、投资者倡议和企业信息披露探索，并在《巴黎协定》推动下得到显著提升(Pástor et al., 2021; Bolton & Kacperczyk, 2023; Ginglinger & Moreau, 2023; Li et al., 2024)，但对气候物理风险的定价仍不充分，市场往往在极端气候事件发生后才能做出定价反应(Hong et al., 2019; Pankratz et al., 2023; Cepni et al., 2024)。
````

### 5. 气候转型风险与宏观经济政策调控

- Channel: body
- Page: 2
- Distance: strict_cache_score:6.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references"]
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
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "reference_entry", "citation_context"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "write_heterogeneity"]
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
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2018-2021
- Citation span: 2018;2021
- Topic: 转型
- Topic tags: ["转型", "政策", "碳税", "carbon", "气候"]
- Attachment: U89N84E5
- Parent attachment: 
- Record ID: 8b0886da05c5-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U89N84E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U89N84E5/陈 et al. 2023 - 气候转型风险与宏观经济政策调控.pdf

````text
Title: 气候转型风险与宏观经济政策调控
Channel: body
Page: 2
Section role: related_work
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
Evidence role: literature_synthesis
Agent use: write_literature_review
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Section path: 气候转型风险与宏观经济政策调控* > 文献综述

目前应对气候转型风险主要依靠加强宏观审慎监管，激励金融机构降低气候风险敞口，实现低碳转型。具体的措施包括：将气候风险纳入金融监管体系，考虑“棕色惩罚”和“绿色支持”因素；根据绿色能源项目的贷款量实施差别准备金率；增加高碳资产的资产减值准备；将环境因素纳入金融机构内部治理框架等。Punzi(2018)在E-DSGE模型中以借贷约束形式引入金融摩擦，研究发现环境管制政策可能会增加金融系统的风险。Carattini et al.(2021)以银行道德风险问题引入金融摩擦，发现未预期的碳税政策会使棕色资产价格大幅下跌，对银行净资产造成较大冲击，存在转型风险。同时，他们的研究表明对银行资产配置的宏观审慎监管能够有效缓解碳税政策带来的转型风险。王博和徐飘洋(2021)构建了包含异质性企业、双重金融摩擦和“双支柱”政策的DSGE模型来探究碳税和碳交易这两种碳定价政策对中国宏观经济的长短期影响和作用机制。类似地，Diluiso et al.(2021)也将E-DSGE模型、金融摩擦和宏观审慎监管相结合探讨气候转型风险问题。然而，与Carattini et al.(2021)不同的是，Diluiso et al.(2021)的研究却表明即便是实施强力的气候政策，所带来的转型风险也十分有限。
````

### 6. 官方环保表态能否提升碳信息披露企业股价？——来自“双碳”目标提出的证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.138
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

### 7. 碳减排成本代际均等化：理论与证据

- Channel: body
- Page: 2
- Distance: strict_cache_score:4.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: review
- Research paradigm confidence: 0.534
- Document family: theory
- Document family primary: theory
- Document family secondary: conceptual
- Document family confidence: 0.574
- Document family tertiary: review
- Document family quaternary: methodology
- Document family quinary: empirical
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: conceptual
- Paper shape confidence: 0.574
- Paper shape tertiary: review
- Paper shape quaternary: methodology
- Paper shape quinary: empirical
- Document structure: model
- Document structure primary: model
- Document structure secondary: derivation
- Document structure confidence: 0.278
- Document structure tags: ["model", "derivation", "theory", "abstract", "related_work"]
- Document genre: theory_article
- Document genre primary: theory_article
- Document genre secondary: policy_report
- Document genre confidence: 0.529
- Document genre tags: ["theory_article", "policy_report", "research_article", "review_article"]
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
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "audit_novelty"]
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
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2009-2022
- Citation span: 2009;2015;2016;2019;2021;2022
- Topic: 减排
- Topic tags: ["减排", "carbon", "代际", "circ", "效用"]
- Attachment: ETRCXIFP
- Parent attachment: 
- Record ID: 1bb8e1b280da-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/ETRCXIFP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/ETRCXIFP/郑新业 et al. 2023 - 碳减排成本代际均等化：理论与证据.pdf

````text
Title: 碳减排成本代际均等化：理论与证据
Channel: body
Page: 2
Section role: related_work
Document structure: model
Document genre: theory_article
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
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 碳减排成本代际均等化: 理论与证据* > 文献综述

气候影响和损害成本以及技术进步也是气候变化经济模型中十分关键的参数。IAMs 同时纳入了气候系统和经济系统两大系统，并利用模型工具对碳循环、水循环等复杂地球系统模式进行描述和刻画。其中对气候模块的设定与估计直接决定了研究中所采用的的温升目标，这使得估计结果存在极大的气候敏感性。而气候影响和损害成本的不确定性主要来自气候敏感性，这就进一步涉及到对气候政策目标的设定。例如，究竟是 3.5℃—4℃ 更合理（Nordhaus,2019），还是《巴黎协定》中的 1.5℃—2℃ 更为合理。之前大多研究均基于气候敏感性的细尾分布进行分析，而 Weitzman(2009) 认为细尾分布会低估气候灾难的可能性和损害程度，并认为人类社会在当前决策时应当依据预防原则，将当前的减排投资视作为减缓未来气候灾难所支付的保险。近年来，部分学者提出温度上升对经济的影响是非线性的（Burke et al.,2015），越多越来的学者在研究中纳入更为现实的损害函数，并将气候和社会临界点考虑到 IAMs 中（Carleton & Hsiang,2016; Ciscar et al.,2019; Diet et al.,2021）。虽然对损害函数进行新的考虑可能会使 IAMs 更合理，但这些研究并没有解决模型中结果的敏感性（Stern & Stiglitz,2022）。除此之外，传统 IAMs 中的另一个问题在于未充分考虑技术进步，忽略了能耗降低可能带来的协同收益或双重红利，忽视了学习效应和技术扩散效应等问题，未考虑监管激励和碳价格等对技术进步的影响。因此，技术进步虽对气候变化至关重要，但对其进行准确的刻画却十分困难。
````

### 8. 绿色优先战略下的增长路径探索与治理实践

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references"]
- Research paradigm: application
- Research paradigm primary: application
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.214
- Document family: theory
- Document family primary: theory
- Document family secondary: application
- Document family confidence: 0.253
- Document family tertiary: review
- Document family quaternary: methodology
- Document family quinary: empirical
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: application
- Paper shape confidence: 0.253
- Paper shape tertiary: review
- Paper shape quaternary: methodology
- Paper shape quinary: empirical
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.286
- Document structure tags: ["model", "abstract", "related_work", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.273
- Document genre tags: ["research_article", "theory_article", "tutorial", "review_article"]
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
- Model family: optimization
- Identification family: simulation
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1970-2018
- Citation span: 1970;1972;1974;1977;1979;1991;1992;1996;1998;2002;2007;2012
- Topic: china
- Topic tags: ["china", "绿色", "green", "transformation", "growth"]
- Attachment: DCRWA4PD
- Parent attachment: 
- Record ID: 3e3be86d9370-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DCRWA4PD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DCRWA4PD/中国经济增长前沿课题组 et al. 2022 - 绿色优先战略下的增长路径探索与治理实践.pdf

````text
Title: 绿色优先战略下的增长路径探索与治理实践
Channel: body
Page: 3
Section role: related_work
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: optimization
Identification family: simulation
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 绿色优先战略下的增长路径探索与治理实践* > 文献综述

基于此，本文在吸收前人研究基础上，基于最新数据对中国绿色转型的总量路径进行了研究，并在结构化视角下讨论了化石能源向清洁能源转型、高碳产业向低碳或零碳产业转型所带来的第二增长曲线的开启前景，回答了中国这样的后发国家如何在绿色发展战略下实现经济持续增长，降低绿色转型摩擦成本。本文结构安排如下：第一部分为引言；第二部分为文献综述，系统回顾了绿色增长方面国内外经典文献，为后续研究奠定坚实基础；第三部分为中国绿色转型总量路径分析，基于Nordhaus最新版本DICE模型框架，使用最新中国数据模拟了在双碳3060指引下中国经济增长和碳排放的路径，得出了总量框架下无法实现绿色优先和增长根本的双重任务；第四部分为结构视角下绿色增长理论分析，在加入能源转型及产业转型的两部门模型中分析了绿色增长前景，能源绿色转型和产业低碳转型弥补了绿色转型阻滞成本，实现了绿色优先和增长根本的双重目标；第五部分以中国的治理实践诠释中国绿色转型机制，并提出相应政策建议。

## 二、文献综述

经济增长离不开能源投入。从人类发展历程看，能源演变形态与经济发展阶段特征息息相关，工业革命前由于经济发展缓慢，经济增长对能源的摄入要求较低，通过自然可再生资源系统便可满足经济社会所需。工业革命后大规模不可再生化石能源使用不仅使人类社会主导能源形态发生重大变化，也客观上主导了经济增长大幅跃迁和社会福利巨幅增进。但由于化石能源可耗竭特征，工业革命后近两百年的能源高强度投入便可能转化为能源约束，罗马俱乐部早在1970年代就提出“增长的极限”预测（Meadows et a
````

### 9. 绿色优先战略下的增长路径探索与治理实践

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references"]
- Research paradigm: application
- Research paradigm primary: application
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.214
- Document family: theory
- Document family primary: theory
- Document family secondary: application
- Document family confidence: 0.253
- Document family tertiary: review
- Document family quaternary: methodology
- Document family quinary: empirical
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: application
- Paper shape confidence: 0.253
- Paper shape tertiary: review
- Paper shape quaternary: methodology
- Paper shape quinary: empirical
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.286
- Document structure tags: ["model", "abstract", "related_work", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.273
- Document genre tags: ["research_article", "theory_article", "tutorial", "review_article"]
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
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "reference_entry", "citation_context"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "write_heterogeneity"]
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
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2013-2021
- Citation span: 2013;2014;2015;2018;2019;2021
- Topic: china
- Topic tags: ["china", "绿色", "green", "transformation", "growth"]
- Attachment: DCRWA4PD
- Parent attachment: 
- Record ID: 3e3be86d9370-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DCRWA4PD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DCRWA4PD/中国经济增长前沿课题组 et al. 2022 - 绿色优先战略下的增长路径探索与治理实践.pdf

````text
Title: 绿色优先战略下的增长路径探索与治理实践
Channel: body
Page: 3
Section role: related_work
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: game_theory
Identification family: simulation
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Section path: 绿色优先战略下的增长路径探索与治理实践* > 文献综述

Nordhaus 等发展的 DICE 模型仅仅是基于新古典增长理论并嵌入气候变化模块的一般均衡模型，其在应对气候变化不确定性建模方面具有较大的局限(Pindyck,2013)。为此，很多学者从多个角度对此进行完善，以更好地捕捉气候变化不确定性因素对经济增长和社会福利的“厚尾”影响。Crost & Traeger(2014) 和 Jensen & Traeger(2014) 主要考虑了经济增长和损害函数的不确定性，而对于气温变化的随机性没有涉及。Ackerman et al.(2013) 引入气候敏感性参数的不确定性，表明风险厌恶系数对经济增长和社会福利的影响小于跨期替代弹性系数。Dietz & Stern(2015) 突出技术进步内生化、损害函数凸性以及气候变化的复杂性，结果显示，在考虑上述不确定性下模拟得出气候变化对经济增长的负反馈影响比标准 DICE 模型要大。Ploeg & Zeeuw(2018) 将灾害冲击引入新古典增长框架得出气候灾害不确定性对经济临界点(tipping point) 预测具有重要的作用。Cai & Lontzek(2019) 将气候变化过程作为随机过程纳入模型，最大限度地估算气候变化不确定性对经济增长的异质性影响，发现不确定性越大对经济增长的潜在影响就越大。Bremer & Ploeg(2021) 使用扰动法发现气候敏感性和损害函数的分布、偏度和动态等因素都会对气候变化不确定性产生干扰，从而对经济增长和社会福利产生异质性影响。
````

### 10. 理性预期与能源投资——基于中国碳减排承诺的自然实验

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.138
- Section role: theory
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.304
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.382
- Document family tertiary: review
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.382
- Paper shape tertiary: review
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.141
- Document structure tags: ["model", "abstract", "experiment", "results", "related_work"]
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
- Chinese policy discourse: False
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
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "build_theory"]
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
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1961-2030
- Citation span: 1961;1967;1973;2006;2007;2008;2011;2012;2013;2014;2015;2016
- Topic: its
- Topic tags: ["its", "emission", "china", "carbon", "排放"]
- Attachment: PI9ZFE7T
- Parent attachment: 
- Record ID: 46739d63515b-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PI9ZFE7T/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PI9ZFE7T/谢里 et al. 2020 - 理性预期与能源投资——基于中国碳减排承诺的自然实验.pdf

````text
Title: 理性预期与能源投资——基于中国碳减排承诺的自然实验
Channel: body
Page: 3
Section role: theory
Section role primary: related_work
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
Evidence role: literature_synthesis
Agent use: write_literature_review
Identification family: observational
Contribution role: research_gap_boundary
Quality risk: mature_topic_relabeling_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 理性预期与能源投资 ——基于中国碳减排承诺的自然实验 > 理论模型与假说

## 二、文献综述

理性预期对主体的决策和行为影响最早可追溯到研究市场供需双方的行为策略。市场主体会从特定环境和所处文化背景中获取公共信息，形成主观的预期信念，推测其所选择某项行为策略如何影响其他参与方的行为策略，据此计算未来可获取的收益，以做出最有利的行为决策(Aumann and Dreze,2008)。Muth(1961)考察了农业生产者和消费者依据他们对农产品价格变化的理性预期，调整农产品的供需行为。Lucas(1967)探讨了完全竞争市场上厂商依据已有的和预期的产品价格信息初步确定当期的投资决策，再分析初步投资决策对下一期市场供需和价格的影响，进而做出当期最优投资决策。俞乔和刘家鹏(2013)认为国际金融危机时期，少数投资者能理性预期到政府会在市场波动剧烈时采取“救市”策略，而提前做出逆势投资的决策。田国强等(2016)认为存款保险制度有利于稳定存款者对其持有银行资产未来收益率的理性预期，从而可减少银行挤兑发生的概率和次数。Hodge(2017)分析了潜在竞争者在进入垄断市场之前，会收集的市场信息和评估其进入后对市场供需的影响，再做出是否入市的决策。虽然理性预期理论起源于微观领域，但也广泛应用于货币政策、通货膨胀与失业等宏观经济领域（庄子罐等，2012；Hodge,2017）。如Lucas(1973)将公众的理性预期引入到“传统的菲利普斯曲线”之中，提出了“附加预期的菲利普斯曲线”。进而，当政府宣布在未来某时期将要实施紧缩型货币政策时，不仅全社会的产
````

### 11. 气候金融风险的冲击影响、风险感知与政策应对

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.088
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
- Chinese policy discourse: False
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
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "audit_variable_roles"]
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
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: climate
- Topic tags: ["climate", "financial", "气候", "金融风险", "risks"]
- Attachment: Z5NMD3SH
- Parent attachment: 
- Record ID: ddb134a04a70-body-00005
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
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Variable role: measurement_variable
Contribution role: research_gap_boundary
Paragraph function: literature_positioning
Logic progression: moderate
Section path: 气候金融风险的冲击影响、风险感知与政策应对 > 文献综述

首先,遵循该领域的研究惯例,本文以边际预期损失 MES(Marginal Expected Shortfall)作为金融风险的代理变量,全面考察气候风险对金融风险的冲击影响。具体而言,将分别依据下式对气候风险的作用力度与影响方向展开深入分析:
````

### 12. 机构投资者驱动企业绿色治理：监督效应与内在机理

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: other
- Section role secondary: related_work
- Section role tags: ["other", "related_work", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.357
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.369
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.369
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.261
- Document structure tags: ["data", "abstract", "robustness", "theory", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.571
- Document genre tags: ["research_article", "theory_article", "commentary", "review_article"]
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
- Model family: optimization
- Identification family: observational
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1999-2023
- Citation span: 1999;2007;2009;2011;2013;2016;2017;2018;2019;2020;2021;2022
- Topic: green
- Topic tags: ["green", "governance", "绿色", "investors", "institutional"]
- Attachment: FUZR5C5A
- Parent attachment: 
- Record ID: 0de19ce94732-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FUZR5C5A/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FUZR5C5A/张云 et al. 2024 - 机构投资者驱动企业绿色治理：监督效应与内在机理.pdf

````text
Title: 机构投资者驱动企业绿色治理：监督效应与内在机理
Channel: body
Page: 2
Section role: related_work
Section role primary: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理世界
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: optimization
Identification family: observational
Variable role: measurement_variable
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 机构投资者驱动企业绿色治理：监督效应与内在机理* > 文献综述

进一步地，机构投资者凭借专业投资能力和持股地位，采用股东大会投票权、退出威胁和幕后沟通等多种监督方式，有能力成为企业绿色治理的重要市场驱动力量。个人投资者获取企业绿色行为决策的信息成本相对较高，较难积极参与绿色治理。相比而言，机构投资者拥有专业的绿色信息收集和分析能力，可以通过日常的实地调研等途径获得企业绿色经营信息，采用私下沟通等方式介入企业绿色治理。事实上，相较于其他公开形式，机构投资者与管理层私下沟通方式具有监督治理的便捷性、有效性和低治理成本效应(麦卡赫里等，2016)，更大程度上迫使决策者权衡接受积极主义股东的建议(莱维特，2019)。沟通过程中，机构投资者为缓解绿色代理冲突，可能围绕提升治理费用的利用效率、加大绿色研发投入、减少污染排放等与企业管理层进行反复的沟通交流，影响企业绿色经营决策和绿色治理绩效。因此，绿色关注、绿色声誉和退出威胁等都可能会为机构投资者带来更好的绿色治理沟通效果。

本文借鉴莱维特(2019)的股东积极主义模型,结合我国大多数上市公司股权集中的现状,构建机构投资者沟通介入控股股东绿色经营决策的理论模型,探讨机构投资者幕后沟通的绿色治理效应及其内在机理。模型推导证实,较低沟通成本下的绿色价值创造和社会效用收益促使机构投资者积极介入控股股东绿色经营决策。机构投资者提升公司绿色治理绩
````

### 13. 机构投资者驱动企业绿色治理：监督效应与内在机理

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: other
- Section role secondary: related_work
- Section role tags: ["other", "related_work", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.357
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.369
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.369
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.261
- Document structure tags: ["data", "abstract", "robustness", "theory", "results"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.571
- Document genre tags: ["research_article", "theory_article", "commentary", "review_article"]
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
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "reference_entry", "citation_context"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "audit_novelty"]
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
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 2015-2019
- Citation span: 2015;2017;2019
- Topic: green
- Topic tags: ["green", "governance", "绿色", "investors", "institutional"]
- Attachment: FUZR5C5A
- Parent attachment: 
- Record ID: 0de19ce94732-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FUZR5C5A/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FUZR5C5A/张云 et al. 2024 - 机构投资者驱动企业绿色治理：监督效应与内在机理.pdf

````text
Title: 机构投资者驱动企业绿色治理：监督效应与内在机理
Channel: body
Page: 2
Section role: related_work
Section role primary: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理世界
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Contribution role: research_gap_boundary
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: claim_support
Section path: 机构投资者驱动企业绿色治理：监督效应与内在机理* > 文献综述

近期研究还发现,机构投资者存在对公司环境效益等绿色要素的关注(黎文靖、路晓燕,2015;雷波尔多等,2017),并将对环境效益和社会绩效的关注随跨国投资辐射至其他国家(戴克等,2019)。进一步地,学者们
````

### 14. ESG信息披露与ESG评级分歧：众口一词还是莫衷一是?——兼论中国ESG的制度规范

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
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

### 15. ESG信息披露与ESG评级分歧：众口一词还是莫衷一是?——兼论中国ESG的制度规范

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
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
- Chinese policy discourse: False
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
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "audit_variable_roles"]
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
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: claim_support
- Citation year range: 2022-2023
- Citation span: 2022;2023
- Topic: esg
- Topic tags: ["esg", "rating", "information", "disclosure", "评级"]
- Attachment: 4QYBKEKU
- Parent attachment: 
- Record ID: 0e52da46120c-body-00005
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
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Variable role: measurement_variable
Contribution role: research_gap_boundary
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: claim_support
Section path: ESG 信息披露与 ESG 评级分歧：众口一词还是莫衷一是？ > （一）文献综述

然而，上述研究普遍使用单一 ESG 评级结果作为上市公司 ESG 表现的代理变量，忽略了评级机构之间存在的意见分歧。例如，朱康和唐勇（2022）和陈若鸿等（2022）分别使用华证和商道融绿 ESG 评级作为上市公司 ESG 表现的代理变量，研究 ESG 表现与公司债务融资成本之间的关系，却得出了相反的结果。因此，使用单一评级机构结果衡量上市公司 ESG 表现会得出有偏的结论，而 ESG 评级分歧及其成因是值得深入探讨的问题。Christensen 等（2022）使用美国评级机构的结果研究了 ESG 评级之间的差异，然而由于中国资本市场的特殊性和其在全球的重要性，不仅涌现出诸多国内 ESG 评级机构，而且主流的国际评级机构也将我国 A 股上市公司纳入评级。不同评级机构之间存在文化、地理和制度距离以及信息成本的差异（Li 等，2023），因而更易产生意见分歧。随着投资者在 ESG 评级上的支出逐年上升，如何甄别“有道德”的企业具有理论和现实的双重意义。因此，本文立足中国资本市场的特殊性和重要性，从上市公司信息披露的视角入手，研究 ESG 评级分歧产生的原因。
````

### 16. 官方环保表态能否提升碳信息披露企业股价？——来自“双碳”目标提出的证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:2.138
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
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: mechanism_support
- Citation year range: 2016-2019
- Citation span: 2016;2019
- Topic: 披露
- Topic tags: ["披露", "信息", "企业", "双碳", "social"]
- Attachment: HBSF8Z3S
- Parent attachment: 
- Record ID: 0ea473f734a9-body-00007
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
Contribution role: research_gap_boundary
Quality risk: mechanical_rewrite_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: mechanism_support
Section path: 官方环保表态能否 提升碳信息披露企业股价？ > 文献综述与研究假说

第三,市场关注渠道。在“双碳”目标提出后,市场会主动选择符合这一政策导向的企业,而回避那些与政策“大势”相悖的企业。同时,市场在找寻相关“概念股”“热点股”时,有过碳信息披露的企业更容易被投资者及分析师搜寻并关注,因而更可能成为合意的标的物。李慧云等(2016)分析了媒体关注、上市公司的碳信息披露与企业价值三者间的关系,发现媒体关注在碳信息披露与企业价值的关系中具有显著的中介作用。宋晓华等(2019)基于公共压力视角,探讨了碳信息披露对企业价值的影响,发现从长期市场价值来看,碳信息披露对企业价值具有正向促进作用。此外,企业面临的媒体关注度越高,这一价值效应就越明显。我们可称其为“市场关注度渠道”,对应于本文的假说3:
````

### 17. 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "assumptions"]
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
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "write_model"]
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
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1984-2024
- Citation span: 1984;1991;1993;2004;2005;2011;2012;2013;2014;2015;2016;2018
- Topic: esg
- Topic tags: ["esg", "air", "pollution", "performance", "environmental"]
- Attachment: I68ST7LF
- Parent attachment: 
- Record ID: 0ee87a4ecc6b-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I68ST7LF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I68ST7LF/罗雨柯 et al. 2025 - 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现.pdf

````text
Title: 当仁不让抑或浑水摸鱼：空气污染如何影响企业ESG表现?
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
Variable role: index_component
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 当仁不让抑或浑水摸鱼：空气污染如何影响企业 ESG 表现？* > (一) 文献回顾

## 二、文献回顾与研究假说

## (一) 文献回顾

1. 空气污染的社会经济效应研究。空气污染作为当今头号环境问题，其社会经济效应一直是国内外学术界的研究热点。纵观已有文献，学者们从宏观经济发展到微观个体和企业行为等多个维度，均证实了空气污染对社会经济活动的重要影响。早期研究主要集中于探究环境质量与经济发展之间的相互作用，如 Grossman 和 Krueger（1991）、Panayotou（1993）提出环境库兹涅茨曲线理论（EKC），揭示了环境质量与人均收入间的倒 U 型关系。而后，诸多学者对二者间的关系展开探讨，得出倒 U 型（Hartman 和 Kwon，2005；Shahbaz 等，2013；马丽梅和张晓，2014）、不确定型（Stern，2004）、U 型（Brajer 和 Mead，2011；王敏和黄滢，2015）、倒 N 型关系（Liu 等，2019）等不同结论。还有研究从社会发展的视角出发，发现空气污染存在增加压力源（Shmool 等，2014），加剧收入不平等（Wu 和 Pu，2020）以及放大社会脆弱性（Shen 等，2020）等负面作用。

在微观层面，空气污染对企业生产经营与行为决策的影响也受到学术界高度重视。就企业生产经营而言，现有研究发现空气污染会带来企业生产率损失（Fu等，2021）、人力资本流出（Xue等，2021）、可持续发展受阻（Zhang等，2022）以及股票收益率降低（陈康等，2018）等多方面不利影响。在企业行为决策方面
````

### 18. 气候变化和金融稳定：一个理论分析框架

- Channel: body
- Page: 6
- Distance: strict_cache_score:2.138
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
- Chinese policy discourse: False
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: evidence_synthesis
- Content role tags: ["literature_map", "evidence_synthesis"]
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: survey_taxonomy
- Evidence role tags: ["literature_synthesis", "survey_taxonomy", "review_synthesis", "evidence_synthesis", "novelty_audit"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "synthesize_evidence", "audit_novelty", "audit_contribution"]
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
- Contribution role tags: ["frontier_map", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2011-2022
- Citation span: 2011;2021;2022
- Topic: 配额
- Topic tags: ["配额", "有偿", "金融", "政策", "稳定"]
- Attachment: CXZLESN3
- Parent attachment: 
- Record ID: 17697df130dc-body-00011
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CXZLESN3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CXZLESN3/史永东 et al. 2025 - 气候变化和金融稳定：一个理论分析框架.pdf

````text
Title: 气候变化和金融稳定：一个理论分析框架
Channel: body
Page: 6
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
Content role: literature_map
Evidence role: literature_synthesis
Agent use: write_literature_review
Contribution role: frontier_map
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: literature_stream
Section path: 气候变化和金融稳定:一个理论分析框架* > 经济系统模块

碳配额政策试点始于2011年，共在8个省市开展试点。经过多年探索，2021年6月全国统一碳交易市场正式上线。2022年纳入碳配额管理行业已扩大至电力、建材、钢铁、有色、石化、化工、造纸和民航等行业，纳入门槛排放量为2.6万吨二氧化碳。
````

### 19. 全球化背景下中国碳市场的减排和福利效应

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "other", "model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.279
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.29
- Document family tertiary: review
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.29
- Paper shape tertiary: review
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.159
- Document structure tags: ["model", "abstract", "related_work", "results", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.714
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
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: review_synthesis
- Evidence role tags: ["literature_synthesis", "review_synthesis", "survey_taxonomy", "reference_entry", "citation_context"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "write_model"]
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
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 2020-2020
- Citation span: 2020
- Topic: 排放
- Topic tags: ["排放", "福利", "中国", "欧盟", "实施"]
- Attachment: KARD78LV
- Parent attachment: 
- Record ID: 255d4a10ae50-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KARD78LV/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KARD78LV/段玉婉 et al. 2023 - 全球化背景下中国碳市场的减排和福利效应.pdf

````text
Title: 全球化背景下中国碳市场的减排和福利效应
Channel: body
Page: 2
Section role: related_work
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: claim_support
Section path: 全球化背景下中国碳市场的减排和福利效应* > 文献综述

不同经济体的单位 GDP 的碳排放差异显著。根据 EIA 数据,2020 年全球主要经济体的单位 GDP 碳排放与人均 GDP 间呈现负相关关系,表明发达经济体更倾向于拥有更清洁的生产技术和产业结构。② 其中,中国单位 GDP 碳排放为 0.46 吨/千美元,仅次于俄罗斯。产业结构和能源消费结构在其中起到重要作用。根据 2020 年亚洲开发银行(Asian Development Bank, ADB)提供的多区域投入产出表(multi-regional input-output, MRIO)数据(简称 ADB-MRIO 表),非金属矿物,金属冶炼,化学工业,电力、燃气和水的供应这些高能耗行业的增加值在中国 GDP 中的比重为 10.25%,高于美国(4.90%)和世界平均水平(7.37%)。EIA 数据显示,中国能源消耗中煤炭占比较高,2020 年为 66.38%(按照平均低位发热量),高于世界平均水平(31.01%)。由于单位煤炭带来的碳排放显著高于其他能源,中国单位 GDP 的碳排放较高。这些特征表明国家间在单位产出排放和生产结构方面有显著的异质性。
````

### 20. 民间金融发展与企业金融化

- Channel: body
- Page: 4
- Distance: strict_cache_score:2.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: case_study
- Research paradigm confidence: 0.366
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.385
- Document family tertiary: methodology
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.385
- Paper shape tertiary: methodology
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: data
- Document structure confidence: 0.145
- Document structure tags: ["case_study", "data", "abstract", "implications", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.737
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
- Chinese policy discourse: False
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: literature_gap
- Content role tags: ["literature_map", "literature_gap", "hypothesis_development", "data_description", "empirical_result"]
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: survey_taxonomy
- Evidence role tags: ["literature_synthesis", "survey_taxonomy", "review_synthesis", "research_gap", "theory_framing"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "position_research_gap", "draft_intro", "build_theory"]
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
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "research_content_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2002-2021
- Citation span: 2002;2009;2010;2013;2014;2015;2016;2017;2018;2019;2021
- Topic: 金融
- Topic tags: ["金融", "民间", "finance", "企业", "informal"]
- Attachment: YAV2RAWG
- Parent attachment: 
- Record ID: 29ee9cc09f21-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YAV2RAWG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YAV2RAWG/谭 et al. 2021 - 民间金融发展与企业金融化.pdf

````text
Title: 民间金融发展与企业金融化
Channel: body
Page: 4
Section role: other
Document structure: case_study
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_map
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: moderation
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 民间金融发展与企业金融化 > （一）民间金融发展对实体企业金融化的影响

上市企业是资金相对宽裕企业的典型代表，因此本文结合2010-2018年沪深A股上市公司有关数据，以各省小额贷款公司发展情况衡量当地民间金融发展水平，检验民间金融发展对当地上市企业金融化程度的影响及其作用机制，并找出能够调节这种作用的因素。

本文的边际贡献在于:一是为金融发展与经济增长的关系提供来自民间金融视角的新微观证据。现有研究多数认为民间金融发展有利于经济增长(胡金焱和张博，2013)，然而本文从“脱实向虚”的角度研究发现，民间金融发展存在加剧资金“空转”，不利于经济健康发展的负面影响。二是从出资方的新视角分析民间金融发展可能给企业行为带来的影响。现有相关研究主要关注受资方，认为民间金融发展对企业经营存在正面影响，虽然邓路等(2014)发现民间金融给企业带来更高的成本负担，不利于企业发展，但其也是以企业作为受资方进行分析。本文则从出资方为实体企业角度说明民间金融发展会给企业经营造成不利影响。三是为实体企业金融化现象提供了一种新解释。民间金融提供投资渠道并以高回报吸引实体企业参与民间借贷活动也是导致这些企业过度金融化的原因之一。四是结合企业内外部特征，探讨了调节民间金融不利影响的可行因素，为相关政策制定提供借鉴。

## 二 文献综述与研究假设

## （一）民间金融发展对实体企业金融化的影响

随着全球经济增速放缓，实体企业逐渐表现出明显的金融化特征（Kliman and Williams,2015），非金融企业的实业投资意愿低迷，但对金融资产的投资却快速提升（张成思和张步昙，2016），宏观经济“脱实向虚”问题逐渐突显，同时降低了金融服务于实体经济的效率。已有文献从微观和宏观两个角度对影响实体企业金融化的因素进行探
````

### 21. 跨区域型台风巨灾保险基金设计

- Channel: body
- Page: 1
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: other
- Section role secondary: related_work
- Section role tags: ["other", "related_work", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.365
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.414
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.414
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: estimation
- Document structure primary: estimation
- Document structure secondary: mechanism
- Document structure confidence: 0.219
- Document structure tags: ["estimation", "mechanism", "abstract", "results", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.833
- Document genre tags: ["research_article", "review_article"]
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
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: mechanism_support
- Citation year range: 2014-2016
- Citation span: 2014;2015;2016
- Topic: 巨灾
- Topic tags: ["巨灾", "台风", "保险", "基金", "区域"]
- Attachment: 59X4XXMP
- Parent attachment: 
- Record ID: 2ae6fedb1455-body-00003
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/59X4XXMP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/59X4XXMP/周 et al. 2017 - 跨区域型台风巨灾保险基金设计.pdf

````text
Title: 跨区域型台风巨灾保险基金设计
Channel: body
Page: 1
Section role: related_work
Section role primary: other
Document structure: estimation
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国软科学
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Contribution role: research_gap_boundary
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: mechanism_support
Section path: Design of Cross-regional Typhoon Catastrophe Insurance Fund > 文献综述

2014 年 8 月出台的《国务院关于加快发展现代保险服务业的若干意见》明确提出要建立巨灾保险基金、巨灾再保险等制度，逐步形成财政支持下的多层次巨灾风险分散机制。2016 年 5 月《建立城乡居民住宅地震巨灾保险制度实施方案》的出台，意味着以地震为突破口的巨灾保险制度即将开展实践探索。截至 2015 年底，深圳、宁波等地纷纷出台地方性巨灾保险制度，但其涵盖多种巨灾风险，对台风风险的针对性不足，并且过度依赖地方财政资金，难以在全国范围内进行推广。因此，探寻适合我国国情的台风风险分散模式势在必行。
````

### 22. 重点产业政策推行与资本市场反馈——基于投资者行为的视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.345
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.355
- Document family tertiary: review
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.355
- Paper shape tertiary: review
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.273
- Document structure tags: ["data", "related_work", "theory", "abstract", "mechanism"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "commentary", "review_article"]
- Document language: zh
- Record language: zh
- Publication: 南开管理评论
- Authority tier: zh_core (88)
- Authority scope: zh_core_journal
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
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "write_heterogeneity"]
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
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "policy_slogan_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: mechanism_support
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: 产业政策
- Topic tags: ["产业政策", "industrial", "重点", "policies", "policy"]
- Attachment: MIZ95TCT
- Parent attachment: 
- Record ID: 2ccbd7767d89-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/MIZ95TCT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/MIZ95TCT/熊熊 et al. 2026 - 重点产业政策推行与资本市场反馈——基于投资者行为的视角.pdf

````text
Title: 重点产业政策推行与资本市场反馈——基于投资者行为的视角
Channel: body
Page: 2
Section role: related_work
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 南开管理评论
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Contribution role: research_gap_boundary
Quality risk: sample_only_contribution_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: mechanism_support
Section path: 重点产业政策推行与资本市场反馈 ——基于投资者行为的视角 > 文献综述

基于以上分析，本文以2021年“十四五”规划中重点产业政策发布为研究对象，聚焦产业政策的资本市场反馈机制，选取股票收益率与企业价值分别探究政策发布的短期和长期效应，得出“十四五”规划战略框架下重点产业政策的实施效果，并尝试从投资者行为异质性的视角探讨产业政策产生影响的原因。
````

### 23. 电力市场效率评估与碳市场价格设计——基于电碳市场关联视角下的传导率估计

- Channel: body
- Page: 2
- Distance: strict_cache_score:2.138
- Section role: other
- Section role primary: other
- Section role secondary: related_work
- Section role tags: ["other", "related_work", "references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.37
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.364
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.364
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: estimation
- Document structure primary: estimation
- Document structure secondary: theory
- Document structure confidence: 0.239
- Document structure tags: ["estimation", "theory", "related_work", "model", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.6
- Document genre tags: ["research_article", "commentary", "data_note", "review_article"]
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
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "trace_references", "match_citations", "audit_novelty"]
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
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2010-2018
- Citation span: 2010;2013;2014;2017;2018
- Topic: carbon
- Topic tags: ["carbon", "power", "market", "price", "rate"]
- Attachment: 83223LKW
- Parent attachment: 
- Record ID: 37c03f51455f-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/83223LKW/rag_pack
- Zotero file: /Users/klause/Zotero/storage/83223LKW/李兴 et al. 2022 - 电力市场效率评估与碳市场价格设计——基于电碳市场关联视角下的传导率估计.pdf

````text
Title: 电力市场效率评估与碳市场价格设计——基于电碳市场关联视角下的传导率估计
Channel: body
Page: 2
Section role: other
Document structure: estimation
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
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Section path: ——基于电碳市场关联视角下的传导率估计 > 问题提出

在电、碳市场关联与协调发展方面，国内外对电、碳市场的联动机制研究存在较大差距。国外对电、碳市场之间的关联关系研究较为深入，相关研究包括碳价与电价之间的非线性关联关系、不同竞争结构下发电厂的碳成本约束对电价的动态调整以及碳价对工业与家庭能源强度的影响及其机制等(Kim et al., 2010; Aatola et al., 2013; Ghaith and Epplin, 2017)。Fabra and Reguant(2014)基于结构计量模型对西班牙碳市场与电力市场的关系分析发现，碳市场形成后传统发电技术的经济性逐步降低，既有的技术将被更清洁的技术取代。Ahamada and Kirat(2018)研究了碳排放价格对电价的非线性影响，发现德法两国存在国别差异。Laing et al.(2014)指出，碳减排政策对家庭电费的影响主要取决于三类因素，分别为免费发放配额方式与价格监管体系的关系、电力部门的能源结构和其他政策。随着气候变化与环境污染问题凸显，电力市场与碳市场之间的关系逐渐引起国内学者关注。侯建朝和史丹(2014)从电力产业链的角度，综合考虑发电、输配电、终端消费等环节活动对电力行业碳排放变化的影响。周亚敏和冯永晟(2017)利用城市数据探讨了电价改革与二氧化碳排放之间的关系，认为降电价的措施并不能缓解碳排放压力，必须理顺电价与碳价的关系，实现电价与碳价间的联动。刘自敏等(2017)分析了以减少交叉补贴为目的的工业电力降费措施和碳减排目标的两难冲突，认为可通过碳市场与电力市场的关联耦合共推电力行业低碳发展，并促进电力市场运行效率的
````

### 24. 中国金融机构的行业布局与系统性金融风险

- Channel: body
- Page: 1
- Distance: strict_cache_score:2.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "intro"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: policy
- Research paradigm confidence: 0.25
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.257
- Document family tertiary: review
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.257
- Paper shape tertiary: review
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: theory
- Document structure confidence: 0.145
- Document structure tags: ["abstract", "theory", "data", "model", "related_work"]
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
- Model family: theory_model
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "identification_contribution", "citation_support_logic", "paragraph_style_model"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 1986-2022
- Citation span: 1986;1990;1995;1997;2002;2006;2008;2010;2012;2013;2019;2020
- Topic: financial
- Topic tags: ["financial", "金融风险", "布局", "institutions", "risk"]
- Attachment: F526XDAA
- Parent attachment: 
- Record ID: 3a7e7ff95f7e-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/F526XDAA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/F526XDAA/杨子晖 et al. 2024 - 中国金融机构的行业布局与系统性金融风险.pdf

````text
Title: 中国金融机构的行业布局与系统性金融风险
Channel: body
Page: 1
Section role: related_work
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
Content role: citation_anchor
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: theory_model
Identification family: theory_model
Design risk: avoid_cross_paradigm_transfer
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: literature_stream
Section path: 中国金融机构的行业布局与系统性金融风险 > 文献综述

其次，关于机构资产配置的专业化布局(或分散化布局)对金融风险的影响，学术界也尚未达成一致意见。传统的资产组合理论认为，在分散化的投资组合中，个体异质性风险可能被抵消，商业银行应将资金分散投向不同的经济部门或地理区域。从中国金融业的改革历程看，中国银行体系也曾经历了由工、农、中、建组成的国家专业化银行向多元化银行转型的时期。综观商业银行的发展历程，多元化经营有助于扩大机构规模、对冲个体尾部风险，这也与基于其他国家的发现相印证。例如，Doerr and Schaz(2021)基于1995-2012年全球超过6000家银行数据的经验研究结果表明，银行分散化投资有利于提高自身的稳定性。即使是在本国爆发系统性危机的时期，采取分散化布局的银行也能够从海外获得融资，因而抵御区域性危机的能力较强。然而，分散化投资仅能够对冲个体风险，难以规避系统风险(Goetzmann and Kumar, 2008; Pichler et al., 2021)。Wagner(2010)的理论研究指出，当所有金融机构都进行分散化投资时，机构持有的资产组合可能出现重叠。此时，若单一机构陷入危机或进行资产抛售，将引发相关资产价格剧烈震荡，并导致所有机构的资产负债表同时恶化，进而触发系统性风险事件。Chu et al.(2020)基于1986-1997年美国银行控股公司的数据研究发现，银行的地理分散化将
````

## Table evidence

### 1. 政策视角下转型气候风险对能源企业碳排放效率的影响

- Channel: table
- Page: 5
- Distance: strict_cache_score:6.138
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "literature_synthesis"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "write_literature_review"]
- Table role: descriptive_statistics
- Table spec family: iv_2sls
- Table design role: descriptive
- Table style signature: iv_2sls|descriptive|n|panel|latex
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
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable", "measurement_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1997-2023
- Citation span: 1997;2015;2017;2021;2023
- Topic: energy
- Topic tags: ["energy", "efficiency", "carbon", "转型", "效率"]
- Attachment: HVBKH53K
- Parent attachment: 
- Record ID: 4686c98849fd-table-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HVBKH53K/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HVBKH53K/夏晖 et al. 2024 - 政策视角下转型气候风险对能源企业碳排放效率的影响.pdf

Context window preview:

````text
[body:4686c98849fd-body-00006 p.2 assumptions] 政策碳减排效应的研究存在争议。一部分学者认为低碳政策存在碳减排效应。Borenstein $^{[5]}$ 和陈诗一等 $^{[6]}$ 认为政府可以通过碳政策来将企业的过量碳排放外部性内部化。但也有学者认为低碳政策不存在碳减排效应，甚至产生相反的结果。Sinn $^{[7]}$ 发现不断上涨的碳税会在短期内加剧碳排放，而Adua $^{[8]}$ 认为美国能源效率政策不能抑制州级能源消耗。

Inline formula LaTeX: $^{[5]}$; $^{[6]}$; $^{[7]}$; $^{[8]}$

对于企业碳排放研究,王群伟等 $^{[9]}$ 发现环境监管和排污收费均引致环保支出和绿色创新两方面的“增绿色”型响应,环保补助聚焦于以环保支出为主的“增绿色”型响应。Goodman $^{[10]}$ 发现企业数字化转型本身存在“碳连锁”效应会刺激企业能耗增加,碳排放不仅没有降低反而升高了。

Inline formula LaTeX: $^{[9]}$; $^{[10]}$
````

````text
Title: 政策视角下转型气候风险对能源企业碳排放效率的影响
Channel: table
Page: 5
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
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: iv_2sls
Table design role: descriptive
Table caption: 表 2 描述性统计结果
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: Impact of transition climate risk on carbon emission efficiency of energy enterprises from a policy perspective > (四) 内生性检验

Empirical/table context:
[body:4686c98849fd-body-00006 p.2 assumptions] 政策碳减排效应的研究存在争议。一部分学者认为低碳政策存在碳减排效应。Borenstein $^{[5]}$ 和陈诗一等 $^{[6]}$ 认为政府可以通过碳政策来将企业的过量碳排放外部性内部化。但也有学者认为低碳政策不存在碳减排效应，甚至产生相反的
````

### 2. 政策视角下转型气候风险对能源企业碳排放效率的影响

- Channel: table
- Page: 5
- Distance: strict_cache_score:6.138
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "literature_synthesis"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "write_literature_review"]
- Table role: heterogeneity_analysis
- Table spec family: iv_2sls
- Table design role: heterogeneity
- Table style signature: iv_2sls|heterogeneity|se|panel|latex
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
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable", "measurement_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1997-2023
- Citation span: 1997;2015;2017;2021;2023
- Topic: energy
- Topic tags: ["energy", "efficiency", "carbon", "转型", "效率"]
- Attachment: HVBKH53K
- Parent attachment: 
- Record ID: 4686c98849fd-table-00015
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/HVBKH53K/rag_pack
- Zotero file: /Users/klause/Zotero/storage/HVBKH53K/夏晖 et al. 2024 - 政策视角下转型气候风险对能源企业碳排放效率的影响.pdf

Context window preview:

````text
[body:4686c98849fd-body-00006 p.2 assumptions] 政策碳减排效应的研究存在争议。一部分学者认为低碳政策存在碳减排效应。Borenstein $^{[5]}$ 和陈诗一等 $^{[6]}$ 认为政府可以通过碳政策来将企业的过量碳排放外部性内部化。但也有学者认为低碳政策不存在碳减排效应，甚至产生相反的结果。Sinn $^{[7]}$ 发现不断上涨的碳税会在短期内加剧碳排放，而Adua $^{[8]}$ 认为美国能源效率政策不能抑制州级能源消耗。

Inline formula LaTeX: $^{[5]}$; $^{[6]}$; $^{[7]}$; $^{[8]}$

对于企业碳排放研究,王群伟等 $^{[9]}$ 发现环境监管和排污收费均引致环保支出和绿色创新两方面的“增绿色”型响应,环保补助聚焦于以环保支出为主的“增绿色”型响应。Goodman $^{[10]}$ 发现企业数字化转型本身存在“碳连锁”效应会刺激企业能耗增加,碳排放不仅没有降低反而升高了。

Inline formula LaTeX: $^{[9]}$; $^{[10]}$
````

````text
Title: 政策视角下转型气候风险对能源企业碳排放效率的影响
Channel: table
Page: 5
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
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: heterogeneity_analysis
Table specification family: iv_2sls
Table design role: heterogeneity
Table caption: 表 3 相关性分析 注：括号内为稳健标准误差；***表示在1%的水平下拒绝原假设，**表示在5%的水平下拒绝原假设，*表示在10%的水平下拒绝原假设。下同。
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_heterogeneity_context
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: Impact of transition climate risk on carbon emission efficiency of energy enterprises from a policy perspective > (四) 内生性检验

Empirical/table context:
[body:4686c98849fd-body-00006 p.2 assumptions] 政策碳减排效应的研究存在争议。一部分学者认为低碳政策存在碳减排效应。Borenstein $^{[
````

### 3. 气候风险对中国农业经济发展的影响——异质性及机制分析

- Channel: table
- Page: 9
- Distance: strict_cache_score:6.138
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
- Content role: concept_definition
- Content role primary: concept_definition
- Content role secondary: hypothesis_development
- Content role tags: ["concept_definition", "hypothesis_development", "proof_derivation", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "theory_framing", "background_context", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "build_theory", "write_literature_review", "write_mechanism"]
- Table role: robustness_check
- Table spec family: moderation
- Table design role: robustness
- Table style signature: moderation|robustness|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_robustness_context
- Table context role: table_robustness_context
- Formula context role: none
- Empirical context role: robustness
- Model family: moderation
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "mechanism_variable", "moderator_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "mechanism_contribution", "formalization_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1973-2020
- Citation span: 1973;1982;2007;2012;2019;2020
- Topic: 农业
- Topic tags: ["农业", "气候", "风险", "异质性", "经济"]
- Attachment: WG7ZT4Y9
- Parent attachment: 
- Record ID: d1f469126dd6-table-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WG7ZT4Y9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WG7ZT4Y9/丁宇刚 et al. 2022 - 气候风险对中国农业经济发展的影响——异质性及机制分析.pdf

Context window preview:

````text
[body:d1f469126dd6-body-00008 p.5 data] ## 2. 气候风险数据和变量

根据“气候相关财务信息披露工作组”(TCFD)的定义,广义的气候风险是指极端天气、自然灾害、全球变暖等气候因素及社会向可持续发展转型对经济金融活动带来的不确定性,包括物理风险和转型风险。但限于篇幅并考虑全球气候变暖的大背景,本文仅以气候变暖风险为核心解释变量 $^{1}$ 。因为气候变暖风险主要是指平均气温的变化,所以本文在主要回归中用气温构造其衡量变量(Dell et al., 2012; Choi et al., 2020)。气温(也包括降水)数据来自美国国家气候数据中心(NCDC)的公开FTP服务器 $^{2}$ 。本文选取了中国大陆区域的观测站点数据。由于1973年之前的观测站点数量较少且缺失数据较多,因此,本文仅使用1973年及之后的数据,并保留存续时长不少于30年的气象站共647个。在此基础上,本文按照各个观测点的经纬度和各城市边界经纬度,确定气象站点的行政区域归属,得到各城市在各年的平均气温 $^{3}$ 。

现有文献主要用气温水平、气温区间和极端气温衡量气
````

````text
Title: 气候风险对中国农业经济发展的影响——异质性及机制分析
Channel: table
Page: 9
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
Content role: concept_definition
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: robustness_check
Table specification family: moderation
Table design role: robustness
Table caption: 表 3 用其他变量衡量农业经济发展时的回归结果 注:第(1)列用农业经济产出的对数衡量农业经济的绝对发展水平,第(2)(3)列分别用人均农业经济产出的对数、单位面积农业经济产出的对数衡量农业经济发展的质量。所有回归都加入了控制变量、城市和年份固定效应。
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
Context role: table_robustness_context
Table context role: table_robustness_context
Empirical context role: robustness
Section path: 气候风险对中国农业经济发展的影响 ——异质性及机制分析 > 不同的气候风险衡量方式

Empirical/table context:
[body:d1f469126dd6-body-00008 p.5 data] ## 2. 气候风险数据和变量

根据“气候相关财务信息披露工作组”(TCFD)的定义,广义的气候风险是指极端天气、自然灾害、全球变暖等气候因素及社会向可持续发展转型对经济金融活动带来的不确定性,包括物理风险和转型风险。但限于篇幅并考虑
````

### 4. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: table
- Page: 10
- Distance: strict_cache_score:5.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role secondary: theory_argument
- Content role tags: ["literature_map", "theory_argument", "model_setup", "data_description", "estimation_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "literature_synthesis"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "write_literature_review", "map_literature_taxonomy"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 4", "表4"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "frontier_map", "model_contribution", "identification_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1917-2022
- Citation span: 1917;2003;2009;2011;2012;2015;2021;2022
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-table-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Context window preview:

````text
[body:3109df129957-body-00012 p.10 mechanism] 回归结果如表 4 所示. 在气候变暖趋势较强的地区, HighTemper 的回归系数为 3.2003 (标准误为 1.0057), 在 1% 水平下显著; 其经济含义为, 高温频率每增加 1% 会使得人均健康保险保费增速提高 0.012 个百分点. 而在气候变暖趋势较弱的地区, HighTemper 的回归系数为 2.0740 (标准误为 1.7255), 在统计意义上不显著. 而且通过组间系数检验发现两组回归系数的差异在 1% 水平是显著的. 总之, 在气候变暖趋势越强的地区, 气温变化对健康保险市场的影响是更大的, 从而验证了风险信念影响渠道成立的必要条件 $^{8}$ .

## 4.2.3 收入影响渠道

本文用人均生产总值增速 (GDPGro) 作为收入影响渠道的中间变量. 如表 5 的第 (1) 列所示, 当以 GDPGro 为被解释变量时, HighTemper 的回归系数为 0.0237, 但是在统计意义上不显著, 即极端气温对我国经济整体的影响在统计意义上并不显著. 同时,
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: table
Page: 10
Section role: mechanism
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
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: ols_fe
Table design role: baseline
Table caption: 表 4 从气温变化趋势角度进行异质性影响分析 注：被解释变量为人均商业健康保险保费收入增速 (InsGro). 第 (1) 列为气候变暖趋势较强地区的回归结果, 第 (2) 列为气候变暖趋势较弱地区的回归结果.
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 2.2 风险信念渠道

Empirical/table context:
[body:3109df129957-body-00012 p.10 mechanism] 回归结果如表 4 所示. 在气候变暖趋势较强的地区, HighTemper 的回归系数为 3.2003 (标准误为 1
````

## Formula evidence

### 1. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: formula
- Page: 5
- Distance: strict_cache_score:8.138
- Section role: data
- Section role primary: data
- Section role secondary: 
- Section role tags: ["data"]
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
- Content role secondary: theory_argument
- Content role tags: ["literature_map", "theory_argument", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["formula_interpretation", "data_variable_definition", "data_source", "index_measurement", "literature_synthesis"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_methods
- Agent use tags: ["explain_formula", "write_methods", "build_measurement_index", "extract_data_sources", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["1\\%", "$1\\%$"]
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
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1970-2024
- Citation span: 1970;1976;2002;2011;2014;2015;2016;2018;2020;2021;2022;2023
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-formula-00035
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Context window preview:

````text
[body:3109df129957-body-00008 p.5 estimation] 假设 4 极端气温对商业健康保险市场的影响在医疗服务水平较高地区更显著.

## 3 数据、变量和回归模型

## 3.1 数据和变量说明

## 3.1.1 健康保险数据和变量

本文在基准回归中使用人均健康保险保费（保险密度）增速衡量健康保险市场发展，并在稳健性分析中使用单位国内生产总值健康保险保费（保险深度）增速来衡量健康保险市场发展。市级层面的健康保险保费收入数据来自《中国保险年鉴》地方版数据库。因为2002年之前的《中国保险年鉴》未将健康保险数据单独列出来，所以本文仅使用2002年及之后的数据。保费收入以及其他经济变量都按照2002年价格水平进行计算和调整。为了减轻异常值的影响，本文对主要变量在 $1\%$ 和 $99\%$ 分位数处进行了缩尾处理。如表1所示，我国各市人均健康保险保费收入增速的均值约为 $34\%$

Inline formula LaTeX: $1\%$; $99\%$; $34\%$

## 3.1.2 气候风险数据和变量

广义的气候风险是指极端天气、全球变暖等
````

Formula LaTeX:

````latex
1\%
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: formula
Page: 5
Section role: data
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 1.1 健康保险数据和变量

Formula (inline):
1\%

Context: 本文在基准回归中使用人均健康保险保费（保险密度）增速衡量健康保险市场发展，并在稳健性分析中使用单位国内生产总值健康保险保费（保险深度）增速来衡量健康保险市场发展。市级层面的健康保险保费收入数据来自《中国保险年鉴》地方版数据库。因为2002年之前的《中国保险年鉴》未将健康保险数据单独列出来，所以本文仅使用2002年及之后的数据。保费收入以及其他经济变量都按照2002年价格水平进行计算和调整。为了减轻异常值的影响，本文对主要变量在 $1\%$ 和 $99\%$ 分位数处进行了缩尾处理。如表1所示，我国各市人均健康保险保费收入增速的均值约为 $34\%$

Formula context:
[body:3109df129957-body-00008 p.5 e
````

### 2. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: formula
- Page: 8
- Distance: strict_cache_score:8.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role secondary: theory_argument
- Content role tags: ["literature_map", "theory_argument", "hypothesis_development", "proof_derivation", "measurement_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: conceptual_framework
- Evidence role tags: ["formula_interpretation", "conceptual_framework", "empirical_finding", "literature_synthesis", "survey_taxonomy"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_mechanism
- Agent use tags: ["explain_formula", "write_mechanism", "interpret_results", "write_literature_review", "map_literature_taxonomy"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\theta_{i}t + \\theta_{i}t^{2}", "$\\theta_{i}t + \\theta_{i}t^{2}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "mechanism_contribution", "formalization_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2002-2024
- Citation span: 2002;2015;2018;2022;2024
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-formula-00061
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Context window preview:

````text
[body:3109df129957-body-00010 p.7 mechanism] 增速上升 3.37 个百分点, 相当于均值的 9.81%.

表 2 的第 (2) 列改变固定效应, 控制省份与年份的交叉固定效应和城市固定效应, 以此控制省份层面随时间变化的不可观测因素, 适应区域异质性的动态特征. 然后, 第 (3) 列进一步加入低温 (LowTemper) 和降水 (Prec) 变量, 此时气温变量 (HighTemper) 的估计系数为 2.5916, 在 5% 水平显著, 且其经济显著性也没有发生明显变化. 这说明加入低温和降水变量不改变本文的主要结果 $^{5}$ . 接着, 本文参照已有文献的做法 (Burke et al., 2015; 丁宇刚和孙祁祥, 2022), 在主回归的基础上再加入市级层面的一次项和二次项趋势 ( $\theta_{i}t + \theta_{i}t^{2}$ ). 该趋势项可以刻画市级层面所有符合一次项和二次项函数变动的因素, 从而进一步控制遗漏变量带来的影响. 如表 2 的第 (4) 列所示, 此时 HighTemper 的回归系数依
````

Formula LaTeX:

````latex
\theta_{i}t + \theta_{i}t^{2}
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: formula
Page: 8
Section role: mechanism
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 2.1 健康风险影响渠道

Formula (inline):
\theta_{i}t + \theta_{i}t^{2}

Context: 表 2 的第 (2) 列改变固定效应, 控制省份与年份的交叉固定效应和城市固定效应, 以此控制省份层面随时间变化的不可观测因素, 适应区域异质性的动态特征. 然后, 第 (3) 列进一步加入低温 (LowTemper) 和降水 (Prec) 变量, 此时气温变量 (HighTemper) 的估计系数为 2.5916, 在 5% 水平显著, 且其经济显著性也没有发生明显变化. 这说明加入低温和降水变量不改变本文的主要结果 $^{5}$ . 接着, 本文参照已有文献的做法 (Burke et al., 2015; 丁宇刚和孙祁祥, 2022), 在主回归的基础上再加入市级层面的一次项和二次项趋势 (
````

### 3. 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验

- Channel: formula
- Page: 8
- Distance: strict_cache_score:8.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "theory_framing", "background_context", "method_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: position_research_gap
- Agent use tags: ["explain_formula", "position_research_gap", "draft_intro", "build_theory", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["Before_{id}", "$Before_{id}$", "表 4", "表4"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1986-2025
- Citation span: 1986;2007;2017;2018;2020;2023;2025
- Topic: climate
- Topic tags: ["climate", "corporate", "innovation", "异质性", "适应"]
- Attachment: CGXJE5SG
- Parent attachment: 
- Record ID: a010d82b2dc1-formula-00040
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

Formula LaTeX:

````latex
Before_{id}
````

````text
Title: 适应气候变化政策能促进企业创新吗——基于气候适应型城市建设的准自然实验
Channel: formula
Page: 8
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
Content role: literature_gap
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: research_gap_boundary
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: ——基于气候适应型城市建设的准自然实验* > 平行趋势检验

Formula (inline):
Before_{id}

Context: 为验证基准回归是否符合平行趋势，借鉴 Amore 和 Minichilli（2018）构建动态双重差分模型（2）进行检验。 $Before_{id}$ 表示试点区域内企业 i 在试点政策颁布以前的第 d 年，Current 为政策颁布当期， $After_{ik}$ 则为试点区域内企业 i 在试点政策颁布以后的第 k 年。本文以试点政策颁布前 1 年作为比较基期④。如图 2 所示， $Before_{6}$ 至 $Before_{2}$ 的系数均不显著，说明试点前实验组与对照组无明显差异，符合平行趋势假设；Current、 $After_{1}$ 的系数不显著，而 $After_{2}$ 至 $After_{6}$ 的系数均显著为正。且随着时间推移，试点对区域内企业创新水平的提升作用逐渐增强。导致上述结果的可能原因有：一是城市建设周期较长；二是企业创新投入至专利申请产出存在时滞（Hal
````

### 4. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: formula
- Page: 2
- Distance: strict_cache_score:8.138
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
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "measurement_design", "data_description"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_gap
- Evidence role tags: ["formula_interpretation", "research_gap", "background_context", "theory_framing", "measurement_design"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: measurement_formula
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["^{③}", "$^{③}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: optimization
- Identification family: machine_learning_prediction
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1974-2030
- Citation span: 1974;2008;2016;2019;2020;2021;2022;2024;2025;2028;2030
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-formula-00034
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

Context window preview:

````text
[body:a3e93f6709a5-body-00006 p.2 other] 险与股票收益率之间的线性关联。然而，最新研究指出，气候风险所引发的市场极端波动极易通过加剧投资者恐慌情绪、引发资产急剧减值、诱发“碳风险溢价”等渠道，驱动系统性金融风险积聚，显著提升了金融危机的爆发可能（巴蒂斯顿等，2021），这就使得准确探究气候变动的风险驱动效应、深入剖析诱发金融风险的气候因素，成为了现阶段亟待研究的重要议题。再者，为数不多的基于国际金融市场的研究，往往只分析了单一类型气候金融风险的影响，而未能基于物理风险与转型风险的研究视角，全面剖析气候风险的负外部性。而在我国经济向高质量发展转型的关键时期，由气候变化引发的物理风险、转型风险均已成为影响经济平稳健康发展的隐患：一方面，随着全球气候的持续变暖，我国呈现“极端天气偏多，局地影响重”的特点 $^{③}$ ，据中国应急管理部的数据显示，2021年我国自然灾害直接经济损失高达3340.2亿元；另一方面，在经济社会发展全面绿色转型的过程中，转型风险也易对我国宏观经济与金融市场产生显著的不利影响，例如，据中国煤炭工业协会数据显示，截至2020年底
````

Formula LaTeX:

````latex
^{③}
````

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: formula
Page: 2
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
Model family: optimization
Identification family: machine_learning_prediction
Variable role: measurement_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > 重大选题征文

Formula (inline):
^{③}

Context: 国内学者也从不同的角度对金融风险展开了很好的分析，其中代表性的研究包括陈海强等(2019)、荆中博等(2022)、李政等(2020)、吴卫星等(2020)以及杨子晖等(2020)等。纵观该领域的研究，首先，现有的国内文献往往考察宏观经济波动、突发事件冲击等对金融市场的负面影响，较少有研究深入剖析气候风险对中国金融稳定的冲击影响与作用机制。但值得注意的是，推动绿色低碳经济转型是实现高质量经济发展、确保国家金融安全的必要前提，因此，结合中国的实际经济运行条件，全面厘清“绿天鹅”风险对金融稳定的冲击影响显得十分必要。其次，为数不多的基于国际金融市场的研究，大多探究了气候风险与股票收益率之间的线性关联。然而，最新研究指出，气候风险所引发的市场极端波动极易通过加剧投资者恐慌情绪、引发
````

## Figure evidence

### 1. 气候金融风险的冲击影响、风险感知与政策应对

- Channel: figure
- Page: 7
- Distance: strict_cache_score:4.088
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: False
- Content role: visual_framework
- Content role primary: visual_framework
- Content role secondary: literature_map
- Content role tags: ["visual_framework", "literature_map", "evidence_synthesis", "data_description", "data_resource"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: conceptual_framework
- Evidence role tags: ["figure_framework", "conceptual_framework", "literature_synthesis", "survey_taxonomy", "review_synthesis"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "write_literature_review", "map_literature_taxonomy", "synthesize_evidence"]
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
- Contribution role tags: ["frontier_map", "data_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: climate
- Topic tags: ["climate", "financial", "气候", "金融风险", "risks"]
- Attachment: Z5NMD3SH
- Parent attachment: 
- Record ID: ddb134a04a70-figure-00069
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Z5NMD3SH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Z5NMD3SH/杨 et al. 2025 - 气候金融风险的冲击影响、风险感知与政策应对.pdf

````text
Title: 气候金融风险的冲击影响、风险感知与政策应对
Channel: figure
Page: 7
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: visual_framework
Evidence role: figure_framework
Agent use: redraw_figure
Contribution role: frontier_map
Paragraph function: other
Section path: 气候金融风险的冲击影响、风险感知与政策应对 > 气候风险对金融市场的冲击影响

Figure caption: （b）各行政区划的相对风险 图2 物理风险冲击下中国各行政区划的绝对损失与相对风险排序

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Z5NMD3SH/unzipped/images/cbe949ed1b3d10964a43665bba2ed0055ca8a48c1272e87a8bbb7b64b2891cf4.jpg
````

### 2. 气候金融风险的冲击影响、风险感知与政策应对

- Channel: figure
- Page: 8
- Distance: strict_cache_score:4.088
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: False
- Content role: data_description
- Content role primary: data_description
- Content role secondary: visual_framework
- Content role tags: ["data_description", "visual_framework", "literature_map", "evidence_synthesis", "data_resource"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: data_source
- Evidence role tags: ["figure_framework", "data_source", "data_variable_definition", "conceptual_framework", "literature_synthesis"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "extract_data_sources", "write_methods", "write_literature_review"]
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
- Variable role: independent_variable
- Variable role tags: ["independent_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "data_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: climate
- Topic tags: ["climate", "financial", "气候", "金融风险", "risks"]
- Attachment: Z5NMD3SH
- Parent attachment: 
- Record ID: ddb134a04a70-figure-00073
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Z5NMD3SH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/Z5NMD3SH/杨 et al. 2025 - 气候金融风险的冲击影响、风险感知与政策应对.pdf

````text
Title: 气候金融风险的冲击影响、风险感知与政策应对
Channel: figure
Page: 8
Section role: other
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: data_description
Evidence role: figure_framework
Agent use: redraw_figure
Variable role: independent_variable
Contribution role: frontier_map
Paragraph function: other
Section path: 气候金融风险的冲击影响、风险感知与政策应对 > 气候风险对金融市场的冲击影响

Figure caption: （a）解释变量：是否发生物理风险（b）解释变量：物理风险发生次数 （c）解释变量：劳动力风险

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/Z5NMD3SH/unzipped/images/467587c805d6c1bdca593a4864f57821e070d77a345699d022f74265186191d0.jpg
````

## Reference evidence

### 1. 气候转型风险与宏观经济政策调控

- Channel: reference
- Page: 17
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "review_synthesis", "literature_synthesis"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "write_literature_review", "map_literature_taxonomy"]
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
- Contribution role tags: ["reference_lineage", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2019-2019
- Citation span: 2019
- Topic: 转型
- Topic tags: ["转型", "政策", "碳税", "carbon", "气候"]
- Attachment: U89N84E5
- Parent attachment: 
- Record ID: 8b0886da05c5-reference-entry-reference-0002-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U89N84E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U89N84E5/陈 et al. 2023 - 气候转型风险与宏观经济政策调控.pdf

````text
Title: 气候转型风险与宏观经济政策调控
Channel: reference
Page: 17
Section role: references
Document structure: abstract
Document genre: commentary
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

- 卞志村、赵亮、丁慧，2019：《货币政策调控框架转型、财政乘数非线性变动与新时代财政工具选择》，《经济研究》第9期。
````

### 2. 气候转型风险与宏观经济政策调控

- Channel: reference
- Page: 17
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "review_synthesis", "literature_synthesis"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "write_literature_review", "map_literature_taxonomy"]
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
- Contribution role tags: ["reference_lineage", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2019-2020
- Citation span: 2019;2020
- Topic: 转型
- Topic tags: ["转型", "政策", "碳税", "carbon", "气候"]
- Attachment: U89N84E5
- Parent attachment: 
- Record ID: 8b0886da05c5-reference-entry-reference-0005-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U89N84E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U89N84E5/陈 et al. 2023 - 气候转型风险与宏观经济政策调控.pdf

````text
Title: 气候转型风险与宏观经济政策调控
Channel: reference
Page: 17
Section role: references
Document structure: abstract
Document genre: commentary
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

- 李力、温来成、唐遥、张偲，2020：《货币政策与宏观审慎政策双支柱调控下的地方政府债务风险治理》，《经济研究》第11期。梁琪、郝毅，2019：《地方政府债务置换与宏观经济风险缓释研究》，《经济研究》第4期。
````

### 3. 气候转型风险与宏观经济政策调控

- Channel: reference
- Page: 18
- Distance: strict_cache_score:2.138
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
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
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "review_synthesis", "literature_synthesis"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "write_literature_review", "map_literature_taxonomy"]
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
- Contribution role tags: ["reference_lineage", "citation_support_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: 转型
- Topic tags: ["转型", "政策", "碳税", "carbon", "气候"]
- Attachment: U89N84E5
- Parent attachment: 
- Record ID: 8b0886da05c5-reference-entry-reference-0012-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U89N84E5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U89N84E5/陈 et al. 2023 - 气候转型风险与宏观经济政策调控.pdf

````text
Title: 气候转型风险与宏观经济政策调控
Channel: reference
Page: 18
Section role: references
Document structure: abstract
Document genre: commentary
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

- 熊琛、金昊,2021:《地方政府债务的宏观经济效应——基于信贷错配视角的研究》,《经济学(季刊)》第4期。
````
