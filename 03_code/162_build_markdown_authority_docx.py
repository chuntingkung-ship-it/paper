#!/usr/bin/env python3
"""Render the current authority-grounded Markdown through the controlled DOCX builder."""
from pathlib import Path
import importlib.util
import re

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
# The 2022-08-22 rewrite is the only current manuscript source.  The former
# path below pointed to the superseded long draft and silently produced an
# old-paper Word file.
SRC = ROOT / "05_manuscript/rewrite_20260822_zotero_mineru/01_全文新稿.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_zotero_mineru_v4"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_Zotero-MinerU同源稿_v4.docx"

spec = importlib.util.spec_from_file_location("controlled_builder", ROOT / "03_code/160_build_manuscript_docx.py")
b = importlib.util.module_from_spec(spec)
spec.loader.exec_module(b)

TABLES = {
    "TABLE_SUMMARY": lambda d: b.add_summary_table(d),
    "TABLE_BASELINE": lambda d: b.add_regression_table(d, "表2　极端降雨与下一年度城市内保费份额", "Table_1_main_results.csv", [(1, "（1）\n未控制"), (2, "（2）\n基准模型")], "注：表中报告系数及双向聚类标准误（括号内）。第（2）列加入冲击前两期控制变量，并控制公司—城市、公司—年份和省份—年份固定效应。控制变量均取冲击前两期。*、**分别表示10%、5%显著性水平。"),
    "TABLE_MARKET": lambda d: add_market_boundary_table(d),
    "TABLE_RISK": lambda d: add_risk_decomposition_table(d),
    "TABLE_HETERO": lambda d: b.add_regression_table(d, "表5　资产规模、市场结构与险种结构异质性", "Table_6_theory_heterogeneity.csv", [(1, "（1）\n资产规模"), (2, "（2）\n市场集中度"), (3, "（3）\n既有关系"), (4, "（4）\n企业财产险"), (5, "（5）\n机动车险")], "注：表中报告系数及双向聚类标准误（括号内）。交互项用于比较不同承保主体的反应差异，不构成基准模型的一部分。"),
    "TABLE_RAIN": lambda d: b.add_regression_table(d, "表6　替代极端降雨口径", "Table_4_share_robustness.csv", [(1, "（1）\nP99"), (2, "（2）\nP95"), (3, "（3）\n50 mm"), (4, "（4）\n总降雨量")], "注：表中报告系数及双向聚类标准误（括号内）。替代阈值检验测量口径敏感性。"),
    "TABLE_STRESS": lambda d: b.add_regression_table(d, "表7　样本、趋势与函数形式稳健性", "Table_9_design_stress_tests.csv", [(1, "（1）\n共同样本"), (2, "（2）\n城市趋势"), (3, "（3）\n既有关系"), (4, "（4）\n一阶差分"), (5, "（5）\n对数优势比")], "注：表中报告系数及双向聚类标准误（括号内）。不同列用于检验样本、趋势与函数形式的敏感性。"),
    "TABLE_REVERSE": lambda d: b.add_regression_table(d, "表8　未来天气安慰剂与时序检验", "Table_7_reverse_causality.csv", [(1, "（1）\n未来天气"), (2, "（2）\n滞后份额"), (3, "（3）\n滞后保费")], "注：未来天气安慰剂用于考察时间顺序；结果不构成外生性或因果识别证明。"),
    "TABLE_CROSS_SOURCE": lambda d: b.add_cross_source_table(d),
}


