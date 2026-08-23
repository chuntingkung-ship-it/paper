#!/usr/bin/env python3
"""Build v12 from the GLM v11 manuscript without rerunning regressions.

The frozen result package is unchanged.  This wrapper fixes the CJK font used
by the LibreOffice render path and writes a new, reversible delivery folder.
"""
from pathlib import Path
import importlib.util

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/rewrite_20260823_glm_v12/01_全文修订稿_v12.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260823_final_v12"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_投稿修订稿v12.docx"

spec = importlib.util.spec_from_file_location("v11_builder", ROOT / "03_code/182_build_final_v11_docx.py")
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)
mod.SRC = SRC
mod.OUTDIR = OUTDIR
mod.OUT = OUT

# The native render probe passed Songti SC; the previous Source Han Serif SC VF
# declaration was not available to the temporary headless LibreOffice profile.
mod.b.ZH_FONT = "Songti SC"
mod.b.ZH_FALLBACK = "Songti SC"
mod.b.set_run_font.__defaults__ = (12, False, False, mod.b.BLACK, "Songti SC", mod.b.EN_FONT)
mod.b.set_east_asia_font.__defaults__ = ("Songti SC", mod.b.EN_FONT, False)

if __name__ == "__main__":
    mod.build()
