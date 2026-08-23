#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Build auditable introduction paragraph style/evidence cards.

The generated files are evidence cards, not manuscript prose. They keep
Chinese authority-paper style evidence separate from project claims/results.
"""
from __future__ import annotations

import re
from collections import Counter
from pathlib import Path

ROOT = Path('/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配')
PACK_DIR = ROOT / '05_evidence' / 'paragraph_cards_20260821'
OUT = PACK_DIR
MINERU_ROOT = Path('/Users/klause/Library/Application Support/mineru_workflow/outputs/zotero')

SPECS = [
    ('intro_p1_case_style.md', '引言P1：现实风险与案例事实', 'C-01、C-02、C-10'),
    ('intro_p2_insurance_function_style.md', '引言P2：保险的经济功能与风险承接约束', 'C-02、C-03、C-05'),
    ('intro_p3_puzzle_style.md', '引言P3：从灾害后变化转入“由谁承保”的问题', 'C-04、C-05、C-06、C-07'),
    ('intro_p4_contribution_style.md', '引言P4：本文回答、发现与研究定位', 'C-06、C-11、C-12、C-15、C-16'),
]

NEAR_KEYWORDS = {
    'intro_p1_case_style.md': ('极端', '暴雨', '降雨', '台风', '气候物理', '气候变化', '金融稳定'),
    'intro_p2_insurance_function_style.md': ('保险', '风险承担', '风险管理', '金融稳定', '风险分担'),
    'intro_p3_puzzle_style.md': ('保险', '市场', '配置', '组合', '台风', '灾害', '风险承担'),
    'intro_p4_contribution_style.md': ('极端', '暴雨', '降雨', '台风', '保险', '市场', '经验证据'),
}


def blocks(text: str):
    return re.split(r'(?=^### \d+\.)', text, flags=re.M)[1:]


def get(block: str, label: str):
    match = re.search(rf'^- {re.escape(label)}:\s*(.+)$', block, re.M)
    return match.group(1).strip() if match else ''


def passage(block: str):
    match = re.search(r'````text\n(.*?)\n````', block, re.S)
    if not match:
        return ''
    raw = match.group(1)
    # MinerU puts routing metadata before a blank line and the PDF-derived
    # passage after it. Only the latter is admissible as prose evidence.
    if '\n\n' in raw:
        raw = raw.split('\n\n', 1)[1]
    raw = re.sub(r'^#{1,6}\s+[^\n]+\n+', '', raw).strip()
    return re.sub(r'\s+', ' ', raw).strip()[:900]


def source_line(attachment: str, text: str):
    full = MINERU_ROOT / attachment / 'unzipped' / 'full.md'
    if not full.exists() or not text:
        return str(full), ''
    needle = re.sub(r'[#*_`\s]', '', text)[:28]
    for line_no, line in enumerate(full.read_text(errors='replace').splitlines(), 1):
        if needle and needle in re.sub(r'[#*_`\s]', '', line):
            return str(full), str(line_no)
    return str(full), ''


def organization_clue(paragraph_function: str, content_role: str):
    role = f'{paragraph_function} {content_role}'
    if 'policy_background' in role:
        return '政策目标或现实变化开篇，随后说明受影响对象和需要回答的经济问题。'
    if 'realistic_problem' in role or 'background_context' in role:
        return '先陈述现实风险，再说明其经济后果，最后收束到研究必要性。'
    if 'literature_gap' in role or 'research_question' in role:
        return '先概括已有认识，再指出尚未被区分的经济关系，随后提出本文问题。'
    if 'literature_positioning' in role or 'citation_anchor' in role:
        return '按研究关系归纳文献，在相邻研究之间转折，最后界定本文观察对象。'
    if 'empirical' in role or 'abstract_digest' in role:
        return '先交代研究对象和识别对象，再报告主要发现，并用边界结果限定解释。'
    if 'mechanism' in role or 'theory_argument' in role:
        return '明确主体面临的风险与约束，再推出行为反应及可检验结果。'
    return '核对首句功能、信息顺序、转折位置和段末收束；不从变量名或模型名起笔。'


def main():
    for fname, function, claim_ids in SPECS:
        pack = PACK_DIR / fname
        text = pack.read_text(errors='replace')
        sources = []
        seen = set()
        for block in blocks(text):
            first = block.splitlines()[0].strip()
            title = first[4:] if first.startswith('### ') else first
            title = re.sub(r'^\d+\.\s*', '', title)
            attachment = get(block, 'Attachment')
            key = attachment or title
            if key in seen:
                continue
            seen.add(key)
            pdf_passage = passage(block)
            full_path, line_no = source_line(attachment, pdf_passage)
            sources.append({
                'title': title,
                'publication': get(block, 'Publication'),
                'page': get(block, 'Page'),
                'section': get(block, 'Section role primary') or get(block, 'Section role'),
                'content': get(block, 'Content role primary') or get(block, 'Content role'),
                'evidence': get(block, 'Evidence role primary') or get(block, 'Evidence role'),
                'paragraph_function': get(block, 'Paragraph function'),
                'attachment': attachment,
                'passage': pdf_passage,
                'full_path': full_path,
                'line_no': line_no,
            })

        journals = sorted({s['publication'] for s in sources if s['publication']})
        titles = Counter(s['title'] for s in sources)
        near = [s for s in sources if any(k in s['title'] for k in NEAR_KEYWORDS[fname])][:5]

        out = [
            f'# 表述卡与论据卡：{function}', '',
            '**状态：** `DIAGNOSTIC_ONLY_SUPERSEDED_BY_163`',
            '**生成日期：** 2026-08-21',
            f'**MinerU pack：** `{pack}`', '',
            '## 一、表述卡（只学习中文权威全文的组织方式）', '',
            f'- 段落功能：{function}',
            f'- 独立全文：{len(sources)} 篇；独立标题：{len(titles)} 篇；期刊：{len(journals)} 个',
            f'- 期刊：{"、".join(journals)}',
            '- 语言与使用：全部为中文全文、`zh_style_anchor`；英文全文不作为中文句式来源。',
            '- 下表保留 PDF 正文核验片段用于人工复核；正式写作只迁移段落功能和信息顺序，不复制原句。', '',
            '|#|论文与期刊|全文位置|段落角色|PDF正文核验片段|可借鉴的组织方式|不可迁移对象|',
            '|---:|---|---|---|---|---|---|',
        ]
        for index, source in enumerate(sources, 1):
            excerpt = source['passage'].replace('|', ' / ') or '该命中没有保留足够正文，不能作为近邻锚点。'
            location = f"附件 `{source['attachment']}`；`{source['full_path']}`"
            if source['line_no']:
                location += f":{source['line_no']}"
            location += f"；p.{source['page']}；{source['section']}"
            role = f"{source['paragraph_function']} / {source['content']} / {source['evidence']}"
            clue = organization_clue(source['paragraph_function'], source['content'])
            out.append(
                f"|{index}|{source['title']}（{source['publication']}）|{location}|{role}|{excerpt}|{clue}|"
                '原论文的研究对象、变量、样本、因果强度、机制与政策结论|'
            )

        out.extend(['', '## 二、近邻样本与覆盖审计', '',
                    '- 近邻样本只用于确定本段的信息推进，不替代全部跨期刊样本。', ''])
        for source in near:
            clue = organization_clue(source['paragraph_function'], source['content'])
            out.append(f"- {source['title']}（{source['publication']}，附件 `{source['attachment']}`）：{clue}")
        out.extend([
            '',
            f'- 独立附件数：{len(sources)}；独立标题数：{len(titles)}；期刊数：{len(journals)}。',
            '- 同一附件在本卡最多出现 1 次；满足“同一全文不得承担同一节超过两个段落锚点”的本卡要求。',
            '- 该 pack 的全文级 Coverage Guard 仍为 `DRAFT_BLOCKED`；本卡只能与已通过的 72 来源全文引用系统、claim-level 台账共同支持这一局部段落。', '',
            '## 三、共性归纳（逐条审阅后方可使用）', '',
            '- 表述卡只描述权威论文怎样完成同类段落功能，不能直接生成本文句子。',
            '- 起草时先放本文事实或经济问题，再按样本中的信息顺序推进，不能从 P99、变量名、模型名或回归列号起笔。',
            '- 不同论文的组织方式若不一致，保留分歧，并优先采用与本文研究对象、方法和目标期刊更接近的近邻样本。', '',
            '## 四、论据卡（本文内容，尚未放行起草）', '',
            f'- 本段允许调用的 claim-level 台账：`{claim_ids}`。',
            '- 本段必须另行填入本文事实、全文论据、正式结果、允许表述、禁止表述和 QA 状态。',
            '- 当前状态：`DRAFT_BLOCKED`；表述样本达标不能替代论据核验。', '',
            '|论据项|本文证据位置|可说的范围|禁止的表述|QA|',
            '|---|---|---|---|---|',
            '|现实事实/案例|待按 claim-level 台账与案例图表补齐|只描述可复核事实|把描述事实写成因果效应|pending|',
            '|文献关系与问题|待按 claim-level 台账补齐|只写已登记的研究关系和具体未解问题|“尚无研究”“中国情景”等无证据概括|pending|',
            '|本文回答与结果|待绑定正式结果注册表|只写已 QA 的结果和边界|夸大因果、把诊断写机制|pending|', '',
            '## 五、放行条件', '',
            '1. 逐条核对上表正文片段、全文位置、组织方式与不可迁移边界；',
            '2. 将每个事实、文献判断和结果判断回填到 claim-level 台账；',
            '3. 表述卡与论据卡均通过后，才允许起草这一段；',
            '4. 单段通过后再进入下一段，不得整章批量生成。',
        ])
        # Formal cards are owned by 163_build_curated_intro_cards.py.  Keep
        # broad semantic-search diagnostics under a separate filename so a
        # rerun cannot overwrite the audited cards.
        target = OUT / f'{fname[:-3]}_diagnostic_card.md'
        target.write_text('\n'.join(out) + '\n', encoding='utf-8')


if __name__ == '__main__':
    main()
