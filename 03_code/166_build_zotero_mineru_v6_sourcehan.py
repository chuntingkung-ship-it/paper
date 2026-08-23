#!/usr/bin/env python3
"""Build the v6 candidate from the frozen v5 Zotero--MinerU Markdown source.

v5 is retained as a rollback point.  v6 changes only the native CJK font
       used by the headless LibreOffice render path; the Markdown source and
       registered result package remain explicit and unchanged.
"""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/rewrite_20260822_zotero_mineru_v5/01_全文新稿_v5.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_zotero_mineru_v6"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_Zotero-MinerU投稿候选稿_v6.docx"

spec = importlib.util.spec_from_file_location(
    "authority_builder", ROOT / "03_code/162_build_markdown_authority_docx.py"
)
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)

builder.SRC = SRC
builder.OUTDIR = OUTDIR
builder.OUT = OUT

# Source Han Serif SC VF passed the project's native LibreOffice CJK render
# probe.  FandolSong rendered Chinese as tofu boxes in v5 and is not used.
base = builder.b
base.ZH_FONT = "Source Han Serif SC VF"
base.ZH_FALLBACK = "Songti SC"
base.set_run_font.__defaults__ = (12, False, False, base.BLACK, "Source Han Serif SC VF", base.EN_FONT)
base.set_east_asia_font.__defaults__ = ("Source Han Serif SC VF", base.EN_FONT, False)

if __name__ == "__main__":
    builder.build()
