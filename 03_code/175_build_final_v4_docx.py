#!/usr/bin/env python3
"""Build the final submission DOCX from 09_manuscript_final_v4_20260822.md.

Fixes relative to 162_build_markdown_authority_docx.py, whose column mappings
produced mislabeled tables in the 20260822 v5-v7 deliverables:

- Table 6 now maps Table_4_share_robustness columns (2,3,4) as P99/P95/50mm and
  takes the total-rainfall column from Table_9_design_stress_tests column 5,
  instead of mislabeling the no-control P99 column as P99/P95/50mm/total.
- Table 7 maps Table_9 columns (1,2,3,4,6); column 5 is total rainfall and was
  previously mislabeled as the log-odds specification.
- Table 8 column labels match Table_7_reverse_causality: (1) current rain on
  lagged share, (2) current rain on lagged premium, (3) future-rain placebo.
- Stars are recomputed from the frozen p-values with one convention
  (*** p<0.01, ** p<0.05, * p<0.10) instead of passing through the mixed
  esttab stars embedded in some CSVs; table notes state the convention.
- Inline $...$ math in the manuscript renders as italic base plus real
  subscript runs, not literal "(S_{ic,t+1})" text.
- The display equation includes the Z controls and primes on the coefficient
  vectors, matching the text below it.
"""
from pathlib import Path
import importlib.util
import re

ROOT = Path("/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配")
SRC = ROOT / "05_manuscript/09_manuscript_final_v4_20260822.md"
OUTDIR = ROOT / "05_manuscript/deliverables_20260822_final_v4"
OUT = OUTDIR / "雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_投稿终稿v4.docx"

spec = importlib.util.spec_from_file_location("controlled_builder", ROOT / "03_code/160_build_manuscript_docx.py")
b = importlib.util.module_from_spec(spec)
spec.loader.exec_module(b)

STAR_NOTE = "*、** 和 *** 分别表示在 10%、5% 和 1% 的水平下显著。"

GREEK = {
    "alpha": "α", "beta": "β", "gamma": "γ", "delta": "δ", "phi": "φ",
    "lambda": "λ", "varepsilon": "ε", "epsilon": "ε", "Gamma": "Γ", "Delta": "Δ",
}


def fmt_coef(raw):
    """Format a frozen coefficient string: strip esttab stars, keep 6 decimals.

    Standard-error cells in the Stata exports already carry parentheses, so
    keep them verbatim instead of wrapping again (the earlier double-paren
    cells in the v5-v7 deliverables came from re-wrapping).
    """
    if raw is None:
        return ""
    text = str(raw).strip().replace('="', '').replace('"', "")
    text = re.sub(r"\*+$", "", text).strip()
    if text in ("", "."):
        return ""
    if text.startswith("(") and text.endswith(")"):
        return text  # already parenthesized standard error
    try:
        return f"{float(text):.6f}"
    except ValueError:
        return text


def fmt_p(raw):
    text = str(raw).strip().replace('="', '').replace('"', "")
    try:
        return float(text)
    except ValueError:
        return None


def stars(pval):
    if pval is None:
        return ""
    if pval < 0.01:
        return "***"
    if pval < 0.05:
        return "**"
    if pval < 0.10:
        return "*"
    return ""


def load_table(csv_name):
    rows = b.csv_rows(b.RESULTS / csv_name)
    data = {}
    for row in rows[3:]:
        if row and row[0]:
            data[row[0]] = row
    return data


def cell_bse(data, key, col):
    """Return (beta_with_stars, se_string) for a 1-based model column."""
    row = data.get(key)
    if row is None:
        return "", ""
    start = 1 + (col - 1) * 3
    if start + 2 >= len(row) + 1:
        return "", ""
    beta_raw = row[start] if start < len(row) else ""
    se_raw = row[start + 1] if start + 1 < len(row) else ""
    p_raw = row[start + 2] if start + 2 < len(row) else ""
    beta = fmt_coef(beta_raw)
    if not beta:
        return "", ""
    se = fmt_coef(se_raw)
    se_text = se if se.startswith("(") else (f"({se})" if se else "")
    return f"{beta}{stars(fmt_p(p_raw))}", se_text


def cell_stat(data, key, col, kind):
    row = data.get(key)
    if row is None:
        return ""
    start = 1 + (col - 1) * 3
    raw = row[start] if start < len(row) else ""
    try:
        number = float(str(raw).replace(",", "").replace('="', "").replace('"', ""))
    except ValueError:
        return ""
    if kind == "N":
        return f"{number:,.0f}"
    return f"{number:.3f}"


