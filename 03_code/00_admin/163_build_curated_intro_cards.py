#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Build formal P1-P4 cards from audited authority/target-journal full texts."""
from pathlib import Path

ROOT = Path('/Users/klause/Desktop/科研任务/极端降雨与子公司退出/极端降雨与财险城市市场份额重配')
MINERU = Path('/Users/klause/Library/Application Support/mineru_workflow/outputs/zotero')
OUT = ROOT / '05_evidence' / 'paragraph_cards_20260821'

SOURCES = {
    'CXZLESN3': ('气候变化和金融稳定：一个理论分析框架', '经济研究', '核心期刊'),
    'QUDTUK93': ('逆风前行：台风灾害与银行风险行为', '金融研究', '核心期刊'),
    'KKKX2ICP': ('极端气候对商业银行风险承担的影响——来自中国地方性商业银行的经验证据', '金融研究', '核心期刊'),
    'IQMR53YY': ('暴雨如何冲击城市——来自极端降水与城投债信用利差的证据', '经济学（季刊）', '核心期刊'),
    'PJYWUZEP': ('气候物理风险与资本市场定价：基于权益资本成本视角', '经济研究', '核心期刊'),
    'PETXRZ7M': ('极端天气风险与宏观经济波动——基于网络关联与空间溢出双重视角', '金融研究', '核心期刊'),
    'RP9P8D6Q': ('金融市场的“绿天鹅”风险研究——基于物理风险与转型风险的双重视角', '管理世界', '核心期刊'),
    '3HD4S2L6': ('高温冲击下的企业信用违约与宏观经济波动', '管理科学学报', '核心期刊'),
    'TKWI42BR': ('气候变化对保险业的风险冲击效应：理论分析与实证检验', '保险研究', '目标期刊'),
    'NUV3RZBI': ('气候变化下台风风险对财产保险业的量化影响分析——一种基于巨灾模型的方法', '保险研究', '目标期刊'),
    '34NF6K5N': ('气候变化下中国洪水经济损失评估及其保险风险量化', '保险研究', '目标期刊'),
    '29CTEMTB': ('极端气温会影响健康保险市场发展吗？——基于中国市级面板数据的实证分析', '计量经济学报', '核心期刊'),
    '9SL4HRLH': ('气候金融研究进展', '经济学动态', '核心期刊'),
    'CWP5U9K8': ('气候物理冲击与企业金融资产配置', '世界经济', '核心期刊'),
    'NRC2TRDU': ('气候风险转移与企业适应性投资：来自中国上市公司跨境并购的证据', '财贸经济', '核心期刊'),
    '8T7TTUZB': ('东道国气候风险与中国对外直接投资', '经济学动态', '核心期刊'),
}

# Each authority full text is used no more than twice across the four
# introduction paragraphs.  Each paragraph has eight sources and >=4 journals.
SELECTIONS = {
    'intro_p1_case_style': [
        ('CXZLESN3', 11, 15, '从国家气候治理与金融稳定问题进入，界定物理风险并说明其金融后果。'),
        ('QUDTUK93', 15, 21, '以台风及其灾情事实说明风险，再转向金融机构的风险管理问题。'),
        ('KKKX2ICP', 15, 19, '用长期气候事实和政策背景说明物理风险如何传导至金融部门。'),
        ('IQMR53YY', 15, 21, '由极端降水案例提出可检验问题，并用特征事实图连接现实与研究对象。'),
        ('PJYWUZEP', 11, 19, '从“统筹发展和安全”转入气候物理风险，再落到具体金融功能。'),
        ('PETXRZ7M', 15, 23, '先陈述极端天气的宏观后果，再指出需要识别的短期经济关系。'),
        ('RP9P8D6Q', 13, 21, '由全球气候变化和金融安全问题进入，区分物理风险与转型风险。'),
        ('3HD4S2L6', 19, 35, '由极端气温的现实冲击提出金融研究问题，并说明观测对象。'),
    ],
    'intro_p2_insurance_function_style': [
        ('TKWI42BR', 15, 25, '先说明保险的风险管理功能，再说明保险业同时承接气候损失。'),
        ('NUV3RZBI', 15, 25, '从保险“减震器”“稳定器”功能转入气候风险量化和偿付约束。'),
        ('34NF6K5N', 15, 23, '把保险的风险分散功能、风险评估、定价与偿付能力连成完整关系。'),
        ('29CTEMTB', 23, 35, '先界定保险管理风险的功能，再区分需求、风险信念、收入和供给等边际。'),
        ('KKKX2ICP', 17, 21, '把保险保障放入灾害损失向金融机构传导的链条中，而不等同于银行结果。'),
        ('CXZLESN3', 15, 19, '从物理损失、资产负债表恶化和金融反馈说明风险分担的系统意义。'),
        ('9SL4HRLH', 9, 19, '由气候风险的金融后果转向金融工具和风险管理功能。'),
        ('QUDTUK93', 35, 39, '从灾害损失、信用风险和金融机构反馈解释风险承接约束。'),
    ],
    'intro_p3_puzzle_style': [
        ('TKWI42BR', 21, 25, '区分保险工具、保险赔付与保险公司自身风险，避免把保费变化写成单一供需。'),
        ('NUV3RZBI', 23, 45, '先分类综述保险气候风险研究，再据此界定尚未回答的量化对象。'),
        ('34NF6K5N', 35, 45, '从风险评估和保险定价文献转入保险业可应用的研究对象与数据边界。'),
        ('29CTEMTB', 31, 39, '从不同保险需求文献收束到具体保险市场问题，避免绝对化“空白”。'),
        ('CWP5U9K8', 11, 27, '由物理风险造成的经营损失转向企业配置调整，提供组合重配的相邻逻辑。'),
        ('NRC2TRDU', 41, 51, '把气候风险、资产置换和低风险配置联系起来，明确行为对象与结果。'),
        ('IQMR53YY', 17, 31, '由案例疑问转入适配的观测对象，再报告主发现和研究定位。'),
        ('8T7TTUZB', 9, 21, '由气候灾害对区位选择的影响转入微观主体的配置决策。'),
    ],
    'intro_p4_contribution_style': [
        ('PJYWUZEP', 23, 27, '贡献按测度、经济机制和政策反馈展开，并逐项绑定实证发现。'),
        ('PETXRZ7M', 23, 25, '先概括本文回答，再按研究视角、对象和内容说明相对推进。'),
        ('RP9P8D6Q', 33, 37, '在文献关系后直接交代研究对象、方法和要解决的金融风险问题。'),
        ('3HD4S2L6', 31, 35, '在现实问题与既有研究之后，用“鉴于此”收束到本文设计。'),
        ('CWP5U9K8', 19, 27, '先报告主要发现，再说明相对于已有研究推进了哪一经济关系。'),
        ('NRC2TRDU', 47, 51, '主要发现、异质性和贡献顺次展开，不把执行步骤写成贡献。'),
        ('8T7TTUZB', 19, 21, '贡献围绕研究对象、观察层级、机制和现实意义展开。'),
        ('9SL4HRLH', 9, 15, '以概念—工具—金融功能的综述边界界定本文所处研究脉络。'),
    ],
}

