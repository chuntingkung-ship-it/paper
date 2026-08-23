# 版本地图

本文件把“当前版本”“历史版本”“运行产物”和“数据”分开，避免以后凭 `final`、`投稿` 或 `latest` 等文件名判断论文状态。

## 正文版本

| 版本 | 路径 | 状态 | 用途 |
|---|---|---|---|
| v15 | `05_manuscript/rewrite_20260823_glm_v15/01_全文修订稿_v15.md` | 当前基线 | Zotero–MinerU 证据工作流之后的投稿候选稿，继续修改从此版本开始 |
| v14 | `05_manuscript/rewrite_20260823_glm_v14/01_全文修订稿_v14.md` | 历史回滚点 | v15 的前一版本 |
| v1–v13 | `05_manuscript/rewrite_*`、`05_manuscript/*_manuscript_*.md` | 历史版本 | 只用于审计和比较，不作为当前正文 |
| 早期草稿 | `06_论文草稿/`、`05_manuscript/01_manuscript_draft.md` | 历史草稿 | 不作为当前写作源 |

## Word/PDF 交付物

`05_manuscript/deliverables_*`、`05_manuscript/qa_*` 和渲染目录是不同轮次的导出、排版和 QA 产物。它们保留在本地用于回溯，但不作为 Git 的正文源，也不上传 GitHub。

## 研究结果与数据

- `02_data/raw/`：原始数据和商业数据库导出；不进入 Git；
- `02_data/processed/`：处理后数据；不进入 Git；
- `04_outputs/`：回归、表格、图形和渲染结果；默认不进入 Git；
- `03_code/`：生成上述结果的脚本；进入 Git；
- `00_admin`、`01_研究设计`、`05_evidence`：项目规则、数据合同、证据边界和审计索引；按 `.gitignore` 追踪可复现的人类可读文件。

## 路线边界

项目中出现的“子公司退出”“监管地区”“再保险”“供应链金融”等历史路线，仅作为审计记录保留，不能自动恢复为当前论文主线。当前研究问题和正式结果以 `00_admin/orchestrator_manifest.json`、`00_admin/current_delivery_control.md` 及其指向的注册文件为准。
