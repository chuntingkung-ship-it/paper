# 2022-08-22 新稿论断—引文—结果台账

本台账是 `rewrite_20260822_zotero_mineru/01_全文新稿.md` 的同源写作记录。正向写作依据为本项目已经核验的 Zotero–MinerU 证据包；BOM 仅用于研究问题、估计对象、数据合同和边界审计，不提供句式模板。宽检索诊断包 `preflight_rewrite_20260822_full`、`broad` 和 `diverse` 均标记为 `DRAFT_BLOCKED`，不作为正文的正向写作来源。

## 一、正文结构与证据来源

| 正文位置 | 段落功能 | 正向 Zotero–MinerU 来源 | 可支持内容 | 不可迁移内容 |
| --- | --- | --- | --- | --- |
| 引言第1—2段 | 现实问题与研究对象 | `20260821_role_pack_zh_insurance_economic_functions/evidence_pack.md`；史永东等（2025）；陈秉正等（2019） | 物理风险、保险风险分担、灾害后保障连续性 | 不把气候风险概念直接等同于本文估计结果 |
| 引言第3段、文献综述（一） | 物理风险—损失—保险风险的区分 | 罗浩等（2026）；李晓翾等（2026）；史永东等（2025） | 灾害暴露、损失实现和保险风险属于不同分析层次 | 不把巨灾模型结果当作公司—城市份额证据 |
| 文献综述（二） | 需求、可保性与风险分担 | 杨斯童、李守伟（2023）；陈秉正等（2019）；陈华等（2026）；Ding and Deng（2024） | 风险经历、保险需求和保障约束的既有研究脉络 | 不把需求研究改写为保险公司供给结论 |
| 文献综述（三） | 保险人风险承接与经营调整 | 李子晗、李红坤（2024）；刘庆志等（2026）；Jung et al.（2023） | 赔付、资本、财务稳定性和物理风险暴露 | 资产异质性只作承接能力一致性检验，不证明资本约束机制 |
| 文献综述（四） | 研究定位 | 中文保险主题 role pack；`preflight_citation_system_refresh_20260821/citation_system_refresh_full.md` | 将研究缺口落在公司—城市承保关系与城市总量的区分 | 不声称文献“完全没有”相关研究 |
| 理论分析 | actors—constraints—prediction | 陈秉正等（2019）；李子晗、李红坤（2024）；Jung et al.（2023） | 灾害后需求、赔付压力、资本和服务网络的共同作用 | 不把未观察的续保、合同价格和再保险写成已识别机制 |
| 研究设计 | 变量、模型和结果对象 | `final_formula_formula_context.md`；`final_tables_empirical_model_context.md`；正式结果注册表 | 公司—城市—年份单位、滞后降雨、固定效应、双向聚类 | 不引入基准交互项或 IV |
| 基准结果 | 结果表达与表格衔接 | `final_results_result_prose_style.md`；`20260821_writing_role_packs/empirical_table_zh.md` | 先报告份额，再比较公司—城市保费和城市总保费 | 城市总保费不显著不等于需求没有变化 |
| 风险实现/异质性 | 风险实现与承接能力 | `20260820_mechanism_heterogeneity_pack.md`；正式结果注册表 | 当期赔款、赔款率和事前资产异质性 | 赔款不作为基准控制或因果中介 |
| 稳健性 | 测量、样本、函数形式和时间顺序 | `final_results_robustness_mechanism_presentation.md`；正式结果注册表 | P95、50毫米、城市趋势、首差、对数优势比、未来天气安慰剂 | 跨来源天气不是工具变量；方向一致不等于所有替代口径显著 |

## 二、正式结果绑定

| 论断 | 结果注册表对象 | 数字 | 允许表述 |
| --- | --- | --- | --- |
| 下一年度城市内份额 | `Table_1_main_results.csv`, col.2 | β=0.002759，SE=0.001071，p=0.011772，N=74,932 | 极端降雨与下一年度城市内保费份额显著正相关 |
| 公司—城市关系规模 | `Table_1_main_results.csv`, col.3 | β=0.002969，p=0.005676 | 公司—城市保费同步增加 |
| 城市市场边界 | `Table_2_discriminating_tests.csv`, col.2 | β=-0.000006，p=0.995669，N=5,195 | 未观察到城市总保费的显著同步扩张 |
| 风险实现 | `Table_5_mechanism_decomposition.csv`, cols.1—2 | 赔款 β=0.002199，p=0.042544；赔款率 β=0.001141，p=0.043603 | 当期降雨与赔款压力相联系 |
| 资产异质性 | `Table_6_theory_heterogeneity.csv`, col.1 | 交互项 β=0.005074，SE=0.001817，p=0.006510 | 高事前资产公司反应更强；与承接能力一致，但不是机制证明 |
| 时间顺序 | `Table_7_reverse_causality.csv`, col.3 | 未来天气 β=0.000897，p=0.352839 | 未来天气安慰剂不显著 |
| 替代测量 | `Table_4_share_robustness.csv`; `Table_8_cross_source_iv.csv` | P95 p=0.145583；50 mm p=0.060603；NASA P99 p=0.072006 | 方向和测量敏感性，不能写成“所有口径均显著” |

## 三、中文表达和表格控制

1. 中文表述参照 `20260821_final_preflight/final_lit_zh_literature_style.md`、`20260821_writing_role_packs/intro_literature_zh.md`、`20260821_writing_role_packs/theory_insurer_zh.md` 和 `20260821_writing_role_packs/empirical_table_zh.md` 的段落功能、结果顺序和表注习惯；英文全文只承担理论、测度和国际证据，不作为中文句式模板。
2. 新稿中的 `<!-- GENERATED_TABLE:... -->`、`<!-- GENERATED_FIGURE:... -->` 和 `<!-- GENERATED_EQUATION -->` 是版本化生成指令，不是未完成占位符。它们分别绑定正式结果包中的 CSV/PNG 和生成器中的原生 OfficeMath。生成器读取的源文件必须与本台账同一版本。
3. 表格只承担一个实证问题：表1描述样本；表2报告基准份额；表3区分关系规模与市场边界；表4报告风险实现和业务分解；表5报告承接能力异质性；表6—表9报告天气、样本、函数形式和时序敏感性。所有 Word 表格只保留顶线、表头分隔线和底线。

## 四、写作闸门结论

本版本采用已通过的 `preflight_citation_system_refresh_20260821`（72 个独立来源、23 个期刊、`DRAFT_ALLOWED`）作为全文引用系统，并以中文保险 role pack、close reading、表格和结果表达包作局部约束。2022-08-22 宽检索包虽然覆盖更广，但中文样式来源不足且来源集中，保留为诊断记录，不冒充正文证据。正文放行仍以段落级论断—引文匹配、结果注册表、表格审计、OfficeMath 和渲染审计共同通过为准。
