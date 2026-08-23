# 项目交付与产物规范审计（2026-08-21）

## 1. 审计范围与判定

本次仅做读审，未修改正文、正式代码或原始/处理数据。审计对象包括 `00_admin/artifact_governance.md`、`00_admin/target_execution_contract_20260821.md`、`00_admin/orchestrator_manifest.json`、`01_研究设计/`、`05_evidence/`、`05_manuscript/`、`06_论文草稿/` 以及当前主结果包。按照项目治理规则，当前项目采用“数据—代码—结果包—论文材料”四层结构；论文正文应位于 `05_manuscript/01_manuscript_draft.md`，正式结果只引用已登记且 QA 通过的结果。

**总体判定：EMPIRICAL_PACKAGE_READY_WITH_BOUNDARIES；FULL_PAPER_DELIVERY_BLOCKED。**

当前活动主线已经从“子公司退出/监管地区配置”等历史路线切换为“极端降雨与财险城市市场份额重配”。实证结果包、样本审计和结果边界基本齐备，但全文文献闸门未通过，正式论文材料目录尚未按治理规则冻结，故不能宣称论文已完成或目标已达到完成条件。

## 2. 当前论文交付状态

| 交付环节 | 状态 | 证据与审计判断 |
|---|---|---|
| 研究问题、观察单位、估计对象 | 已锁定 | `orchestrator_manifest.json` 与目标合同明确为保险公司—城市—年；估计对象是既有关系中的下一年城市内保费份额条件相关，不是退出、市场扩张、合同报价或强因果。 |
| BOM/设计合同与控制集 | 已锁定 | `01_研究设计/2026-08-20_BOM设计合同_极端降雨与财险城市市场份额重配.md`、`orchestrator_manifest.json`；基准无交互项，灾前控制、三组固定效应和城市/公司双向聚类均有记录。 |
| 主实证包 | 已完成（带边界） | `04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820/`；主系数 0.002759（SE 0.001071，p=0.011772，N=74,932）；公司—城市保费显著，城市总保费不显著。 |
| 样本构造与数据审计 | 已完成 | `sample_construction_audit.csv`、`sample_audit_registry.json`；报告 89,994 条合并记录、75,441 条完整灾前控制样本、主回归 74,932 条。未观察记录未被填充为零。 |
| 结果注册表与表图 | 部分完成 | Table 0–9、Figure 1 及日志/注册文件均在结果包；但 `final_result_registry.json` 的 `results`/`artifacts` 仅完整登记 Table 0–4 主线，未将 Table 5–9 的全部结果、注册文件和 QA 状态结构化纳入最终注册表。 |
| Zotero–MinerU 证据 | 局部可用，全文闸门未通过 | 11 个已核验 PDF 和 role packs 可支撑窄问题、模型及表格工作；`targeted_climate_insurance_full_paper_pack_20260821.md` 判定 `DRAFT_BLOCKED`。 |
| 中文正文 | 实证备忘录完成，全文写作阻塞 | 现有完整草稿在 `06_论文草稿/极端降雨与财险公司城市业务配置_完整中文论文草稿.md`（186 行），但治理要求的唯一正文入口 `05_manuscript/01_manuscript_draft.md` 不存在；不能把该草稿称为已冻结交付正文。 |
| Word 交付 | 未开始/无验收证据 | `05_manuscript/word/`、同版本 Markdown、渲染 PNG/PDF 与逐页 QA 记录均未发现。 |

## 3. 已完成且可复核的证据

1. **主线和边界**：目标合同、manifest 与 `final_result_registry.json` 一致地把结果限定为相对城市份额重配；城市总保费系数 −0.000006（p=0.995669）支持“不写市场总量扩张”。退出、纯供给/需求、合同费率、重建机制和强因果均被明确排除。
2. **结果与复现痕迹**：主结果包含 Table 0–9、Figure 1、Stata 完整日志、各类 registry、`completion_audit.json` 和 `sample_audit_registry.json`。当前主表 `Table_1_main_results.csv` 与 20260820 重跑前快照哈希一致；`completion_audit.json` 记录了控制集、固定效应、稳健性、通道诊断和边界。
3. **证据台账与角色包**：`05_evidence/保险风险与组合调整_正式文献证据台账_20260819.md` 已登记 11 个已核验全文来源；`role_pack_registry_20260820.json` 对 role pack 使用范围做了 Coverage Guard，明确英文材料不得直接翻译模仿，post-treatment 变量不得当作机制因果。
4. **过程留痕与回滚**：存在 `04_outputs/_snapshots/market_share_package_pre_rerun_20260820_2243/` 及 `00_admin/snapshots/20260820_2355_pre_route_manifest_update/`；结果包内有主要脚本日志、注册文件和案例图表审计记录。

## 4. 缺失证据、阻塞项与内部不一致

### A. Zotero–MinerU 全文参考系统仍未过闸门（P0）

`targeted_climate_insurance_full_paper_pack_20260821.md` 的 Coverage Guard 为：14 个 unique sources、5 个 journals、source diversity 0.215、top-5 source share 0.785；失败项为 unique sources < 50、source diversity < 0.70、top-5 concentration > 0.45，状态为 `DRAFT_BLOCKED`/`SUPPLEMENT_REQUIRED`。文献支持报告进一步把灾害保险供给、保险公司资本/再保险、气象测度、中国制度背景和中文正文/引言证据列为 thin 或 missing。当前 `04_citation_map.md` 仍有“待核验”条目（例如引言首段、Born & Viscusi 理论段、Jung 测量段），`00_evidence_ledger.md` 也把 E-INS-001、E-INS-003 标为正文待段落级核验。未完成这些动作前，不能从现有草稿扩写完整文献综述或正式中文正文。

