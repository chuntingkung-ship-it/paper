# 中文保险经济功能 role pack（2026-08-21）

## 用途与边界

本包服务于综述的知识结构，而不是本文回归执行顺序。四个角色依次回答：

1. 气候风险对象与层次；
2. 保险的风险分担与可保性；
3. 保险人风险承接与市场均衡；
4. 风险实现后的关系层面重配。

本包可支撑综述中的局部段落、理论转折和缺口收束，不能替代项目级完整参考系统，也不能把相邻研究的结果写成本文已识别的因果机制。每条证据均保留 Zotero attachment key、MinerU `full.md` 路径、行号/页码和 SHA-256；引用前应再次核对 PDF 页码和正式刊载状态。

## MinerU–Zotero preflight

- Zotero Desktop：9.0.6；Local API 与 Connector 均返回 200。
- MinerU sidecar：3451 documents，941,607 records，schema 23。
- Chroma collection：`mineru_sidecar`，941,607 records，`missing_ids=0`，model=`intfloat/multilingual-e5-small`；最近一次 sync complete：2026-08-21 04:55:22（Asia/Shanghai）。
- OCR 队列：done=3,366，retryable/hard/unresolved=0；另有 3 个 persistent parser failures，不涉及本包已用附件。
- 首层检索命令采用 `search_mineru_sidecar.sh` 的 `body` 通道、`--writing-context zh`、`--exclude-translated-secondary`；检索主题见 `evidence_pack.md`。

## Coverage Guard（本包）

- admitted unique sources：13（中文 12，英文证据 1）；admitted journals：至少 10。
- 角色覆盖：object=4，sharing=5，insurer=6，reallocation=7（同一来源可承担不同但明确限定的角色）。
- 中文权威全文：保险研究 3 篇、经济研究 2 篇、金融研究 1 篇、计量经济学报 1 篇；其余为可审计中文学术全文或相邻研究。
- readiness：`role_pack_local_paragraphs`；不是 50–70 条参考文献的 full-paper gate。
- 主要阻塞：Chroma 的中文短标题/中文关键词精确检索在本次复核中偶尔返回无关英文或 ESG 记录；因此本包只接纳已在 Zotero attachment sidecar 的 `full.md` 中逐段核验的来源，并把检索异常记录为限制，不以摘要或关键词替代全文。

## 跨项目排除

本包不使用气候披露、ESG、绿色洗牌、年报气候文本或任何“言行一致”指标。检索中出现的 `Firm-level climate change exposure`、ESG 评级/披露等记录一律标记为 `excluded_cross_project`，不用于概念、机制、控制变量、异质性、稳健性或写作句式。保险风险在本包中只由物理灾害、保险合同/赔付、承保组合、保险需求、网点和风险量化全文支撑。

## 使用规则

- 允许：将“风险对象—保险功能—保险人承接—关系重配”写成概念与理论综述，并明确研究对象差异。
- 不允许：把保费上升等同于供给扩张或合同报价；把赔款写成未经识别的中介；把城市网点、总保费或需求研究直接改写成公司—城市份额因果；把本文 P99 极端降雨写成气候风险整体。
- 中文句式只从 `source_use_role=zh_style_anchor` 且已核验全文的中文论文学习；金融评论、环境保护、统计与信息论坛等来源承担证据而非目标期刊句式锚点。