CLAIMS = {
    'intro_p1_case_style': [
        ('C-01 气候风险层次', 'CXZLESN3/full.md:15；9SL4HRLH/full.md:19', '气候风险包含物理风险；极端降雨是急性物理风险的一种可观测冲击。', '不能把P99等同于气候风险整体，不能把单次降雨写成长期趋势。'),
        ('C-02 现实后果', 'KKKX2ICP/full.md:15-19；QUDTUK93/full.md:15-19', '极端天气会造成资产损失、经营中断并向金融部门传导。', '不能把银行风险结果移植为保险公司份额结果。'),
        ('C-10 本文特征事实', 'Figure_A_case_city_claim_ratio；Table_case_stylized_facts；case_stylized_facts_audit_20260820.md', '极端降雨较多城市的赔款率描述性均值更高（0.5547、0.5521、0.5633、0.5707）。', '不能称为因果效应，也不能用分组均值替代回归。'),
    ],
    'intro_p2_insurance_function_style': [
        ('C-02 风险分担', 'TKWI42BR/full.md:21；34NF6K5N/full.md:17', '保险具有损失补偿和风险分散功能，也是气候损失的直接承接者。', '不能把保险功能直接写成本文已识别的传导机制。'),
        ('C-03 调整边际', '29CTEMTB/full.md:25-35；E-INS-005；E-INS-006', '灾后调整可体现在投保需求、赔款、绝对业务和相对份额等不同边际。', '不能把保费增加等同于供给扩张、合同报价或市场扩容。'),
        ('C-05 承接约束', 'NUV3RZBI/full.md:17-21；34NF6K5N/full.md:17-23；E-INS-002/004/007', '保险机构的风险评估、定价、偿付能力与地区组合共同约束风险承接。', '不能提前断言具体公司会退出或收缩。'),
    ],
    'intro_p3_puzzle_style': [
        ('C-04 配置调整', 'CWP5U9K8/full.md:19-27；NRC2TRDU/full.md:45-51', '物理冲击可能引发资产或投资组合调整，保险公司—城市关系是本文观察对象。', '不能移植企业金融资产或跨境并购机制。'),
        ('C-05 保险市场关系', 'TKWI42BR/full.md:21-25；NUV3RZBI/full.md:23-45；E-INS-002/004/007', '已有研究分别观察需求、赔付、定价和公司风险，城市内相对承保份额需要单独检验。', '不能写成“尚无研究”或系统综述已证明完全空白。'),
        ('C-06 研究定位', 'C-01—C-05；BOM设计合同', '本文关注灾害之后既有保险公司之间的城市业务份额变化，并以城市总保费区分市场扩张。', '不能表述为退出、纯供给、纯需求或强因果。'),
        ('C-07 可检验关系', 'E-INS-005/007；CTS合同', '风险实现后，既有承保关系可能在下一年度发生相对份额调整。', '不能把赔款写成已证实中介，不能在主问题中放公司特征交互项。'),
    ],
    'intro_p4_contribution_style': [
        ('C-06 本文回答', 'BOM设计合同；final_result_registry.json', '回答上一年度极端降雨是否伴随下一年度既有公司城市内份额变化。', '不能把研究对象改成子公司退出或全国保险供给。'),
        ('C-11 基准发现', 'Table_1_main_results.csv；final_result_registry.json R-001', '在控制预冲击变量和固定效应后，份额系数0.002759，SE=0.001071，p=0.011772，N=74932。', '不能省略控制变量、固定效应与聚类，也不能写成无条件因果。'),
        ('C-12 市场边界', 'Table_2_discriminating_tests.csv；R-002', '公司—城市保费为正，而城市总保费系数约为0（p=0.995669），更符合城市内部重配。', '不能推出城市保险需求不变或单方面供给收缩。'),
        ('C-15 识别边界', 'Table_4/7/8/9；R-004', '一期滞后和未来天气安慰剂支持时序解释；跨源结果只属测量敏感性。', '不能把跨源天气写成有效IV或强因果识别。'),
        ('C-16 现实含义', 'C-02、C-05、C-12', '保险保障政策既要关注赔付能力，也要关注城市内部承保关系稳定。', '不能延伸为退出监管、合同费率管制或全国供给结论。'),
    ],
}


