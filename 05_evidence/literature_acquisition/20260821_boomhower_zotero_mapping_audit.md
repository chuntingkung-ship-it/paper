# Boomhower et al. (2024) Zotero—MinerU 映射修复审计

## 修复前快照（2026-08-21）

- Zotero 父条目：`PVQ7F6YE`
- 父条目 DOI：`10.3386/w32625`
- 父条目标题：*How are insurance markets adapting to climate change? Risk classification and pricing in the market for homeowners insurance*
- 修复前父条目作者字段：误填为 Benjamin J. Keys、Philip Mulder；与该标题不一致。
- Zotero 附件：`5PWEUYEK`，原为独立附件（`parentItem` 为空），并非父条目的 child attachment。
- 附件路径：`/Users/klause/Zotero/storage/5PWEUYEK/2024_How_Are_Insurance_Markets_Adapting_to_Climate_Change.pdf.pdf`
- 官方来源：NBER Working Paper 32625，https://www.nber.org/papers/w32625；PDF 来源 https://www.nber.org/system/files/working_papers/w32625/w32625.pdf
- PDF SHA-256：`91acb2f197d482505b60f0960e50b6001b322d9a0a875eab90491b0907d5d89c`
- MinerU 记录：`outputs/zotero/5PWEUYEK/`，已包含正文、表格、公式、图形和参考文献通道；全库 Chroma 记录数 941,607，`missing_ids=0`。

## 实际修复动作与可回滚记录（2026-08-21）

1. 通过已启用的 Zotero Debug Bridge 写入父条目 `PVQ7F6YE`，将作者更正为 Judson Boomhower、Meredith Fowlie、Jacob Gellman、Andrew Plantinga；保留标题、DOI `10.3386/w32625` 和年份 `2024`。
2. 为避免改动已被 MinerU 索引的独立附件 `5PWEUYEK`，先以同一份已核验 PDF 建立临时父条目 `8T62ZTZF`，产生附件 `8HMJ97N2`；随后用 Zotero 的可恢复 duplicate merge 将该附件迁入正式父条目 `PVQ7F6YE`。临时父条目已移入 Zotero 回收站，不作永久删除。
3. merge 后，Debug Bridge 的 `toResponseJSON()` 曾未显示附件的 `parentItem`，故未将 merge 返回值视为完成证据。已直接在 Zotero Desktop 进程内将 `8HMJ97N2.parentItemID` 写为 `PVQ7F6YE`，并保存事务。
4. 写后以独立读取再次核验：`8HMJ97N2.parentItem = PVQ7F6YE`；`PVQ7F6YE.getAttachments() = [8HMJ97N2]`。附件为 `imported_file`、`application/pdf`。
5. 新 child PDF 路径为 `/Users/klause/Zotero/storage/8HMJ97N2/How are insurance markets adapting to climate change Risk classification and pricing in the market.pdf`，SHA-256 与原 MinerU 附件 `5PWEUYEK` 一致，均为 `91acb2f197d482505b60f0960e50b6001b322d9a0a875eab90491b0907d5d89c`。

## 保留与索引边界

- 原独立附件 `5PWEUYEK` 和其 MinerU sidecar 不删除、不移动、不重建，以保持现有 OCR 证据键和 Chroma 记录可追溯。它是与 `8HMJ97N2` 内容相同但不再用于父条目展示的历史索引载体。
- 正式 Zotero 阅读与后续引用应使用父条目 `PVQ7F6YE` 及其 child attachment `8HMJ97N2`；若需调阅既有 MinerU 证据，使用其历史载体 `5PWEUYEK`，并在引文映射中明确二者为同一 SHA-256 的同一 PDF。

## 使用边界

- 该文是 NBER 工作论文，作为保险市场风险分类、定价和承保参与的英文证据使用；不冒充同行评审期刊论文。
- 该文可以支持保险人面对灾害风险时存在风险分类和市场参与差异的理论/事实背景；不能直接证明中国公司—城市财险份额效应。
- 本修复不改变论文正文、正式结果包或 Chroma 全库索引；也不解除 `DRAFT_BLOCKED` 写作闸门。
