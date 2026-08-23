#!/usr/bin/env python3
"""Build the current authority-grounded Markdown into a dated DOCX package.

The existing builder supplies the controlled styles, OfficeMath, verified
result tables, figures, and three-line-table routine.  This wrapper changes
only the Markdown input and output package so the earlier deliverable remains
an explicit rollback artifact.
"""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
builder_path = ROOT / "03_code/160_build_manuscript_docx.py"
spec = importlib.util.spec_from_file_location("manuscript_builder", builder_path)
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)

builder.MANUSCRIPT = ROOT / "05_manuscript/05_manuscript_long_authority_rewrite_20260822.md"
builder.OUTDIR = ROOT / "05_manuscript/deliverables_20260823_long_authority_rewrite_current"
builder.OUT = builder.OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_长篇投稿稿_当前正文修订版.docx"

if __name__ == "__main__":
    builder.build()
    print(builder.OUT)
