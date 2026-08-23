# 极端降雨与财险赔付风险

这是当前论文项目的独立工作区。论文研究的当前主线、代码、研究设计、文献证据和版本控制均以本目录为准；上级目录“极端降雨与子公司退出”只是历史资料容器，不是本项目的 Git 根目录。

## 当前版本

当前论文基线为 Zotero–MinerU 证据工作流之后形成的 v15 投稿候选稿。版本边界与回滚关系见：

- [`00_admin/CURRENT_VERSION.md`](00_admin/CURRENT_VERSION.md)
- [`00_admin/VERSION_MAP.md`](00_admin/VERSION_MAP.md)
- [`00_admin/current_delivery_control.md`](00_admin/current_delivery_control.md)

v15 不是已投稿或已接受的版本；它是当前继续修改时的冻结起点。任何新改动都应新建版本或提交，不覆盖历史版本。

## 目录约定

| 目录 | 用途 | Git 策略 |
|---|---|---|
| `00_admin` | 项目合同、版本、审计和证据链索引 | 追踪可复现的 Markdown/JSON，忽略运行时与快照 |
| `01_研究设计` | 研究问题、数据合同、识别与停止规则 | 追踪 |
| `02_data` | 原始数据、处理数据和下载记录 | 数据文件不追踪，按需保留本地 |
| `03_code` | Python/Stata 等分析脚本 | 追踪源代码，忽略缓存和日志 |
| `04_outputs` | 回归、表格、图形和渲染输出 | 默认不追踪；结果注册表和审计说明放在 `00_admin` 或 `01_研究设计` |
| `05_evidence` | Zotero–MinerU 证据包与引用边界 | 追踪人可读证据索引，忽略 OCR/Chroma 生成物 |
| `05_manuscript` | Markdown 源稿与 Word/PDF 交付物 | 追踪选定 Markdown 源稿和审计说明，忽略 Word/PDF |
| `06_论文草稿` | 较早草稿 | 仅作历史参考，不作为当前正文 |

## Git 约定

```bash
git status
git add 03_code 01_研究设计 00_admin/CURRENT_VERSION.md 00_admin/VERSION_MAP.md
git commit -m "说明本次研究变更"
git tag -a zotero-mineru-v15-baseline -m "Freeze Zotero-MinerU v15 manuscript baseline"
```

原始数据、商业数据库导出、Word/PDF、压缩包和运行产物不进入 GitHub。它们的来源、版本、日期和复现方法应记录在项目清单中。

远程仓库为 [`extreme-rain-insurance-city-market-share`](https://github.com/chuntingkung-ship-it/extreme-rain-insurance-city-market-share)。只推送本项目明确纳入版本控制的源文件。