def add_matrix_table(doc, title, columns, rows_spec, note, first_col_header="变量", widths=None):
    """Generic regression table: one column per model, one row per coefficient.

    columns: list of (label, csv_name, col_index)
    rows_spec: list of (row_label, key, kind) where kind in {"coef", "N", "R2"}
    """
    b.add_para(doc, b.clean_cell_text(title), style="TableTitle", indent=False)
    caches = {}
    for _, csv_name, _c in columns:
        if csv_name not in caches:
            caches[csv_name] = load_table(csv_name)
    table = doc.add_table(rows=1, cols=1 + len(columns))
    if widths is None:
        widths = [3.9] + [2.3] * len(columns)
    b.set_table_geometry(table, widths)
    hdr = table.rows[0].cells
    hdr[0].text = first_col_header
    for idx, (label, _csv, _col) in enumerate(columns, start=1):
        hdr[idx].text = label
    for cell in hdr:
        cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
        b.set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
        p = cell.paragraphs[0]
        p.alignment = b.WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = b.Pt(0)
        for run in p.runs:
            b.set_run_font(run, size=9.5, bold=True)
    b.set_repeat_table_header(table.rows[0])
    b.table_row_cannot_split(table.rows[0])

    for label, key, kind in rows_spec:
        cells = table.add_row().cells
        cells[0].text = label
        for j, (_label, csv_name, col) in enumerate(columns, start=1):
            data = caches[csv_name]
            if kind == "coef":
                beta, se = cell_bse(data, key, col)
                text = f"{beta}\n{se}" if beta else ""
            elif kind == "N":
                text = cell_stat(data, key, col, "N")
            elif kind == "flag":
                text = key  # flag 行直接用 label 值填充
            else:
                text = cell_stat(data, key, col, "R2")
            cells[j].text = text
        bold = kind in {"N", "R2"}
        for j, cell in enumerate(cells):
            cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]
            p.alignment = b.WD_ALIGN_PARAGRAPH.LEFT if j == 0 else b.WD_ALIGN_PARAGRAPH.CENTER
            p.paragraph_format.first_line_indent = b.Pt(0)
            p.paragraph_format.space_after = b.Pt(0)
            for run in p.runs:
                b.set_run_font(run, size=9.2, bold=bold)
        b.table_row_cannot_split(table.rows[-1])
    b.enforce_three_line_table(table)
    b.add_para(doc, b.clean_cell_text(note), style="TableNote", indent=False)


CLUSTER_NOTE = "表中报告回归系数，括号内为城市和保险公司层面双向聚类稳健标准误。"


def add_table_baseline(doc):
    add_matrix_table(
        doc,
        "表 2 极端降雨与下一年度城市内保费份额",
        [("(1)\n无控制变量", "Table_1_main_results.csv", 1),
         ("(2)\n基准模型", "Table_1_main_results.csv", 2)],
        [("上一年度极端降雨日数（P99）", "L1_rain_p99", "coef"),
         ("控制变量", "否", "flag"),
         ("控制变量", "是", "flag"),
         ("固定效应", "是", "flag"),
         ("固定效应", "是", "flag"),
         ("N", "Observations", "N"),
         ("调整后R²", "Adjusted R-squared", "R2")],
        "注：" + CLUSTER_NOTE + "两列均控制公司—城市、公司—年份和省份—年份固定效应；第（2）列进一步加入冲击前两期的公司—城市关系、城市市场结构、历史天气和险种结构控制变量。" + STAR_NOTE,
        widths=[5.2, 4.8, 4.8],
    )


def add_table_market(doc):
    add_matrix_table(
        doc,
        "表 3 极端降雨与城市市场边界",
        [("(1)\n城市内保费份额", "Table_1_main_results.csv", 2),
         ("(2)\n公司—城市保费", "Table_1_main_results.csv", 3),
         ("(3)\n城市总保费", "Table_2_discriminating_tests.csv", 2)],
        [("上一年度极端降雨日数（P99）", "L1_rain_p99", "coef"),
         ("控制变量", "是", "flag"),
         ("控制变量", "是", "flag"),
         ("控制变量", "是", "flag"),
         ("固定效应", "是", "flag"),
         ("固定效应", "是", "flag"),
         ("固定效应", "是", "flag"),
         ("N", "Observations", "N"),
         ("调整后R²", "Adjusted R-squared", "R2")],
        "注：" + CLUSTER_NOTE + "第（1）（2）列在公司—城市—年份层面估计，控制公司—城市、公司—年份和省份—年份固定效应；第（3）列在城市—年份层面估计，控制城市和省份—年份固定效应，标准误在城市层面聚类。" + STAR_NOTE,
        widths=[4.6, 3.6, 3.6, 3.6],
    )


