# MinerU Evidence Pack

- Query: 灾害 风险冲击 市场结构 资源配置 承保 研究问题 文献缺口
- Generated: 2026-08-21T12:50:37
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
- Recent 5y share: 0.9
- Recent 10y share: 0.9
- Top-5 source share: 0.6
- Channel counts: body=20
- Document languages: zh=20
- Record languages: zh=20
- Authority tiers: zh_core=20
- Source use roles: zh_style_anchor=20
- Citation support types: citation_cluster=13, measurement_precedent=3, literature_stream=2, data_source=1, method_precedent=1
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

### 1. 数字技术赋能与中国绿色金融高质量发展

- Channel: body
- Page: 8
- Distance: strict_cache_score:4.138
- Section role: other
- Section role primary: other
- Section role secondary: conclusion
- Section role tags: ["other", "conclusion"]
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
- Content role tags: ["literature_gap", "theory_argument", "method_procedure", "algorithm_design", "measurement_design"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "conclusion_takeaway", "research_gap", "theory_framing"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: extract_data_sources
- Agent use tags: ["write_methods", "extract_data_sources", "write_conclusion", "position_research_gap", "draft_intro"]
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
- Model family: optimization
- Identification family: matching_psm
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: internal_draft_tone_risk
- Quality risk tags: ["internal_draft_tone_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: moderate
- Citation support type: measurement_precedent
- Citation year range: 2023-2024
- Citation span: 2023;2024
- Topic: 范式
- Topic tags: ["范式", "赋能", "困境", "绿色", "金融"]
- Attachment: 8HZQI3U8
- Parent attachment: 
- Record ID: 34da13c0f1ad-body-00012
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8HZQI3U8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8HZQI3U8/丁赛杰 et al. 2025 - 数字技术赋能与中国绿色金融高质量发展.pdf

````text
Title: 数字技术赋能与中国绿色金融高质量发展
Channel: body
Page: 8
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
Evidence role: data_source
Agent use: write_methods
Model family: optimization
Identification family: matching_psm
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: internal_draft_tone_risk
Paragraph function: literature_gap
Logic progression: moderate
Citation support type: measurement_precedent
Table context role: table_data_description_context
Empirical context role: data_description
Section path: 数字技术赋能与中国绿色金融高质量发展* > （三）新型风险与系统脆弱性

## （二）技术迭代滞后与路径依赖

数字技术在赋能绿色金融发展时可能引发技术迭代滞后与路径依赖问题。早期技术投资的沉没成本与系统迁移难度导致技术迭代滞后。绿色金融数字化平台通常基于特定技术架构开发，高昂的初始投资和已聚合的数据资源将形成较高的沉没成本。此外，技术标准“先发锁定”效应明显，易形成路径依赖与新的“数据孤岛”。不同地区、金融机构优先开发满足自身短期需求的技术系统，在数据接口、认证逻辑、算法模型上自成体系。对于已接入机构，更新迭代技术方案具有较高的切换成本，这在一定程度上拖慢了全行业标准化进程。例如，在绿色信贷领域，多家大型银行各自建立了内部绿色智能识别系统，但其算法模型、数据输入口径不统一，这种分散化技术路线在长期会制约绿色金融生态的适应与进化能力。

为应对技术迭代滞后与路径依赖问题，需打破技术先发的锁定效应，推进高效迭代：一是强化顶层标准设计与互操作性要求。可以由国家发展和改革委员会（简称“国家发展改革委”）联合多部门制定《绿色金融数字化技术基础标准》，明确底层数据协议、应用程序编程接口、区块链底层等基础组件的开放性与兼容性要求，推动存量
````

### 2. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 2
- Distance: strict_cache_score:4.138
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

### 3. 气候政策不确定性与中国企业升级困境

- Channel: body
- Page: 9
- Distance: strict_cache_score:4.138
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

### 4. 金融强监管、短贷长投与企业债务风险：来自《资管新规》的证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:4.138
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

### 5. 拥抱绿色发展新范式：中国碳中和政策框架研究

- Channel: body
- Page: 16
- Distance: strict_cache_score:4.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: theory
- Research paradigm confidence: 0.306
- Document family: mixed
- Document family primary: theory
- Document family secondary: policy
- Document family confidence: 0.269
- Document family tertiary: empirical
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: policy
- Paper shape confidence: 0.269
- Paper shape tertiary: empirical
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: framework
- Document structure confidence: 0.267
- Document structure tags: ["abstract", "framework", "intro", "mechanism", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.5
- Document genre tags: ["research_article", "tutorial"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: concept_definition
- Content role tags: ["literature_gap", "concept_definition", "theory_argument", "method_procedure", "measurement_design"]
- Evidence role: measurement_design
- Evidence role primary: measurement_design
- Evidence role secondary: index_measurement
- Evidence role tags: ["measurement_design", "index_measurement", "research_gap", "theory_framing", "background_context"]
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
- Model family: moderation
- Identification family: none
- Variable role: index_component
- Variable role tags: ["index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "research_perspective_contribution", "measurement_contribution", "method_contribution", "theory_contribution"]
- Quality risk: internal_draft_tone_risk
- Quality risk tags: ["internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: measurement_precedent
- Citation year range: 2022-2060
- Citation span: 2022;2023;2060
- Topic: 范式
- Topic tags: ["范式", "碳中", "绿色", "发展", "development"]
- Attachment: QZINMT26
- Parent attachment: 
- Record ID: 81ad5337bab0-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QZINMT26/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QZINMT26/朱民 et al. 2023 - 拥抱绿色发展新范式：中国碳中和政策框架研究.pdf

Inline formula LaTeX preview:

````latex
$^{①}$
````

````text
Title: 拥抱绿色发展新范式：中国碳中和政策框架研究
Channel: body
Page: 16
Section role: other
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
Content role: literature_gap
Evidence role: measurement_design
Agent use: build_measurement_index
Model family: moderation
Variable role: index_component
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: internal_draft_tone_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: measurement_precedent
Context role: formula_measurement_context
Formula context role: formula_measurement_context
Section path: 拥抱绿色发展新范式:中国碳中和政策框架研究 > (六)消费模式的绿色转变

政府积极鼓励发展新的商业模式，支持商业模式转型，不仅应将外部成本内部化在产品价格之中，也应促进供给内容、市场结构、交易模式、企业治理结构等方面的转变。将消费方式转变内置于宏观经济政策设计和评估体系之中。这不仅包括直接的消费，还应该包括投资、信贷、财政、出口等政策。碳中和作为政府长期政策的一个关键约束，应作为政府宏观经济设计和决策的重要制约因素，最初的措施可包括逐步加强监管并最终淘汰“高碳排放、高能耗、资源性产品”。政府在教育引导方面也应发挥更大作用，并出台一些标志性的促进绿色消费的政策，加快引导健康消费方式的形成。这些试点项目可以包括对工作时间的限制、灵活就业，以及前文提到的禁售燃油车等。实施这些措施的同时，还应大力鼓励文化、旅游、体育、休闲等非资源密集型经济部门的增长。

世界经济* 2023年第3期 ·19

## 四 构建碳中和的支撑体系

发展范式转变是一个全面而深刻的系统性变革,需要机制设计、金融、技术等方面的强有力支撑。但是,目前的机制、金融和技术创新体系,很大程度上是传统发展模式下形成的,必须根据碳中和新发展范式的内在要求进行相应的转变。同时,这种系统性转变还必须以公平转型为前提
````

### 6. 资产泡沫及其政策应对：一个文献综述

- Channel: body
- Page: 16
- Distance: strict_cache_score:4.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: model_setup
- Content role tags: ["literature_map", "model_setup", "measurement_design", "data_description", "empirical_result"]
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: survey_taxonomy
- Evidence role tags: ["literature_synthesis", "survey_taxonomy", "review_synthesis", "model_setup", "measurement_design"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "write_model", "explain_formula", "build_measurement_index"]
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
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "model_contribution", "research_content_contribution", "measurement_contribution", "data_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1983-2023
- Citation span: 1983;2000;2009;2010;2012;2015;2016;2018;2020;2021;2022;2023
- Topic: 泡沫
- Topic tags: ["泡沫", "资产", "bubbles", "asset", "政策"]
- Attachment: 8I2IVICP
- Parent attachment: 
- Record ID: 84fd9e38b8ab-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8I2IVICP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8I2IVICP/陆毅 et al. 2024 - 资产泡沫及其政策应对：一个文献综述.pdf

````text
Title: 资产泡沫及其政策应对：一个文献综述
Channel: body
Page: 16
Section role: other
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
Content role: literature_map
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: mediation
Design risk: measurement_validity_needed
Contribution role: frontier_map
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 资产泡沫及其政策应对:一个文献综述 > (二)资产泡沫、风险传染与实体经济波动

2016;彭俞超和黄志刚，2018)。2010-2021年中国企业金融化程度不断加深(王春峰等,2022)②，金融业增加值占中国GDP的比重也呈上升趋势(见图5)，这说明中国宏观经济金融化程度在不断加深。因此，必须警惕脱实向虚风险，合理控制资产泡沫规模，防止过度金融化抑制中国经济增长。同时，由于脱实向虚和金融化趋势与宏观杠杆率攀升

说明:企业金融化程度为作者计算得到。数据来自中国经济金融研究数据库(CSMAR)和国家统计局。

紧密相关,故遏制脱实向虚可通过资产端的再配置提高债务乘数效应,实现稳增长和去杠杆的统一(陈伟泽等,2023)。

## (二)资产泡沫、风险传染与实体经济波动

资产泡沫本质上衡量的是金融市场中某种资产价格偏离基本面的现象,通常表现为资产价格大幅波动,一个自然的问题是:为什么资产价格波动和资产泡沫会影响实体经济?本部分主要讨论资产泡沫与实体经济的关系。首先,讨论金融市场上资产价格波动如何传导到实体经济;其次,讨论资产泡沫破灭的风险如何在个体和部门间传染和放大;最后,在开放经济框架下讨论外部风险如何作用于国内金融市场,并最终传导到实体经济。

1. 资产泡沫与实体经济。宏观经济学的一个重要议题是金融市场如何影响实体经济波动，大量文献对此进行了研究和尝试。金融加速器相关文献较早地将金融市场与实体经济相连。当经济中存在以借贷约束为代表的金融摩擦时，资产价格波动会影响企业抵押品的价值，进而影响企业借贷规模和实体经济运行，这又会进一步影
````

### 7. 金融秩序维护与企业ESG表现——来自金融司法审判的证据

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
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1997-2023
- Citation span: 1997;1998;1999;2010;2012;2017;2018;2019;2020;2021;2022;2023
- Topic: esg
- Topic tags: ["esg", "司法", "审判", "financial", "金融"]
- Attachment: 4L888PD9
- Parent attachment: 
- Record ID: 9abfd2a41e22-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4L888PD9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4L888PD9/魏建 et al. 2024 - 金融秩序维护与企业ESG表现——来自金融司法审判的证据.pdf

````text
Title: 金融秩序维护与企业ESG表现——来自金融司法审判的证据
Channel: body
Page: 2
Section role: related_work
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
Evidence role: literature_synthesis
Agent use: write_literature_review
Model family: optimization
Contribution role: research_gap_boundary
Quality risk: pseudo_novelty_risk
Paragraph function: literature_positioning
Logic progression: strong
Citation support type: citation_cluster
Section path: 金融秩序维护与企业 ESG 表现* > 文献综述

## 二、文献综述

与本文研究问题密切相关的文献主要两支:一支是研究法治环境对企业影响的法与金融领域的相关文献,另一支是研究企业ESG表现的相关文献。

20世纪90年代，La Porta、Lopez-de-Silanes、Shleifer和Vishny(以下简称“LLSV”)首次以“投资者保护”为核心阐明了法律渊源与金融市场发展之间的关系(许荣等，2020)。此后LLSV以及其他学者围绕法律制度与金融发展、公司发展之间的关系进行了更多、更深入的研究。传统的法与金融理论强调法律体系对公司发展的重要作用(La Porta et al., 1998)，包括企业融资(La Porta et al., 1997)、股权结构(La Porta et al., 1999)以及企业“公共产品”提供(Kitzmueller & Shimshack, 2012)等多个方面。司法作为法律体系中的关键一环，其对企业行为的影响也引起了学者们的广泛关注(范子英、赵仁杰, 2019; 黄俊等, 2021)。例如，企业所在地被巡回法庭覆盖以后，司法环境改善让企业的投资规模明显增加(黄俊等, 2021); 破产法庭设立以后，债权人法律保护的增强能够增强企业的债务融资能力(王永钦、薛笑阳,2022)。此外,法律的执行水平也会对企业行为产生重要影响。例如,Schiantarelli et al.(2020)指出,较高的法律执行效率可以削弱企业推迟偿还债务的动机。

在研究企业 ESG 表现的相关文献中，一部分学者主要关注企业 ESG 表现带来的经济后果。ESG 表现水平的提升有助于减少企业的经营成本(Béna
````

### 8. 碳市场的排放权配置效率及其提升空间

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.138
- Section role: related_work
- Section role primary: related_work
- Section role secondary: references
- Section role tags: ["related_work", "references", "other"]
- Research paradigm: simulation
- Research paradigm primary: simulation
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.317
- Document family: simulation
- Document family primary: simulation
- Document family secondary: methodology
- Document family confidence: 0.307
- Document family tertiary: empirical
- Document family quaternary: review
- Document family quinary: policy
- Paper shape: simulation
- Paper shape primary: simulation
- Paper shape secondary: methodology
- Paper shape confidence: 0.307
- Paper shape tertiary: empirical
- Paper shape quaternary: review
- Paper shape quinary: policy
- Document structure: simulation
- Document structure primary: simulation
- Document structure secondary: abstract
- Document structure confidence: 0.27
- Document structure tags: ["simulation", "abstract", "data", "related_work", "model"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: tutorial
- Document genre confidence: 0.375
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
- Model family: did
- Identification family: did
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: parallel_trends_needed
- Design risk tags: ["parallel_trends_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "identification_contribution", "citation_support_logic", "paragraph_style_model", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2003-2025
- Citation span: 2003;2008;2009;2010;2012;2013;2016;2017;2019;2020;2021;2022
- Topic: 排放
- Topic tags: ["排放", "carbon", "配置", "核定", "效率"]
- Attachment: A98EAIC3
- Parent attachment: 
- Record ID: d22bb7270479-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/A98EAIC3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/A98EAIC3/徐志伟 et al. 2026 - 碳市场的排放权配置效率及其提升空间.pdf

````text
Title: 碳市场的排放权配置效率及其提升空间
Channel: body
Page: 3
Section role: related_work
Document structure: simulation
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
Model family: did
Identification family: did
Variable role: measurement_variable
Design risk: parallel_trends_needed
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: citation_cluster
Section path: 碳市场的排放权配置效率及其提升空间 > 文献综述

## 二、文献综述

与本文关系密切的文献主要涉及以下三个领域：

(1)碳排放权交易政策的实施效果。自中国碳排放权交易试点政策实施以来，如何对政策效果进行客观科学评价一直是研究的焦点问题。该领域研究可分为两类：一类研究将碳市场视为企业生产决策的外生干预，基于微观企业数据，运用双重差分等计量模型考察政策实施对碳减排(Zhou et al., 2019; 吴茵茵等, 2021)、经济增长(余萍和刘纪显, 2020)、绿色创新(Chen et al., 2021; 袁礼和周正, 2022)、企业价值(沈洪涛和黄楠, 2019)、全要素生产率(张宁, 2022; Wu and Wang, 2022; 胡珺等, 2023)、产业结构低碳化(孙传旺等, 2025)、缓解农村地区能源贫困(何可等, 2023)以及劳动力和资本配置扭曲(李鹏, 2025)的影响。但简约主义范式下的计量经济模型难以充分体现排放权内生成本化这一碳市场的本质特征，自然也就难以对排放权配置效率进行细致观察。另一类研究是通过构建一般均衡模型(CGE)，将碳市场政策内生于经济系统，从宏观经济视角考察政策实施对制造业冲击(刘宇等, 2013)、高耗能产业转移(汤维祺等, 2016)、全球碳减排(段玉婉等, 2023)、宏观经济政策搭配协调(马广程等, 2024)以及缓解碳关税冲击(张兵兵等, 2025)的影响。除依然对碳市场自身内部运行逻辑缺
````

### 9. 低碳转型风险的“涟漪效应”

- Channel: body
- Page: 3
- Distance: strict_cache_score:4.138
- Section role: theory
- Section role primary: theory
- Section role secondary: 
- Section role tags: ["theory"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.302
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.272
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.272
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.153
- Document structure tags: ["model", "data", "theory", "framework", "results"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: agenda_setting
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "theory_argument", "model_setup"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "theory_framing", "research_motivation", "research_gap"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "build_theory", "draft_intro", "position_research_gap"]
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
- Model family: game_theory
- Identification family: observational
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: avoid_cross_paradigm_transfer
- Design risk tags: ["avoid_cross_paradigm_transfer"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "model_contribution", "viewpoint_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "non_academic_expression_risk", "mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 2020-2024
- Citation span: 2020;2021;2024
- Topic: carbon
- Topic tags: ["carbon", "张量", "low", "transition", "financial"]
- Attachment: CCSBPXU5
- Parent attachment: 
- Record ID: d37cc6ec1658-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/CCSBPXU5/rag_pack
- Zotero file: /Users/klause/Zotero/storage/CCSBPXU5/郑挺国 et al. 2024 - 低碳转型风险的“涟漪效应”.pdf

Inline formula LaTeX preview:

````latex
$^{①}$
````

````text
Title: 低碳转型风险的“涟漪效应”
Channel: body
Page: 3
Section role: theory
Document structure: model
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: model_derivation
Agent use: write_model
Model family: game_theory
Identification family: observational
Variable role: measurement_variable
Design risk: avoid_cross_paradigm_transfer
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: citation_cluster
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: 低碳转型风险的“涟漪效应” > 理论基础

A股上市公司分类。根据属性分类结果，在张量空间中对向量形式的收益率序列进行降解，构建包含多属性特征的张量收益率时间序列。进一步，通过估计前沿张量自回归(TenAR)模型，本文提出针对不同属性结构的风险关联指数测度与风险关联网络构建方法。最后，基于转型风险“涟漪效应”横向传导和纵向传导路径的理论基础，识别与量化转型风险在A股上市公司属性结构中的传导路径，探析其驱动因素以及低碳政策约束下的动态特征。

本文的边际贡献包括:①研究视角上,从多维属性视角考察金融风险关联效应,将上市公司的碳排放、贝塔系数、市值、市净率等特征在属性结构中内生化,构建新型张量时间序列数据,并结合TenAR模型,测算属性风险关联强度。②研究方法上,延拓现有风险关联效应测度框架,提出多维度属性风险关联指数测度和风险关联网络构建方法。该方法不仅可以用于分析以碳排放属性为核心的转型风险传导路径,而且广义看,可以刻画上市公司的任意属性受到冲击后产生的风险关联效应及其传导路径。③理论上,结合转型风险理论框架、股票市场的“涟漪效应”和行为经济学的信息级联(Informational Cascades)理论,提出转型风险“涟漪效应”的横向传导和纵向传导路径,从多维属性视角重
````

### 10. 气候变化脆弱性与跨境银行贷款：来自辛迪加贷款的证据

- Channel: body
- Page: 1
- Distance: strict_cache_score:3.138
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

### 11. 气候风险会加剧中国新能源产业链风险联动吗?

- Channel: body
- Page: 1
- Distance: strict_cache_score:3.138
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

### 12. 地缘政治风险阻碍了国家碳减排进程——基于跨国面板数据的实证研究

- Channel: body
- Page: 1
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: intro
- Section role tags: ["other", "intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.58
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.518
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.518
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: abstract
- Document structure confidence: 0.227
- Document structure tags: ["data", "abstract", "model", "results", "theory"]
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
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: agenda_setting
- Content role tags: ["abstract_digest", "agenda_setting", "literature_gap", "concept_definition", "theory_argument"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "abstract_summary", "background_context", "theory_framing"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "draft_abstract", "build_theory", "write_literature_review"]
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
- Design risk tags: ["weak_instrument_check"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_gap_boundary", "viewpoint_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "internal_draft_tone_risk", "weak_policy_background", "mechanical_rewrite_risk"]
- Paragraph function: abstract_purpose
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1992-2025
- Citation span: 1992;2014;2016;2017;2018;2021;2022;2023;2025
- Topic: 地缘
- Topic tags: ["地缘", "政治", "风险", "carbon", "路径分析"]
- Attachment: L4SHBJJ6
- Parent attachment: 
- Record ID: 20ca55c2077f-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/L4SHBJJ6/rag_pack
- Zotero file: /Users/klause/Zotero/storage/L4SHBJJ6/郑冠群 et al. 2025 - 地缘政治风险阻碍了国家碳减排进程——基于跨国面板数据的实证研究.pdf

````text
Title: 地缘政治风险阻碍了国家碳减排进程——基于跨国面板数据的实证研究
Channel: body
Page: 1
Section role: other
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 经济学（季刊）
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: abstract_digest
Evidence role: research_motivation
Agent use: draft_intro
Model family: iv_2sls
Identification family: iv
Variable role: instrumental_variable
Design risk: weak_instrument_check
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: strong
Citation support type: citation_cluster
Section path: 地缘政治风险阻碍了国家碳减排进程 > （二）地缘政治风险对碳排放的影响

# 地缘政治风险阻碍了国家碳减排进程

——基于跨国面板数据的实证研究

郑冠群 翟晨辉 温军 刘盈志*

摘要：地缘政治风险和减缓气候变化行动失败是全球的两个最大风险，本文基于38个国家的面板数据证实前者也是后者的致险因素之一。通过利用宗教信仰冲突构造工具变量，本文发现地缘政治风险会增加能源消费总量、提升高碳能源消费占比、阻滞低碳技术溢出，进而阻碍国家减碳进程。此外，不论是地缘政治行动还是潜在威胁均会导致碳排放增加。加大人力资本与创新投入、优化产业结构、加深国际合作可抵御地缘政治风险对国家减碳进程的冲击。

关键词：地缘政治风险；碳排放；宗教信仰冲突

DOI: 10.13821/j.cnki.ceq.2025.02.16

## 一、引言

自1992年《联合国气候变化框架公约》签署以来，降低二氧化碳排放以减缓全球气候变暖成为全球共识。然而随着新兴经济体陆续崛起、世界政治经济格局不断重塑，对国际秩序的不同诉求引发了诸如“美伊危机”“巴以冲突”等一系列地缘政治事件，正成为全球协同减碳进程中的巨大障碍。以2022年俄乌冲突为例，持续的军事活动不仅导致化石能源消耗和二氧化碳排放激增，一些国家的对俄制裁和俄罗斯的反制裁举措还导致欧盟多国天然气“断供”，迫使许多国家的注意力转移到地缘安全和能源安全问题上，极大地动摇了其减缓气候变化的决心。可见，在地缘政治事件频发的背景下，地缘政治风险对全球碳排放的影响
````

### 13. 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析

- Channel: body
- Page: 4
- Distance: strict_cache_score:3.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: data
- Section role tags: ["mechanism", "data"]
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
- Content role tags: ["agenda_setting", "theory_argument", "hypothesis_development", "estimation_design", "empirical_result"]
- Evidence role: empirical_finding
- Evidence role primary: empirical_finding
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_finding", "table_style", "conceptual_framework", "data_variable_definition", "data_source"]
- Agent use: write_heterogeneity
- Agent use primary: write_heterogeneity
- Agent use secondary: interpret_results
- Agent use tags: ["write_heterogeneity", "interpret_results", "write_mechanism", "write_methods", "build_measurement_index"]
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
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "mechanical_rewrite_risk"]
- Paragraph function: data_method
- Logic progression: strong
- Citation support type: citation_cluster
- Citation year range: 1970-2023
- Citation span: 1970;1976;2011;2012;2014;2016;2017;2020;2021;2022;2023
- Topic: circ
- Topic tags: ["circ", "健康", "保险市场", "极端", "影响"]
- Attachment: 29CTEMTB
- Parent attachment: 
- Record ID: 3109df129957-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/29CTEMTB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/29CTEMTB/陈 et al. 2026 - 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析.pdf

````text
Title: 极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析
Channel: body
Page: 4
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
Content role: agenda_setting
Evidence role: empirical_finding
Agent use: write_heterogeneity
Identification family: observational
Contribution role: research_gap_boundary
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: strong
Citation support type: citation_cluster
Table context role: table_heterogeneity_context
Empirical context role: heterogeneity
Section path: Does Extreme Temperature Affect Health Insurance Market? Evidence from Chinese Cities > 1.3 收入风险机制

的异质性.

## 2.1 极端气温对商业健康保险市场影响的理论分析

气候风险对商业健康保险市场影响体现在如下几个方面:

## 2.1.1 健康风险机制

极端气温可能增加健康风险, 从而使得对健康保险的需求上升. 现有研究发现气温上升会增加死亡率 (Deschênes and Greenstone, 2011), 也会增加急诊科就诊人数、住院人数和心理疾病发生率等 (Agarwal et al., 2021). 同时, 也有很多研究发生极端低温也会增加疾病发生率 (Cohen and Dechezleprêtre, 2022). 相关研究还讨论了适应性技术 (如空调) 在减轻气候风险所致健康风险中的作用 (Deschênes and Greenstone, 2011; Heutel et al., 2021). 然而, 因为很多地区缺少适应性措施, 且适应性措施只能抵消极端气温对健康风险的部分影响 (Somanathan et al., 2021), 所以即使考虑此种适应性调整, 气候风险对健康风险的影响依然非常巨大. 同时, 根据逆向选择和保险需求理论 (Rothschild and Stiglitz, 1976; Akerlof, 1970),
````

### 14. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 1
- Distance: strict_cache_score:3.138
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

### 15. 气候物理风险与资本市场定价：基于权益资本成本视角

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

### 16. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 2
- Distance: strict_cache_score:3.138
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

### 17. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 4
- Distance: strict_cache_score:3.138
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

### 18. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 5
- Distance: strict_cache_score:3.138
- Section role: other
- Section role primary: other
- Section role secondary: data
- Section role tags: ["other", "data"]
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
- Content role secondary: theory_argument
- Content role tags: ["literature_gap", "theory_argument", "hypothesis_development", "model_setup", "measurement_design"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "data_variable_definition", "data_source", "index_measurement"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "write_methods", "build_measurement_index"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: table_model_specification_context
- Formula context role: formula_regression_model_context
- Empirical context role: model_specification
- Model family: game_theory
- Identification family: observational
- Variable role: independent_variable
- Variable role tags: ["independent_variable"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "mechanism_contribution", "model_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: mechanical_rewrite_risk
- Quality risk tags: ["mechanical_rewrite_risk"]
- Paragraph function: literature_gap
- Logic progression: strong
- Citation support type: method_precedent
- Citation year range: 2019-2024
- Citation span: 2019;2024
- Topic: 风险
- Topic tags: ["风险", "气候", "物理", "资本", "定价"]
- Attachment: PJYWUZEP
- Parent attachment: 
- Record ID: 319e7bd33d78-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PJYWUZEP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PJYWUZEP/程时雄 et al. 2025 - 气候物理风险与资本市场定价：基于权益资本成本视角.pdf

Inline formula LaTeX preview:

````latex
$\theta \in (0,1)$; $f(\theta | S = 1) = (1 + \kappa)\theta^{\kappa}, f(\theta | S = 0) = (1 + \kappa)(1 - \theta)^{\kappa}$; $\kappa > 0$; $\theta$; $S = 1$; $T = 0$; $\rho_{0}>0.5$; $\rho_{0}<0.5$; $\eta \geqslant 1$; $\alpha_{e} > \alpha_{c}, (B\eta)^{\alpha_{e} - \alpha_{c}}$; $\eta$; $\kappa(\Delta\phi_{i})$; $\phi_{i}^{\prime}$; $\max_{\Delta\phi_{i}}\left(\mathrm{E}[D_{i2}]-\kappa(\Delta\phi_{i})\right)$; $\Delta\phi_{i}$; $\rho$; $\alpha_{i}$; $\lambda_{i}$
````

````text
Title: 气候物理风险与资本市场定价：基于权益资本成本视角
Channel: body
Page: 5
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
Content role: literature_gap
Evidence role: model_specification
Agent use: design_regression_model
Model family: game_theory
Identification family: observational
Variable role: independent_variable
Design risk: measurement_validity_needed
Contribution role: research_gap_boundary
Quality risk: mechanical_rewrite_risk
Paragraph function: literature_gap
Logic progression: strong
Citation support type: method_precedent
Context role: formula_regression_model_context
Table context role: table_model_specification_context
Formula context role: formula_regression_model_context
Empirical context role: model_specification
Section path: 气候物理风险与资本市场定价：基于权益资本成本视角* > 气候物理风险与投资者风险信念更新

## 2. 气候物理风险与投资者风险信念更新

刻画气候物理风险冲击下的投资者风险信念更新过程。在 T=0 期, 投资者进行先验概率的持续更新, 在此期间可观测到一个潜在的风险信号 $\theta \in (0,1)$ , 其条件概率密度函数为:

Inline formula LaTeX: $\theta \in (0,1)$

$f(\theta | S = 1) = (1 + \kappa)\theta^{\kappa}, f(\theta | S = 0) = (1 + \kappa)(1 - \theta)^{\kappa}$ , 其中 $\kappa > 0$ 。这一设定意味着, 信号强度 $\theta$ 越大, 其支持冲击发生 (状态 $S = 1$ ) 的证据权重越高。根据贝叶斯更新法则, $T = 0$ 期投资者风险预期可表示为:

I
````

### 19. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 7
- Distance: strict_cache_score:3.138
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

### 20. 气候物理风险与资本市场定价：基于权益资本成本视角

- Channel: body
- Page: 11
- Distance: strict_cache_score:3.138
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

## Table evidence

No hits.

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.
