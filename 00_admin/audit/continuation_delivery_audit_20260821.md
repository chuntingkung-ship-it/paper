# 项目续推进交付审计（2026-08-21）

## 审计范围

本次审计覆盖 Zotero–MinerU 增量预检、受控章节包、正式结果注册链、Table 5–9 QA、遗留日志迁移和项目总闸门。审计不把受控章节包或已有历史草稿升级为正式全文。

## 证据结果

### 1. Zotero–MinerU

- corpus schema=23；Chroma schema=23；corpus records=941,043；Chroma records=941,043；`missing_ids=0`。
- section preflight 输出目录：`05_evidence/20260821_preflight_concept_insurance/`。
- `knowledge_problem`、`literature_map`、`competing_theories`、`method_evidence_boundaries` 和 `reference_lineage` 通过 section-level gate。
- `zh_literature_style` 因主题语义污染失败；保险灾害全文候选包只有 30 个 unique sources，未达到全文参考系统所需的来源数量、多样性和集中度阈值。
- 结论：section pack 可支持窄段落和受控章节包；full-paper Coverage Guard 继续 `DRAFT_BLOCKED`。

### 2. 论文材料

- 受控章节包：`05_manuscript/10_controlled_sections_theory_results_20260821.md`。
- 该文件明确标记为 `CONTROLLED_SECTION_PACKAGE`，包含理论分析、模型、结果解释、证据绑定和放行条件；不得复制为 `01_manuscript_draft.md`。
- `00_evidence_ledger.md` 和 `04_citation_map.md` 已新增 `E-PF-20260821`、`R-QA-20260821` 以及受控章节段落绑定记录。

### 3. 结果注册链和表格 QA

- `03_code/142_audit_paper_package_registry.py`：`status=pass`，`table_count=10`。
- `03_code/143_audit_table5_9_qa.py`：`status=pass`，Table 5–9 均存在、具有 SHA-256、注册角色覆盖完整，且边界说明已写入 JSON。
- QA 仅是结构、哈希和角色覆盖审计，不升级后处理诊断、跨源比较或压力检验的因果含义。

### 4. 遗留日志治理

- 脚本：`03_code/144_migrate_legacy_logs.py`。
- 目标目录：`04_outputs/00_replication_environment_20260821/legacy_root_logs_20260821/`。
- 迁移清单：`migration_manifest.json`。
- 根目录日志此前已存在目标副本；`03_code` 下两份日志已移动，并记录源文件和目标文件 SHA-256，源文件不再散落在代码目录。

## 当前总闸门

`check_gates.py --json` 当前结果：

- 通过：question_defined、cts_contracted、literature_target_met、literature_role_matrix、paper_manifests_registered、data_manifests_registered、merge_metrics_ready、identification_gate、empirical_outputs。
- 未通过：`mineru_ready`、`memo_complete`。

未通过项的含义是全文参考系统和正式稿交付链尚未完成；不能用显著系数、已有历史草稿或局部 role pack 替代这两项证据。

## 下一步放行条件

1. 补充独立的财险承保、灾害保险市场和中文权威问题提出文献；
2. 重跑全文 `citation_system`/`literature_review` preflight，达到 `full_paper_reference_system_candidate`；
3. 将受控章节包逐段绑定至已核验 body/table/formula/reference 证据；
4. 通过总闸门后再生成 `01_manuscript_draft.md`、表图说明和 Word 渲染 QA。

## 因果/IV追加闸门（用户修订后）

- 用户明确中文论文必须做因果识别；因此现有 `identification_gate=fallback` 不再代表因果通过，已更新为 `pending`。
- 新合同：`01_研究设计/2026-08-21_BOM因果IV设计合同_极端降雨与财险城市市场份额.md`。
- 数据路线审计：`00_admin/audit/causal_iv_data_route_audit_20260821.md`；机器合同：`00_admin/data_feasibility/causal_iv_route_contract_20260821.json`。
- MinerU/Zotero识别证据：`05_evidence/iv_literature_audit_20260821.md`。该证据支持先做台风轨迹事件研究，再审计“台风诱发降雨成分”候选 IV；ENSO×位置、站点/再分析跨源结果均未放行。
- 当前首选数据路线：NOAA/NCEI IBTrACS v04r01（官方 DOI `10.25921/82ty-9e16`）。当前仅完成一手元数据核验，raw release 尚未下载；路线诊断明确为 `not_ready`，没有估计任何新系数。
- 放行条件：第一阶段 KP-F≥10、至少三期事前趋势、风速/风暴潮/温度等直接路径控制、未来路径/非财险/城市总保费安慰剂和排除限制审计全部通过。未通过前不得把现有 OLS 或 NASA→ERA5 结果写成强因果。