def add_table_risk(doc):
    """Row-per-outcome table for risk realization and business decomposition."""
    b.add_para(doc, "表 4 极端降雨与赔款压力、业务数量与组合平均费率", style="TableTitle", indent=False)
    data = load_table("Table_5_mechanism_decomposition.csv")
    specs = [
        ("当年极端降雨日数（P99）", "赔款支出", "rain_p99_365d", 1, "74,829"),
        ("当年极端降雨日数（P99）", "赔款率", "rain_p99_365d", 2, "74,829"),
        ("上一年度极端降雨日数（P99）", "公司—城市保费", "L1_rain_p99", 3, "74,932"),
        ("上一年度极端降雨日数（P99）", "保险金额", "L1_rain_p99", 4, "30,790"),
        ("上一年度极端降雨日数（P99）", "组合平均费率", "L1_rain_p99", 5, "30,790"),
    ]
    table = doc.add_table(rows=1, cols=6)
    b.set_table_geometry(table, [4.55, 2.75, 2.05, 2.05, 1.75, 1.55])
    headers = ["解释变量", "被解释变量", "系数", "标准误", "p值", "N"]
    for cell, text in zip(table.rows[0].cells, headers):
        cell.text = text
        cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
        b.set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
        p = cell.paragraphs[0]
        p.alignment = b.WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = b.Pt(0)
        for run in p.runs:
            b.set_run_font(run, size=9.2, bold=True)
    b.set_repeat_table_header(table.rows[0])
    for exposure, outcome, key, col, n in specs:
        beta, se = cell_bse(data, key, col)
        row = data.get(key, [])
        start = 1 + (col - 1) * 3
        p_raw = row[start + 2] if start + 2 < len(row) else ""
        pval = fmt_p(p_raw)
        p_text = f"{pval:.4f}" if pval is not None else ""
        vals = [exposure, outcome, beta, se, p_text, n]
        cells = table.add_row().cells
        for j, (cell, value) in enumerate(zip(cells, vals)):
            cell.text = value
            cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]
            p.alignment = b.WD_ALIGN_PARAGRAPH.LEFT if j < 2 else b.WD_ALIGN_PARAGRAPH.CENTER
            p.paragraph_format.first_line_indent = b.Pt(0)
            p.paragraph_format.space_after = b.Pt(0)
            for run in p.runs:
                b.set_run_font(run, size=9.0)
        b.table_row_cannot_split(table.rows[-1])
    b.enforce_three_line_table(table)
    b.add_para(
        doc,
        "注：表中报告系数、标准误和p值，标准误按城市和保险公司层面双向聚类。"
        "赔款支出与赔款率为风险实现结果；公司—城市保费为关系规模结果；保险金额与组合平均费率来自相应信息可得的2019—2024年补充样本。"
        "组合平均费率是业务量加权平均的度量，不等同于合同报价。" + STAR_NOTE,
        style="TableNote", indent=False,
    )


def add_table_hetero(doc):
    add_matrix_table(
        doc,
        "表 5 资产规模、市场结构与险种结构异质性",
        [("(1)\n资产规模", "Table_6_theory_heterogeneity.csv", 1),
         ("(2)\n市场集中度", "Table_6_theory_heterogeneity.csv", 2),
         ("(3)\n既有关系强度", "Table_6_theory_heterogeneity.csv", 3),
         ("(4)\n企业财产险占比", "Table_6_theory_heterogeneity.csv", 4),
         ("(5)\n机动车险占比", "Table_6_theory_heterogeneity.csv", 5)],
        [("上一年度极端降雨日数（P99）", "L1_rain_p99", "coef"),
         ("高资产缓冲×上一年度极端降雨", "1.high_assets#c.L1_rain_p99", "coef"),
         ("高市场集中度×上一年度极端降雨", "1.high_hhi#c.L1_rain_p99", "coef"),
         ("既有关系强×上一年度极端降雨", "1.strong_relation#c.L1_rain_p99", "coef"),
         ("高企业财产险占比×上一年度极端降雨", "1.high_property_mix#c.L1_rain_p99", "coef"),
         ("高机动车险占比×上一年度极端降雨", "1.high_motor_mix#c.L1_rain_p99", "coef"),
         ("N", "Observations", "N"),
         ("调整后R²", "Adjusted R-squared", "R2")],
        "注：" + CLUSTER_NOTE + "交互项模型中，主效应为对应特征低于样本中位数组的斜率；分组变量均按冲击前两期取值。资产规模列限于事前资产信息可得的关系样本。交互项用于比较不同承保主体的反应差异，不构成基准模型的一部分。" + STAR_NOTE,
    )