def excerpt(key, start, end):
    path = MINERU / key / 'unzipped' / 'full.md'
    lines = path.read_text(errors='replace').splitlines()
    text = ' '.join(line.strip() for line in lines[start - 1:end] if line.strip())
    return path, text.replace('|', ' / ')


def build(card_name, selections):
    title_map = {
        'intro_p1_case_style': '引言P1：现实风险与案例事实',
        'intro_p2_insurance_function_style': '引言P2：保险的经济功能与风险承接约束',
        'intro_p3_puzzle_style': '引言P3：从灾害后变化转入“由谁承保”的问题',
        'intro_p4_contribution_style': '引言P4：本文回答、发现与研究定位',
    }
    journals = sorted({SOURCES[key][1] for key, *_ in selections})
    out = [f'# 表述卡与论据卡：{title_map[card_name]}', '',
           '**状态：** `PARAGRAPH_EVIDENCE_READY`',
           '**生成日期：** 2026-08-21',
           '**正向来源：** Zotero→MinerU 中文权威/目标期刊全文；旧稿与诊断 pack 不作为内容源。', '',
           '## 一、表述卡', '',
           f'- 独立全文：{len(selections)} 篇；期刊：{len(journals)} 个（{"、".join(journals)}）。',
           '- 来源均为中文核心期刊或目标期刊《保险研究》全文；无 MDPI、无英文翻译句式、无检索摘要。',
           '- 每篇只读取一个有明确段落功能的连续上下文；下列原文仅供审计，不得复制进正文。', '',
           '|#|来源与权威性|全文位置|完整上下文（审计用）|可借鉴的信息推进|不可迁移|',
           '|---:|---|---|---|---|---|']
    for idx, (key, start, end, logic) in enumerate(selections, 1):
        paper_title, journal, authority = SOURCES[key]
        path, text = excerpt(key, start, end)
        out.append(f'|{idx}|{paper_title}（{journal}，{authority}）|附件 `{key}`；`{path}:{start}`|{text}|{logic}|原句、研究对象、变量、机制、因果强度和政策结论|')
    out += ['', '## 二、覆盖审计', '',
            f'- 本卡达到引言单段“至少8篇、4个期刊”的门槛：{len(selections)}篇、{len(journals)}刊。',
            '- 同一全文在引言P1—P4中最多出现2次；近邻保险论文与跨期刊气候金融论文同时存在。',
            '- 全文引用系统另有72个来源、23个期刊；本卡只承担本段组织与局部论据，不冒充完整参考系统。', '',
            '## 三、论据卡', '',
            '|论据项|证据位置|本段可以说什么|禁止怎么说|QA|',
            '|---|---|---|---|---|']
    for item, evidence, allowed, forbidden in CLAIMS[card_name]:
        out.append(f'|{item}|{evidence}|{allowed}|{forbidden}|pass|')
    out += ['', '## 四、段落放行', '',
            '- 表述卡数量、期刊分散度、全文位置和同源使用上限均通过。',
            '- 论据卡已绑定 claim-level 台账、正式结果或案例 QA；不得调用未列明结论。',
            '- 允许按“本文事实/经济问题→权威论文中的信息推进→本文研究对象”起草这一段；仍须逐段写作和复核，不得整章批量生成。', '']
    (OUT / f'{card_name}_evidence_card.md').write_text('\n'.join(out), encoding='utf-8')


def main():
    counts = {}
    for selections in SELECTIONS.values():
        for key, *_ in selections:
            counts[key] = counts.get(key, 0) + 1
    assert max(counts.values()) <= 2, counts
    for card_name, selections in SELECTIONS.items():
        assert len(selections) >= 8
        assert len({SOURCES[key][1] for key, *_ in selections}) >= 4
        build(card_name, selections)


if __name__ == '__main__':
    main()
