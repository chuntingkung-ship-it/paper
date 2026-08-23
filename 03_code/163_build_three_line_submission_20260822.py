#!/usr/bin/env python3
"""Build a versioned submission DOCX with explicit journal three-line tables."""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_three_line_submission_v4"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_三线表投稿版_v4.docx"

spec = importlib.util.spec_from_file_location(
    "authority_builder",
    ROOT / "03_code/162_build_markdown_authority_docx.py",
)
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)

# The imported builder keeps the established Markdown, table constructors,
# OfficeMath, and three-line enforcement. Only the output location is changed
# so the previous deliverables remain recoverable.
builder.OUTDIR = OUTDIR
builder.OUT = OUT

if __name__ == "__main__":
    builder.build()
