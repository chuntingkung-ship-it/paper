# MinerU Evidence Pack

- Query: 极端天气 灾害损失 保险公司 承保 风险定价 资本 再保险 组合调整 保险市场 风险分担 理论分析 研究假设
- Generated: 2026-08-21T22:32:29
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 34
- Unique sources: 20
- Unique titles: 20
- Unique journals: 10
- Source diversity: 0.588
- High-authority source share: 1.0
- Year range: 2005-2081
- Recent 5y share: 0.647
- Recent 10y share: 0.647
- Top-5 source share: 0.471
- Channel counts: body=18, formula=8, table=4, figure=2, reference=2
- Document languages: zh=34
- Record languages: zh=34
- Authority tiers: zh_core=34
- Source use roles: zh_style_anchor=34
- Citation support types: citation_cluster=15, literature_stream=5, method_precedent=5, measurement_precedent=3, mechanism_support=3, frontier_lineage=2
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70, top5_source_concentration_above_0_45
- Draft gate: DRAFT_BLOCKED
- Required readiness: none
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

### 1. ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应

- Channel: body
- Page: 3
- Distance: strict_cache_score:5.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_map
- Content role tags: ["agenda_setting", "literature_map", "literature_gap", "theory_argument", "hypothesis_development"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "background_context"]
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
- Model family: mediation
- Identification family: panel
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "internal_draft_tone_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 1986-2021
- Citation span: 1986;2009;2020;2021
- Topic: esg
- Topic tags: ["esg", "流动性", "创造", "投资", "studies"]
- Attachment: FPA4NIXK
- Parent attachment: 
- Record ID: 28e93c6eaf6a-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FPA4NIXK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FPA4NIXK/宋科 et al. 2022 - ESG投资能够促进银行创造流动性吗——兼论经济政策不确定性的调节效应.pdf

````text
Title: ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应
Channel: body
Page: 3
Section role: theory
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
Evidence role: theory_framing
Agent use: build_theory
Model family: mediation
Identification family: panel
Contribution role: frontier_map
Quality risk: stale_literature_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: method_precedent
Section path: ——兼论经济政策不确定性的调节效应 > 理论分析与假设提出

有鉴于此，本文使用2009年第一季度至2020年第二季度中国36家上市银行的面板数据，借助华证指数ESG评级数据，系统探究ESG投资对银行流动性创造的影响及其作用机制，并进一步考察经济政策不确定性发挥的外部调节效应。研究结果表明：第一，ESG投资产生的声誉溢出效应大于声誉约束效应，使得ESG投资对银行流动性创造整体表现为促进作用，但该影响存在一定的结构性差异。从流动性创造子维度看，ESG投资在促进银行资产端、负债端流动性创造的同时，会抑制表外流动性创造。从ESG投资分项看，环境保护投资和社会责任投资会抑制流动性创造，而公司治理投资会促进流动性创造。异质性分析发现，ESG投资对流动性创造的促进作用在地方性银行和资本短缺银行中更为显著。第二，中介机制分析表明，ESG投资主要通过调整银行盈利水平和结构的“盈利”渠道，以及提升银行风险容忍度的“风险”渠道来促进流动性创造。第三，调节效应分析表明，随着经济政策不确定性增强，ESG投资对流动性创造的正向影响更加显著。从ESG投资结构看，经济政策不确定性会增强环境保护投资和社会责任投资对流动性创造的负向影响，以及公司治理投资对流动性创造的正向影响。

本文可能的边际贡献主要体现在以下三个方面: 第一, 基于银行声誉管理视角, 本文系统考察了 ESG 投资对银行流动性创造影响的理论逻辑并予以实证检验, 进一步拓展了 ESG 投资与银行经营行为之间关系的相关研究。第二, 本文全面揭示了 ESG 投资影响银行流动性创造的作用机制, 基于 Baron and Kenny(1986) 提出的
````

### 2. 上市公司碳信息披露的市场反应——来自重污染行业的证据

- Channel: body
- Page: 2
- Distance: strict_cache_score:5.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: application
- Research paradigm confidence: 0.535
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.51
- Document family tertiary: application
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.51
- Paper shape tertiary: application
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.328
- Document structure tags: ["data", "results", "conclusion", "abstract", "intro"]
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
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "background_context"]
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
- Model family: iv_2sls
- Identification family: iv
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1997-2021
- Citation span: 1997;2009;2010;2011;2012;2013;2015;2017;2018;2020;2021
- Topic: carbon
- Topic tags: ["carbon", "disclosure", "reaction", "companies", "market"]
- Attachment: BWXKRKPE
- Parent attachment: 
- Record ID: 9201fa35a1f6-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BWXKRKPE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BWXKRKPE/孙甲奎 et al. 2024 - 上市公司碳信息披露的市场反应——来自重污染行业的证据.pdf

````text
Title: 上市公司碳信息披露的市场反应——来自重污染行业的证据
Channel: body
Page: 2
Section role: theory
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
Evidence role: theory_framing
Agent use: build_theory
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: research_gap_boundary
Quality risk: stale_literature_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: ——来自重污染行业的证据 > 理论分析与研究假设

本文的创新之处主要有三个方面：第一，结合中国上市公司碳信息披露的实际情况，借鉴国际上碳信息披露的经验和做法，通过阅读上市公司年报和有关独立报告等，设计了包括六类一级指标和十类二级指标的评价上市公司碳信息披露的指标体系，较之前的评价体系更为全面；然后采用内容分析法，着眼于碳信息披露的实质内容，从不同维度定量衡量上市公司的碳信息披露水平，构建了上市公司碳信息披露指数，克服了以往以披露内容的行数或字数多少作为评价依据的缺陷，能够更合理地计量碳信息披露水平的高低，丰富了碳信息披露的计量体系。第二，提供了碳信息披露能否使股东受益的证据，不仅丰富了“信息披露与公司价值、公司治理与财务决策行为”等方面的文献，为管理者做出有利于股东和其他利益相关者的披露决策提供了启发和指引，也深化了对上市公司碳信息披露经济后果的研究，为有效市场理论假说提供了进一步的经验证据，并且拓展了非财务信息对公司价值影响的研究，为二者之间关系及影响机理的研究做出了增量贡献，同时也为自愿披露经济后果的“透明观”和“柠檬观”提供了经验证据。第三，推进了公司碳信息披露的研究深度，工具变量的构建思路对于决策或行为事件的研究具有一定的普适性，并采用多种方法减少了内生性问题，更好地建立了公司碳信息披露与累计超额收益之间的因果关联，为上市公司进一步完善碳信息披露、推进双碳工作提供了现实依据，为理解公司的碳信息披露贡献了新的知识和证据，也为制定和完善中国
````

### 3. 上市公司碳信息披露的市场反应——来自重污染行业的证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:5.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: application
- Research paradigm confidence: 0.535
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.51
- Document family tertiary: application
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.51
- Paper shape tertiary: application
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.328
- Document structure tags: ["data", "results", "conclusion", "abstract", "intro"]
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
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "identification_logic", "empirical_result", "debate_position"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "identification_strategy"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_theory_assumptions", "position_research_gap"]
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
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1995-2022
- Citation span: 1995;2001;2003;2005;2006;2008;2010;2011;2012;2013;2014;2017
- Topic: carbon
- Topic tags: ["carbon", "disclosure", "reaction", "companies", "market"]
- Attachment: BWXKRKPE
- Parent attachment: 
- Record ID: 9201fa35a1f6-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BWXKRKPE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BWXKRKPE/孙甲奎 et al. 2024 - 上市公司碳信息披露的市场反应——来自重污染行业的证据.pdf

````text
Title: 上市公司碳信息披露的市场反应——来自重污染行业的证据
Channel: body
Page: 3
Section role: theory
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
Evidence role: theory_framing
Agent use: build_theory
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: ——来自重污染行业的证据 > 理论分析与研究假设

实际上出于个人的私利，投资者通常也不太赞成因强调环境保护而导致公司账面利润降低。由于减少碳排放的承诺和行动能够排挤更多的生产性投资机会、降低公司实物资产的盈利能力，并且还会导致额外成本增加，从而使公司处于经济劣势（Palmer等，1995），因此，应对气候变化的好消息很可能会减少股东财富。一些研究已经提供了支持此观点的证据，例如，Hsu和Wang（2013）发现，气候变化方面有更多负面新闻报道的公司表现出了明显的正向财富效应；尽管也有一些研究发现积极应对气候变化能够提高公司价值（Stern，2008；Kumar和Aggarwal，2022）、增强公司竞争力（Porter和Linde，1995），然而，投资者仍然可能担心公司积极应对全球变暖的成本将超过带来的收益，或者减少污染的活动和支出可能不会产生任何额外收益，对公司不努力减排等坏消息反而持乐观态度。很显然，与实现减排目标有关的任何行动和计划均和成本密切相关，例如，减少温室气体排放的绿色技术投入是一项额外支出，如果公司不采取行动，这项支出就不会发生（Wegener，2010）。另外，涉及成本和风险的负面碳信息可视为公司潜在的环境负债，对公司的盈利可能产生影响（Bae和Sami，2005），投资者有可能将其识别为公司未来监管成本的增加。

由于当前气候正不断恶化，社会和公众比以往更加关注周边生存环境，因此减少碳排放量、披露相关碳信息也成为企业生存的重要社会环境特征。企业适应环境、积极披露碳信息，不仅是为了向外界说明自己的减排承诺，更有可能是出于对政府监管或社会压力而做出的反应。许多研究已经基于合法性理论和利益相关者理论，从外部压力的角度解释了自愿披露碳信息的动机，例如，贺建刚（201
````

### 4. 上市公司碳信息披露的市场反应——来自重污染行业的证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:5.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: application
- Research paradigm confidence: 0.535
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.51
- Document family tertiary: application
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.51
- Paper shape tertiary: application
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.328
- Document structure tags: ["data", "results", "conclusion", "abstract", "intro"]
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
- Content role: measurement_design
- Content role primary: measurement_design
- Content role secondary: data_description
- Content role tags: ["measurement_design", "data_description", "estimation_design", "empirical_result", "theory_argument"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "measurement_design", "index_measurement"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_theory_assumptions", "build_measurement_index"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "identification_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "claim_citation_mismatch", "citation_not_systematic_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2012-2021
- Citation span: 2012;2014;2017;2018;2019;2021
- Topic: carbon
- Topic tags: ["carbon", "disclosure", "reaction", "companies", "market"]
- Attachment: BWXKRKPE
- Parent attachment: 
- Record ID: 9201fa35a1f6-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BWXKRKPE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BWXKRKPE/孙甲奎 et al. 2024 - 上市公司碳信息披露的市场反应——来自重污染行业的证据.pdf

````text
Title: 上市公司碳信息披露的市场反应——来自重污染行业的证据
Channel: body
Page: 3
Section role: theory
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
Content role: measurement_design
Evidence role: theory_framing
Agent use: build_theory
Model family: optimization
Identification family: machine_learning_prediction
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: citation_cluster
Section path: ——来自重污染行业的证据 > 理论分析与研究假设

近十年来，中国政府加大了对环境保护的监管，出台了一系列政策和法规，尤其是对于重污染行业，监管部门比以往都更加重视上市公司的环境表现。2012年10月，国家环境保护部对上市环保核查制度做出了优化和调整，将对上市公司日常环保的监管和后督查作为工作重点，并逐步公开日常环保的监管信息，如监督性监测数据、主要污染物排放情况、污染物排放总量控制指标、环保处罚情况等。对于属于强制开展清洁生产审核的上市公司，还应当依照《清洁生产促进法》和《环境信息公开办法（试行）》，披露环保设施建设运行情况、环境污染事故应急预案以及清洁生产审核情况等信息。根据国家关于重污染行业再融资环保核查的新规定，被监管企业在环境方面的表现越来越受到投资者的关注，相应的碳信息也成为他们评估企业环境绩效、预测未来现金流量、分析经营业绩、估计投资风险的重要参考。随着国家节能减排政策的日趋严格，碳排放信息也将逐渐成为利益相关者关注的重点，特别是对于重污染企业，将面临更大的减排压力和更为严厉的监管环境。在这种情况下，资本市场有可能将高水平的碳信息披露看作企业将碳减排纳入长期经营战略的一种承诺，企业也会被认为是环境可持续发展的，从而会产生良好的声誉。Blanco等（2017）发现，计量和披露碳排放获得的好处比预期的要多；Albarrak等（2019）认为，碳信息披露可以显著降低公司当期的股权
````

### 5. 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角

- Channel: body
- Page: 3
- Distance: strict_cache_score:5.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions", "other"]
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
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "background_context"]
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
- Model family: moderation
- Identification family: none
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "measurement_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 2018-2023
- Citation span: 2018;2019;2020;2021;2022;2023
- Topic: 绿色
- Topic tags: ["绿色", "green", "债券", "development", "credit"]
- Attachment: 9KWFG4UR
- Parent attachment: 
- Record ID: d76877c2c2d3-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9KWFG4UR/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9KWFG4UR/张小茜 et al. 2023 - 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角.pdf

