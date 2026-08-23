# Pending method-evolution proposal

- Project: `extreme-rain-insurance-city-market-share-reallocation`
- Stage: `writing`
- Evidence: `/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配/04_outputs/00_replication_environment_20260821/Table_case_stylized_facts_utf8_audit.md`
- Status: `pending`

## Observation
Stata 导出的案例 CSV 的中文 fact 字段被固定宽度截断，直接 UTF-8 解码失败；正式结果、DTA、图形和数值字段均未受影响。

## Consequence
将案例表从分析结果与展示交换格式中分离：正式结果包原文件只读，Markdown/Word 仅消费严格 UTF-8 规范化副本；避免编码修复误改数值或覆盖结果。

## Proposed rule
在任何中文论文交付前，对 Stata 导出的含中文 CSV 执行严格 UTF-8 解码和逐字段数值不变校验；失败时保留原文件并生成带哈希审计的独立规范化展示副本。

## Scope
包含中文字符串的 Stata/CSV 到 Markdown、Word 或图表交付链。

## Counterexample
纯数值 ASCII 文件或已通过严格 UTF-8 校验的文件不需要重写；原始数据修复仍须走独立的数据治理和快照流程。

## Fresh test
在下一篇中文实证项目中，对所有待引用 CSV 运行同一检查，并核对副本与源文件的行数、列数及非标签字段。

Approve only after reviewing the artifact and running the fresh test.
