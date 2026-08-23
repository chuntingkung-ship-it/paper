#!/usr/bin/env python3
"""Build the submission version using the verified CJK render font."""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_three_line_submission_v5"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_三线表投稿版_v5.docx"

spec = importlib.util.spec_from_file_location("authority_builder", ROOT / "03_code/162_build_markdown_authority_docx.py")
builder = importlib.util.module_from_spec(spec)
spec.loader.exec_module(builder)

# FandolSong is the font used by the project's passed LibreOffice CJK render
# probe; Songti SC leaves Chinese glyph boxes in the isolated render profile.
base = builder.b
base.ZH_FONT = "FandolSong"
base.ZH_FALLBACK = "FandolSong"
base.set_run_font.__defaults__ = (12, False, False, base.BLACK, "FandolSong", base.EN_FONT)
base.set_east_asia_font.__defaults__ = ("FandolSong", base.EN_FONT, False)
builder.OUTDIR = OUTDIR
builder.OUT = OUT

if __name__ == "__main__":
    builder.build()
