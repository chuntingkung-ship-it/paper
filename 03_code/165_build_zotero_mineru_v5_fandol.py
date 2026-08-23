#!/usr/bin/env python3
"""Build the v5 Zotero--MinerU manuscript from its frozen Markdown source.

The source, result package, font choice, and output directory are explicit so
that this build is reproducible and the earlier DOCX versions remain rollback
points.
"""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/rewrite_20260822_zotero_mineru_v5/01_全文新稿_v5.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_zotero_mineru_v5"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_Zotero-MinerU投稿候选稿_v5.docx"

spec = importlib.util.spec_from_file_location(
    "authority_builder", ROOT / "03_code/162_build_markdown_authority_docx.py"
)
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)

builder.SRC = SRC
builder.OUTDIR = OUTDIR
builder.OUT = OUT

# FandolSong passed the project's native LibreOffice CJK render probe.
base = builder.b
base.ZH_FONT = "FandolSong"
base.ZH_FALLBACK = "FandolSong"
base.set_run_font.__defaults__ = (12, False, False, base.BLACK, "FandolSong", base.EN_FONT)
base.set_east_asia_font.__defaults__ = ("FandolSong", base.EN_FONT, False)

if __name__ == "__main__":
    builder.build()
