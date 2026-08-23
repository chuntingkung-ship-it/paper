#!/usr/bin/env python3
"""Build the submission manuscript from the evidence-grounded Markdown source."""
from pathlib import Path
import importlib.util
import re

ROOT = Path('/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配')
SRC = ROOT / '05_manuscript' / '05_manuscript_long_authority_rewrite_20260822.md'
OUTDIR = ROOT / '05_manuscript' / 'deliverables_20260823_long_authority_rewrite'
OUT = OUTDIR / '雨灾之后谁在承保_极端降雨与财险城市市场份额重配_2005-2024_长篇投稿稿.docx'

spec = importlib.util.spec_from_file_location('base_builder', ROOT / '03_code' / '160_build_manuscript_docx.py')
base = importlib.util.module_from_spec(spec)
spec.loader.exec_module(base)
# Use the host Songti SC family, which passed the project's LibreOffice CJK
# render probe.  FandolSong was retained in an earlier build, but its glyph
# fallback is not stable in the isolated render profile and produced tofu
# boxes in Chinese paragraphs and table cells.
base.ZH_FONT = 'Songti SC'
base.ZH_FALLBACK = 'Songti SC'
base.set_run_font.__defaults__ = (12, False, False, base.BLACK, 'Songti SC', base.EN_FONT)
base.set_east_asia_font.__defaults__ = ('Songti SC', base.EN_FONT, False)

def add_body(doc, text, style='Normal'):
    # Keep inline emphasis readable without introducing Markdown punctuation.
    text = re.sub(r'\*\*(.*?)\*\*', r'\1', text)
    text = re.sub(r'(?<!\*)\*([^*\n]+)\*(?!\*)', r'\1', text)
    text = re.sub(r'\\\((.*?)\\\)', r'\1', text)
    base.add_para(doc, text, style=style, indent=(style == 'Normal'))

def build():
    OUTDIR.mkdir(parents=True, exist_ok=True)
    doc = base.Document()
    base.set_page(doc.sections[0])
    base.configure_styles(doc)
    base.add_page_number(doc.sections[0].footer.paragraphs[0])
    lines = SRC.read_text(encoding='utf-8').splitlines()
    in_refs = False
    first = True
    for raw in lines:
        line = raw.strip()
        if not line:
            continue
        if line == '[[FIGURE_A]]':
            # The audited PNG already carries the descriptive note; keep only
            # the manuscript caption here to avoid printing the note twice.
            base.add_figure(doc, 'Figure_A_case_city_claim_ratio.png', '图1　当年极端降雨与城市赔款率', '')
            continue
        if line == '[[FIGURE_B]]':
            base.add_figure(doc, 'Figure_B_case_share_change_by_assets.png', '图2　上一年度极端降雨与下一年度城市内保费份额变化', '')
            continue
        if line == '[[TABLE_SUMMARY]]':
            base.add_summary_table(doc); continue
        if line == '[[TABLE_BASELINE]]':
            base.add_regression_table(doc, '表2　极端降雨与城市内承保份额', 'Table_1_main_results.csv', [(1, '（1）\n未控制'), (2, '（2）\n基准设定'), (3, '（3）\n公司—城市保费')], '注：表中报告系数及双向聚类标准误（括号内）。第（2）列为完整控制的基准模型，含公司—城市、公司—年份和省份—年份固定效应；控制变量均取冲击前两期。*、**分别表示10%、5%显著性水平。'); continue
        if line == '[[TABLE_MARKET]]':
            base.add_regression_table(doc, '表3　城市市场总量与承保关系', 'Table_2_discriminating_tests.csv', [(2, '（1）\n城市总保费'), (1, '（2）\n前两期降雨'), (3, '（3）\nNASA P99')], '注：表中报告系数及双向聚类标准误（括号内）。城市总保费用于考察城市市场总量；其余列用于比较时间窗口和天气资料。'); continue
        if line == '[[TABLE_RISK]]':
            base.add_regression_table(doc, '表4　赔付压力、业务数量与价格', 'Table_5_mechanism_decomposition.csv', [(1, '（1）\n赔款支出'), (2, '（2）\n赔款率'), (4, '（3）\n保险金额'), (5, '（4）\n聚合平均费率')], '注：表中报告系数及双向聚类标准误（括号内）。赔款支出和赔款率反映当年风险实现；保险金额和聚合平均费率分别反映业务数量与组合平均价格。'); continue
        if line == '[[TABLE_HETERO]]':
            base.add_regression_table(doc, '表5　市场结构与险种结构的异质性', 'Table_6_theory_heterogeneity.csv', [(1, '（1）\n资产规模'), (2, '（2）\n市场集中度'), (3, '（3）\n既有关系'), (4, '（4）\n企业财产险'), (5, '（5）\n机动车险')], '注：表中报告系数及双向聚类标准误（括号内）。交互项均基于冲击前特征构造，基准模型不含交互项。')
            continue
        if line == '[[TABLE_RAIN]]':
            base.add_regression_table(doc, '表6　替代极端降雨口径', 'Table_4_share_robustness.csv', [(1, '（1）\n无控制P99'), (2, '（2）\n完整控制P99'), (3, '（3）\nP95阈值'), (4, '（4）\n50 mm阈值')], '注：表中报告系数及双向聚类标准误（括号内）。完整控制P99为基准设定；其余列替换极端降雨口径。'); continue
        if line == '[[TABLE_STRESS]]':
            base.add_regression_table(doc, '表7　样本、趋势与函数形式', 'Table_9_design_stress_tests.csv', [(1, '（1）\n共同样本'), (2, '（2）\n城市趋势'), (3, '（3）\n既有关系'), (4, '（4）\n一阶差分'), (5, '（5）\n总降雨量'), (6, '（6）\n对数优势比')], '注：表中报告系数及双向聚类标准误（括号内）。不同列用于比较样本、趋势和函数形式。'); continue
        if line == '[[TABLE_REVERSE]]':
            base.add_regression_table(doc, '表8　时间顺序检验', 'Table_7_reverse_causality.csv', [(1, '（1）\n滞后份额→降雨'), (2, '（2）\n滞后保费→降雨'), (3, '（3）\n未来天气安慰剂')], '注：表中报告系数及双向聚类标准误（括号内）。前两列以当期降雨为结果，第三列以未来降雨为解释变量。')
            continue
        if line == '[[TABLE_CROSS_SOURCE]]':
            base.add_cross_source_table(doc)
            continue
        if line == '[[EQUATION]]':
            base.add_omml_equation(doc); continue
        if line.startswith('# '):
            add_body(doc, line[2:], style='PaperTitle'); first = False; continue
        if line.startswith('## ——'):
            add_body(doc, line[3:], style='PaperSubtitle'); continue
        if line == '## 摘要':
            continue
        if line.startswith('## '):
            title = line[3:]
            in_refs = title == '参考文献'
            base.add_heading(doc, title, 1); continue
        if line.startswith('### '):
            base.add_heading(doc, line[4:], 2); continue
        if line.startswith('**关键词：**'):
            add_body(doc, '关键词　' + line.replace('**关键词：**', '').strip(), style='Abstract'); continue
        if line.startswith('**假设'):
            add_body(doc, line.replace('**', ''), style='Normal'); continue
        if line.startswith('1. ') and in_refs:
            add_body(doc, line, style='Reference'); continue
        if line.startswith('**') and line.endswith('**'):
            add_body(doc, line.replace('**', ''), style='Abstract'); continue
        if line.startswith('$$'):
            continue
        add_body(doc, line, style='Normal')
    doc.save(OUT)
    print(OUT)

if __name__ == '__main__':
    build()