### B. 结果注册表与 QA 覆盖不完整（P1）

- 结果包实际存在 `Table_5_mechanism_decomposition.csv`、`Table_6_theory_heterogeneity.csv`、`Table_7_reverse_causality.csv`、`Table_8_cross_source_iv.csv`、`Table_9_design_stress_tests.csv`，以及对应日志/registry。
- `final_result_registry.json` 的结构化 `results` 只列 Table 1–4，`artifacts` 也只列 table0–4、Figure 1 和部分脚本；Table 5–9 没有被作为最终注册结果逐项收录。
- `table_qa_table0.json` 至 `table_qa_table4.json` 存在，但未发现 Table 5–9 的同等 QA JSON。`completion_audit.json` 把 Table 5–9 判为 verified，和“最终注册表/QA 通过后正文才可引用”的治理规则不完全一致。

因此，Table 5–9 目前可视为“结果包中已有、最终注册链未闭合”的证据，不能直接作为已冻结论文结果。还需补充统一的结果条目（系数、SE、p、N、样本、固定效应、聚类、角色和边界）、QA 文件和哈希，再更新最终注册表。

### C. 论文材料目录未按规范冻结（P0）

`05_manuscript/` 目前只有 `README.md`、`00_evidence_ledger.md`、`04_citation_map.md`、`99_revision_log.md`；README 所列的 `01_manuscript_draft.md`、`02_tables_and_figures.md`、`03_result_registry.md` 和 `word/` 均缺失。唯一完整中文草稿仍在 `06_论文草稿/`，这与治理文件规定的“05_manuscript 是唯一写作与交付入口”冲突。当前没有 DOCX、渲染 PNG/PDF、OfficeMath 检查或逐页视觉 QA 记录。

### D. 过程文件位置违反治理约束（P1）

治理文件明确禁止根目录和非结果目录放置日志，历史日志应进入 `04_outputs/00_replication_environment_YYYYMMDD/legacy_root_logs_YYYYMMDD/`。本项目仍发现：

- 根目录：`141_build_case_stylized_facts.log`；
- 正式代码目录：`03_code/141_build_case_stylized_facts.log`、`03_code/62_audit_insurer_premium_rate.log`。

这些日志应在不删除原始内容的前提下迁移/登记到执行审计或对应结果包，并保留迁移前后 SHA-256 与清单。当前根目录日志是明确的规范化残留。

### E. 设计/来源证据尚未闭环（P1）

`orchestrator_manifest.json` 明确 `full_paper_reference_gate=not_passed`、`identification_gate=fallback`、重建数据字段/单位/覆盖未核验，且 CMA 仅为预采集合同。主结果可以作为 measurement-bounded association，但不能把重建、SCF、CMA 或跨源 IV 写成已经证明的机制/外生识别。草稿的参考文献列表包含若干未在当前证据台账逐条绑定的来源；这会导致正文—引文映射不完整。

## 5. 建议的下一步（按闸门顺序）

1. **先补全文文献闸门（主 agent + Zotero–MinerU agent）**：按 A–H 文献线路补权威中文/英文来源，避免 MDPI 与低质量条目；每批新增文献必须有 Zotero 附件、MinerU OCR、body/table/formula/reference 位置和 role pack 归属；重新运行 targeted/full-paper preflight，直到 Coverage Guard 通过或形成有记录的停止理由。
2. **闭合引文台账**：逐段将 `06_论文草稿` 中实际保留的论断映射到 `00_evidence_ledger.md` 和 `04_citation_map.md`；所有“待核验”条目在正文冻结前清零或明确移出正文。
3. **闭合结果注册链**：为 Table 5–9 生成同格式 QA JSON，补充到 `final_result_registry.json` 的 `results`/`artifacts`，核对 Table 1–9、Figure 1、日志和 registry 哈希，并重新运行 `check_gates.py`。
4. **规范化论文目录**：在全文闸门和注册表闭合后，将冻结版正文复制/迁移为 `05_manuscript/01_manuscript_draft.md`（保留 `06_论文草稿` 为历史底稿并登记迁移），补齐 `02_tables_and_figures.md`、`03_result_registry.md`；不要手工改 Word。
5. **完成 Word 交付 QA**：由冻结 Markdown 生成 `05_manuscript/word/` 下 DOCX、渲染 PNG/PDF 和 QA 记录，逐页检查 A4、字体、公式 OfficeMath、图题、宽表和页码。
6. **清理过程文件**：先计算并登记根目录/`03_code/` 日志 SHA-256，再迁移到 `04_outputs/00_replication_environment_20260820/legacy_root_logs_20260820/` 或相应结果包；不得删除或覆盖原始日志。
7. **目标保持 active**：在以上闸门全部完成前，manifest 的 `execution_goal.status` 和目标状态应保持 active；当前应对外报告为“实证包完成（带边界），全文写作和交付未完成”。

## 6. 关键审计路径

- 治理规则：`00_admin/artifact_governance.md`
- 目标合同：`00_admin/target_execution_contract_20260821.md`
- 当前路由与状态：`00_admin/orchestrator_manifest.json`
- 主结果注册表：`04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820/final_result_registry.json`
- 完成审计：`04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820/completion_audit.json`
- 样本审计：`04_outputs/论文级实证包_极端降雨与财险城市市场份额重配_20260820/sample_audit_registry.json`
- 全文文献闸门：`05_evidence/targeted_climate_insurance_full_paper_pack_20260821.md`
- role pack 注册表：`05_evidence/mineru_role_packs/role_pack_registry_20260820.json`
- 当前完整草稿（非正式交付入口）：`06_论文草稿/极端降雨与财险公司城市业务配置_完整中文论文草稿.md`