````text
Title: 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角
Channel: body
Page: 3
Section role: theory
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
Evidence role: theory_framing
Agent use: build_theory
Model family: moderation
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: literature_stream
Section path: ——来自政府监管和环境治理的视角 > 理论分析与研究假设

还有一些研究得出了相反的证据,绿色债券并不会降低公司的融资成本,Karpf and Mandel(2018)通过对美国市政债券的研究发现,绿色溢价的产生主要是因为绿色债券发行人通常信誉更高,而并非绿色属性降低融资成本。Larcker and Watts(2020)发现美国市政绿色债券信用利差要略高于非绿色债券,投资者不愿意放弃财富投资选择更具社会效益的环境可持续项目。投资者可能担忧绿色项目回报周期长、公司存在转型风险、违约风险等,从而导致公司债券融资成本上升。Flammer (2021)发现同一发行人的绿色公司债券与非绿色公司债券的利差不存在显著差异,股市对绿色债券发行的积极反应可能不是由资本成本驱动。

## (二)公司绿色治理与绿色债券影响机制

以往文献发现公司进行绿色治理存在多种经济后果,企业的环境投入与绿色治理有助于提高企业声誉(丁宁等,2020)、增加绿色贷款可得性(郭晔和房芳,2021)。发行绿色债券向市场提供企业绿色转型的重要信号,投资者会对环境信号做出积极反应,在股市中表现为股价收益率的提高(Flammer,2021;陈奉功和张谊浩等,2023),随着投资者环保意识的增强,投资者更加关注气候变化的消息(Engle et al.,2020),对于企业的社会责任和治理有更高的要求。高社会责任企业会主动参与对环境和社会负责的活动,使股东潜在受益并实现价值最大化(Tang and Zhang,2020
````

### 6. ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应

- Channel: body
- Page: 3
- Distance: strict_cache_score:5.088
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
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
- Chinese policy discourse: False
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: theory_argument
- Content role tags: ["agenda_setting", "theory_argument", "hypothesis_development", "method_procedure", "mechanism_explanation"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "background_context"]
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
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_content_contribution"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: mechanism_logic
- Logic progression: strong
- Citation support type: mechanism_support
- Citation year range: 1970-2005
- Citation span: 1970;2005
- Topic: esg
- Topic tags: ["esg", "流动性", "创造", "投资", "studies"]
- Attachment: FPA4NIXK
- Parent attachment: 
- Record ID: 28e93c6eaf6a-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FPA4NIXK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FPA4NIXK/宋科 et al. 2022 - ESG投资能够促进银行创造流动性吗——兼论经济政策不确定性的调节效应.pdf

````text
Title: ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应
Channel: body
Page: 3
Section role: theory
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: theory_framing
Agent use: build_theory
Model family: optimization
Contribution role: research_gap_boundary
Quality risk: mechanical_rewrite_risk
Paragraph function: mechanism_logic
Logic progression: strong
Citation support type: mechanism_support
Section path: ——兼论经济政策不确定性的调节效应 > 理论分析与假设提出

在 “碳达峰、碳中和” 背景下，越来越多的企业为谋求可持续发展开始注重 ESG 风险管理，推进绿色转型和产业优化。尽管 ESG 投资要求减少对高耗能、高污染和过剩产业等项目的投资，银行仍能通过将资金投放至其他高质量项目获得稳定的长期收益。不仅如此，随着 ESG 投资实践积累，银行开展 ESG 投资业务的流程不断完善、效率不断提升，ESG 投资对流动性创造的负向声誉约束效应将逐渐被积极的声誉溢出效应所补偿，使得 ESG 投资对流动性创造表现为净促进作用。具体来看，ESG 投资的声誉溢出效应主要通过 “盈利” 和 “风险” 渠道促进流动性创造。从 “盈利” 渠道来看，ESG 投资的声誉溢出效应有助于银行提升盈利水平。良好的 ESG 形象有助于银行获得利益相关者支持，为经营活动创造有利条件。同时，ESG 投资要求银行优化管理机制，提升经营效率，由此也会有效改善经营绩效。随着盈利水平提升，银行净流动性头寸增加，流动性创造的资金约束得以缓解。在盈利结构层面，根据 Friedman(1970) 的权衡理论，ESG 投资要求银行投入相应成本进行员工培训和风控升级，从而占用多元化业务资源，对佣金、手续费等非利息业务形成挤出效应。由于相比非利息业务，传统存贷款业务流动性更强，ESG 投资通过降低银行非利息收入占比，一定程度上能够起到促进流动性创造的作用。从 “风险” 渠道看，受益于声誉溢出效应，良好的 ESG 投资表现有助于银行积累声誉资本。声誉资本作为无形资产，能够在危机时期发挥声誉保险作用，缓冲负面冲击带来的不利影响（Godfrey, 2005），强化银行对经营前景的乐观预期，增强银行流动性创造意愿。因此，ESG 投
````

### 7. 上市公司碳信息披露的市场反应——来自重污染行业的证据

- Channel: body
- Page: 2
- Distance: strict_cache_score:4.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: application
- Research paradigm confidence: 0.535
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.51
- Document family tertiary: application
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.51
- Paper shape tertiary: application
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.328
- Document structure tags: ["data", "results", "conclusion", "abstract", "intro"]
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
- Content role secondary: data_description
- Content role tags: ["theory_argument", "data_description", "measurement_validation", "empirical_result", "model_setup"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "data_source", "data_variable_definition"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_theory_assumptions", "extract_data_sources"]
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
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: model_setup
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1995-2023
- Citation span: 1995;1996;2008;2013;2014;2016;2018;2019;2021;2022;2023
- Topic: carbon
- Topic tags: ["carbon", "disclosure", "reaction", "companies", "market"]
- Attachment: BWXKRKPE
- Parent attachment: 
- Record ID: 9201fa35a1f6-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BWXKRKPE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BWXKRKPE/孙甲奎 et al. 2024 - 上市公司碳信息披露的市场反应——来自重污染行业的证据.pdf

````text
Title: 上市公司碳信息披露的市场反应——来自重污染行业的证据
Channel: body
Page: 2
Section role: theory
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
Evidence role: theory_framing
Agent use: build_theory
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: strong
Citation support type: citation_cluster
Section path: ——来自重污染行业的证据 > 理论分析与研究假设

按照信号传递理论，为了向市场表明公司在节能环保、信息技术、污染减排等方面的努力，塑造良好的社会声誉（Hart，1995；Klassen 和 McLaughlin，1996），管理层有可能通过自愿的信息披露来传达公司的“低碳”信号，试图改变投资者对公司的态度，提高其市场价值。然而，实际效果可能正好相反，中国上市公司披露的碳信息多为定性描述，信息可比性较差，披露方式很不规范，而且披露缺乏连续性，第三方审计鉴证的缺失又使得好消息披露难免会给人以印象管理之嫌（Siddique 等，2021），从而在一定程度上降低了碳信息的可信度，特别是当涉及专有成本时（Matsumura 等，2014）；迫于利益相关者压力，公司可能实施各种内外部碳信息披露策略（Herold 和 Lee，2019）及印象管理策略（Talbot 和 Boirai，2018），导致公司报告中碳信息的可信度并不高（Depoers 等，2016），加之各地碳排放数据核查中又发现了多起数据造假事件，特别是自2021年7月全国首例碳排放数据造假案曝光以来，这些都使得投资者在短期内可能无法辨别公司实际气候表现的好坏，也不能据此正确评估气候变化的潜在风险和机遇（Kolk 等，2008），相比气候变化带来的潜在好处的正面信息，与成本和风险有关的负面信息可能更受投资者关注（Wasim，2019；Zhang，2022）。同时，披露了气候变化好消息的公司不一定会减少碳排放，Hsueh（2022）表明制定了碳减排实践但没有通过第三方审计其碳披露的公司的碳排放总量是增加的，孙晓华等（2023）发现公司的碳信息披露确实存在着言过其实的迎合双碳战略的行为，在这种情况下，碳信息披露往往容易受到质疑。王君彩和牛晓叶（2013）的研究也发现，对于中国企业自愿的碳信息披露行为，市场
````

### 8. 气候金融的学科内涵、中国实践与热点前沿研究

- Channel: body
- Page: 10
- Distance: strict_cache_score:4.138
- Section role: other
- Section role primary: framework
- Section role secondary: theory
- Section role tags: ["framework", "theory", "other"]
- Research paradigm: application
- Research paradigm primary: application
- Research paradigm secondary: theory
- Research paradigm confidence: 0.308
- Document family: theory
- Document family primary: theory
- Document family secondary: application
- Document family confidence: 0.315
- Document family tertiary: conceptual
- Document family quaternary: empirical
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: application
- Paper shape confidence: 0.315
- Paper shape tertiary: conceptual
- Paper shape quaternary: empirical
- Paper shape quinary: review
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: theory
- Document structure confidence: 0.2
- Document structure tags: ["abstract", "theory", "framework", "identification", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "method_procedure", "algorithm_design"]
- Evidence role: conceptual_framework
- Evidence role primary: conceptual_framework
- Evidence role secondary: theory_framing
- Evidence role tags: ["conceptual_framework", "theory_framing", "research_gap", "background_context", "method_design"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: make_ppt_framework
- Agent use tags: ["build_theory", "make_ppt_framework", "write_mechanism", "write_model", "draft_intro"]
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
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution", "method_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "claim_citation_mismatch"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2016-2021
- Citation span: 2016;2020;2021
- Topic: 气候
- Topic tags: ["气候", "climate", "金融", "finance", "change"]
- Attachment: V3IBF2JN
- Parent attachment: 
- Record ID: a72b2cca2c1f-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/V3IBF2JN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/V3IBF2JN/张大永 et al. 2023 - 气候金融的学科内涵、中国实践与热点前沿研究.pdf

````text
Title: 气候金融的学科内涵、中国实践与热点前沿研究
Channel: body
Page: 10
Section role: other
Section role primary: framework
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 管理科学学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: conceptual_framework
Agent use: build_theory
Model family: simulation
Identification family: simulation
Variable role: measurement_variable
Contribution role: research_gap_boundary
Quality risk: stale_literature_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: measurement_precedent
Section path: 气候金融的学科内涵、中国实践与热点前沿研究 $^{①}$ Inline formula LaTeX: $^{①}$ > 2.3 ESG 投资策略

## 3.3 气候投融资活动

2020 年 10 月,生态环境部、国家发展和改革委员会、中国人民银行、中国银行保险监督管理委员会、中国证券监督管理委员会五部门联合发布《关于促进应对气候变化投融资的指导意见》,其中明确指出我国需要加快构建气候投融资政策体系与标准体系,努力推动资金、人才和技术等要素资源向气候投融资领域聚集.2021 年 12 月 27 日,生态环境部等 9 部委联合印发《气候投融资试点工作方案》,明确将引导和促进更多资金投向应对气候变化领域的投资和融资活动.

从国内投融资实践来看,近年来我国绿色金融市场规模不断扩大,产品服务创新不断增加.根据中国银保监会数据,截至2021年9月末,中国21家主要银行机构绿色信贷余额达14.08万亿元人民币,绿色信贷资产质量整体良好,近5年不良贷款率均保持在0.7%以下.绿色债券是我国绿色金融的第二大载体,在规模上仅次于绿色信贷.根据央行披露,截至2020年末,我国累计发行绿色债券约1.2万亿元,规模仅次于美国,位居世界第二.2021年上半年,国内新增发行绿色贴标债券198只,‘碳中和债’、“绿色乡村振兴债券”

和“可持续挂钩债券”等绿色债券创新品种相继推出.

根据中国国际金融有限公司估计,未来40年中国需要1
````

### 9. 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.088
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions", "other"]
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
- Chinese policy discourse: False
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: hypothesis_development
- Content role tags: ["literature_gap", "hypothesis_development", "theory_argument", "model_setup", "assumption_setup"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "model_design_logic"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_theory_assumptions", "position_research_gap"]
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
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "research_perspective_contribution", "theory_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: literature_gap
- Logic progression: weak
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: 绿色
- Topic tags: ["绿色", "green", "债券", "development", "credit"]
- Attachment: 9KWFG4UR
- Parent attachment: 
- Record ID: d76877c2c2d3-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9KWFG4UR/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9KWFG4UR/张小茜 et al. 2023 - 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角.pdf

````text
Title: 绿色债券有利于降低企业融资成本吗——来自政府监管和环境治理的视角
Channel: body
Page: 3
Section role: theory
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_gap
Evidence role: theory_framing
Agent use: build_theory
Model family: moderation
Contribution role: research_gap_boundary
Paragraph function: literature_gap
Logic progression: weak
Section path: ——来自政府监管和环境治理的视角 > 理论分析与研究假设

假设 1(绿色溢价的存在性): 绿色债券的发行利差小于非绿色债券。企业发行绿色债券通过向市场传递信号降低融资成本, 企业三废排放和绿色创新在绿色债券的发行利差中起到调节作用。
````

### 10. 金融强监管的实体经济效应——来自资管新规的经验证据

- Channel: body
- Page: 4
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions", "other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.322
- Document family: mixed
- Document family primary: empirical
- Document family secondary: policy
- Document family confidence: 0.299
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: methodology
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: policy
- Paper shape confidence: 0.299
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: methodology
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: abstract
- Document structure confidence: 0.141
- Document structure tags: ["related_work", "abstract", "data", "model", "results"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "measurement_validation", "empirical_result"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "measurement_validity"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_theory_assumptions", "position_research_gap"]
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
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1985-2021
- Citation span: 1985;1998;2008;2009;2010;2015;2016;2017;2018;2019;2020;2021
- Topic: 资管
- Topic tags: ["资管", "新规", "financial", "real", "economy"]
- Attachment: I8UQFSTC
- Parent attachment: 
- Record ID: 1586d638b92a-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I8UQFSTC/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I8UQFSTC/李 et al. 2022 - 金融强监管的实体经济效应——来自资管新规的经验证据.pdf

````text
Title: 金融强监管的实体经济效应——来自资管新规的经验证据
Channel: body
Page: 4
Section role: theory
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
Content role: literature_gap
Evidence role: theory_framing
Agent use: build_theory
Identification family: matching_psm
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 金融强监管的实体经济效应* > 理论分析与假设发展

从微观企业行为视角支持监管有效观的文献主要分为两类。一类文献从实体企业金融化视角间接论述金融监管的必要性。王永钦等(2015)认为非金融企业的影子银行活动可能会引起连锁反应，一旦债务人违约，则会将风险传递至债权人，甚至增加银行的坏账风险。彭俞超等(2018b)认为实体企业“脱实向虚”导致的股价崩盘风险增加是系统性金融风险产生的一条路径。李建军和韩珣(2019)发现非金融企业影子银行化会加剧企业经营风险。另一类文献从监管政策的经济后果视角论述金融监管的有效性。彭俞超和何山(2020)发现通过资管新规强化金融监管使资本向高效率企业集中，提高了资源配置效率。赵峰等(2021)发现金融衍生品监管提高了企业审计质量，降低了企业被出具非标准审计意见的概率。

然而，少量文献也从微观企业行为视角提供了监管无效观的证据。Franks et al. (1998) 认为金融监管带来金融市场宏观收益的同时，也会产生巨大的直接成本（如监管机构执法成本）和间接成本（如企业内部管理成本和业务收入损失等），如果监管的成本高于收益，则这些成本将给企业带来沉重的负担，并最终人为构成进入壁垒，削弱行业的市场竞争。蒋敏等(2020) 发现资管新规实施后，影子银行融资规模大幅降低，使得企业融资成本、融资约束程度显著提升。彭俞超和何山(2020) 发现资管新规虽然提高了资源配置效率，但“一步到位”的监管政策也会带来一定的经济成本。周上尧和王胜(2021) 发现虽然对影子银行的强监管有效降低了系统性金融风险，但同时也导致资金更多流向低风险企业，导致资源错配，降低了企业投资效率和长期产出水
````

### 11. 气候金融研究进展

- Channel: body
- Page: 2
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: theory
- Section role tags: ["other", "theory", "model"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: policy
- Research paradigm confidence: 0.327
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.297
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.297
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: related_work
- Document structure confidence: 0.381
- Document structure tags: ["abstract", "related_work", "mechanism", "theory"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "empirical_result", "mechanism_explanation", "theory_argument"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "research_gap", "background_context", "empirical_finding"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "position_research_gap", "draft_intro"]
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
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "research_content_contribution", "theory_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2018-2021
- Citation span: 2018;2019;2021
- Topic: 气候
- Topic tags: ["气候", "climate", "风险管理", "risk", "金融"]
- Attachment: 9SL4HRLH
- Parent attachment: 
- Record ID: 1fb26df13e5f-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9SL4HRLH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9SL4HRLH/陈 et al. 2021 - 气候金融研究进展.pdf

````text
Title: 气候金融研究进展
Channel: body
Page: 2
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
Content role: literature_gap
Evidence role: theory_framing
Agent use: build_theory
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 气候金融研究进展* > (二)气候风险与资产价格:实证研究

现有研究表明，企业所在地区气温越高，企业利润率越低，当企业长时间处于高温天气下时，应对高温天气的成本导致销售成本及各类费用的增加(Pankratz et al, 2019)。考虑到发展中国家生产水平相对落后，其应对极端天气的成本更高，气温对企业业绩的负面影响在发展中国家出现的可能性较大。高温对印度企业生产率也有显著的负面影响，Somanathan et al(2021)主要从劳动生产率的角度进行研究发现，高温不但会抑制印度工人生产效率，还会降低工人出勤率。同样，科特迪瓦的高温天气也会降低当地企业生产率，从而影响企业经营业绩(Foltz & Nouhoum, 2018)。也有研究发现，高温天气降低了中国制造业全要素生产率(Zhang et al, 2018)。这是因为高温会使工人感到疲惫，甚至出现认知障碍，同时也会影响生产设备的正常工作状态，从而造成劳动及资本生产率下降。从全球范围内来看，气温对公司业绩的负面影响也比较显著。Pankratz et al(2019)研究发现，气温对工人的影响是气温恶化企业经营状况的重要渠道。Kumar et al(2019)进一步从股票市场角度研究极端气温与企业的关系。他们将股价收益率对极端气温变化的反应定义为企业的气候敏感度，在极端气温影响下，股票收益率波幅大则企业气候敏感度高，并且发现，企业敏感度越高，其股票收益率越低，这说明股票市场对企业气候敏感度反应不足。
````

### 12. 连锁董事绿色经历会促进企业绿色创新“增量提质”吗

- Channel: body
- Page: 3
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.338
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.345
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.345
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: case_study
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: mechanism
- Document structure confidence: 0.169
- Document structure tags: ["related_work", "mechanism", "model", "results", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "tutorial", "review_article"]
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
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "theory_argument", "hypothesis_development"]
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
- Identification family: matching_psm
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
- Citation year range: 2003-2022
- Citation span: 2003;2006;2010;2013;2014;2016;2018;2019;2022
- Topic: green
- Topic tags: ["green", "innovation", "绿色", "firms", "enterprises"]
- Attachment: GRS4JFKQ
- Parent attachment: 
- Record ID: 45d8494abea7-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GRS4JFKQ/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GRS4JFKQ/王分棉 et al. 2023 - 连锁董事绿色经历会促进企业绿色创新“增量提质”吗.pdf

````text
Title: 连锁董事绿色经历会促进企业绿色创新“增量提质”吗
Channel: body
Page: 3
Section role: theory
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: theory_framing
Agent use: build_theory
Model family: optimization
Identification family: matching_psm
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 连锁董事绿色经历会促进企业绿色创新 “增量提质”吗 > 理论分析与研究假说

已有研究基于资源依赖理论考察了连锁董事对企业的影响，Hillman and Dalziel(2003)提出，董事会拥有的人力资本和社会资本有助于企业从外部获取稀缺资源和重要信息。其中，人力资本是指董事的经验、知识和专长，如对某个行业的了解和对某个特定事件的熟悉程度，而这些经验会影响董事关注的内容以及他们如何制定决策；社会资本则指董事通过其与公司内部和外部建立的关系网络所带来的资源(Hillman and Dalziel, 2003)。因此，连锁董事可以帮助联结企业之间互通资源、共享信息（王营和曹廷求，2014），已成为企业从外部获取可靠、低成本资源和信息的重要渠道。陈仕华等(2013)发现，连锁董事作为传递信息的重要渠道，有助于缓解企业并购双方之间的信息不对称而对并购行为产生重要影响；王营和曹廷求(2014)则发现连锁董事作为企业间的网络联结还会影响企业面临的融资约束；王营和张光利(2018)发现连锁董事可以通过引资和引智来促进民营企业创新。综上，尽管已有研究关注了连锁董事对企业创新的影响，但是尚未关注连锁董事是否以及如何影响企业绿色创新，更没有关注连锁董事的绿色经历与企业绿色创新的内在关系，而对该问题的深入研究有助于在更深层次揭示连锁董事对企业绿色创新的影响机制，这正是本文研究的重点问题。

## 2. 理论分析与研究假说

(1)有绿色经历连锁董事与企业绿色创新。相对于一般创新而言，绿色创新更具复杂性，需要企业整合和匹配产业中一系列技术才能驱动绿色技术创新(于飞等，2019；刘剑民等，2022)。因此，企业需要通过不
````

### 13. 连锁董事绿色经历会促进企业绿色创新“增量提质”吗

- Channel: body
- Page: 3
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.338
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.345
- Document family tertiary: theory
- Document family quaternary: methodology
- Document family quinary: case_study
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.345
- Paper shape tertiary: theory
- Paper shape quaternary: methodology
- Paper shape quinary: case_study
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: mechanism
- Document structure confidence: 0.169
- Document structure tags: ["related_work", "mechanism", "model", "results", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "tutorial", "review_article"]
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
- Content role tags: ["agenda_setting", "literature_gap", "mechanism_explanation", "qualitative_evidence", "theory_argument"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "background_context"]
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
- Model family: none
- Identification family: matching_psm
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "research_content_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: mechanism_support
- Citation year range: 2010-2023
- Citation span: 2010;2014;2023
- Topic: green
- Topic tags: ["green", "innovation", "绿色", "firms", "enterprises"]
- Attachment: GRS4JFKQ
- Parent attachment: 
- Record ID: 45d8494abea7-body-00005
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/GRS4JFKQ/rag_pack
- Zotero file: /Users/klause/Zotero/storage/GRS4JFKQ/王分棉 et al. 2023 - 连锁董事绿色经历会促进企业绿色创新“增量提质”吗.pdf

````text
Title: 连锁董事绿色经历会促进企业绿色创新“增量提质”吗
Channel: body
Page: 3
Section role: theory
Document structure: related_work
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: agenda_setting
Evidence role: theory_framing
Agent use: build_theory
Identification family: matching_psm
Contribution role: research_gap_boundary
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: mechanism_support
Section path: 连锁董事绿色经历会促进企业绿色创新 “增量提质”吗 > 理论分析与研究假说

有绿色经历连锁董事有助于企业从外部获取更多资源，缓解融资约束对绿色创新的制约。绿色创新的高投入、高风险特征需要企业从外部获取资金弥补研发资金缺口，而绿色信贷是缓解企业绿色创新融资约束的重要方式(谭常春等，2023)。有绿色经历连锁董事可以通过信息效应和资源效应来帮助企业获取资源以缓解融资约束(王营和曹廷求，2014)，具体分析如下：①有绿色经历连锁董事通过信息效应降低了信息不对称问题，有助于企业获取绿色信贷资源。企业获取绿色信贷资源面临的信息不对称问题主要表现为贷前融资成本高和贷后资金使用监督难(谭常春等，2023)，具体来看，在获取绿色信贷前，因企业绿色创新信息披露不全带来的信息不对称会导致企业难以获得绿色贷款；在获取绿色信贷后，银行难以实时监控企业获取绿色贷款后的使用途径、使用效率以及绿色创新成效。由于有绿色经历连锁董事拥有大量重要且有益的商业联系，如顾客、供应商以及政府机构等，企业积极开展绿色创新的意愿和行为会通过连锁董事网络进行广泛传播(Wincent et al., 2010)，这将有助于把企业积极开展绿色创新活动的信息传递到资本市场，从而有效缓解企业申请绿色信贷时面临的信息不对称，有助于企业获取更大规模的绿色贷款、更低的融资成本以及更长的贷款期限(王营和曹廷求，2014)，推动企业开展绿色治理(洪祥骏等，2023)，促进企业提高绿色创新数量。此外，有绿色经历连锁董事不仅更加关注绿色创新问题，也会出于对个人声誉的维护更加积极地履行监督职能，降低代理成本，促使企业将获取的绿色贷款投入到能够真正提升企业价值的高质量绿色创新活动中，从而也会提升企业绿色创新质量。②有绿色经历连锁董事通过资源效应帮助企业拓宽了外部融资渠道。企业通过有绿色经历连
````

### 14. 数字化转型如何赋能企业绿色创新发展

- Channel: body
- Page: 2
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "related_work", "references"]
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
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "literature_synthesis", "review_synthesis", "survey_taxonomy"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_literature_review", "map_literature_taxonomy"]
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
- Quality risk: citation_not_systematic_risk
- Quality risk tags: ["citation_not_systematic_risk", "internal_draft_tone_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: literature_stream
- Citation year range: 2016-2023
- Citation span: 2016;2017;2018;2019;2020;2021;2022;2023
- Topic: enterprises
- Topic tags: ["enterprises", "数字化", "转型", "绿色", "digital"]
- Attachment: AKNGUPY7
- Parent attachment: 
- Record ID: 49cf4fc2a6b2-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AKNGUPY7/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AKNGUPY7/王海 et al. 2023 - 数字化转型如何赋能企业绿色创新发展.pdf

````text
Title: 数字化转型如何赋能企业绿色创新发展
Channel: body
Page: 2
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
Content role: citation_anchor
Evidence role: theory_framing
Agent use: build_theory
Model family: optimization
Identification family: observational
Contribution role: research_gap_boundary
Quality risk: citation_not_systematic_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: literature_stream
Section path: 数字化转型如何赋能企业绿色创新发展* > (二)理论分析

## (一)文献回顾

1. 数字化转型的影响研究。伴随着大数据、云计算和人工智能等数字技术不断发展，数字化转型逐渐成为企业变革的重要突破点。一方面，数字化转型将促进企业发展（Teece，2018；周红星、黄送钦，2023；梁昊光、秦清华，2023）。首先，数字化转型不仅能够提高企业创新研发效率，增加企业跨界融合可能性，还有助于企业更为迅捷地捕捉市场变化并做出响应（Singh & Hess，2017），进而实现对产品的快速迭代和不断优化，最终改善企业经营绩效。其次，数字化转型能够提升企业的数据挖掘、整合及分析能力，使得数据资源在企业生产过程中发挥的作用愈发重要。在这一过程中，数字技术的深度应用将使得企业转向数据驱动型发展模式，通过收集分析各经营环节的实时数据来追踪市场动向，从而提高战略决策质量（戚聿东、肖旭，2020）。再次，伴随着数字化转型步伐加快，企业将更容易运用数字技术来提高内部沟通效率，打破企业内部不同环节、不同模块和不同部门之间的“数据孤岛”现象，从而提高企业生产运营管理水平（刘淑春等，2021）。最后，数字化转型还将重塑企业的研发设计、生产制造和营销服务等模式，由此强化企业创新意识、增强企业创新能力（倪克金、刘修岩，2021）。

另一方面，数字化转型能够提升企业效率(Byun et al, 2018; Kromann et al, 2019; Mubarak et al, 2021)。首先，数字化转型将引领企业创新模式和创新体系变革，促使企业通过大数
````

### 15. 企业数字化与ESG履责

- Channel: body
- Page: 2
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions", "other"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "background_context"]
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
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "non_academic_expression_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2015-2022
- Citation span: 2015;2019;2020;2021;2022
- Topic: esg
- Topic tags: ["esg", "enterprise", "履责", "climate", "digitalization"]
- Attachment: I2I7WF4B
- Parent attachment: 
- Record ID: 8a9e129d1898-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/I2I7WF4B/rag_pack
- Zotero file: /Users/klause/Zotero/storage/I2I7WF4B/李志军 et al. 2024 - 企业数字化与ESG履责.pdf

````text
Title: 企业数字化与ESG履责
Channel: body
Page: 2
Section role: theory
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
Evidence role: theory_framing
Agent use: build_theory
Model family: optimization
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 企业数字化与 ESG 履责* > 理论分析与研究假说

## 二、理论分析与研究假说

近年来伴随着全球气候变化风险冲击的严峻挑战，兼顾环境保护、社会责任及治理有效的 ESG 价值理念日趋凸显重要性，国内外监管机构及利益相关者等对 ESG 履责行为越来越重视。同时在数字经济引动的绿色转型新机下，以大数据、人工智能等典型代表的新兴技术在企业战略管理和高质量发展方面产生深远影响。基于 ESG 理论框架，数字化在企业 ESG 管理中发挥重要作用，有效赋能 ESG 履责行为，本文的理论分析如下：

第一，数字化的绿色环境促进效应。从绿色环境发展来看，ESG体系中内含着企业在环境责任表现方面的积极作为，高质量的绿色环境治理能够强化ESG履责质量。从技术进步效应方面，技术能力要素能够有效促进环保绿色创新，以此构建企业持续竞争优势的资源基础（杨东和柴慧敏，2015），实现经济效益与环境效益的双赢发展。特别是在数字化赋能情景下，大数据要素在推动绿色转型发展方面具有重要作用（许宪春等，2019）。企业的数字化意味着其广泛采用大数据、人工智能等新兴技术，通过数字化赋能有效促进企业内外部信息环境的互通，加强数据要素的有效整合与价值管理，并通过数字化监测改善环境资源利用效率和绿色环保行为。数字化管理实施进程中，企业数字化能够促进内部管理活动创新，增进企业管理部门及研发部门之间创新资源信息共享，也加强了企业环境资源相关信息的有效传递；同时，数字化可以促进创新资源及其相关知识的有效整合，提升绿色技术创新能力，以此有效开展企业绿色创新活动（宋德勇等，2022），从而在绿色转型创新实践中积极影响环境绩效表现。
````

### 16. 公司财务特征与企业ESG评分的内在关联——基于随机森林方法的识别预测探究

- Channel: body
- Page: 2
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.387
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.273
- Document family tertiary: empirical
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.273
- Paper shape tertiary: empirical
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.36
- Document structure tags: ["model", "data", "results", "related_work", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.647
- Document genre tags: ["research_article", "data_note", "policy_report", "review_article"]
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
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: literature_gap
- Content role tags: ["literature_map", "literature_gap", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "literature_synthesis", "survey_taxonomy", "review_synthesis"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_literature_review", "map_literature_taxonomy"]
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
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "research_gap_boundary", "research_perspective_contribution", "measurement_contribution", "method_contribution"]
- Quality risk: internal_draft_tone_risk
- Quality risk tags: ["internal_draft_tone_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: esg
- Topic tags: ["esg", "financial", "特征", "财务", "评分"]
- Attachment: NI69W3R2
- Parent attachment: 
- Record ID: 9a5caf6dd00f-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NI69W3R2/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NI69W3R2/钟玮 et al. 2024 - 公司财务特征与企业ESG评分的内在关联——基于随机森林方法的识别预测探究.pdf

````text
Title: 公司财务特征与企业ESG评分的内在关联——基于随机森林方法的识别预测探究
Channel: body
Page: 2
Section role: theory
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 会计研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: literature_map
Evidence role: theory_framing
Agent use: build_theory
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: internal_draft_tone_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: measurement_precedent
Section path: ——基于随机森林方法的识别预测探究 > （一）财务特征与企业ESG评分内在关联的理论分析

## 二、理论分析、实践发展及文献综述

## （一）财务特征与企业ESG评分内在关联的理论分析

如图 1 所示，从服务利益相关者决策的信息路径体系看，企业内部形成的，以及与外部相关的数据信息可分为 ESG 类、财务类和其他信息。对于 ESG 信息，企业可根据自身实际需要编制对外发布公告，也可以遵循特定的报告准则标准编制可持续报告，会计准则是刻画企业财务特征的基础和标准，企业需要据此生成财务报告。财务特征是对企业财务健康状况的提炼总结，从信息来源和生成路径看，面对当前多元、海量的企业数据信息，不同主体对于信息有着不同的利益诉求，使得 ESG 评分结果、财务特征间呈现出一种复杂共生、交叉融合、动态变化的关系。会计准则和可持续发展报告准则都以反映企业价值为目标，在服务投资者决策方面发挥着极为重要作用，准则对信息筛选、识别、加工、报告、分析各环节的目标、范围、原则、标准等会直接影响信息质量。外部机构的 ESG 评分是综合运用企业原始数据信息、环境信息以及两类报告后的产物，如果其与财务报告信息、ESG 报告对各自应当关注的对象不聚焦，相互关系模糊，并且缺少对其评级本身优劣的识别判断标准，那么不仅这些评级结果本身的价值无从谈起，更会对投资者决策带来干扰。

从财务特征的具体构成看，其包括盈利能力、偿债能力、营运能力、市场表现等，理论上，企业 ESG 表现与财务业绩犹如车之两轮，鸟之双翼，应为相互促进，相得益彰的关系，但由于企业内部基础资源、行为决策差异，使得二者间的内在关联需要深入分析。如：企业的环
````

### 17. 碳中和管理的绿色创新效应研究——来自中国上市公司的经验证据

- Channel: body
- Page: 3
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: assumptions
- Section role tags: ["theory", "assumptions", "other"]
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "background_context"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "write_theory_assumptions", "draft_intro", "position_research_gap"]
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
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1976-2024
- Citation span: 1976;2013;2014;2018;2019;2021;2022;2023;2024
- Topic: carbon
- Topic tags: ["carbon", "neutrality", "green", "碳中", "innovation"]
- Attachment: DLEDFNHT
- Parent attachment: 
- Record ID: b2b93fc12e0e-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/DLEDFNHT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/DLEDFNHT/耀友福 et al. 2024 - 碳中和管理的绿色创新效应研究——来自中国上市公司的经验证据.pdf

````text
Title: 碳中和管理的绿色创新效应研究——来自中国上市公司的经验证据
Channel: body
Page: 3
Section role: theory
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
Evidence role: theory_framing
Agent use: build_theory
Model family: mediation
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: ——来自中国上市公司的经验证据* > 理论推演与研究假说

第二，碳中和管理能够发挥代理成本缓释效应，以此积极影响企业的绿色创新行为。首先，代理冲突问题是影响企业绿色创新有效性的重要因素。在委托代理情景下，企业股东和管理者的价值取向不同会引致利益减损，以此带来股东与管理者之间的代理冲突问题（Jensen 和 Meckling，1976）。企业管理者也会受绩效压力、市场风险等因素驱动影响，使其更加关注企业短期业绩，此时管理者可能更倾向于投资次优的短期项目，放弃风险相对较高的长期项目（He 和 Tian，2013；Fang 等，2014）。这种管理者短视的代理行为会导致企业削减研发支出，降低资本投资效率和企业绩效（胡楠等，2021），使得较严重的代理问题不利于长期价值导向的企业绿色创新活动（王营和冯佳浩，2022）。而且，企业绿色创新过程中存在较高的信息风险问题，市场信息不透明会加剧了绿色创新过程中的代理冲突问题，此时需要借助有效的信息治理机制来缓解企业绿色创新活动中的信息不对称，强化绿色创新合约的有效履行。其次，沿着企业代理问题治理的逻辑起点，碳中和管理优势可以作为一种增进企业绿色创新合约履行的重要方式，并在缓解绿色创新决策中的绿色代理问题和交易成本方面发挥重要作用。具体在碳中和赋能的红利效应下，碳中和管理的绿色信息传递效能会减少企业管理者和股东的信息不对称，改善绿色创新合约履行中的信息透明度和降低股东的监督成本，发挥管理者努力工作的绿色监督效应，有助于减少管理者和股东之间的利益冲突问题，尤其是可能有效缓解股东与管理者合约履行过程中环境规制利益冲突所致的绿色代理成本，使得企业碳中和进程管理能够激励股东的绿色投资意愿度和管理者的
````

### 18. 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究

- Channel: body
- Page: 5
- Distance: strict_cache_score:3.138
- Section role: theory
- Section role primary: theory
- Section role secondary: model
- Section role tags: ["theory", "model", "assumptions", "other"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: theory_framing
- Evidence role primary: theory_framing
- Evidence role secondary: model_setup
- Evidence role tags: ["theory_framing", "model_setup", "theoretical_assumption", "research_gap", "method_design"]
- Agent use: build_theory
- Agent use primary: build_theory
- Agent use secondary: write_model
- Agent use tags: ["build_theory", "write_model", "explain_formula", "write_theory_assumptions", "position_research_gap"]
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
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1978-2024
- Citation span: 1978;2008;2009;2014;2015;2017;2018;2019;2020;2021;2022;2023
- Topic: 退市
- Topic tags: ["退市", "delisting", "risk", "战略", "企业"]
- Attachment: 7RBAL545
- Parent attachment: 
- Record ID: c364cc86dac2-body-00008
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7RBAL545/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7RBAL545/熊 et al. 2026 - 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究.pdf

````text
Title: 退市风险与企业战略选择——基于中国渐进式退市制度的实证研究
Channel: body
Page: 5
Section role: theory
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
Content role: literature_gap
Evidence role: theory_framing
Agent use: build_theory
Identification family: matching_psm
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Section path: 退市风险与企业战略选择 > 理论分析与研究假说

总体看,中国退市指标的演进体现了从无到有、从单一到多元、从宽松到严格的过程,渐进式地完善了退市制度。

## 2. 企业战略选择的影响因素

企业战略是公司基于既有资源禀赋，响应外部环境变动、谋求竞争优势并实现可持续发展的基础。Miles et al.(1978)依据战略激进程度，将其由低至高划分为防御型、分析型与进攻型三类。这种分类方法不仅涵盖了其他主要的战略分类，还可以通过上市公司的公开数据进行衡量，得到了学术界的广泛认同和应用。

公司实施的战略类型不同，在运营模式与组织架构上也会有较大差异。具体来说，将创新视为核心竞争力的进攻型企业，积极投身于前沿技术攻关和蓝海市场开拓，能够提供多样化的产品并涉足广泛的业务领域。该战略促使企业快速响应市场变化，释放出高成长信号，但往往伴随着收益水平的显著波动以及经营风险的增加。在组织形态上，进攻型企业为了应对跨领域的经营压力，通常设立大量职能交错的分支机构，致使组织架构繁杂冗余、决策链分散，这不仅增加了管理的复杂性，也诱发了较高的员工离职率。相比之下，防御型企业将效率作为其核心关注点，其业务范畴相对单一，通过降本增效与服务迭代来强化竞争壁垒，对未知的市场扩张持审慎态度。依托高度标准化的运行模式，防御型企业的业绩虽然增速缓慢，但能保持稳定的盈余；其组织架构往往呈现出高度集权化的特征，管理团队与员工梯队均保持着较长的任职周期，且内部成长空间广阔。对于分析型企业，其核心
````

## Table evidence

### 1. 企业社会责任与公司价值——基于ESG风险溢价的视角

- Channel: table
- Page: 7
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
- Table role: descriptive_statistics
- Table spec family: ols_fe
- Table design role: descriptive
- Table style signature: ols_fe|descriptive|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: table_descriptive_context
- Table context role: table_descriptive_context
- Formula context role: none
- Empirical context role: descriptive
- Model family: panel_regression
- Identification family: panel
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1966-2022
- Citation span: 1966;1996;1997;2005;2006;2008;2014;2017;2019;2021;2022
- Topic: esg
- Topic tags: ["esg", "溢价", "风险", "market", "valuation"]
- Attachment: PZFV3TNS
- Parent attachment: 
- Record ID: 023344beed7a-table-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PZFV3TNS/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PZFV3TNS/史永东 et al. 2023 - 企业社会责任与公司价值——基于ESG风险溢价的视角.pdf

Context window preview:

````text
[body:023344beed7a-body-00008 p.4 other] H1a: 股票的 ESG 指数越高, 未来收益率越低(ESG 风险溢价)。

## (二)ESG 正溢价

现实中,由于缺乏有效的信息获取手段,投资者尤其是个人投资者通常需要借助评级机构发布的ESG评分作为公司的ESG信号,以便进行投资决策。但是,目前并不存在统一的ESG评价体系,而不同评级机构的ESG评估标准存在很大偏差,ESG数据有效性饱受质疑(Berg et al., 2021)。因此,尽管评级机构具备一定信息优势,但投资者想要通过评级机构ESG评分,掌握企业真实的ESG表现也绝非易事(Christensen et al., 2022),因此,投资者与公司之间的信息不对称并没有得到有效缓解。此外,投资者行为偏误可能会放大这种信息不对称。比如,投机性较强的散户个人投资者的投资决策就容易受到过度关注、过度自信、盲目跟风等行为偏误的影响(Barber & Odean, 2008),加之近些年媒体对气候、环境问题的不断报道可能会放大投资者对ESG风险的担忧。在缺乏信息监督纠正机制的情况下,上述因素可能会诱使
````

````text
Title: 企业社会责任与公司价值——基于ESG风险溢价的视角
Channel: table
Page: 7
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: descriptive_statistics
Table specification family: ols_fe
Table design role: descriptive
Table caption: 主要变量描述性统计 注: Return 相关数值为放大 20 倍结果, ILL 相关数值为放大百万倍结果。
Model family: panel_regression
Identification family: panel
Variable role: index_component
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: table_descriptive_context
Table context role: table_descriptive_context
Empirical context role: descriptive
Section path: 企业社会责任与公司价值* > (一)ESG 风险溢价的存在性检验

Empirical/table context:
[body:023344beed7a-body-00008 p.4 other] H1a: 股票的 ESG 指数越高, 未来收益率越低(ESG 风险溢价)。

## (二)ESG 正溢价

现实中,由于缺乏有效的信息获取手段,投资者尤其是个人投资者通常需要借助评级机构发布的ESG评分作为公司的ESG信号,以便进行投资决策。但是,目前并不存在统一的ESG评价体系,而不同评级机构的ESG评估标准存在很大偏差,ESG数据有效性饱受质疑(Berg et al., 2021)。因此,尽管评级机构具备一定信息优势
````

### 2. 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据

- Channel: table
- Page: 8
- Distance: strict_cache_score:5.138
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
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "theory_argument", "hypothesis_development", "model_setup"]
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
- Table style signature: did|robustness|controls|fe|panel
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
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "model_contribution", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2009-2024
- Citation span: 2009;2011;2013;2014;2016;2019;2020;2021;2023;2024
- Topic: esg
- Topic tags: ["esg", "排放", "交易", "carbon", "sustainable"]
- Attachment: 4MWGZJ4S
- Parent attachment: 
- Record ID: 20a843308db9-table-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4MWGZJ4S/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4MWGZJ4S/温慧愉 et al. 2024 - 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据.pdf

Context window preview:

````text
[body:20a843308db9-body-00008 p.5 data] ## 三、研究设计

## (一) 样本选取和数据来源

本研究基于中国碳排放权交易试点逐步设立的准自然实验，识别碳排放权交易机制对上市公司ESG表现的影响。中国自2013年开始先后在八个省市建立碳交易所开展试点交易，考虑到碳排放权交易试点省市不是随机选择的 $^{1}$ ，本文在主要回归结果中使用限定在碳排放权试点所在省市的上市公司范围内进行匹配的样本，以缓解位于试点省市和非试点省市企业的 ESG 表现由于难以观测的固有差异导致的估计偏误。基于以上分析，本文选取中国 2009—2020 年位于试点省市的上市公司年度面板数据作为主要研究样本 $^{1}$ 。

被纳入碳排放权交易试点管控的企业名单根据各试点省市发展改革委或生态环境局公布的碳排放配额管理名单手工整理得到。上市公司的 ESG 评级来自 Wind 数据库。上市公司基本信息和财务指标来源于国泰安经济金融数据库(CSMAR)。为避免异常值的影响，剔除后续年度不再纳入碳排放配额管理名单、样本期间变更办公地址所在省份或行业的公司，以及金融保险业、非正常交
````

````text
Title: 碳市场激励下的企业ESG表现——来自中国碳排放权交易试点的经验证据
Channel: table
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
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: robustness_check
Table specification family: did
Table design role: robustness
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
Context role: table_robustness_context
Table context role: table_robustness_context
Empirical context role: robustness
Section path: 碳市场激励下的企业 ESG 表现 ——来自中国碳排放权交易试点的经验证据 > 生产价值效应

Empirical/table context:
[body:20a843308db9-body-00008 p.5 data] ## 三、研究设计

## (一) 样本选取和数据来源

本研究基于中国碳排放权交易试点逐步设立的准自然实验，识别碳排放权交易机制对上市公司ESG表现的影响。中国自2013年开始先后在八个省市建立碳交易所开展试点交易，考虑到碳排放权交易试点省市不是随机选择的 $^{1}$ ，本文在主要回归结果中使用限定在碳排放权试点所在省市的上市公司范围内进行匹配的样本，以缓解位于试点省市和非试点省市企业的 ESG 表现由于难以观测的固有差异导致的估计偏误。基于以上分析，本文选取中国 2009—2020 年位于试点省市的上市公司年度面板数据作为主要研究样本 $^
````

### 3. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: table
- Page: 10
- Distance: strict_cache_score:5.138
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

### 4. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: table
- Page: 17
- Distance: strict_cache_score:5.138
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

## Formula evidence

### 1. 上市公司碳信息披露的市场反应——来自重污染行业的证据

- Channel: formula
- Page: 1
- Distance: strict_cache_score:5.138
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: application
- Research paradigm confidence: 0.535
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.51
- Document family tertiary: application
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.51
- Paper shape tertiary: application
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.328
- Document structure tags: ["data", "results", "conclusion", "abstract", "intro"]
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
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: research_motivation
- Evidence role tags: ["formula_interpretation", "research_motivation", "research_gap", "background_context", "theory_framing"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_intro
- Agent use tags: ["explain_formula", "draft_intro", "position_research_gap", "build_theory", "write_literature_review"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: hypothesis
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\mathrm{CO}_{2}", "$\\mathrm{CO}_{2}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: iv_2sls
- Identification family: iv
- Variable role: instrumental_variable
- Variable role tags: ["instrumental_variable", "index_component"]
- Design risk: weak_instrument_check
- Design risk tags: ["weak_instrument_check"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 1997-2060
- Citation span: 1997;2008;2010;2012;2013;2015;2016;2017;2018;2019;2020;2021
- Topic: carbon
- Topic tags: ["carbon", "disclosure", "reaction", "companies", "market"]
- Attachment: BWXKRKPE
- Parent attachment: 
- Record ID: 9201fa35a1f6-formula-00048
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BWXKRKPE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BWXKRKPE/孙甲奎 et al. 2024 - 上市公司碳信息披露的市场反应——来自重污染行业的证据.pdf

Context window preview:

````text
[body:9201fa35a1f6-body-00002 p.1 intro] 界各国采纳和推崇。由于碳排放是导致温室效应的主要因素，为了缓解温室效应的负面影响，必须降低碳排放强度、加快向低碳经济转型。中国在促进低碳经济发展方面做了不少努力和探索，2010年8月，启动了低碳城市试点工作，确定首先在广东、辽宁、湖北、陕西、云南五省和天津、重庆、深圳、厦门、杭州、南昌、贵阳、保定八市开展低碳经济试点，努力建设以低碳排放为特征的产业体系和消费方式，促进经济发展方式的根本性转变；2020年9月，又在联合国大会上向全世界承诺将于2030年实现碳达峰、2060年实现碳中和的目标。在此背景下，上市公司履行环境责任和义务、降低碳排放强度，披露碳排放信息就被提高到一个新的位置。

胡锦涛同志在十八大报告中指出，“必须树立尊重自然、顺应自然、保护自然的生态文明理念，着力推进绿色发展、循环发展、低碳发展，努力建设美丽中国，实现中华民族永续发展”。习近平同志在十九大报告中强调，“人与自然是生命共同体，人类必须尊重自然、顺应自然、保护自然；推进绿色发展，加快建立绿色生产和消费的法律制度和政策导向，建立健全绿色
````

Formula LaTeX:

````latex
\mathrm{CO}_{2}
````

````text
Title: 上市公司碳信息披露的市场反应——来自重污染行业的证据
Channel: formula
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
Content role: agenda_setting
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
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: ——来自重污染行业的证据 > 引言

Formula (inline):
\mathrm{CO}_{2}

Formula context:
[body:9201fa35a1f6-body-00002 p.1 intro] 界各国采纳和推崇。由于碳排放是导致温室效应的主要因素，为了缓解温室效应的负面影响，必须降低碳排放强度、加快向低碳经济转型。中国在促进低碳经济发展方面做了不少努力和探索，2010年8月，启动了低碳城市试点工作，确定首先在广东、辽宁、湖北、陕西、云南五省和天津、重庆、深圳、厦门、杭州、南昌、贵阳、保定八市开展低碳经济试点，努力建设以低碳排放为特征的产业体系和消费方式，促进经济发展方式的根本性转变；2020年9月，又在联合国大会上向全世界承诺将于2030年实现碳达峰、2060年实现碳中和的目标。在此背景下，上市公司履行环境责任和义务、降低碳排放强度，披露碳排放信息就被提高到一个新的位置。

胡锦涛同志在十八大报告中指出，“必须树立尊重自然、顺应自然、保护自然的生态文明理念，着力推进绿色发展
````

### 2. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: formula
- Page: 1
- Distance: strict_cache_score:4.138
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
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
- Content role secondary: theory_argument
- Content role tags: ["agenda_setting", "theory_argument", "data_description", "estimation_design", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: abstract_summary
- Evidence role tags: ["formula_interpretation", "abstract_summary", "research_gap", "background_context", "theory_framing"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: draft_abstract
- Agent use tags: ["explain_formula", "draft_abstract", "draft_intro", "position_research_gap", "build_theory"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["33^{\\circ}C", "$33^{\\circ}C$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: fixed_effect
- Variable role tags: ["fixed_effect"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_content_contribution", "identification_contribution", "data_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1990-2035
- Citation span: 1990;2002;2012;2013;2018;2020;2021;2024;2025;2035
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-formula-00028
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Context window preview:

````text
[body:3109df129957-body-00001 p.1 abstract] 基于 2002 年至 2020 年中国市级面板数据, 采用双向固定效应模型分析极端气温对商业健康保险市场发展的影响. 回归结果显示, 极端高温 (日平均气温高于 $33^{\circ}C$ ) 的天数增加 1 单位标准差, 将导致人均商业健康保险保费收入增速上升 3.37 个百分点; 极端低温 (日平均气温低于 $0^{\circ}C$ ) 天数的影响不显著. 机制分析结果表明, 健康风险和风险信念影响渠道占主导地位, 但收入波动和供给渠道的影响不显著. 异质性分析结果显示, 极端高温对健康保险市场的影响在金融市场发展程度较高、教育水平较高以及医疗服务水平较高的地区更加明显. Inline formula LaTeX: $33^{\circ}C$; $0^{\circ}C$ Using city-level panel data from 2002 to 2020 in China, this study quantitatively examines the impact of extreme t
````

Formula LaTeX:

````latex
33^{\circ}C
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: formula
Page: 1
Section role: abstract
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
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: fixed_effect
Contribution role: research_gap_boundary
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Abstract

Formula (inline):
33^{\circ}C

Context: 摘要 基于 2002 年至 2020 年中国市级面板数据, 采用双向固定效应模型分析极端气温对商业健康保险市场发展的影响. 回归结果显示, 极端高温 (日平均气温高于 $33^{\circ}C$ ) 的天数增加 1 单位标准差, 将导致人均商业健康保险保费收入增速上升 3.37 个百分点; 极端低温 (日平均气温低于 $0^{\circ}C$ ) 天数的影响不显著. 机制分析结果表明, 健康风险和风险信念影响渠道占主导地位, 但收入波动和供给渠道的影响不显著. 异质性分析结果显示, 极端高温对健康保险市场的影响在金融市场发展程度较高、教育水平较高以及医疗服务水平较高的地区更加明显.

Formula context:
[body:3109df129957-body-00001 p.1 abstract] 基于 2002 年至 2020 年中国市级面板数据, 采用双向固定效应模型分析极端气温对商业健康保险市场发展的影响. 回归结果显示, 极端高温 (日平均气温高于 $33^{\ci
````

### 3. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: formula
- Page: 14
- Distance: strict_cache_score:4.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: hypothesis_development
- Content role tags: ["theory_argument", "hypothesis_development", "measurement_design", "data_description", "estimation_design"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "research_gap", "measurement_design", "index_measurement"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_model", "write_mechanism", "build_measurement_index"]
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
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "identification_contribution", "measurement_contribution", "data_contribution", "theory_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2081-2081
- Citation span: 2081
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-formula-00069
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

Context window preview:

````text
[body:3109df129957-body-00012 p.10 mechanism] 4.99% 和 5.25%.

## 4.2.4 供给影响渠道

除了上述需求侧的影响渠道之外, 极端气温还可能通过供给侧的渠道影响健康保险市场发展. 例如, 当气温上升导致健康风险上升, 可能导致健康保险的出险率和赔付比例上升, 进而导致保险公司提高费率, 这也会使得健康保险保费上升. 本文从两个角度对该渠道进行检验, 但结果显示该渠道的影响并不显著.

首先, 本文在主回归中加入省份和年份的交叉固定效应. 该交叉固定效应可以控制变量省级层面所有的因素. 如果保险市场供给侧发生了变化, 往往是以省级为单位进行的, 因此, 该交叉固定效应可以有效控制住健康保险市场供给侧的变化. 如表 6 的第 (1) 列所示, 此时 HighTemper 的回归系数依然在 $1\%$ 水平下统计显著, 但系数明显变小了. 这是因为一省之内, 特别是面积较小省份之内的城市气温相差较小, 所以省份和年份的交叉固定效应会部分吸收掉 HighTemper 的变化, 使得 HighTemper 的估计系数可能小于其真实情
````

Formula LaTeX:

````latex
1\%
````

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: formula
Page: 14
Section role: other
Document structure: mechanism
Document genre: research_article
Document language: zh
Record language: zh
Publication: 计量经济学报
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 4.2 教育水平

Formula (inline):
1\%

Context: 分组回归的结果如表 9 所示. 第 (1) 列报告了教育水平较低地区的回归结果. HighTemper 的回归系数为 0.2636 (标准误为 1.2081), 在统计意义上不显著. 第 (2) 列报告了教育水平较高地区的回归结果. 此时 HighTemper 的回归系数为 3.6008, 在 1% 水平下统计显著. 其经济意义也是显著的: 高温频率上升 1% 会使得人均健康保险保费增速提高约 0.014 个百分点. 同时, 组间系数检验的结果表明, 两组回归中 HighTemper 的估计系数的差异在 $1\%$ 水平下显著. 因此, 在教育水平较高的地区, 极端气温对健康保险市场的影响更为显著, 从而验证了本文的假设
````

### 4. 中国式金融分权

- Channel: formula
- Page: 20
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.353
- Document family: theory
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.431
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.431
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.386
- Document structure tags: ["model", "abstract", "conclusion", "intro", "references"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "formal_proposition", "proof_derivation", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "research_gap", "model_setup", "theoretical_proposition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_mechanism", "write_model", "write_theory_proposition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: objective_function
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["(1 + \\theta_{c})", "$(1 + \\theta_{c})$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: optimization
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "formalization_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1998-2050
- Citation span: 1998;2000;2011;2050
- Topic: 分权
- Topic tags: ["分权", "金融", "decentralization", "financial", "演变"]
- Attachment: H3ZB8PQF
- Parent attachment: 
- Record ID: 02050958fa76-formula-00114
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H3ZB8PQF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H3ZB8PQF/洪 et al. 2017 - 中国式金融分权.pdf

Context window preview:

````text
[body:02050958fa76-body-00018 p.19 other] ）、国企的金融优惠政策（如政府隐性担保和利率管制），对金融资本分配即金融分权显然具有重要影响。以下将在基本模型的基础上进一步讨论上述因素的影响。

Inline formula LaTeX: $(k_{c}=\mu_{c}(1+k_{s}))$

## 1. 国企利润的变化

由于国企在2000年前后利润表现出很大的不同，以及次贷危机后利润重新出现下降，这种利润变化很大程度上反映了除生产技术之外，外部市场环境或垄断地位的变化。国企如处于上游产业由于高度垄断会带来巨额的市场利润，而处于下游产业则由于面临民企的激烈竞争将出现严重亏损。国企利润的这种变化势必对金融分权产生重要影响。为了便于分析，我们作了线性简化，将上述影响表示成在其生产函数前增加一个系数，分别用 $(1 + \theta_{c})$ 、 $(1 + \theta_{s})$ 来反映央企、地方国企的利润变化。 $\theta_{c}$ ， $\theta_{s} > 0$ 表示因垄断获得超额利润， $\theta_{c}$ ， $\theta_
````

Formula LaTeX:

````latex
(1 + \theta_{c})
````

````text
Title: 中国式金融分权
Channel: formula
Page: 20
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
Content role: hypothesis_development
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: optimization
Identification family: theory_model
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 中国式金融分权 > 国企利润的变化

Formula (inline):
(1 + \theta_{c})

Context: 由于国企在2000年前后利润表现出很大的不同，以及次贷危机后利润重新出现下降，这种利润变化很大程度上反映了除生产技术之外，外部市场环境或垄断地位的变化。国企如处于上游产业由于高度垄断会带来巨额的市场利润，而处于下游产业则由于面临民企的激烈竞争将出现严重亏损。国企利润的这种变化势必对金融分权产生重要影响。为了便于分析，我们作了线性简化，将上述影响表示成在其生产函数前增加一个系数，分别用 $(1 + \theta_{c})$ 、 $(1 + \theta_{s})$ 来反映央企、地方国企的利润变化。 $\theta_{c}$ ， $\theta_{s} > 0$ 表示因垄断获得超额利润， $\theta_{c}$ ， $\theta_{s} < 0$ 则表明因激烈竞争所导致的亏损。从而央企和地方国企的生产函数分别变为 $(1 + \theta_{c})A_{c}K_{c}^{\alpha}$ 、 $(1 + \theta_{s})A_{s}K_{s}^{\alpha}$ ，此时 $r_{s} = pa(1 + \theta_{s})A_{s}K_{s}^{\alpha
````

### 5. 中国式金融分权

- Channel: formula
- Page: 20
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.353
- Document family: theory
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.431
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.431
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.386
- Document structure tags: ["model", "abstract", "conclusion", "intro", "references"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "formal_proposition", "proof_derivation", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "research_gap", "model_setup", "theoretical_proposition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_mechanism", "write_model", "write_theory_proposition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: objective_function
- Context binding: same_page_or_same_section
- Context match type: proximity
- Context match terms: []
- Context role: formula_display_equation_context
- Table context role: none
- Formula context role: formula_display_equation_context
- Empirical context role: none
- Model family: optimization
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "formalization_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1998-2050
- Citation span: 1998;2000;2011;2050
- Topic: 分权
- Topic tags: ["分权", "金融", "decentralization", "financial", "演变"]
- Attachment: H3ZB8PQF
- Parent attachment: 
- Record ID: 02050958fa76-formula-00123
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H3ZB8PQF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H3ZB8PQF/洪 et al. 2017 - 中国式金融分权.pdf

Context window preview:

````text
[body:02050958fa76-body-00018 p.19 other] 推论 1 中央政府和地方政府在对待民营金融态度上存在显著的程度差异。一般地，当地方国企经营状况越好，控制权收益越大时，地方政府对地方金融控制越强，比较而言，此时中央政府则更愿意发展民营金融 $k_{s}$ 较 $k_{c}$ 上升幅度更大；当地方国企经营状况较差，控制权收益趋于零时，则可能会出现相反的情形，即地方政府更有积极性促进民营金融发展 $k_{s}$ 较 $k_{c}$ 下降得更快）。

Inline formula LaTeX: $k_{s}$; $k_{c}$; $k_{s}$; $k_{c}$

一般情形下中央政府之所以比地方政府更有积极性去发展民营金融，主要是由于两者在目标函数上存在显著差异。对于中央政府而言，发展民营金融在增加民企投资高效产出的同时，可以减少地方国企投资的低效产出，两者都有利于实现社会总产出的增加；而地方政府要发展民营金融则必须限制对地方国企的金融支持，尽管会带来民企投资的高效产出，但也会相应减少对地方国企的控制权收益。在相反的情形下，地方国企亏损严重需要地方政府给予大
````

Formula LaTeX:

````latex
U _ {s} = p \left(1 + \theta_ {s}\right) A _ {s} K _ {s} ^ {\alpha} - r _ {s} K _ {s} + b _ {s} \left(1 + \theta_ {s}\right) A _ {s} K _ {s} ^ {\alpha} + p A _ {p} K _ {p} ^ {\alpha} - r _ {p} K _ {p},
````

````text
Title: 中国式金融分权
Channel: formula
Page: 20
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
Content role: hypothesis_development
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: display
Model family: optimization
Identification family: theory_model
Contribution role: mechanism_contribution
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: proximity
Context role: formula_display_equation_context
Formula context role: formula_display_equation_context
Section path: 中国式金融分权 > 国企利润的变化

Formula (display):
U _ {s} = p \left(1 + \theta_ {s}\right) A _ {s} K _ {s} ^ {\alpha} - r _ {s} K _ {s} + b _ {s} \left(1 + \theta_ {s}\right) A _ {s} K _ {s} ^ {\alpha} + p A _ {p} K _ {p} ^ {\alpha} - r _ {p} K _ {p},

Formula context:
[body:02050958fa76-body-00018 p.19 other] 推论 1 中央政府和地方政府在对待民营金融态度上存在显著的程度差异。一般地，当地方国企经营状况越好，控制权收益越大时，地方政府对地方金融控制越强，比较而言，此时中央政府则更愿意发展民营金融 $k_{s}$ 较 $k_{c}$ 上升幅度更大；当地方国企经营状况较差，控制权收益趋于零时，则可能会出现相反的情形，即地方政府更有积极性促进民营金融发展 $k_{s}$ 较 $k_{c}$ 下降得更快）。

Inline formula LaTeX: $k_{s}$; $k_{c}$; $k_{s}$; $k
````

### 6. 中国式金融分权

- Channel: formula
- Page: 20
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.353
- Document family: theory
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.431
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.431
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.386
- Document structure tags: ["model", "abstract", "conclusion", "intro", "references"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "formal_proposition", "proof_derivation", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "research_gap", "model_setup", "theoretical_proposition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_mechanism", "write_model", "write_theory_proposition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: objective_function
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["k_{s}", "$k_{s}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: optimization
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "formalization_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2000-2050
- Citation span: 2000;2050
- Topic: 分权
- Topic tags: ["分权", "金融", "decentralization", "financial", "演变"]
- Attachment: H3ZB8PQF
- Parent attachment: 
- Record ID: 02050958fa76-formula-00127
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H3ZB8PQF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H3ZB8PQF/洪 et al. 2017 - 中国式金融分权.pdf

Context window preview:

````text
[body:02050958fa76-body-00018 p.19 other] 推论 1 中央政府和地方政府在对待民营金融态度上存在显著的程度差异。一般地，当地方国企经营状况越好，控制权收益越大时，地方政府对地方金融控制越强，比较而言，此时中央政府则更愿意发展民营金融 $k_{s}$ 较 $k_{c}$ 上升幅度更大；当地方国企经营状况较差，控制权收益趋于零时，则可能会出现相反的情形，即地方政府更有积极性促进民营金融发展 $k_{s}$ 较 $k_{c}$ 下降得更快）。

Inline formula LaTeX: $k_{s}$; $k_{c}$; $k_{s}$; $k_{c}$

一般情形下中央政府之所以比地方政府更有积极性去发展民营金融，主要是由于两者在目标函数上存在显著差异。对于中央政府而言，发展民营金融在增加民企投资高效产出的同时，可以减少地方国企投资的低效产出，两者都有利于实现社会总产出的增加；而地方政府要发展民营金融则必须限制对地方国企的金融支持，尽管会带来民企投资的高效产出，但也会相应减少对地方国企的控制权收益。在相反的情形下，地方国企亏损严重需要地方政府给予大
````

Formula LaTeX:

````latex
k_{s}
````

````text
Title: 中国式金融分权
Channel: formula
Page: 20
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
Content role: hypothesis_development
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: optimization
Identification family: theory_model
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 中国式金融分权 > 国企利润的变化

Formula (inline):
k_{s}

Context: 命题3 $k_{s}$ 随着 $\theta_{s}$ 的增加而增大， $\mu_{c}$ 是否增大取决于 $\theta_{c} / \theta_{s}$ 的相对大小，并与其正相关。这意味着随着国企利润的增加，中央与地方政府都有加强金融控制的倾向；反之，则倾向于放松金融控制，增强金融分权。

Formula context:
[body:02050958fa76-body-00018 p.19 other] 推论 1 中央政府和地方政府在对待民营金融态度上存在显著的程度差异。一般地，当地方国企经营状况越好，控制权收益越大时，地方政府对地方金融控制越强，比较而言，此时中央政府则更愿意发展民营金融 $k_{s}$ 较 $k_{c}$ 上升幅度更大；当地方国企经营状况较差，控制权收益趋于零时，则可能会出现相反的情形，即地方政府更有积极性促进民营金融发展 $k_{s}$ 较 $k_{c}$ 下降得更快）。

Inline formula LaTeX: $k_{s}$; $k_{c}$; $k_{s}$; $k_{c}$

一般情形下中央政府之所以比地方政府更有积极性去发展民营金融，主要是
````

### 7. 中国式金融分权

- Channel: formula
- Page: 20
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.353
- Document family: theory
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.431
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.431
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.386
- Document structure tags: ["model", "abstract", "conclusion", "intro", "references"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "formal_proposition", "proof_derivation", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "research_gap", "model_setup", "theoretical_proposition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_mechanism", "write_model", "write_theory_proposition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: objective_function
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\theta_{s}", "$\\theta_{s}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: optimization
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "formalization_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 1998-2050
- Citation span: 1998;2000;2011;2050
- Topic: 分权
- Topic tags: ["分权", "金融", "decentralization", "financial", "演变"]
- Attachment: H3ZB8PQF
- Parent attachment: 
- Record ID: 02050958fa76-formula-00128
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H3ZB8PQF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H3ZB8PQF/洪 et al. 2017 - 中国式金融分权.pdf

Context window preview:

````text
[body:02050958fa76-body-00018 p.19 other] 金融资本分配即金融分权显然具有重要影响。以下将在基本模型的基础上进一步讨论上述因素的影响。

Inline formula LaTeX: $(k_{c}=\mu_{c}(1+k_{s}))$

## 1. 国企利润的变化

由于国企在2000年前后利润表现出很大的不同，以及次贷危机后利润重新出现下降，这种利润变化很大程度上反映了除生产技术之外，外部市场环境或垄断地位的变化。国企如处于上游产业由于高度垄断会带来巨额的市场利润，而处于下游产业则由于面临民企的激烈竞争将出现严重亏损。国企利润的这种变化势必对金融分权产生重要影响。为了便于分析，我们作了线性简化，将上述影响表示成在其生产函数前增加一个系数，分别用 $(1 + \theta_{c})$ 、 $(1 + \theta_{s})$ 来反映央企、地方国企的利润变化。 $\theta_{c}$ ， $\theta_{s} > 0$ 表示因垄断获得超额利润， $\theta_{c}$ ， $\theta_{s} < 0$ 则表明因激烈竞争所导致的亏损。从而央
````

Formula LaTeX:

````latex
\theta_{s}
````

````text
Title: 中国式金融分权
Channel: formula
Page: 20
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
Content role: hypothesis_development
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: optimization
Identification family: theory_model
Contribution role: mechanism_contribution
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 中国式金融分权 > 国企利润的变化

Formula (inline):
\theta_{s}

Context: 命题3 $k_{s}$ 随着 $\theta_{s}$ 的增加而增大， $\mu_{c}$ 是否增大取决于 $\theta_{c} / \theta_{s}$ 的相对大小，并与其正相关。这意味着随着国企利润的增加，中央与地方政府都有加强金融控制的倾向；反之，则倾向于放松金融控制，增强金融分权。

Formula context:
[body:02050958fa76-body-00018 p.19 other] 金融资本分配即金融分权显然具有重要影响。以下将在基本模型的基础上进一步讨论上述因素的影响。

Inline formula LaTeX: $(k_{c}=\mu_{c}(1+k_{s}))$

## 1. 国企利润的变化

由于国企在2000年前后利润表现出很大的不同，以及次贷危机后利润重新出现下降，这种利润变化很大程度上反映了除生产技术之外，外部市场环境或垄断地位的变化。国企如处于上游产业由于高度垄断会带来巨额的市场利润，而处于下游产业则由于面临民企的激烈竞争将出现严重亏损。国企利润的这种变化势必对金融分权产生重要影响。为了便于分析，我们作了线性简化，将上述影响表示成在其生产函数前增加一个系数，分别用 $(1 + \theta_{c})$
````

### 8. 中国式金融分权

- Channel: formula
- Page: 20
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.353
- Document family: theory
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.431
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.431
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: abstract
- Document structure confidence: 0.386
- Document structure tags: ["model", "abstract", "conclusion", "intro", "references"]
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: model_setup
- Content role tags: ["hypothesis_development", "model_setup", "formal_proposition", "proof_derivation", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theory_framing
- Evidence role tags: ["formula_interpretation", "theory_framing", "research_gap", "model_setup", "theoretical_proposition"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: build_theory
- Agent use tags: ["explain_formula", "build_theory", "write_mechanism", "write_model", "write_theory_proposition"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: objective_function
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\mu_{c}", "$\\mu_{c}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: optimization
- Identification family: theory_model
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "model_contribution", "formalization_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2000-2050
- Citation span: 2000;2050
- Topic: 分权
- Topic tags: ["分权", "金融", "decentralization", "financial", "演变"]
- Attachment: H3ZB8PQF
- Parent attachment: 
- Record ID: 02050958fa76-formula-00129
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H3ZB8PQF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H3ZB8PQF/洪 et al. 2017 - 中国式金融分权.pdf

Context window preview:

````text
[body:02050958fa76-body-00018 p.19 other] 要地方政府给予大量补贴以维持其生存时，其控制权收益将趋于零，就会出现地方政府比中央政府更有积极性放弃地方国企，通过发展民营金融来支持民营经济发展的现象。

## （三）模型拓展：金融分权影响因素的延伸讨论

前面的分析表明，金融分权从根本上取决于央企、地方国企和民企的投资效率差异，这种差异在现实中最直接的表现就是国企利润的变化。2000年前后国企利润发生了显著变化，这种变化势必对金融分权产生显著影响。另外财政金融政策或制度安排，诸如财政分权制度（如分税制）、国企的金融优惠政策（如政府隐性担保和利率管制），对金融资本分配即金融分权显然具有重要影响。以下将在基本模型的基础上进一步讨论上述因素的影响。

Inline formula LaTeX: $(k_{c}=\mu_{c}(1+k_{s}))$

## 1. 国企利润的变化

由于国企在2000年前后利润表现出很大的不同，以及次贷危机后利润重新出现下降，这种利润变化很大程度上反映了除生产技术之外，外部市场环境或垄断地位的变化。国企如处于上游产业由于高度垄
````

Formula LaTeX:

````latex
\mu_{c}
````

````text
Title: 中国式金融分权
Channel: formula
Page: 20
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
Content role: hypothesis_development
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Model family: optimization
Identification family: theory_model
Contribution role: mechanism_contribution
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: 中国式金融分权 > 国企利润的变化

Formula (inline):
\mu_{c}

Context: 命题3 $k_{s}$ 随着 $\theta_{s}$ 的增加而增大， $\mu_{c}$ 是否增大取决于 $\theta_{c} / \theta_{s}$ 的相对大小，并与其正相关。这意味着随着国企利润的增加，中央与地方政府都有加强金融控制的倾向；反之，则倾向于放松金融控制，增强金融分权。

Formula context:
[body:02050958fa76-body-00018 p.19 other] 要地方政府给予大量补贴以维持其生存时，其控制权收益将趋于零，就会出现地方政府比中央政府更有积极性放弃地方国企，通过发展民营金融来支持民营经济发展的现象。

## （三）模型拓展：金融分权影响因素的延伸讨论

前面的分析表明，金融分权从根本上取决于央企、地方国企和民企的投资效率差异，这种差异在现实中最直接的表现就是国企利润的变化。2000年前后国企利润发生了显著变化，这种变化势必对金融分权产生显著影响。另外财政金融政策或制度安排，诸如财政分权制度（如分税制）、国企的金融优惠政策（如政府隐性担保和利率管制），对金融资本分配即金融分权显然具有重要影响。以下将在基本模型的基础上进
````

## Figure evidence

### 1. 数字技术赋能与中国绿色金融高质量发展

- Channel: figure
- Page: 2
- Distance: strict_cache_score:2.088
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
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
- Chinese policy discourse: False
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: mechanism_explanation
- Content role tags: ["theory_argument", "mechanism_explanation", "research_question", "literature_gap", "background_context"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: research_motivation
- Evidence role tags: ["figure_framework", "research_motivation", "research_gap", "theory_framing", "conceptual_framework"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "draft_intro", "position_research_gap", "build_theory"]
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
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: mechanism_support
- Citation year range: unknown-unknown
- Citation span: 
- Topic: 范式
- Topic tags: ["范式", "赋能", "困境", "绿色", "金融"]
- Attachment: 8HZQI3U8
- Parent attachment: 
- Record ID: 34da13c0f1ad-figure-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8HZQI3U8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8HZQI3U8/丁赛杰 et al. 2025 - 数字技术赋能与中国绿色金融高质量发展.pdf

````text
Title: 数字技术赋能与中国绿色金融高质量发展
Channel: figure
Page: 2
Section role: intro
Document structure: abstract
Document genre: research_article
Document language: zh
Record language: zh
Publication: 国际金融研究
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: figure_framework
Agent use: redraw_figure
Contribution role: research_gap_boundary
Paragraph function: other
Citation support type: mechanism_support
Section path: 数字技术赋能与中国绿色金融高质量发展* > 引言

Figure caption: 图 1 “现实困境—赋能机制—赋能路径—范式重塑—理论反思”的理论分析框架

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8HZQI3U8/unzipped/images/f912a6c38bda7f315531a3ce33d7111ec5139abb718da79ea608190ba5145fdc.jpg
````

### 2. 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角

- Channel: figure
- Page: 13
- Distance: strict_cache_score:1.138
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
- Content role: hypothesis_development
- Content role primary: hypothesis_development
- Content role secondary: visual_framework
- Content role tags: ["hypothesis_development", "visual_framework", "data_description", "data_resource", "variable_definition"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: theory_framing
- Evidence role tags: ["figure_framework", "theory_framing", "research_gap", "conceptual_framework", "data_source"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "build_theory", "write_mechanism", "extract_data_sources"]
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
- Contribution role: mechanism_contribution
- Contribution role tags: ["mechanism_contribution", "measurement_contribution", "data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2030-2030
- Citation span: 2030
- Topic: risk
- Topic tags: ["risk", "financial", "climate", "风险", "征文"]
- Attachment: RP9P8D6Q
- Parent attachment: 
- Record ID: a3e93f6709a5-figure-00197
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RP9P8D6Q/杨子晖 et al. 2024 - 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角.pdf

````text
Title: 金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角
Channel: figure
Page: 13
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
Content role: hypothesis_development
Evidence role: figure_framework
Agent use: redraw_figure
Contribution role: mechanism_contribution
Paragraph function: other
Citation support type: literature_stream
Section path: 金融市场的“绿天鹅”风险研究* ——基于物理风险与转型风险的双重视角 > (五)应对气候金融风险政策的反事实分析

Figure caption: (b) 2030年第四季度 图 7 不同经营策略下代表性银行的预期资本损失对比 注：上图浅灰色与深灰色图例分别代表“绿色银行”与“褐色银行”假设下，各代表性银行的预期资本损失率。

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RP9P8D6Q/unzipped/images/3a082d07973fbc8f84cfe3a94095e763b4916ea626ef67bd58dd487ceb504aab.jpg
````

## Reference evidence

### 1. 宏观审慎与货币政策双支柱框架研究——基于系统性风险视角

- Channel: reference
- Page: 15
- Distance: strict_cache_score:1.088
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.465
- Document family: policy
- Document family primary: policy
- Document family secondary: empirical
- Document family confidence: 0.35
- Document family tertiary: conceptual
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: policy
- Paper shape primary: policy
- Paper shape secondary: empirical
- Paper shape confidence: 0.35
- Paper shape tertiary: conceptual
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: framework
- Document structure confidence: 0.25
- Document structure tags: ["abstract", "framework", "implications", "intro", "mechanism"]
- Document genre: commentary
- Document genre primary: commentary
- Document genre secondary: research_article
- Document genre confidence: 0.625
- Document genre tags: ["commentary", "research_article"]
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
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "theory_framing", "policy_implication"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "build_theory", "write_model"]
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
- Citation year range: 2012-2012
- Citation span: 2012
- Topic: 维度
- Topic tags: ["维度", "系统性", "风险", "审慎", "政策"]
- Attachment: WZ6IK6JG
- Parent attachment: 
- Record ID: 188f59271aac-reference-entry-reference-0012-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WZ6IK6JG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WZ6IK6JG/方 et al. 2019 - 宏观审慎与货币政策双支柱框架研究——基于系统性风险视角.pdf

````text
Title: 宏观审慎与货币政策双支柱框架研究——基于系统性风险视角
Channel: reference
Page: 15
Section role: references
Document structure: abstract
Document genre: commentary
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

- [1] 徐明东和陈学彬, 2012, 《货币环境、资本充足率与商业银行风险承担》, 《金融研究》第7期, 第50~62+489页。
````

### 2. 宏观审慎与货币政策双支柱框架研究——基于系统性风险视角

- Channel: reference
- Page: 16
- Distance: strict_cache_score:0.088
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.465
- Document family: policy
- Document family primary: policy
- Document family secondary: empirical
- Document family confidence: 0.35
- Document family tertiary: conceptual
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: policy
- Paper shape primary: policy
- Paper shape secondary: empirical
- Paper shape confidence: 0.35
- Paper shape tertiary: conceptual
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: framework
- Document structure confidence: 0.25
- Document structure tags: ["abstract", "framework", "implications", "intro", "mechanism"]
- Document genre: commentary
- Document genre primary: commentary
- Document genre secondary: research_article
- Document genre confidence: 0.625
- Document genre tags: ["commentary", "research_article"]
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
- Evidence role tags: ["reference_entry", "citation_context", "citation_support", "theory_framing", "policy_implication"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "audit_citation_logic", "build_theory", "write_model"]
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
- Citation year range: 2011-2011
- Citation span: 2011
- Topic: 维度
- Topic tags: ["维度", "系统性", "风险", "审慎", "政策"]
- Attachment: WZ6IK6JG
- Parent attachment: 
- Record ID: 188f59271aac-reference-entry-reference-0016-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WZ6IK6JG/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WZ6IK6JG/方 et al. 2019 - 宏观审慎与货币政策双支柱框架研究——基于系统性风险视角.pdf

````text
Title: 宏观审慎与货币政策双支柱框架研究——基于系统性风险视角
Channel: reference
Page: 16
Section role: references
Document structure: abstract
Document genre: commentary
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

- [15] 周小川, 2011, 《金融政策对金融危机的响应——宏观审慎政策框架的形成背景、内在逻辑和主要内容》, 《金融研究》第 1 期, 第 1 ~ 14 页。
````