def add_table_rain(doc):
    add_matrix_table(
        doc,
        "表 6 替代极端降雨口径",
        [("(1)\nP99", "Table_4_share_robustness.csv", 2),
         ("(2)\nP95", "Table_4_share_robustness.csv", 3),
         ("(3)\n50 mm", "Table_4_share_robustness.csv", 4),
         ("(4)\n总降雨量", "Table_9_design_stress_tests.csv", 5)],
        [("上一年度极端降雨日数（P99）", "L1_rain_p99", "coef"),
         ("上一年度极端降雨日数（P95）", "L1_rain_p95", "coef"),
         ("上一年度强降雨日数（50 mm）", "L1_rain_gt50", "coef"),
         ("上一年度总降雨量", "L1_rain_total", "coef"),
         ("N", "Observations", "N"),
         ("调整后R²", "Adjusted R-squared", "R2")],
        "注：" + CLUSTER_NOTE + "各列在基准设定下替换核心暴露变量：第（1）列为P99基准，第（2）（3）列分别替换为P95和日降雨量超过50毫米的日数，第（4）列替换为年度总降雨量。总降雨量包含中等降雨与极端事件，经济含义与极端口径不同。" + STAR_NOTE,
    )


def add_table_stress(doc):
    add_matrix_table(
        doc,
        "表 7 样本、趋势与函数形式稳健性",
        [("(1)\n基准", "Table_9_design_stress_tests.csv", 1),
         ("(2)\n城市趋势", "Table_9_design_stress_tests.csv", 2),
         ("(3)\n既有关系", "Table_9_design_stress_tests.csv", 3),
         ("(4)\n一阶差分", "Table_9_design_stress_tests.csv", 4),
         ("(5)\n对数优势比", "Table_9_design_stress_tests.csv", 6)],
        [("上一年度极端降雨日数（P99）", "L1_rain_p99", "coef"),
         ("N", "Observations", "N"),
         ("调整后R²", "Adjusted R-squared", "R2")],
        "注：" + CLUSTER_NOTE + "第（1）列为基准共同样本；第（2）列加入城市线性趋势；第（3）列限制到灾前存在正保费记录的既有关系；第（4）列采用一阶差分；第（5）列以对数优势比为被解释变量。" + STAR_NOTE,
    )


def add_table_reverse(doc):
    add_matrix_table(
        doc,
        "表 8 未来天气安慰剂与反向预测",
        [("(1)\n当期降雨", "Table_7_reverse_causality.csv", 1),
         ("(2)\n当期降雨", "Table_7_reverse_causality.csv", 2),
         ("(3)\n当期份额", "Table_7_reverse_causality.csv", 3)],
        [("滞后一期城市内份额", "L1_ln_city_share", "coef"),
         ("上一年度极端降雨日数（P99）", "L1_rain_p99", "coef"),
         ("滞后一期公司—城市保费", "L1_ln_premium", "coef"),
         ("下一年度极端降雨日数（P99）", "F1_rain_p99", "coef"),
         ("N", "Observations", "N"),
         ("调整后R²", "Adjusted R-squared", "R2")],
        "注：" + CLUSTER_NOTE + "第（1）（2）列的被解释变量为当期极端降雨日数，分别以滞后一期城市内份额和滞后一期公司—城市保费为解释变量，并同时纳入滞后一期极端降雨日数以控制降雨自身的序列相关（系数约为−0.046，在1%水平显著）。第（3）列的被解释变量为当期城市内份额，纳入下一年度极端降雨日数作安慰剂检验。结果用于考察时间顺序，不构成外生性或因果识别证明。" + STAR_NOTE,
        widths=[4.3, 3.6, 3.6, 3.6],
    )


