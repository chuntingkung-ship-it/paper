# MinerU Evidence Pack

- Query: 极端天气 气候风险 保险 固定效应 基准回归 控制变量 机制检验 异质性分析 稳健性检验 赔款 保费 市场份额 表注
- Generated: 2026-08-21T22:34:01
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: local_argument_pack
- Total hits: 18
- Unique sources: 15
- Unique titles: 15
- Unique journals: 7
- Source diversity: 0.833
- High-authority source share: 1.0
- Year range: 2016-2095
- Recent 5y share: 0.778
- Recent 10y share: 0.889
- Top-5 source share: 0.444
- Channel counts: table=18, body=0, figure=0, formula=0, reference=0
- Document languages: zh=18
- Record languages: zh=18
- Authority tiers: zh_core=18
- Source use roles: zh_style_anchor=18
- Citation support types: citation_cluster=11, measurement_precedent=5, method_precedent=2
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, reference_channel_missing
- Draft gate: DRAFT_BLOCKED
- Required readiness: none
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

No hits.

## Table evidence

### 1. 国家级金融改革试验区如何影响碳生产率

- Channel: table
- Page: 14
- Distance: strict_cache_score:13.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "theory_argument", "hypothesis_development", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_motivation"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "draft_intro", "position_research_gap"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 5", "表5"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2003-2021
- Citation span: 2003;2010;2011;2017;2020;2021
- Topic: financial
- Topic tags: ["financial", "试验区", "carbon", "reform", "industry"]
- Attachment: UTSK9TTZ
- Parent attachment: 
- Record ID: 22981dc7e3f6-table-00031
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UTSK9TTZ/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UTSK9TTZ/刘秉镰 et al. 2022 - 国家级金融改革试验区如何影响碳生产率.pdf

Context window preview:

````text
[body:22981dc7e3f6-body-00012 p.8 other] 济活动最为活跃的地方,具有较好的实施改革制度基础。各个通商口岸都在不同地区的现代化进程中扮演了重要的角色,成为带动区域发展的重要增长极,对于后续改革试点扩散具有良好的示范作用。同省内前一年被选取为金融改革试验区城市的个数越多,中央在选择金融改革试验区时越重视这一省份,该省份中城市被选为金融改革试验区的可能性越大。在外生性上,历史上一个城市是否为通商口岸(商埠)不是由各个地方政府决定,而且开通商埠的经济效应在经历近百年的发展历程后对现在经济变量的影响可以忽略不计。更为重要的是,一个城市是否成为金融改革试验区是由中央、发改委和央行所决定的,地级市政府几乎无法干预。考虑到本文选取的通商口岸(商埠)工具变量为截面数据,参考余泳泽等(2020)的做法使用全国未来两年人均贷款余额的均值与通商口岸(商埠)交互项作为工具变量。表 4 的估计结果表明,弱工具变量问题不存在,并且在考虑内生性问题后本文的结论仍然稳健。

## (四) 其他稳健性检验

1. 选择问题处理。虽然在上文中基本排除了实验组选择非随机性对本文结论的干
````

````text
Title: 国家级金融改革试验区如何影响碳生产率
Channel: table
Page: 14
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
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 9 金融供给释放效应 注:其中企业数据的估计结果均剔除了2010年数据,其他同表5。
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 国家级金融改革试验区如何影响碳生产率* > (二)金融改革试验区提升碳生产率的机制检验

Empirical/table context:
[body:22981dc7e3f6-body-00012 p.8 other] 济活动最为活跃的地方,具有较好的实施改革制度基础。各个通商口岸都在不同地区的现代化进程中扮演了重要的角色,成为带动区域发展的重要增长极,对于后续改革试点扩散具有良好的示范作用。同省内前一年被选取为金融改革试验区城市的个数越多,中央在选择金融改革试验区时越重视这一省份,该省份中城市被选为金融改
````

### 2. 激励性政策能否导致发电企业实施策略性绿色创新——兼论政策协同与内外监管效应

