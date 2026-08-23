#!/usr/bin/env python3
"""Build v13 from the MinerU-expanded, authorial Chinese manuscript.

No estimation is performed here. The builder reuses the frozen result registry
and the audited three-line-table/OfficeMath implementation from v12.
"""
from pathlib import Path
import importlib.util
from PIL import Image

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/rewrite_20260823_glm_v13/01_全文修订稿_v13.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260823_final_v13"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_投稿修订稿v13.docx"

spec = importlib.util.spec_from_file_location("v12_builder", ROOT / "03_code/182_build_final_v11_docx.py")
mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(mod)
mod.SRC = SRC
mod.OUTDIR = OUTDIR
mod.OUT = OUT
mod.b.ZH_FONT = "Songti SC"
mod.b.ZH_FALLBACK = "Songti SC"
mod.b.set_run_font.__defaults__ = (12, False, False, mod.b.BLACK, "Songti SC", mod.b.EN_FONT)
mod.b.set_east_asia_font.__defaults__ = ("Songti SC", mod.b.EN_FONT, False)

# The Stata case figures contain an embedded note for stand-alone use.  In the
# manuscript the note is supplied once, below the figure, as a journal-style
# figure note.  Crop only that embedded note in the delivery copy; the frozen
# result package remains untouched.
FIGDIR = OUTDIR / "figures_clean"
FIGDIR.mkdir(parents=True, exist_ok=True)
for src_name, dst_name in [
    ("Figure_A_case_city_claim_ratio.png", "Figure_A_case_city_claim_ratio_clean.png"),
    ("Figure_B_case_share_change_by_assets.png", "Figure_B_case_share_change_by_assets_clean.png"),
]:
    src = mod.b.RESULTS / src_name
    with Image.open(src) as im:
        im.crop((0, 0, im.width, int(im.height * 0.90))).save(FIGDIR / dst_name)

def add_figure_clean(doc, filename, caption, note):
    p = doc.add_paragraph()
    p.alignment = mod.b.WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.space_before = mod.b.Pt(6)
    p.paragraph_format.space_after = mod.b.Pt(3)
    p.paragraph_format.first_line_indent = mod.b.Pt(0)
    p.add_run().add_picture(str(FIGDIR / filename), width=mod.b.Cm(15.0))
    mod.b.add_para(doc, caption, style="FigureCaption", indent=False)
    mod.b.add_para(doc, note, style="FigureNote", indent=False)

mod.b.add_figure = add_figure_clean
mod.FIGURES = {
    "FIGURE_A": ("Figure_A_case_city_claim_ratio_clean.png", "图 1 极端降雨与城市赔款率", "注：图示为描述性均值及95%置信区间，不是控制回归或因果效应。"),
    "FIGURE_B": ("Figure_B_case_share_change_by_assets_clean.png", "图 2 极端降雨与次年城市内保费份额变化", "注：图示为原始分组均值，不替代后文异质性回归。"),
}

if __name__ == "__main__":
    mod.build()