def add_table_cross_source(doc):
    b.add_para(doc, "表 9 跨来源降雨测量的测量误差校正", style="TableTitle", indent=False)
    rows = b.csv_rows(b.RESULTS / "Table_8_cross_source_iv.csv")
    labels = {"OLS_common": "共同样本OLS", "IV_NASA_P99": "NASA P99测量校正", "IV_NASA_P95": "NASA P95测量校正"}
    table = doc.add_table(rows=1, cols=5)
    b.set_table_geometry(table, [4.7, 2.3, 2.3, 2.2, 2.2])
    for cell, text in zip(table.rows[0].cells, ["设定", "系数", "标准误", "p值", "观测值"]):
        cell.text = text
        cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
        b.set_cell_border(cell, top={"sz": 10}, bottom={"sz": 6})
        p = cell.paragraphs[0]
        p.alignment = b.WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = b.Pt(0)
        for run in p.runs:
            b.set_run_font(run, size=9.5, bold=True)
    b.set_repeat_table_header(table.rows[0])
    for row in rows[1:]:
        if not row or not row[0].strip():
            continue
        name = row[0].strip().replace('="', '').replace('"', "")
        beta = fmt_coef(row[1])
        se = fmt_coef(row[2])
        pval = fmt_p(row[3])
        n = row[4].strip().replace('="', '').replace('"', "")
        try:
            n = f"{float(n):,.0f}"
        except ValueError:
            pass
        vals = [labels.get(name, name),
                f"{beta}{stars(pval)}",
                f"({se})",
                f"{pval:.4f}" if pval is not None else "",
                n]
        cells = table.add_row().cells
        for i, (cell, value) in enumerate(zip(cells, vals)):
            cell.text = value
            cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]
            p.alignment = b.WD_ALIGN_PARAGRAPH.LEFT if i == 0 else b.WD_ALIGN_PARAGRAPH.CENTER
            p.paragraph_format.first_line_indent = b.Pt(0)
            p.paragraph_format.space_after = b.Pt(0)
            for run in p.runs:
                b.set_run_font(run, size=9.3)
        b.table_row_cannot_split(table.rows[-1])
    b.enforce_three_line_table(table)
    b.add_para(
        doc,
        "注：NASA/MERRA-2与ERA5-Land刻画同一物理降雨过程；跨来源估计用于测量敏感性分析，不将NASA指标视为与降雨无关的外部工具变量。" + STAR_NOTE,
        style="TableNote", indent=False,
    )


def add_summary_table(doc):
    """Descriptive statistics with the frozen Table_0 values, min–max in one column."""
    b.add_para(doc, "表 1 主要变量描述性统计", style="TableTitle", indent=False)
    rows = b.csv_rows(b.RESULTS / "Table_0_summary_statistics.csv")
    table = doc.add_table(rows=1, cols=6)
    b.set_table_geometry(table, [4.9, 2.0, 2.0, 2.0, 2.0, 2.0])
    headers = ["变量", "观测值", "均值", "标准差", "中位数", "最小值—最大值"]
    for c, h in zip(table.rows[0].cells, headers):
        c.text = h
        c.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
        b.set_cell_border(c, top={"sz": 10}, bottom={"sz": 6})
        p = c.paragraphs[0]
        p.alignment = b.WD_ALIGN_PARAGRAPH.CENTER
        p.paragraph_format.first_line_indent = b.Pt(0)
        for run in p.runs:
            b.set_run_font(run, size=9.5, bold=True)
    b.set_repeat_table_header(table.rows[0])
    labels = {
        "ln_city_share": "城市内保费份额（对数）",
        "ln_premium": "公司—城市保费（对数）",
        "ln_city_premium": "城市总保费（对数）",
        "L1_rain_p99": "上一年度极端降雨日数（P99）",
        "rain_p99_365d": "当年极端降雨日数（P99）",
        "asinh_claims": "赔款支出（反双曲正弦）",
        "city_hhi": "城市保险市场集中度（HHI）",
        "city_n_insurer": "城市保险公司数量",
    }
    for r in rows[1:]:
        if not r or not r[0] or r[0] not in labels:
            continue
        cells = table.add_row().cells
        vals = [labels[r[0]], f"{float(r[1]):,.0f}", f"{float(r[2]):.3f}", f"{float(r[3]):.3f}",
                f"{float(r[5]):.3f}", f"{float(r[7]):.3f}—{float(r[8]):.3f}"]
        for i, (cell, value) in enumerate(zip(cells, vals)):
            cell.text = value
            cell.vertical_alignment = b.WD_ALIGN_VERTICAL.CENTER
            p = cell.paragraphs[0]
            p.alignment = b.WD_ALIGN_PARAGRAPH.LEFT if i == 0 else b.WD_ALIGN_PARAGRAPH.CENTER
            p.paragraph_format.first_line_indent = b.Pt(0)
            p.paragraph_format.space_after = b.Pt(0)
            for run in p.runs:
                b.set_run_font(run, size=9.2)
        b.table_row_cannot_split(table.rows[-1])
    b.enforce_three_line_table(table)
    b.add_para(
        doc,
        "注：样本为2005—2024年保险公司—城市—年份记录；极端降雨为城市P99阈值以上的年度降雨日数。基准回归要求滞后一期天气暴露与冲击前两期控制变量完整，进入回归的观测为74,932个。",
        style="TableNote", indent=False,
    )


