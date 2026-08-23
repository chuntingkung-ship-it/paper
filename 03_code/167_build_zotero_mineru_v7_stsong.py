#!/usr/bin/env python3
"""Build the v7 candidate with a system-installed CJK font.

The v5/v6 candidates are retained as rollback points.  The headless renderer
uses a temporary HOME, so user-library fonts are not reliable; STSong is a
system font and is therefore used for the auditable render path.
"""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/rewrite_20260822_zotero_mineru_v5/01_全文新稿_v5.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_zotero_mineru_v7"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_Zotero-MinerU投稿候选稿_v7.docx"

spec = importlib.util.spec_from_file_location(
    "authority_builder", ROOT / "03_code/162_build_markdown_authority_docx.py"
)
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)
builder.SRC = SRC
builder.OUTDIR = OUTDIR
builder.OUT = OUT

base = builder.b
base.ZH_FONT = "STSong"
base.ZH_FALLBACK = "STSong"
base.set_run_font.__defaults__ = (12, False, False, base.BLACK, "STSong", base.EN_FONT)
base.set_east_asia_font.__defaults__ = ("STSong", base.EN_FONT, False)

if __name__ == "__main__":
    builder.build()