- Channel: table
- Page: 12
- Distance: strict_cache_score:13.138
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.269
- Document family: empirical
- Document family primary: empirical
- Document family secondary: case_study
- Document family confidence: 0.261
- Document family tertiary: policy
- Document family quaternary: theory
- Document family quinary: methodology
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: case_study
- Paper shape confidence: 0.261
- Paper shape tertiary: policy
- Paper shape quaternary: theory
- Paper shape quinary: methodology
- Document structure: case_study
- Document structure primary: case_study
- Document structure secondary: model
- Document structure confidence: 0.233
- Document structure tags: ["case_study", "model", "background", "data", "theory"]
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
- Content role secondary: method_procedure
- Content role tags: ["literature_gap", "method_procedure", "measurement_design", "data_description", "measurement_validation"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "case_evidence", "research_gap", "method_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "position_research_gap", "draft_intro"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: iv
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "research_perspective_contribution", "identification_contribution", "measurement_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2015-2021
- Citation span: 2015;2021
- Topic: 异质性
- Topic tags: ["异质性", "policies", "incentive", "green", "innovation"]
- Attachment: H8NI8NP3
- Parent attachment: 
- Record ID: 72a5a7f96a5f-table-00026
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/H8NI8NP3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/H8NI8NP3/刘相锋 et al. 2025 - 激励性政策能否导致发电企业实施策略性绿色创新——兼论政策协同与内外监管效应.pdf

Context window preview:

````text
[body:72a5a7f96a5f-body-00012 p.9 estimation] 征管强度作为税收优惠的工具变量,主要基于两方面考虑:①税收征管强度能够反映政府在税收政策执行上的资源投入和管理能力,在税收征管较强的地区,发电企业能够更加精准地获得税收优惠政策的信息,并更加规范地申报和享受相关优惠,因此,满足工具变量选取的相关性要求。②税收征管强度体现税务机关在税收政策执行中的力度、频率和透明度,其直接影响的是税收优惠政策的落实情况,而不会直接决定发电企业是否进行策略性绿色创新,符合工具变量选取的外生性要求。

Inline formula LaTeX: $^{②}$

(2)环保补贴工具变量:地区平均风力。本文选取地区平均风力作为政府环保补贴的工具变量,主要基于两个方面考虑:①在风能资源较为丰富的地区,政府更倾向于支持风能产业和绿色技术研发,特别是对于使用风能或其他绿色能源的企业,政府通常会提供更多的环保补贴以促进绿色技术创新和环境保护,因此,满足工具变量选取的相关性要求。②地区平均风力主要与当地的风能资源相关,地区的风力资源并不会直接驱动发电企业在绿色创新方面的行为决策,符
````

````text
Title: 激励性政策能否导致发电企业实施策略性绿色创新——兼论政策协同与内外监管效应
Channel: table
Page: 12
Section role: case_study
Document structure: case_study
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
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 2 作用机制分析:企业寻租、市场竞争与企业市值
Model family: iv_2sls
Identification family: iv
Variable role: independent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 内生性检验 $^{①}$ Inline formula LaTeX: $^{①}$ > 基于企业类型的异质性分析

Empirical/table context:
[body:72a5a7f96a5f-body-00012 p.9 estimation] 征管强度作为税收优惠的工具变量,主要基于两方面考虑:①税收征管强度能够反映政府在税收政策执行上的资源投入和管理能力,在税收征管较强的地区,发电企业能够更加精准地获得税收优惠政策的信息,并更加规范地申报和享受相关优惠,因此,满足工具变量选取的相关性要求。②税收征管强度体现税务机关在税收政策执行中的力度、频率和透明度,其直接影响的是税收优惠政策的落实情况,而不会直接决定发电企业
````

### 3. 共同供应链网络下企业数字化转型的碳减排效应：双向溢出与双重红利

- Channel: table
- Page: 12
- Distance: strict_cache_score:13.138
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

### 4. 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据

- Channel: table
- Page: 11
- Distance: strict_cache_score:13.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_motivation"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "draft_intro", "position_research_gap"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: observational
- Variable role: moderator_variable
- Variable role tags: ["moderator_variable", "measurement_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 1981-2016
- Citation span: 1981;2010;2016
- Topic: 极端
- Topic tags: ["极端", "气候", "承担", "风险", "financial"]
- Attachment: KKKX2ICP
- Parent attachment: 
- Record ID: b5c6800f4d53-table-00020
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KKKX2ICP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KKKX2ICP/潘敏 et al. 2022 - 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据.pdf

Context window preview:

````text
[body:b5c6800f4d53-body-00011 p.7 data] 由于我国地域分布广阔，各区域间气候差异较大，采用相对阈值法定义的极端高、低温事件在不同地域对实体经济的影响可能存在差异。如，相对于东中部地区而言，采用相对阈值法得到的极端低温天气可能不会对南方地区的实体经济带来灾害性的影响；同样地，采用相对阈值法得到的极端高温天气也不会对东北和高原地区实体经济带来灾害性影响。这有可能影响基准回归中极端高、低温回归结果的显著性。为排除这种影响，我们将受极端低温影响较小的南岭以南的广东、广西和海南省份地区和受高温影响较小的东北、云贵和青藏高原的黑龙江、吉林、辽宁、西藏、青海、云南和贵州省份地区的数据分别从样本中进行剔除。其次，为了进一步检验极端高、低温的影响，我们在剔除上述相应样本的基础上分别调整极端高、低温阈值范围，将极端高温阈值从 $90\%$ 提高至 $95\%$ 以及将极端低温阈值从 $10\%$ 下降至 $5\%$ 。在进行样本剔除和阈值调整后，我们分别进行了稳健性检验。结果见表2。表2的结果与基准回归结论保持一致。

Inline formula LaTeX: $9
````

````text
Title: 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据
Channel: table
Page: 11
Section role: mechanism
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
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 3 以 1981-2010 年作为气候基准期的稳健性结果 注: 同表 2 注解。
Model family: iv_2sls
Identification family: observational
Variable role: moderator_variable
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 极端气候对商业银行风险承担的影响 ——来自中国地方性商业银行的经验证据 > （一）极端气候对银行风险承担影响的机制检验

Empirical/table context:
[body:b5c6800f4d53-body-00011 p.7 data] 由于我国地域分布广阔，各区域间气候差异较大，采用相对阈值法定义的极端高、低温事件在不同地域对实体经济的影响可能存在差异。如，相对于东中部地区而言，采用相对阈值法得到的极端低温天气可能不会对南方地区的实体经济带来灾害性的影响；同样地，采用相对阈值法得到的极端高温天气也不会对东北和高原地区
````

### 5. 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据

- Channel: table
- Page: 12
- Distance: strict_cache_score:13.138
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_motivation"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "draft_intro", "position_research_gap"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: observational
- Variable role: moderator_variable
- Variable role tags: ["moderator_variable", "measurement_variable", "index_component"]
- Design risk: none
- Design risk tags: ["none"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2010-2016
- Citation span: 2010;2016
- Topic: 极端
- Topic tags: ["极端", "气候", "承担", "风险", "financial"]
- Attachment: KKKX2ICP
- Parent attachment: 
- Record ID: b5c6800f4d53-table-00021
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KKKX2ICP/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KKKX2ICP/潘敏 et al. 2022 - 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据.pdf

Context window preview:

````text
[body:b5c6800f4d53-body-00011 p.7 data] 由于我国地域分布广阔，各区域间气候差异较大，采用相对阈值法定义的极端高、低温事件在不同地域对实体经济的影响可能存在差异。如，相对于东中部地区而言，采用相对阈值法得到的极端低温天气可能不会对南方地区的实体经济带来灾害性的影响；同样地，采用相对阈值法得到的极端高温天气也不会对东北和高原地区实体经济带来灾害性影响。这有可能影响基准回归中极端高、低温回归结果的显著性。为排除这种影响，我们将受极端低温影响较小的南岭以南的广东、广西和海南省份地区和受高温影响较小的东北、云贵和青藏高原的黑龙江、吉林、辽宁、西藏、青海、云南和贵州省份地区的数据分别从样本中进行剔除。其次，为了进一步检验极端高、低温的影响，我们在剔除上述相应样本的基础上分别调整极端高、低温阈值范围，将极端高温阈值从 $90\%$ 提高至 $95\%$ 以及将极端低温阈值从 $10\%$ 下降至 $5\%$ 。在进行样本剔除和阈值调整后，我们分别进行了稳健性检验。结果见表2。表2的结果与基准回归结论保持一致。

Inline formula LaTeX: $9
````

````text
Title: 极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据
Channel: table
Page: 12
Section role: mechanism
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
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 4 极端强降水对银行风险承担影响的直接经济损失影响机制检验 注: 同表 2 注解。
Model family: iv_2sls
Identification family: observational
Variable role: moderator_variable
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 极端气候对商业银行风险承担的影响 ——来自中国地方性商业银行的经验证据 > 企业经营能力受损的间接影响机制

Empirical/table context:
[body:b5c6800f4d53-body-00011 p.7 data] 由于我国地域分布广阔，各区域间气候差异较大，采用相对阈值法定义的极端高、低温事件在不同地域对实体经济的影响可能存在差异。如，相对于东中部地区而言，采用相对阈值法得到的极端低温天气可能不会对南方地区的实体经济带来灾害性的影响；同样地，采用相对阈值法得到的极端高温天气也不会对东北和高原地区实体经济带来灾害性影响。这有可能影响基准回归中极端高、低温回归结果的显著性。为排除
````

### 6. 产业链协同视角下公共数据开放与制造业污染减排

- Channel: table
- Page: 12
- Distance: strict_cache_score:13.138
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

### 7. 二代涉入影响家族企业ESG表现吗

- Channel: table
- Page: 8
- Distance: strict_cache_score:13.138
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

### 8. 东道国气候风险与中国对外直接投资

- Channel: table
- Page: 11
- Distance: strict_cache_score:12.638
- Section role: mechanism
- Section role primary: mechanism
- Section role secondary: 
- Section role tags: ["mechanism"]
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "concept_definition", "theory_argument", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "conceptual_framework", "empirical_finding", "research_motivation"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_mechanism", "draft_intro", "position_research_gap"]
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 4", "表4"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "core_explanatory_variable", "treatment_variable", "policy_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1922-2024
- Citation span: 1922;2009;2010;2014;2016;2018;2019;2020;2021;2022;2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

Context window preview:

````text
[body:912eac854124-body-00016 p.11 mechanism] ## 3.局部DID检验

为缓解内生性问题,本文构建了一个局部“准自然实验”,参考赵瑞丽(2018)的方法,选择保加利亚、克罗地亚、希腊、罗马尼亚、塞尔维亚和匈牙利等6个国家采用双重差分法考察气候风险对中国企业OFDI的影响。这些国家在2016年之前均未发生气候灾害,而在2016年之后罗马尼亚和希腊的部分地区开始频繁出现气候灾害事件, $^{①}$ 因此此处将2016年设置为政策冲击时间,将罗马尼亚和希腊定义为实验组,其他4国定义为控制组,根据政策冲击时间和是否发生气候灾害设置双重差分法的核心解释变量did,而其余被解释变量和控制变量等均与面板固定效应回归中的变量保持一致。将did项纳入回归中,表4中局部双重差分法估计结果列(4)、列(5)表明,在出现气候灾害事件之后,与非受灾害国家相比,中国企业在受灾国直接投资额显著下降了,且加入一系列控制变量和固定效应后,这一结果依然成立,即气候风险抑制了中国企业在东道国的直接投资。

Inline formula LaTeX: $^{①}$

## (四
````

````text
Title: 东道国气候风险与中国对外直接投资
Channel: table
Page: 11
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
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表 4 内生性处理和中介机制检验结果
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: pseudo_novelty_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 东道国气候风险与中国对外直接投资* > (四)机制检验

Empirical/table context:
[body:912eac854124-body-00016 p.11 mechanism] ## 3.局部DID检验

为缓解内生性问题,本文构建了一个局部“准自然实验”,参考赵瑞丽(2018)的方法,选择保加利亚、克罗地亚、希腊、罗马尼亚、塞尔维亚和匈牙利等6个国家采用双重差分法考察气候风险对中国企业OFDI的影响。这些国家在2016年之前均未发生气候灾害,而在2016年之后罗马尼亚和希腊的部分地区开始频繁出现气候灾害事件, $^{①}$ 因此此处将2016年设置为政策冲击时间,将罗马尼亚和希腊定义为实验组,其他4国定义为控制组,根据
````

### 9. ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应

- Channel: table
- Page: 10
- Distance: strict_cache_score:12.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Content role secondary: theory_argument
- Content role tags: ["agenda_setting", "theory_argument", "hypothesis_development", "method_procedure", "measurement_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 3", "表3"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: independent_variable
- Variable role tags: ["independent_variable", "core_explanatory_variable", "mediator_variable", "control_variable", "fixed_effect"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2001-2021
- Citation span: 2001;2009;2016;2017;2019;2020;2021
- Topic: esg
- Topic tags: ["esg", "流动性", "创造", "投资", "studies"]
- Attachment: FPA4NIXK
- Parent attachment: 
- Record ID: 28e93c6eaf6a-table-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FPA4NIXK/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FPA4NIXK/宋科 et al. 2022 - ESG投资能够促进银行创造流动性吗——兼论经济政策不确定性的调节效应.pdf

Context window preview:

````text
[body:28e93c6eaf6a-body-00011 p.7 data] 为考察 ESG 投资分项对银行流动性创造的影响,本文将基准模型中的核心解释变量分别替换为银行环境保护投资(ERating)、社会责任投资(SRating)和公司治理投资(GRating)。根据表 3 回归结果,环境保护投资和社会责任投资均对流动性创造存在显著负向影响,而公司治理投资则对流动性创造存在显著正向影响。进一步地,在同时纳入 ESG 投资三个分项指标后,只有公司治理投资的回归系数显著为正。由此可见,ESG 投资对流动性创造的整体促进作用主要由公司治理投资所驱动。银行通过公司治理投资优化治理结构,完善管理机制,有助于降低代理成本,提高经营效率,从而通过声誉溢出效应促进流动性创造。但是,如果银行过度进行环境保护投资和社会责任投资,声誉约束效应就会发挥更为显著的作用,银行通过提高信贷审批标准对贷款企业的环境和社会风险提出更严格要求,将会压缩贷款规模,抑制流动性创造。

[body:28e93c6eaf6a-body-00010 p.7 data] ## 3. 经济政策不确定性

既有文献关于中国经济政策不
````

````text
Title: ESG投资能够促进银行创造流动性吗?——兼论经济政策不确定性的调节效应
Channel: table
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
Chinese policy discourse: true
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表 3 进一步分析: 基于 ESG 投资分项
Model family: did
Identification family: did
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

Empirical/table context:
[body:28e93c6eaf6a-body-00011 p.7 data] 为考察 ESG 投资分项对银行流动性创造的影响,本文将基准模型中的核心解释变量分别替换为银行环境保护投资(ERating)、社会责任投资(SRating)和公司治理投资(GRating)。根据表 3 回归结果,环境保护投资和社会责任投资均对流动性创造存在显著负向影响,而公司治理投资则对流动性创造存在显著正向影响。进一步地,在同时纳入 ESG 投资三个分项指标后,只有公司治理投资的回归系数显著为正。由此可见,ESG 投资对流动性创造的整体促进作
````

### 10. 税制绿色化的微观政策效应——基于企业环保新闻文本情绪数据的检验

- Channel: table
- Page: 8
- Distance: strict_cache_score:11.638
- Section role: robustness
- Section role primary: robustness
- Section role secondary: 
- Section role tags: ["robustness"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.294
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.314
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.314
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: theory
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.247
- Document structure tags: ["data", "related_work", "model", "results", "abstract"]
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
- Content role tags: ["research_question", "agenda_setting", "literature_gap", "concept_definition", "hypothesis_development"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "robustness_evidence", "research_motivation", "research_gap"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_robustness", "draft_intro", "position_research_gap"]
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 1", "表1"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "treatment_variable", "moderator_variable", "control_variable"]
- Design risk: possible_collinearity_stack
- Design risk tags: ["possible_collinearity_stack", "variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2015-2022
- Citation span: 2015;2018;2019;2020;2021;2022
- Topic: 检验
- Topic tags: ["检验", "china", "inline", "formula", "latex"]
- Attachment: W6SYWDEU
- Parent attachment: 
- Record ID: f717841f3008-table-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/W6SYWDEU/rag_pack
- Zotero file: /Users/klause/Zotero/storage/W6SYWDEU/周泽将 et al. 2023 - 税制绿色化的微观政策效应——基于企业环保新闻文本情绪数据的检验.pdf

Context window preview:

````text
[body:f717841f3008-body-00009 p.6 data] 表1展示了《环境保护税法》实施对重污染企业环境绩效的影响。第(1)列为仅控制公司个体固定效应和时间固定效应下《环境保护税法》实施(Treat_Post)与重污染企业环境绩效的回归结果，结果显示，Treat_Post的系数为0.0819，且在 $1\%$ 的水平上显著，说明《环境保护税法》实施有利于改善重污染企业的环境绩效，其环保新闻文本情绪明显提升。第(2)—(4)列进一步控制了公司财务特征、公司治理特征以及地区和行业层面的固定效应。在第(4)列中，Treat_Post的系数为0.0714，且在 $1\%$ 水平上显著，说明《环境保护税法》实施后，企业选择更绿色生产方式获得的收益大于其污染成本，有利于企业绿色转型。换言之，《环境保护税法》实施对重污染企业环境绩效的改善确实发挥了显著推动作用，验证了假说1a。

Inline formula LaTeX: $1\%$; $1\%$

[body:f717841f3008-body-00012 p.11 robustness] (6)环保新闻文本情绪指标的有效性
````

````text
Title: 税制绿色化的微观政策效应——基于企业环保新闻文本情绪数据的检验
Channel: table
Page: 8
Section role: robustness
Document structure: data
Document genre: research_article
Document language: zh
Record language: zh
Publication: 中国工业经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: research_question
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表1 基准回归结果 注：***、**、* 分别表示在 1%、5% 和 10% 的水平上显著；括号内为 t 值。以下各表同。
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
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 稳健性检验 $^{①}$ Inline formula LaTeX: $^{①}$

Empirical/table context:
[body:f717841f3008-body-00009 p.6 data] 表1展示了《环境保护税法》实施对重污染企业环境绩效的影响。第(1)列为仅控制公司个体固定效应和时间固定效应下《环境保护税法》实施(Treat_Post)与重污染企业环境绩效的回归结果，结果显示，Treat_Post的系数为0.0819，且在 $1\%$ 的水平上显著，说明《环境保护税法》实施有利于改善重污染企业
````

### 11. 行政手段与市场机制：中国气候政策碳减排效果的比较

- Channel: table
- Page: 21
- Distance: strict_cache_score:11.138
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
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
- Content role: theory_argument
- Content role primary: theory_argument
- Content role secondary: method_procedure
- Content role tags: ["theory_argument", "method_procedure", "data_description", "measurement_validation", "estimation_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "case_evidence", "theory_framing", "method_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "build_theory", "write_model"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 5", "表5"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "identification_contribution", "measurement_contribution", "data_contribution", "method_contribution"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2007-2022
- Citation span: 2007;2020;2021;2022
- Topic: carbon
- Topic tags: ["carbon", "试点", "低碳", "based", "省市"]
- Attachment: NCXW6R3D
- Parent attachment: 
- Record ID: 1bd3ceeda25f-table-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NCXW6R3D/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NCXW6R3D/林鹏昇 et al. 2024 - 行政手段与市场机制：中国气候政策碳减排效果的比较.pdf

Context window preview:

````text
[body:1bd3ceeda25f-body-00019 p.17 mechanism] 本部分继续探索试点气候政策在不同地区的异质性效果。在本文的分析中，碳排放量、碳排放强度和地区生产总值是区县的关键特征，对于每个特征，我们根据样本开始前一期的值来划分样本,这样可以避免划分标准受到试点政策本身的影响。具体而言,我们根据样本在2007年的碳排放总量、碳排放强度或者地区生产总值是否高于样本中位数,将样本划分为高、低两组,分别重新进行非参事件分析法回归,估计试点气候政策的异质性效果,结果如表5所示。

[body:1bd3ceeda25f-body-00018 p.17 mechanism] 说明:实心点是非参事件分析法的估计系数 $\mu_{r}$ 或 $\tau_{w}$ ，空心点是系数的95%置信区间。虚线刻画了参数事件分析法估计的碳排放总量的事前趋势，并与非参事件分析法的估计水平对应。

Inline formula LaTeX: $\mu_{r}$; $\tau_{w}$

图2展示了低碳省市试点和碳交易试点政策对碳排放量的影响，同时包括了非参估计和参数估计下的事件分析法估计结
````

````text
Title: 行政手段与市场机制：中国气候政策碳减排效果的比较
Channel: table
Page: 21
Section role: case_study
Document structure: estimation
Document genre: research_article
Document language: zh
Record language: zh
Publication: 世界经济
Authority tier: zh_core
Source use role: zh_style_anchor
Chinese writing use: style_and_evidence
English writing use: exclude_for_english_writing
Content role: theory_argument
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: ols_fe
Table design role: baseline
Table caption: 表5 区县核心特征异质性检验
Model family: panel_regression
Identification family: fixed_effects
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: claim_citation_mismatch
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 行政手段与市场机制： 中国气候政策碳减排效果的比较 > (三)异质性分析

Empirical/table context:
[body:1bd3ceeda25f-body-00019 p.17 mechanism] 本部分继续探索试点气候政策在不同地区的异质性效果。在本文的分析中，碳排放量、碳排放强度和地区生产总值是区县的关键特征，对于每个特征，我们根据样本开始前一期的值来划分样本,这样可以避免划分标准受到试点政策本身的影响。具体而言,我们根据样本在2007年的碳排放总量、碳排放强度或者地区生产总值是否高于样本中位数,将样本划分为高、低两组,分别重新进行非参事件分析法回归,
````

### 12. 绿色债券促进企业绿色创新研究

- Channel: table
- Page: 7
- Distance: strict_cache_score:11.138
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.405
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.394
- Document family tertiary: methodology
- Document family quaternary: case_study
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.394
- Paper shape tertiary: methodology
- Paper shape quaternary: case_study
- Paper shape quinary: conceptual
- Document structure: assumptions
- Document structure primary: assumptions
- Document structure secondary: abstract
- Document structure confidence: 0.164
- Document structure tags: ["assumptions", "abstract", "data", "model", "results"]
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
- Content role tags: ["literature_gap", "hypothesis_development", "assumption_setup", "data_description", "estimation_design"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "case_evidence", "research_gap", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "position_research_gap", "draft_intro"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|n|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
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
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1903-2095
- Citation span: 1903;2010;2016;2018;2095
- Topic: 绿色
- Topic tags: ["绿色", "green", "债券", "technology", "carbon"]
- Attachment: KRSI3MXL
- Parent attachment: 
- Record ID: 411498dc210e-table-00014
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KRSI3MXL/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KRSI3MXL/王营 et al. 2022 - 绿色债券促进企业绿色创新研究.pdf

Context window preview:

````text
[body:411498dc210e-body-00008 p.5 other] 企业的绿色创新水平在绿色债券发行后有了显著提升，初步印证了基本假设。从绿色实用新型专利申请量来看，均值和中位数在绿色债券发行前后并无显著变化。上述统计显示，企业发行绿色债券能够提高自身的绿色创新水平，且该水平的提高主要表现在企业对绿色创新“质量”的追求。

## 四、实证结果及分析

## (一)基准回归结果

表1汇报了模型(1)的回归结果。第(1)列和第(2)列的被解释变量是企业绿色发明专利申请量与绿色实用新型专利申请量之和；第(3)列和第(4)列的被解释变量是企业绿色发明专利申请量；第(5)列和第(6)列的被解释变量是企业绿色实用新型专利申请量。六组回归均控制了个体固定效应、行业固定效应和时间固定效应，并且使用稳健标准误。可以看出，无论是否加入企业层级的控制变量， $gb \times after$ 的系数均显著为正，表明企业发行绿色债券不仅可以增加绿色创新“数量”，还可以提升绿色创新“质量”。从经济意义来看，绿色债券发行之后，绿色发明专利申请量增加 $73.78\%$ ，绿色实用新型专利申请量增加
````

````text
Title: 绿色债券促进企业绿色创新研究
Channel: table
Page: 7
Section role: case_study
Document structure: assumptions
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
Table specification family: ols_fe
Table design role: baseline
Table caption: 表 2 异质性分析: 基于所有权性质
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
Section path: 绿色债券促进企业绿色创新研究 > (二)异质性分析

Empirical/table context:
[body:411498dc210e-body-00008 p.5 other] 企业的绿色创新水平在绿色债券发行后有了显著提升，初步印证了基本假设。从绿色实用新型专利申请量来看，均值和中位数在绿色债券发行前后并无显著变化。上述统计显示，企业发行绿色债券能够提高自身的绿色创新水平，且该水平的提高主要表现在企业对绿色创新“质量”的追求。

## 四、实证结果及分析

## (一)基准回归结果

表1汇报了模型(1)的回归结果。第(1)列和第(2)列的被解释变量是企业绿色发明专利申请量与绿色实用新型专利申请量之和；第(3)列和第(4)列的被解释变量是企业绿色发明专利申
````

### 13. 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据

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
- Table style signature: did|baseline|controls|fe|n|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 11", "表11"]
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
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "claim_citation_mismatch"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2008-2024
- Citation span: 2008;2010;2013;2016;2024
- Topic: carbon
- Topic tags: ["carbon", "enterprises", "effect", "emission", "control"]
- Attachment: W8LY7FP4
- Parent attachment: 
- Record ID: 5792572a8c19-table-00029
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/W8LY7FP4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/W8LY7FP4/江新峰 et al. 2025 - 碳市场建立能促进非控排企业低碳转型吗——来自董事网络的经验证据.pdf

Context window preview:

````text
[body:5792572a8c19-body-00012 p.12 other] 已有研究表明，当董事缺乏监督激励时，更倾向于为企业决策提供战略咨询（Linck 等，2008；Field 等，2013）。考虑到独立董事与管理层无直接利益关联，较高的独立性使其具有更强的监督动机，本文根据多企业任职董事在关联企业中的职位类型进行区分。对于关联非控排企业而言，若其与控排企业间的关系联结基于非独立董事建立，则 Connect

_Dep 取 1；当因独立董事建立时，Connect_Indep 取 1，分析结果如表 11 所示。其中，（1）至（4）列显示，以不同类型董事为基础建立的关系联结均能够促使非控排企业减少碳排放并提升碳绩效。无论以何种方式度量企业低碳转型，与 Connect_Indep 相比，Connect_Dep 的回归系数绝对值更大且显著性更强，即当企业通过非独立董事与控排企业建立关联时，能够更好地获取环保决策所需的关键信息，意味着碳交易背景下董事网络的信息传递作用主要通过董事咨询职能实现。同时考虑两类董事联结的影响，（5）（6）列结果表明，当以碳排放与碳绩效衡量企业低碳转型时，C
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
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: possible_collinearity_stack
Contribution role: empirical_table_blueprint
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 碳市场建立能促进非控排 企业低碳转型吗 > 资源共享

Empirical/table context:
[body:5792572a8c19-body-00012 p.12 other] 已有研究表明，当董事缺乏监督激励时，更倾向于为企业决策提供战略咨询（Linck 等，2008；Field 等，2013）。考虑到独立董事与管理层无直接利益关联，较高的独立性使其具有更强的监督动机，本文根据多企业任职董事在关联企业中的职位类型进行区分。对于关联非控排企业而言，若其与控排企业间的关系联结基于非独立董事建立，则 Connect

_Dep 取 1；当因独立董事建立时，Connect_Indep 取 1，分析结果如表 11 所示。其中，（1）至（4）列显示，以不同类型董事为基础建立
````

### 14. 低碳城市和企业绿色技术创新

- Channel: table
- Page: 9
- Distance: strict_cache_score:11.138
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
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
- Chinese policy discourse: False
- Content role: agenda_setting
- Content role primary: agenda_setting
- Content role secondary: literature_gap
- Content role tags: ["agenda_setting", "literature_gap", "concept_definition", "hypothesis_development", "method_procedure"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "background_context", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|se|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 2", "表2"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "index_component"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2006-2070
- Citation span: 2006;2012;2013;2015;2016;2017;2018;2019;2020;2070
- Topic: policy
- Topic tags: ["policy", "carbon", "pilot", "green", "innovation"]
- Attachment: WNGM3S77
- Parent attachment: 
- Record ID: 72f14643a176-table-00019
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/WNGM3S77/rag_pack
- Zotero file: /Users/klause/Zotero/storage/WNGM3S77/徐佳 et al. 2020 - 低碳城市和企业绿色技术创新.pdf

Context window preview:

````text
[body:72f14643a176-body-00010 p.8 results] 点政策实施前后和试点地区及非试点地区之间进行双重差分后，低碳城市试点政策对企业绿色专利申请的影响。若 $\beta_{1}$ 显著为正，表示试点政策有助于促进试点地区企业的绿色技术创新活动。此外，本文模型中还控制了行业随时间变化和省份随时间变化的固定效应，分别表示为 $\mu_{jt}$ 和 $\delta_{rt}$ ，以剔除行业层面及省份层面随时间变化的其他混淆因素，如其他省级层面的低碳政策或能源政策等。同时，模型中也控制了企业固定效应 $\alpha_{i}, \varepsilon_{ijrt}$ 为随机干扰项。

Inline formula LaTeX: $Pilot_{r} \times Post_{t}$; $\beta_{1}$; $\beta_{1}$; $\mu_{jt}$; $\delta_{rt}$; $\alpha_{i}, \varepsilon_{ijrt}$

## 四、实证结果分析

按照上述构建的基准模型，本部分考察低碳城市试点政策的实施对上市企业绿色技术创新的量
````

````text
Title: 低碳城市和企业绿色技术创新
Channel: table
Page: 9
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
Content role: agenda_setting
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表 2 低碳城市试点政策对绿色专利数量的影响 注：*、** 和 *** 分别表示显著性水平为 10%、5% 和 1%。括号内为城市层面的聚类调整标准差。表中各回归均同时控制了企业固定效应、省份×时间固定效应。以下各表同。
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
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation

Empirical/table context:
[body:72f14643a176-body-00010 p.8 results] 点政策实施前后和试点地区及非试点地区之间进行双重差分后，低碳城市试点政策对企业绿色专利申请的影响。若 $\beta_{1}$ 显著为正，表示试点政策有助于促进试点地区企业的绿色技术创新活动。此外，本文模型中还控制了行业随时间变化和省份随时间变化的固定效应，分别表示为 $\mu_{jt}$ 和 $\delta_{rt}$ ，以剔除行业层面及省份层面随时间变化的其他混淆
````

### 15. 客户企业数字化、供应商企业ESG表现与供应链可持续发展

- Channel: table
- Page: 10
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: proof_derivation
- Content role tags: ["literature_gap", "proof_derivation", "method_procedure", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_gap", "proof_logic", "model_derivation"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "position_research_gap", "draft_intro", "write_theory_proposition"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 6", "表6"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: matching_psm
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "measurement_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "formalization_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2010-2023
- Citation span: 2010;2011;2019;2020;2021;2023
- Topic: supply
- Topic tags: ["supply", "数字化", "供应链", "供应商", "esg"]
- Attachment: FVJUV47X
- Parent attachment: 
- Record ID: 7856f932fe41-table-00024
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FVJUV47X/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FVJUV47X/肖红军 et al. 2024 - 客户企业数字化、供应商企业ESG表现与供应链可持续发展.pdf

Context window preview:

````text
[body:7856f932fe41-body-00014 p.11 other] 得的IMR作为额外的控制变量放入第二阶段模型中重新回归，结果如表5第(1)列和第(2)列所示。在第一阶段，Mandatory与ESG_Dummy在 $1\%$ 的水平上显著正相关。在第二阶段，控制了样本自选择偏误后，Digital_customer的系数依然显著为正，与基准回归结果保持一致。

Inline formula LaTeX: $1\%$

(5)变动模型。鉴于变动模型可以较好地缓解遗漏变量的内生性问题,本文将基准回归中所有变量替换成变化值(变量的当期值减去上一期的值)进行回归。表5第(3)列结果显示,客户企业数字化的变化值(Digital_change)与供应商企业ESG的变化值(ESG_change)之间存在显著的正相关关系,进一步证明了实证结果的稳定性。

## 2. 其他稳健性检验

(1)采用固定效应模型。参考Tang et al.(2023)的研究,分别做了如下两种固定效应模型:一是将行业和年度固定效应换成企业和年度固定效应,二是同时控制客户企业所在行业、供应商企业所在行业以及年度
````

````text
Title: 客户企业数字化、供应商企业ESG表现与供应链可持续发展
Channel: table
Page: 10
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
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: iv_2sls
Table design role: baseline
Model family: iv_2sls
Identification family: matching_psm
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: sample_only_contribution_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 客户企业数字化、供应商企业 ESG 表现与供应链可持续发展* > 内生性问题的处理

Empirical/table context:
[body:7856f932fe41-body-00014 p.11 other] 得的IMR作为额外的控制变量放入第二阶段模型中重新回归，结果如表5第(1)列和第(2)列所示。在第一阶段，Mandatory与ESG_Dummy在 $1\%$ 的水平上显著正相关。在第二阶段，控制了样本自选择偏误后，Digital_customer的系数依然显著为正，与基准回归结果保持一致。

Inline formula LaTeX: $1\%$

(5)变动模型
````

### 16. 客户企业数字化、供应商企业ESG表现与供应链可持续发展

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
- Table role: baseline_regression
- Table spec family: did
- Table design role: baseline
- Table style signature: did|baseline|controls|fe|n|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 4", "表4"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: did
- Identification family: did
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "policy_variable", "control_variable", "fixed_effect"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "parallel_trends_needed", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "research_perspective_contribution", "identification_contribution"]
- Quality risk: mature_topic_relabeling_risk
- Quality risk tags: ["mature_topic_relabeling_risk", "citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2010-2023
- Citation span: 2010;2020;2021;2022;2023
- Topic: supply
- Topic tags: ["supply", "数字化", "供应链", "供应商", "esg"]
- Attachment: FVJUV47X
- Parent attachment: 
- Record ID: 7856f932fe41-table-00025
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FVJUV47X/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FVJUV47X/肖红军 et al. 2024 - 客户企业数字化、供应商企业ESG表现与供应链可持续发展.pdf

Context window preview:

````text
[body:7856f932fe41-body-00012 p.7 other] 平，另一组为客户企业数字化水平低于供应商企业数字化水平，分别按照模型(1)进行回归。表3第(1)列显示当客户企业数字化水平高于供应商企业数字化水平时，客户企业数字化对供应商企业ESG表现具有显著的促进作用。相反，当客户企业数字化水平低于供应商企业数字化水平时，客户企业数字化对供应商企业ESG表现的促进作用不显著。这表明，客户企业数字化对供应商企业ESG表现的促进作用是非对称的，只有当客户企业数字化水平高于供应商企业时，客户企业才能通过数字化赋能供应商企业的可持续发展。

## (三)稳健性检验

## 1. 内生性问题的处理

(1)工具变量法。本文可能存在互为因果问题，即ESG表现较好的供应商企业可能会更吸引数字化程度高的客户企业。为解决这一问题，采用两阶段最小二乘(2SLS)工具变量法进行处理。选取数字产业人才投入作为工具变量，对于该工具变量的构造如下：首先，用客户企业所在地级市滞后一期的信息传输、计算机服务和软件业从业人员数量除以其所在省份滞后一期的信息传输、计算机服务和软件业从业人员总数，获得比值
````

````text
Title: 客户企业数字化、供应商企业ESG表现与供应链可持续发展
Channel: table
Page: 11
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
Content role: literature_gap
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: did
Table design role: baseline
Table caption: 表4 稳健性检验: 工具变量法、PSM 和 DID
Model family: did
Identification family: did
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: mature_topic_relabeling_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 客户企业数字化、供应商企业 ESG 表现与供应链可持续发展* > 内生性问题的处理

Empirical/table context:
[body:7856f932fe41-body-00012 p.7 other] 平，另一组为客户企业数字化水平低于供应商企业数字化水平，分别按照模型(1)进行回归。表3第(1)列显示当客户企业数字化水平高于供应商企业数字化水平时，客户企业数字化对供应商企业ESG表现具有显著的促进作用。相反，当客户企业数字化水平低于供应商企业数字化水平时，客户企业数字化对供应商企业ESG表现的促进作用不显著。这表明，客
````

### 17. 东道国气候风险与中国对外直接投资

- Channel: table
- Page: 13
- Distance: strict_cache_score:11.138
- Section role: case_study
- Section role primary: case_study
- Section role secondary: 
- Section role tags: ["case_study"]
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
- Content role: literature_gap
- Content role primary: literature_gap
- Content role secondary: measurement_design
- Content role tags: ["literature_gap", "measurement_design", "data_description", "estimation_design", "empirical_result"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "case_evidence", "research_gap", "measurement_design"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "position_research_gap", "draft_intro"]
- Table role: baseline_regression
- Table spec family: ols_fe
- Table design role: baseline
- Table style signature: ols_fe|baseline|controls|fe|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 6", "表6"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: panel_regression
- Identification family: fixed_effects
- Variable role: control_variable
- Variable role tags: ["control_variable", "fixed_effect", "measurement_variable", "index_component"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "research_perspective_contribution", "research_content_contribution", "identification_contribution"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: measurement_precedent
- Citation year range: 2020-2024
- Citation span: 2020;2024
- Topic: 气候
- Topic tags: ["气候", "risks", "ofdi", "climate", "异质性"]
- Attachment: 8T7TTUZB
- Parent attachment: 
- Record ID: 912eac854124-table-00028
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8T7TTUZB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8T7TTUZB/肖挺 et al. 2024 - 东道国气候风险与中国对外直接投资.pdf

Context window preview:

````text
[body:912eac854124-body-00018 p.14 case_study] 续表6

## (二)能源密集行业的异质性

气候转型风险主要是各国政府和国际组织在全球气候治理过程中实施的系列措施如征收碳税和控制温室气体排放等给企业带来利益损失的潜在风险。如陈德球和张雯宇(2024)研究发现，《巴黎气候协定》中降低了全球气候变暖的相关气候治理措施会显著影响能源企业(即属于能源行业的企业)的投资效率。能源行业是温室气体排放量最大的行业，据统计，能源使用排放出的温室气体总量占全球温室气体排放总量的近73%。可以想见，在气候治理过程中，能源行业面临着更大的转型风险。因此，本文对上市企业是否属于能源行业进行异质性检验，进一步说明企业的能源密集特征在东道国气候风险与企业投资之间关系中的异质性作用。结果汇报于表7，列(1)至列(3)中物理风险和转型风险的估计系数均显著为负，列(4)至列(6)估计系数均不显著表明气候风险对非能源行业并未产生显著的作用。这可能是由于政府制定的气候治理政策使企业面临着更加严格的环境监管，在能源密集型企业中，这一变化会使得其经营的风险陡增，因此，在这些行业中
````

````text
Title: 东道国气候风险与中国对外直接投资
Channel: table
Page: 13
Section role: case_study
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
Table specification family: ols_fe
Table design role: baseline
Table caption: 表 6 不同收入经济体异质性回归结果
Model family: panel_regression
Identification family: fixed_effects
Variable role: control_variable
Design risk: measurement_validity_needed
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: measurement_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: 东道国气候风险与中国对外直接投资* > (一)国家收入水平的异质性

Empirical/table context:
[body:912eac854124-body-00018 p.14 case_study] 续表6

## (二)能源密集行业的异质性

气候转型风险主要是各国政府和国际组织在全球气候治理过程中实施的系列措施如征收碳税和控制温室气体排放等给企业带来利益损失的潜在风险。如陈德球和张雯宇(2024)研究发现，《巴黎气候协定》中降低了全球气候变暖的相关气候治理措施会显著影响能源企业(即属于能源行业的企业)的投资效率。能源行业是温室气体排放量最大的行业，据统计，能源使用排放出的温室气
````

### 18. 气候政策不确定性对企业绿色全要素生产率的影响与机制研究

- Channel: table
- Page: 12
- Distance: strict_cache_score:11.138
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
- Content role: research_question
- Content role primary: research_question
- Content role secondary: literature_gap
- Content role tags: ["research_question", "literature_gap", "hypothesis_development", "measurement_design", "data_description"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "research_motivation", "research_gap", "theory_framing"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "draft_intro", "position_research_gap", "build_theory"]
- Table role: baseline_regression
- Table spec family: iv_2sls
- Table design role: baseline
- Table style signature: iv_2sls|baseline|controls|fe|se|panel|latex
- Formula role: none
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["表 6", "表6"]
- Context role: table_result_interpretation_context
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: iv_2sls
- Identification family: iv
- Variable role: dependent_variable
- Variable role tags: ["dependent_variable", "independent_variable", "control_variable", "fixed_effect", "instrumental_variable"]
- Design risk: variable_role_ambiguous
- Design risk tags: ["variable_role_ambiguous", "weak_instrument_check", "measurement_validity_needed"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_gap_boundary", "mechanism_contribution", "viewpoint_contribution", "research_perspective_contribution"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 2008-2022
- Citation span: 2008;2009;2010;2013;2015;2017;2019;2020;2021;2022
- Topic: gtfp
- Topic tags: ["gtfp", "不确定性", "气候", "企业", "政策"]
- Attachment: AH7X6WB8
- Parent attachment: 
- Record ID: aca3d9aff256-table-00028
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/AH7X6WB8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/AH7X6WB8/贺志芳 et al. 2026 - 气候政策不确定性对企业绿色全要素生产率的影响与机制研究.pdf

Context window preview:

````text
[body:aca3d9aff256-body-00014 p.10 other] 主要是对美国企业的生产经营进行监管, 其气候政策变动不会直接影响中国企业的绿色全要素生产率. 全球地表平均温度反映了全球自然条件, 与某个企业的生产经营、财务状况和转型发展无关, 但温度变化是政府气候政策制定的基本依据, 其与气候政策变化高度相关. 因此, 上述外生冲击变量的选取是合理的.

具体而言, 本文构建的工具变量分别为 IV1 (CCPU $_{k,t-1}$ ×USCPU) 和 IV2 (CCPU $_{k,t-1}$ ×GMST). 表 5 中的结果显示工具变量 IV1 和 IV2 均拒绝了 “IV 识别不足” 的原假设, 并且通过了 “弱 IV 检验”, 证实了所选取的工具变量的合理性. 可以看到, 气候政策不确定性的回归系数显著为负, 说明本文的研究结果是可靠的.

## 4.3 稳健性检验

## 4.3.1 替换被解释变量

EBM 模型能够处理径向与非径向共存的特征情况, 从而使得企业 GTFP 的测算精度进一步提升. 本文采用 EBM-GML 模型测度企业 GTFP 并对结果进
````

````text
Title: 气候政策不确定性对企业绿色全要素生产率的影响与机制研究
Channel: table
Page: 12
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
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: baseline_regression
Table specification family: iv_2sls
Table design role: baseline
Table caption: 表 6 稳健性检验 注：第(9)列和第(10)列括号内为聚类行业的稳健标准误.
Model family: iv_2sls
Identification family: iv
Variable role: dependent_variable
Design risk: variable_role_ambiguous
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: table_result_interpretation_context
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation

Empirical/table context:
[body:aca3d9aff256-body-00014 p.10 other] 主要是对美国企业的生产经营进行监管, 其气候政策变动不会直接影响中国企业的绿色全要素生产率. 全球地表平均温度反映了全球自然条件, 与某个企业的生产经营、财务状况和转型发展无关, 但温度变化是政府气候政策制定的基本依据, 其与气候政策变化高度相关. 因此, 上述外生冲击变量的选取是合理的.

具体而言, 本文构建的工具变量分别为 IV1 (CCPU $_{k,t-1}$ ×USCPU) 和 IV2 (CCPU
````

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.