TABLES = {
    "TABLE_SUMMARY": add_summary_table,
    "TABLE_BASELINE": add_table_baseline,
    "TABLE_MARKET": add_table_market,
    "TABLE_RISK": add_table_risk,
    "TABLE_HETERO": add_table_hetero,
    "TABLE_RAIN": add_table_rain,
    "TABLE_STRESS": add_table_stress,
    "TABLE_REVERSE": add_table_reverse,
    "TABLE_CROSS_SOURCE": add_table_cross_source,
}

FIGURES = {
    "FIGURE_A": ("Figure_A_case_city_claim_ratio.png", "图 1 极端降雨与城市赔款率", "注：图示为描述性均值及95%置信区间，不是控制回归或因果效应。"),
    "FIGURE_B": ("Figure_B_case_share_change_by_assets.png", "图 2 极端降雨与下一年度城市内保费份额变化", "注：图示为原始分组均值，不替代后文异质性回归。"),
}

MATH_TOKEN = re.compile(r"([A-Za-z\u0391-\u03c9]+|\\[A-Za-z]+)(_\{[^}]*\}|\^\{[^}]*\})?")


def add_math_runs(paragraph, expr, size=12):
    """Render a $...$ inline math span as italic base + true subscript runs."""
    pos = 0
    n = len(expr)
    while pos < n:
        m = MATH_TOKEN.match(expr, pos)
        if m:
            base = m.group(1)
            if base.startswith("\\"):
                base = GREEK.get(base[1:], base[1:])
            run = paragraph.add_run(base)
            b.set_run_font(run, size=size, italic=True)
            if m.group(2):
                emit_subscript(paragraph, m.group(2)[2:-1], size)
            pos = m.end()
        else:
            nxt = pos + 1
            while nxt < n and not (expr[nxt].isalpha() or expr[nxt] == "\\"):
                nxt += 1
            run = paragraph.add_run(expr[pos:nxt])
            b.set_run_font(run, size=size)
            pos = nxt


def emit_subscript(paragraph, text, size):
    """Subscript runs: alphanumeric pieces italic, separators upright."""
    for piece in re.split(r"([A-Za-z0-9]+)", text):
        if not piece:
            continue
        run = paragraph.add_run(piece)
        b.set_run_font(run, size=size, italic=piece[0].isalnum())
        run.font.subscript = True


def emit_math_paragraph(doc, text):
    """Emit a paragraph that may contain $...$ inline math spans."""
    p = doc.add_paragraph()
    p.paragraph_format.first_line_indent = b.Pt(24)
    p.paragraph_format.line_spacing = 1.5
    p.alignment = b.WD_ALIGN_PARAGRAPH.JUSTIFY
    for segment in re.split(r"(\$[^$]*\$)", text):
        if segment.startswith("$") and segment.endswith("$") and len(segment) > 2:
            add_math_runs(p, segment[1:-1])
        elif segment:
            run = p.add_run(segment)
            b.set_run_font(run, size=12)


