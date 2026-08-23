# 当前版本声明

更新时间：2026-08-23

## 当前工作基线

当前论文项目基线是 Zotero–MinerU 全文证据工作流之后形成的 **v15 投稿候选稿**：

- Markdown 源稿：`05_manuscript/rewrite_20260823_glm_v15/01_全文修订稿_v15.md`
- Word 交付稿：`05_manuscript/deliverables_20260823_final_v15/雨灾之后谁在承保_极端降雨与财险城市市场份额重配_投稿修订稿v15.docx`
- 当前交付控制：`00_admin/current_delivery_control.md`
- 版本修订日志：`05_manuscript/99_revision_log.md`
- 证据链：`00_admin/evidence_chain/`

Word/PDF 是交付产物，不是 Git 中的主要源文件；Git 只保存可追踪的 Markdown 源稿、代码、研究设计、证据索引和版本治理文件。

## 不执行的动作

- 不回滚到 v14 或更早版本；
- 不删除或覆盖 v1–v14；
- 不把 `06_论文草稿` 当作当前正文；
- 不把 `04_outputs` 中的回归/表格文件当作论文版本；
- 不把原始或处理数据上传 GitHub。

## 后续版本规则

新的正文或结果变更必须：

1. 新建版本化 Markdown 或 Git commit；
2. 记录输入、变更原因和影响范围；
3. 通过结果数字、引用边界、表格和渲染检查后，才更新本文件的“当前工作基线”；
4. 保留旧版本作为可回滚点，不使用文件复制覆盖来伪造版本。