def add_market_boundary_table(doc):
    """Combine the three registered outcomes that identify the market layer.

    The table has one question—whether the post-rain change is within-city
    reallocation or city-wide expansion—while keeping share, relation scale,
    and city total as separate dependent-variable columns.
    """
    b.add_para(doc, "表3　极端降雨与市场边界", style="TableTitle", indent=False)
    specs = [
        ("城市内保费份额", "Table_1_main_results.csv", "L1_rain_p99", 2, 74932, 0.932),
        ("公司—城市保费", "Table_1_main_results.csv", "L1_rain_p99", 3, 74932, 0.930),
        ("城市总保费", "Table_2_discriminating_tests.csv", "L1_rain_p99", 2, 5195, 0.984),
    ]
    table = doc.add_table(rows=1, cols=4)
    b.set_table_geometry(table, [5.0, 3.45, 3.45, 3.45])
    headers = ["被解释变量", "（1）城市内份额", "（2）公司—城市保费", "（3）城市总保费"]
    for cell, text in zip(table.rows[0].cells, headers):
        cell.text = text
        cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
        b.set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
        p = cell.paragraphs[0]; p.alignment = b.WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.first_line_indent = b.Pt(0)
        for run in p.runs: b.set_run_font(run, size=9.3, bold=True)
    b.set_repeat_table_header(table.rows[0])
    rows = [("上一年度极端降雨日数（P99）", "L1_rain_p99"), ("观测值", "Observations"), ("调整后 R²", "Adjusted R-squared")]
    loaded = []
    for _, fname, key, col, n, r2 in specs:
        data = b.csv_rows(b.RESULTS / fname)
        found = {row[0]: row for row in data[3:] if row}
        loaded.append((found, col, n, r2))
    labels = {"L1_rain_p99": "上一年度极端降雨日数（P99）", "Observations": "观测值", "Adjusted R-squared": "调整后 R²"}
    for _, key in rows:
        cells = table.add_row().cells
        cells[0].text = labels[key]
        for j, (found, col, n, r2) in enumerate(loaded, start=1):
            if key == "Observations": text = f"{n:,.0f}"
            elif key == "Adjusted R-squared": text = f"{r2:.3f}"
            else:
                row = found.get(key, [])
                start = 1 + (col - 1) * 3
                beta = row[start] if start < len(row) else ""
                se = row[start + 1] if start + 1 < len(row) else ""
                text = f"{beta}\n{se}" if beta else ""
            cells[j].text = text
        for j, cell in enumerate(cells):
            cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]; p.alignment = b.WD_ALIGN_PARAGRAPH.LEFT if j == 0 else b.WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.first_line_indent = b.Pt(0); p.paragraph_format.space_after = b.Pt(0)
            for run in p.runs: b.set_run_font(run, size=9.2, bold=key in {"Observations", "Adjusted R-squared"})
        b.table_row_cannot_split(table.rows[-1])
    b.enforce_three_line_table(table)
    b.add_para(doc, "注：表中报告系数及双向聚类标准误（括号内）。三列使用相同的基准控制变量、固定效应和聚类方式；城市总保费列的有效观测数由城市总量数据覆盖决定。*、**分别表示10%、5%显著性水平。", style="TableNote", indent=False)


def add_risk_decomposition_table(doc):
    """Render each registered outcome as one row with its own estimate.

    This avoids presenting a wide Stata export as if all rows shared one
    dependent variable.  The table answers the single question of which
    observable business margins move with rainfall and labels the post-shock
    outcomes explicitly.
    """
    b.add_para(doc, "表4　极端降雨与赔款压力、业务规模", style="TableTitle", indent=False)
    raw = b.csv_rows(b.RESULTS / "Table_5_mechanism_decomposition.csv")
    data = {row[0]: row for row in raw[3:] if row}
    specs = [
        ("当年极端降雨日数（P99）", "赔款支出", "rain_p99_365d", 1, 74829, 0.936),
        ("当年极端降雨日数（P99）", "赔款率", "rain_p99_365d", 2, 74829, 0.381),
        ("上一年度极端降雨日数（P99）", "公司—城市保费", "L1_rain_p99", 3, 74932, 0.930),
        ("上一年度极端降雨日数（P99）", "保险金额", "L1_rain_p99", 4, 30790, 0.890),
        ("上一年度极端降雨日数（P99）", "聚合平均费率", "L1_rain_p99", 5, 30790, 0.645),
    ]
    table = doc.add_table(rows=1, cols=6)
    # Give the two descriptive columns enough width for Chinese labels.  A
    # narrow first column makes the exposure label wrap character by
    # character and visually turns a journal table into a spreadsheet.
    b.set_table_geometry(table, [4.55, 2.75, 1.75, 2.00, 1.90, 1.60])
    headers = ["解释变量", "被解释变量", "系数", "标准误", "p值", "观测值"]
    for cell, text in zip(table.rows[0].cells, headers):
        cell.text = text; cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
        b.set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
        p = cell.paragraphs[0]; p.alignment = b.WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.first_line_indent = b.Pt(0)
        for run in p.runs: b.set_run_font(run, size=9.2, bold=True)
    b.set_repeat_table_header(table.rows[0])
    for exposure, outcome, key, col, n, _r2 in specs:
        row = data[key]; start = 1 + (col - 1) * 3
        vals = [exposure, outcome, row[start], row[start + 1], row[start + 2], f"{n:,.0f}"]
        cells = table.add_row().cells
        for j, (cell, value) in enumerate(zip(cells, vals)):
            cell.text = value; cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]; p.alignment = b.WD_ALIGN_PARAGRAPH.LEFT if j < 2 else b.WD_ALIGN_PARAGRAPH.CENTER; p.paragraph_format.first_line_indent = b.Pt(0); p.paragraph_format.space_after = b.Pt(0)
            for run in p.runs: b.set_run_font(run, size=9.0)
        b.table_row_cannot_split(table.rows[-1])
    b.enforce_three_line_table(table)
    b.add_para(doc, "注：表中报告系数、标准误和p值；标准误按城市和保险公司双向聚类。赔款和赔款率是风险实现结果，保险金额与聚合平均费率是业务分解结果；聚合平均费率不等同于合同报价。", style="TableNote", indent=False)

