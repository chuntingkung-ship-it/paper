#!/usr/bin/env python3
"""Build a versioned final DOCX with journal-style three-line tables.

The manuscript source, registered result CSVs, OfficeMath insertion, and table
constructors remain those of the controlled authority-grounded builder.  This
wrapper only assigns a new, recoverable output directory for the current
submission candidate.
"""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_three_line_final"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_三线表正式版.docx"

spec = importlib.util.spec_from_file_location(
    "authority_builder",
    ROOT / "03_code/162_build_markdown_authority_docx.py",
)
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)
builder.OUTDIR = OUTDIR
builder.OUT = OUT

if __name__ == "__main__":
    builder.build()