def add_omml_equation(doc):
    """Native OfficeMath: ln S_{ic,t+1} = β Rain_{ct} + γ′X_{ic,t−2} + δ′Z_{c,t−2} + FE + error."""
    p = doc.add_paragraph()
    p.alignment = b.WD_ALIGN_PARAGRAPH.CENTER
    p.paragraph_format.space_before = b.Pt(6)
    p.paragraph_format.space_after = b.Pt(6)
    p.paragraph_format.first_line_indent = b.Pt(0)

    def m_run(text, italic=False):
        r = b.OxmlElement("m:r")
        rpr = b.OxmlElement("m:rPr")
        if italic:
            sty = b.OxmlElement("m:sty")
            sty.set(b.qn("m:val"), "i")
            rpr.append(sty)
        r.append(rpr)
        t = b.OxmlElement("m:t")
        t.text = text
        r.append(t)
        return r

    def m_sub(base, sub):
        node = b.OxmlElement("m:sSub")
        e = b.OxmlElement("m:e")
        e.append(m_run(base, italic=True))
        s = b.OxmlElement("m:sub")
        s.append(m_run(sub, italic=True))
        node.extend([e, s])
        return node

    omath_para = b.OxmlElement("m:oMathPara")
    omath = b.OxmlElement("m:oMath")
    sequence = [
        m_run("ln "), m_sub("S", "ic,t+1"), m_run(" = β "),
        m_sub("Rain", "ct"), m_run(" + γ′"),
        m_sub("X", "ic,t−2"), m_run(" + δ′"),
        m_sub("Z", "c,t−2"), m_run(" + "),
        m_sub("α", "ic"), m_run(" + "),
        m_sub("λ", "it"), m_run(" + "),
        m_sub("φ", "p(c),t"), m_run(" + "),
        m_sub("ε", "ic,t+1"),
    ]
    for element in sequence:
        omath.append(element)
    omath_para.append(omath)
    p._p.append(omath_para)
    # Equation number on the same centered line, Chinese journal convention.
    num = p.add_run("　　(1)")
    b.set_run_font(num, size=12)
    return p


def emit_paragraph(doc, text):
    text = text.strip().replace("**", "")
    if not text:
        return
    if text.startswith(("关键词：", "JEL 分类号：", "Keywords:", "JEL Classification:", "摘 要：", "Summary:")):
        b.add_para(doc, text, style="Abstract", indent=False)
    elif "$" in text:
        emit_math_paragraph(doc, text)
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
        if started and re.match(r"^\[\d+\]\s+", line):
            body = line.replace("**", "")
            b.add_para(doc, body, style="Reference", indent=False)


def build():
    OUTDIR.mkdir(parents=True, exist_ok=True)
    doc = b.Document()
    b.set_page(doc.sections[0])
    b.configure_styles(doc)
    b.add_page_number(doc.sections[0].footer.paragraphs[0])
    lines = SRC.read_text(encoding="utf-8").splitlines()
    buf = []
    in_abstract = False
    references_emitted = False
    seen_title = False

    def flush():
        nonlocal buf
        if buf:
            emit_paragraph(doc, "".join(x.strip() for x in buf))
            buf = []

    for raw in lines:
        line = raw.rstrip()
        if not line.strip():
            flush()
            continue
        if line.startswith("# ") and not seen_title:
            flush()
            b.add_para(doc, line[2:].strip(), style="PaperTitle", indent=False)
            seen_title = True
            continue
        if line.startswith("## ——"):
            flush()
            b.add_para(doc, line[3:].strip(), style="PaperSubtitle", indent=False)
            continue
        if line.startswith("**摘 要：**"):
            flush()
            emit_paragraph(doc, line)
            continue
        if line.startswith("## 参考文献"):
            flush()
            add_references_from_markdown(doc, lines)
            references_emitted = True
            continue
        if references_emitted and re.match(r"^\[\d+\]\s+", line.strip()):
            continue
        m = re.match(r"^(#{1,3})\s+(.*)$", line)
        if m:
            flush()
            b.add_heading(doc, m.group(2), len(m.group(1)))
            continue
        key = line.strip("[]").strip()
        if line.startswith("[[") and line.endswith("]]"):
            key = line[2:-2].strip()
        if key in TABLES:
            flush()
            TABLES[key](doc)
            continue
        if key in FIGURES:
            flush()
            fn, cap, note = FIGURES[key]
            b.add_figure(doc, fn, cap, note)
            continue
        if key == "EQUATION":
            flush()
            add_omml_equation(doc)
            continue
        if line.startswith("- "):
            flush()
            emit_paragraph(doc, line[2:])
            continue
        buf.append(line)
    flush()
    doc.save(OUT)
    print(OUT)


if __name__ == "__main__":
    build()