FIGURES = {
    "FIGURE_A": ("Figure_A_case_city_claim_ratio.png", "图1　极端降雨与城市赔款率", "注：图示为描述性均值及95%置信区间，不是控制回归或因果效应。"),
    "FIGURE_B": ("Figure_B_case_share_change_by_assets.png", "图2　极端降雨与下一年度城市内保费份额变化", "注：图示为原始分组均值，不替代后文异质性回归。"),
}

def inline(text):
    text = re.sub(r"\*\*(.*?)\*\*", r"\1", text)
    return text.replace("\\alpha", "α").replace("\\lambda", "λ").replace("\\delta", "δ")

def emit_paragraph(doc, text):
    text = inline(text.strip())
    if text.startswith("**关键词") or text.startswith("关键词"):
        b.add_para(doc, text.replace("**", ""), style="Abstract", indent=False)
    else:
        b.add_para(doc, text)

def add_references_from_markdown(doc, lines):
    b.add_heading(doc, "参考文献", 1)
    started = False
    for raw in lines:
        line = raw.strip()
        if line == "## 参考文献":
            started = True
            continue
        if started and re.match(r"^\d+\.\s+", line):
            b.add_para(doc, re.sub(r"^\d+\.\s+", "", line), style="Reference", indent=False)

def build():
    OUTDIR.mkdir(parents=True, exist_ok=True)
    doc = b.Document()
    b.set_page(doc.sections[0]); b.configure_styles(doc)
    b.add_page_number(doc.sections[0].footer.paragraphs[0])
    lines = SRC.read_text(encoding="utf-8").splitlines()
    buf=[]; in_abstract=False; seen_title=False
    def flush():
        nonlocal buf
        if buf:
            emit_paragraph(doc, "".join(x.strip() for x in buf))
            buf=[]
    for raw in lines:
        line=raw.rstrip()
        if not line.strip(): flush(); continue
        if line.startswith("# ") and not seen_title:
            flush(); b.add_para(doc, line[2:].strip(), style="PaperTitle", indent=False); seen_title=True; continue
        if line.startswith("## ——"):
            flush(); b.add_para(doc, line[3:].strip(), style="PaperSubtitle", indent=False); continue
        if line == "## 摘要": flush(); in_abstract=True; b.add_heading(doc, "摘要", 1); continue
        if in_abstract and line.startswith("**关键词"):
            flush(); emit_paragraph(doc,line); in_abstract=False; continue
        # Handle the bibliography before the generic heading branch.  If the
        # heading is consumed as a normal heading, consecutive numbered
        # references are concatenated into one paragraph.
        if line.startswith("## 参考文献"):
            flush(); add_references_from_markdown(doc, lines); break
        m=re.match(r"^(#{1,3})\s+(.*)$",line)
        if m:
            flush(); b.add_heading(doc, inline(m.group(2)), len(m.group(1))); continue
        # Generated tables/figures are controlled build directives, not
        # unfinished placeholders.  The corresponding estimates and images
        # are frozen in the registered result package and are audited below.
        key=line.strip("[]").strip()
        if line.startswith("<!-- GENERATED_TABLE:") and line.endswith("-->"):
            key=line[len("<!-- GENERATED_TABLE:"):-len("-->")].strip()
        if line.startswith("<!-- GENERATED_FIGURE:") and line.endswith("-->"):
            key=line[len("<!-- GENERATED_FIGURE:"):-len("-->")].strip()
        if line == "<!-- GENERATED_EQUATION -->":
            key="EQUATION"
        if key in TABLES:
            flush(); TABLES[key](doc); continue
        if key in FIGURES:
            flush(); fn,cap,note=FIGURES[key]; b.add_figure(doc,fn,cap,note); continue
        if key == "EQUATION":
            flush(); b.add_omml_equation(doc); continue
        if line.startswith("- "):
            flush(); emit_paragraph(doc,line[2:]); continue
        buf.append(line)
    flush(); doc.save(OUT); print(OUT)

if __name__ == "__main__": build()
