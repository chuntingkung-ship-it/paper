# MinerU Evidence Pack

- Query: property insurance climate disaster insurer portfolio allocation market share premium quantity price business distribution
- Generated: 2026-08-20T15:53:25
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: section_or_chapter_pack
- Total hits: 57
- Unique sources: 37
- Unique titles: 36
- Unique journals: 18
- Source diversity: 0.649
- High-authority source share: 0.676
- Year range: 2000-2091
- Recent 5y share: 0.421
- Recent 10y share: 0.667
- Top-5 source share: 0.404
- Channel counts: body=24, reference=16, formula=8, table=6, figure=3
- Document languages: en=57
- Record languages: en=57
- Authority tiers: top_journal=37, peer_reviewed_unknown=19, working_paper=1
- Source use roles: en_style_anchor=56, en_evidence=1
- Citation support types: frontier_lineage=16, literature_stream=15, citation_cluster=11, method_precedent=8, claim_support=5, none=2
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, source_diversity_below_0_70
- Draft gate: DRAFT_BLOCKED
- Required readiness: section_or_chapter_pack
- Allowed use: section, chapter, or close-literature baseline
- Required next step: expand reference and body retrieval before full-paper writing
- Warnings: not_enough_unique_sources_for_50_70_reference_paper, same_sources_repeat_too_often

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; retrieval repeats the same sources too often
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

### 1. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: body
- Page: 1
- Distance: strict_cache_score:35.645
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: 
- Content role tags: ["abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: contribution_boundary
- Evidence role tags: ["abstract_summary", "contribution_boundary", "novelty_audit", "citation_support", "paper_structure"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: audit_contribution
- Agent use tags: ["draft_abstract", "audit_contribution", "audit_novelty", "audit_citation_logic", "learn_dissertation_structure"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk", "undefined_indicator_risk"]
- Paragraph function: abstract_purpose
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2022-2023
- Citation span: 2022;2023
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-body-00004
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: body
Page: 1
Section role: abstract
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: abstract_digest
Evidence role: abstract_summary
Agent use: draft_abstract
Design risk: translation_style_risk
Contribution role: author_claimed_contribution
Quality risk: translation_syntax_risk
Paragraph function: abstract_purpose
Logic progression: moderate
Citation support type: literature_stream
Section path: Pricing of Climate Risk Insurance: Regulation and Cross-Subsidies > ABSTRACT

Correspondence: Ishita Sen, Harvard Business School; email: isen@hbs.edu.

THE UNPRECEDENTED RISE IN CLIMATE- and weather-related natural disasters has resulted in property damage exceeding 600 billion over the last two decades. $^{1}$ HO insurance is a crucial backbone to communities facing climate risks (U.S. Treasury, 2022). By helping rebuild after disasters, insurance provides households and mortgage lenders, who require insurance, an important hedge against these risks. The Congressional Budget Office estimates that insurance covered over 70% of natural disaster losses in 2023, making it a
````

### 2. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: body
- Page: 50
- Distance: strict_cache_score:26.145
- Section role: conclusion
- Section role primary: conclusion
- Section role secondary: 
- Section role tags: ["conclusion"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: policy_recommendation
- Content role tags: ["empirical_result", "policy_recommendation"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "conclusion_takeaway", "policy_implication"]
- Agent use: interpret_results
- Agent use primary: interpret_results
- Agent use secondary: learn_empirical_table_style
- Agent use tags: ["interpret_results", "learn_empirical_table_style", "write_conclusion", "write_policy_implications", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_result_interpretation_context
- Formula context role: none
- Empirical context role: result_interpretation
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "context_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "translation_syntax_risk"]
- Paragraph function: empirical_finding
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2022-2025
- Citation span: 2022;2023;2024;2025
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-body-00086
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: body
Page: 50
Section role: conclusion
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: interpret_results
Design risk: translation_style_risk
Contribution role: research_content_contribution
Quality risk: citation_cluster_risk
Paragraph function: empirical_finding
Logic progression: moderate
Citation support type: citation_cluster
Table context role: table_result_interpretation_context
Empirical context role: result_interpretation
Section path: Pricing of Climate Risk Insurance > VI. Conclusion

Mispricing of insurance contracts has important implications for households and the broader financial system. When insurance rates are high relative to risks, households may opt out or purchase inadequate coverage, remaining highly exposed to climate disasters (Wagner, 2022; Sastry et al., 2024). Conversely, low insurance rates can also distort markets by reducing risk awareness, hindering adaptation efforts, and encouraging unsustainable development in high-risk areas. Insurance rates likely inform households about
````

### 3. Do fund managers misestimate climatic disaster risk

- Channel: body
- Page: 1
- Distance: strict_cache_score:25.145
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.48
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.481
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: mixed
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.481
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: mixed
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: data
- Document structure confidence: 0.185
- Document structure tags: ["related_work", "data", "results", "assumptions", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: research_question
- Content role tags: ["empirical_result", "research_question", "literature_gap", "background_context"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "empirical_finding", "background_context", "novelty_audit"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "interpret_results", "audit_novelty", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "research_content_contribution", "context_contribution"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "citation_not_systematic_risk", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: realistic_problem
- Logic progression: fragmented
- Citation support type: literature_stream
- Citation year range: 1999-2019
- Citation span: 1999;2000;2001;2011;2019
- Topic: managers
- Topic tags: ["managers", "do", "fund", "climatic", "related"]
- Attachment: YVRT7TBN
- Parent attachment: 
- Record ID: b721ed6a5649-body-00002
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/YVRT7TBN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/YVRT7TBN/Alok et al. 2020 - Do fund managers misestimate climatic disaster risk.pdf

````text
Title: Do fund managers misestimate climatic disaster risk
Channel: body
Page: 1
Section role: intro
Document structure: related_work
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: research_motivation
Agent use: draft_intro
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: stale_literature_risk
Paragraph function: realistic_problem
Logic progression: fragmented
Citation support type: literature_stream
Section path: Do Fund Managers Misestimate Climatic Disaster Risk? > Introduction

Corporations' risk exposures to climate change are typically associated with their atmospheric greenhouse gas emissions, but as Hong et al. (2019) note, “. . . climate change risks need not be so narrowly confined to carbon exposures. Vulnerability of corporations’ production processes to natural disasters amplified by climate change can impose significant damage to corporate profits . . .” One might ask a natural follow-up question: can investors correctly estimate the implications of these complicated (and rare) climate-disaster-related risks for their portfolio holdings? This question assumes economic impo
````

### 4. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: body
- Page: 6
- Distance: strict_cache_score:24.645
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: heterogeneity_analysis
- Content role primary: heterogeneity_analysis
- Content role secondary: abstract_digest
- Content role tags: ["heterogeneity_analysis", "abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: empirical_finding
- Evidence role tags: ["abstract_summary", "empirical_finding", "robustness_evidence", "contribution_boundary", "novelty_audit"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: write_heterogeneity
- Agent use tags: ["draft_abstract", "write_heterogeneity", "interpret_results", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "novelty_claim", "research_content_contribution", "citation_support_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "list_like_prose_risk", "parallel_phrase_noise", "paragraph_coherence_risk"]
- Paragraph function: abstract_finding
- Logic progression: list_like
- Citation support type: citation_cluster
- Citation year range: 2010-2025
- Citation span: 2010;2014;2015;2016;2018;2023;2024;2025
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-body-00016
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: body
Page: 6
Section role: abstract
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: heterogeneity_analysis
Evidence role: abstract_summary
Agent use: draft_abstract
Design risk: translation_style_risk
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_finding
Logic progression: list_like
Citation support type: citation_cluster
Section path: Pricing of Climate Risk Insurance: Regulation and Cross-Subsidies > ABSTRACT

To our knowledge, our paper is among the first to study the pricing and industrial organization of HO' insurance, which is becoming an active area of research with the rise in climate losses. While we focus on the role of rate regulation, more recent work explores the role of asymmetric information (Boomhower et al., 2024), reinsurance pricing (Keys and Mulder, 2024), and mortgage market frictions (Sastry, Sen, and Tenekedjieva, 2023). Our work is also closely related to the growing body of new work exploring how insurance rates affect households' financial security and climate resilience. F
````

### 5. Disaster on the horizon: the price effect of sea level rise

- Channel: body
- Page: 36
- Distance: strict_cache_score:23.095
- Section role: conclusion
- Section role primary: conclusion
- Section role secondary: 
- Section role tags: ["conclusion"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.61
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.596
- Document family tertiary: review
- Document family quaternary: policy
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.596
- Paper shape tertiary: review
- Paper shape quaternary: policy
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: robustness
- Document structure confidence: 0.21
- Document structure tags: ["data", "robustness", "results", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: policy_recommendation
- Content role tags: ["empirical_result", "policy_recommendation"]
- Evidence role: conclusion_takeaway
- Evidence role primary: conclusion_takeaway
- Evidence role secondary: empirical_finding
- Evidence role tags: ["conclusion_takeaway", "empirical_finding", "policy_implication", "contribution_boundary", "novelty_audit"]
- Agent use: write_conclusion
- Agent use primary: write_conclusion
- Agent use secondary: interpret_results
- Agent use tags: ["write_conclusion", "interpret_results", "write_policy_implications", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "context_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: empirical_finding
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2015-2015
- Citation span: 2015
- Topic: slr
- Topic tags: ["slr", "discount", "exposure", "properties", "main"]
- Attachment: 6PLIJTU6
- Parent attachment: 
- Record ID: 9c9788e25582-body-00061
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6PLIJTU6/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6PLIJTU6/Bernstein et al. 2019 - Disaster on the horizon the price effect of sea level rise.pdf

````text
Title: Disaster on the horizon: the price effect of sea level rise
Channel: body
Page: 36
Section role: conclusion
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: conclusion_takeaway
Agent use: write_conclusion
Design risk: translation_style_risk
Contribution role: research_content_contribution
Quality risk: translation_syntax_risk
Paragraph function: empirical_finding
Logic progression: moderate
Citation support type: literature_stream
Section path: Disaster on the Horizon: The Price Effect of Sea Level Rise ☆ > Conclusion

In his 2015 State of the Union Address, President Barack Obama named climate change as the single greatest challenge facing humanity. Like many challenges, capitalist societies look toward markets to provide guidance and solutions. Our research represents an important step in understanding the relation between financial markets and climate change by establishing and characterizing the real estate price discount due to sea level rise. Where these risks are priced, there is less scope for wealth transfer between homeowners and less chance of significant and destabilizing downward price
````

### 6. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: body
- Page: 9
- Distance: strict_cache_score:22.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: data_description
- Content role primary: data_description
- Content role secondary: 
- Content role tags: ["data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "contribution_boundary", "novelty_audit", "citation_support"]
- Agent use: extract_data_sources
- Agent use primary: extract_data_sources
- Agent use secondary: write_methods
- Agent use tags: ["extract_data_sources", "write_methods", "audit_contribution", "audit_novelty", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: data_contribution
- Contribution role tags: ["data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: citation_support
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2009-2019
- Citation span: 2009;2019
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-body-00023
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: body
Page: 9
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: data_description
Evidence role: data_source
Agent use: extract_data_sources
Design risk: translation_style_risk
Contribution role: data_contribution
Quality risk: translation_syntax_risk
Paragraph function: citation_support
Logic progression: moderate
Citation support type: literature_stream
Section path: The Journal of Finance® > I.A. Rate Regulation

P&C insurers report underwriting data by line of business and state, which we collect from the Standard & Poor's Market Intelligence (S&P MI) database. Underwriting data contain information on total HO insurance premiums sold (total sale of HO' policies) and total losses incurred (total claims insurers pay to consumers if an insured event such as a wildfire takes place) at an annual frequency, as well as premiums and losses for other business lines (e.g., auto insurance, workers compensation). Insurers also report detailed financial statements as part of their regulatory filings, including balance sheets and regulatory capital positions
````

### 7. Firm climate risk, risk management, and bank loan financing

- Channel: body
- Page: 3
- Distance: strict_cache_score:22.145
- Section role: intro
- Section role primary: intro
- Section role secondary: 
- Section role tags: ["intro"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.337
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.356
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.356
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.243
- Document structure tags: ["data", "results", "model", "implications", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Strategic Management Journal
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: research_question
- Content role tags: ["empirical_result", "research_question", "literature_gap", "background_context"]
- Evidence role: research_motivation
- Evidence role primary: research_motivation
- Evidence role secondary: research_gap
- Evidence role tags: ["research_motivation", "research_gap", "empirical_finding", "background_context", "novelty_audit"]
- Agent use: draft_intro
- Agent use primary: draft_intro
- Agent use secondary: position_research_gap
- Agent use tags: ["draft_intro", "position_research_gap", "interpret_results", "audit_novelty", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_gap_boundary
- Contribution role tags: ["research_gap_boundary", "viewpoint_contribution", "research_perspective_contribution", "research_content_contribution", "context_contribution"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: realistic_problem
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2012-2018
- Citation span: 2012;2018
- Topic: climate
- Topic tags: ["climate", "risk", "loan", "bank", "management"]
- Attachment: XR88MWP7
- Parent attachment: 
- Record ID: 5e362da02731-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/XR88MWP7/rag_pack
- Zotero file: /Users/klause/Zotero/storage/XR88MWP7/Huang et al. 2022 - Firm climate risk, risk management, and bank loan financing.pdf

````text
Title: Firm climate risk, risk management, and bank loan financing
Channel: body
Page: 3
Section role: intro
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Strategic Management Journal
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: research_motivation
Agent use: draft_intro
Design risk: translation_style_risk
Contribution role: research_gap_boundary
Quality risk: translation_syntax_risk
Paragraph function: realistic_problem
Logic progression: moderate
Citation support type: literature_stream
Section path: Firm climate risk, risk management, and bank loan financing > | INTRODUCTION

In recent years, changes in weather patterns have resulted in intense hurricanes (Katrina, Rita, Wilma, Ike), wildfires caused by drought (Southern California and Nevada), flooding in the Midwest (Iowa, Minnesota), tornadoes (Mid-west, Mid-southern states). Each of these events caused both a disruption in regular operations as customers and employees were displaced, and increased cost to our organization for repair of damaged facilities, donations to assist local recovery, delivering power, fuel and other necessities (generators, fuel, temporary employee housing, etc.) in order to reopen facilities and
````

### 8. Income Insurance and the Equilibrium Term Structure of Equity

- Channel: body
- Page: 2
- Distance: strict_cache_score:22.095
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: theory
- Research paradigm confidence: 0.6
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.509
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.509
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: results
- Document structure primary: results
- Document structure secondary: appendix
- Document structure confidence: 0.196
- Document structure tags: ["results", "appendix", "model", "robustness", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.923
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: 
- Content role tags: ["abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: model_design_logic
- Evidence role tags: ["abstract_summary", "model_design_logic", "model_specification", "contribution_boundary", "novelty_audit"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: learn_model_design
- Agent use tags: ["draft_abstract", "learn_model_design", "design_regression_model", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: game_theory
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "model_contribution", "citation_support_logic", "title_structure"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "translation_syntax_risk", "indicator_first_prose_risk", "undefined_indicator_risk"]
- Paragraph function: abstract_purpose
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2013-2015
- Citation span: 2013;2014;2015
- Topic: equilibrium
- Topic tags: ["equilibrium", "insert", "about", "here", "income"]
- Attachment: 3VMBZ66P
- Parent attachment: 
- Record ID: a7053ea7a159-body-00001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3VMBZ66P/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3VMBZ66P/MARFÈ et al. 2017 - Income Insurance and the Equilibrium Term Structure of Equity.pdf

````text
Title: Income Insurance and the Equilibrium Term Structure of Equity
Channel: body
Page: 2
Section role: abstract
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: abstract_digest
Evidence role: abstract_summary
Agent use: draft_abstract
Model family: game_theory
Design risk: translation_style_risk
Contribution role: author_claimed_contribution
Quality risk: stale_literature_risk
Paragraph function: abstract_purpose
Logic progression: moderate
Citation support type: method_precedent
Section path: Abstract

This paper documents that GDP, wages and dividends are co-integrated but feature term-structures of risk respectively flat, increasing and decreasing. Income insurance within the firm from shareholders to workers explains those term-structures: distributional risk smooths wages and enhances the short-run risk of dividends. A simple general equilibrium model, where labor rigidity affects dividend dynamics and the price of short-run risk, reconciles standard asset pricing facts with the term-structures of equity premium and volatility and those of macroeconomic variables, at odds in leading models. Income insurance also helps to explain divide
````

### 9. Welfare consequences of sustainable finance

- Channel: body
- Page: 4
- Distance: strict_cache_score:21.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.385
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.386
- Document family tertiary: conceptual
- Document family quaternary: empirical
- Document family quinary: application
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.386
- Paper shape tertiary: conceptual
- Paper shape quaternary: empirical
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: theory
- Document structure confidence: 0.231
- Document structure tags: ["model", "theory", "framework", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.571
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: assumption_setup
- Content role primary: assumption_setup
- Content role secondary: model_setup
- Content role tags: ["assumption_setup", "model_setup", "method_procedure"]
- Evidence role: theoretical_assumption
- Evidence role primary: theoretical_assumption
- Evidence role secondary: model_setup
- Evidence role tags: ["theoretical_assumption", "model_setup", "method_design", "contribution_boundary", "novelty_audit"]
- Agent use: write_theory_assumptions
- Agent use primary: write_theory_assumptions
- Agent use secondary: write_model
- Agent use tags: ["write_theory_assumptions", "write_model", "explain_formula", "write_methods", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "method_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: model_setup
- Logic progression: fragmented
- Citation support type: citation_cluster
- Citation year range: 2009-2022
- Citation span: 2009;2017;2020;2022
- Topic: market
- Topic tags: ["market", "mandate", "first", "best", "welfare"]
- Attachment: UBHU73XM
- Parent attachment: 
- Record ID: 3dcb5390d3b8-body-00007
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UBHU73XM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UBHU73XM/Hong et al. 2023 - Welfare consequences of sustainable finance.pdf

````text
Title: Welfare consequences of sustainable finance
Channel: body
Page: 4
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: assumption_setup
Evidence role: theoretical_assumption
Agent use: write_theory_assumptions
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: fragmented
Citation support type: citation_cluster
Section path: Welfare Consequences of Sustainable Finance > Jinqiang Yang

Even though decarbonization capital is entirely unproductive, its disaster-risk mitigation benefits are such that as the mandated market economy decarbonizes, the aggregate risk of economic growth is reduced. Hence, investment, growth, and household welfare increase over time as the economy reaches steady state. Asset prices, including the stock-market risk premium and the aggregate Tobin's q, also favorably respond to the lower aggregate risk resulting from the accumulation of decarbonization capital. Our model offers a rationale for positive growth over the net-zero transition that does not require assumptions that renewabl
````

### 10. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: body
- Page: 6
- Distance: strict_cache_score:19.645
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: abstract_digest
- Content role tags: ["empirical_result", "abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: empirical_finding
- Evidence role tags: ["abstract_summary", "empirical_finding", "contribution_boundary", "novelty_audit", "citation_support"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: interpret_results
- Agent use tags: ["draft_abstract", "interpret_results", "audit_contribution", "audit_novelty", "audit_citation_logic"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "research_content_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "translation_syntax_risk", "indicator_first_prose_risk"]
- Paragraph function: abstract_purpose
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2016-2025
- Citation span: 2016;2019;2020;2021;2024;2025
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-body-00017
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: body
Page: 6
Section role: abstract
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: abstract_summary
Agent use: draft_abstract
Design risk: translation_style_risk
Contribution role: author_claimed_contribution
Quality risk: citation_cluster_risk
Paragraph function: abstract_purpose
Logic progression: moderate
Citation support type: citation_cluster
Section path: Pricing of Climate Risk Insurance: Regulation and Cross-Subsidies > ABSTRACT

Finally, our findings are relevant to the burgeoning literature on the implications of climate risk for households' finances. This literature shows that households bear climate risk directly through mortgage markets (Issler et al., 2020; Gete, Tsouderou, and Wacher, 2024; Collier and Ellis, 2024), real estate prices (Bernstein, Gustafson, and Lewis, 2019; Baldauf, Lorenzo, and Yannelis, 2020), and equity prices (Engle et al., 2020), and indirectly through labor markets (Kruttli, Tran, and Watugala, 2025) and discounts in municipal bond prices (Goldsmith-Pinkham et al., 2020). In a similar vein, our
````

### 11. Going underwater? Flood risk belief heterogeneity and coastal home price dynamics

- Channel: body
- Page: 3
- Distance: strict_cache_score:19.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.318
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.318
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.333
- Document structure tags: ["model", "results", "related_work", "conclusion", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: empirical_result
- Content role tags: ["model_setup", "empirical_result"]
- Evidence role: model_setup
- Evidence role primary: model_setup
- Evidence role secondary: empirical_finding
- Evidence role tags: ["model_setup", "empirical_finding", "novelty_audit", "contribution_boundary", "frontier_coverage"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: explain_formula
- Agent use tags: ["write_model", "explain_formula", "interpret_results", "audit_novelty", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "theory_contribution", "citation_support_logic", "mature_literature_warning"]
- Quality risk: pseudo_novelty_risk
- Quality risk tags: ["pseudo_novelty_risk", "stale_literature_risk", "claim_citation_mismatch", "thin_paragraph_risk", "fragmented_paragraph_risk"]
- Paragraph function: model_setup
- Logic progression: fragmented
- Citation support type: method_precedent
- Citation year range: 2001-2020
- Citation span: 2001;2017;2018;2019;2020
- Topic: flood
- Topic tags: ["flood", "going", "risk", "beliefs", "main"]
- Attachment: NMZK24MN
- Parent attachment: 
- Record ID: 7819ac26c521-body-00006
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NMZK24MN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NMZK24MN/Bakkensen et al. 2022 - Going underwater Flood risk belief heterogeneity and coastal home price dynamics.pdf

````text
Title: Going underwater? Flood risk belief heterogeneity and coastal home price dynamics
Channel: body
Page: 3
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_setup
Agent use: write_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: pseudo_novelty_risk
Paragraph function: model_setup
Logic progression: fragmented
Citation support type: method_precedent
Section path: Going Underwater? Flood Risk Belief Heterogeneity and Coastal Home Price Dynamics

These findings have important policy and welfare implications. We quantify the allocative inefficiency of agents with high amenity values for waterfront living being priced out of coastal areas by agents with lower amenity values but optimistic flood risk beliefs. We also consider distributional consequences of flood insurance policy reform. $^{4}$ The dominant insurer for flooding in the United States is the National Flood Insurance Program (NFIP). The need for NFIP reform is well established. For example, the program has been fiscally insolvent, owing 30.4 billion to the U.S. Treasury in 2017 (G
````

### 12. Climate impact investing

- Channel: body
- Page: 15
- Distance: strict_cache_score:19.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: review
- Research paradigm primary: review
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.5
- Document family: mixed
- Document family primary: review
- Document family secondary: theory
- Document family confidence: 0.286
- Document family tertiary: empirical
- Document family quaternary: methodology
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: review
- Paper shape secondary: theory
- Paper shape confidence: 0.286
- Paper shape tertiary: empirical
- Paper shape quaternary: methodology
- Paper shape quinary: application
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: related_work
- Document structure confidence: 0.154
- Document structure tags: ["appendix", "related_work", "theory", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.571
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: Management Science
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: formal_proposition
- Content role primary: formal_proposition
- Content role secondary: 
- Content role tags: ["formal_proposition"]
- Evidence role: model_derivation
- Evidence role primary: model_derivation
- Evidence role secondary: theoretical_proposition
- Evidence role tags: ["model_derivation", "theoretical_proposition", "contribution_boundary", "novelty_audit", "model_design_logic"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: write_theory_proposition
- Agent use tags: ["write_model", "write_theory_proposition", "audit_contribution", "audit_novelty", "learn_model_design"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_theory_derivation_context
- Table context role: none
- Formula context role: formula_theory_derivation_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: formalization_contribution
- Contribution role tags: ["formalization_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: citation_support
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: companies
- Topic tags: ["companies", "green", "equilibrium", "climate", "their"]
- Attachment: VNIKME2T
- Parent attachment: 
- Record ID: d4be5b4d86c7-body-00055
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VNIKME2T/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VNIKME2T/De Angelis et al. 2023 - Climate impact investing.pdf

Inline formula LaTeX preview:

````latex
$y_{\lambda} \in [0,1[$; $\psi_{t}$; $-\alpha y_{\lambda}\theta_{t}(\psi_{t})$
````

````text
Title: Climate impact investing
Channel: body
Page: 15
Section role: other
Document structure: appendix
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: formal_proposition
Evidence role: model_derivation
Agent use: write_model
Design risk: translation_style_risk
Contribution role: formalization_contribution
Quality risk: translation_syntax_risk
Paragraph function: citation_support
Logic progression: moderate
Citation support type: claim_support
Context role: formula_theory_derivation_context
Formula context role: formula_theory_derivation_context
Section path: Climate Impact Investing > 4. Equilibrium Emission Schedule

In the main case described by Lemma 1 where the market is not excessively brown, green investors are able to build a green portfolio in the absence of uncertainty. Therefore, $y_{\lambda} \in [0,1[$ , which means that uncertainty about future climate externalities pushes green investors to lower the risk of their portfolio by reducing their exposure toward green assets. The size of this effect scales with the degree of uncertainty: the larger the uncertainty, the more green investors decrease their allocation in green assets and increase their allocation in
````

### 13. The term structure of returns: Facts and theory

- Channel: body
- Page: 27
- Distance: strict_cache_score:19.595
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.297
- Document family tertiary: review
- Document family quaternary: methodology
- Document family quinary: policy
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.297
- Paper shape tertiary: review
- Paper shape quaternary: methodology
- Paper shape quinary: policy
- Document structure: theory
- Document structure primary: theory
- Document structure secondary: results
- Document structure confidence: 0.171
- Document structure tags: ["theory", "results", "abstract", "data", "implications"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: working_paper
- Document genre confidence: 0.714
- Document genre tags: ["research_article", "working_paper"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: 
- Content role tags: ["model_setup"]
- Evidence role: model_setup
- Evidence role primary: model_setup
- Evidence role secondary: contribution_boundary
- Evidence role tags: ["model_setup", "contribution_boundary", "novelty_audit", "model_design_logic", "model_derivation"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: explain_formula
- Agent use tags: ["write_model", "explain_formula", "audit_contribution", "audit_novelty", "learn_model_design"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2002-2015
- Citation span: 2002;2006;2014;2015
- Topic: term
- Topic tags: ["term", "models", "returns", "structure", "dividend"]
- Attachment: 9I7WUJ65
- Parent attachment: 
- Record ID: e8c9fd3e150b-body-00036
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/9I7WUJ65/rag_pack
- Zotero file: /Users/klause/Zotero/storage/9I7WUJ65/van Binsbergen et al. 2017 - The term structure of returns Facts and theory.pdf

````text
Title: The term structure of returns: Facts and theory
Channel: body
Page: 27
Section role: other
Document structure: theory
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_setup
Agent use: write_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: stale_literature_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Section path: NATIONAL BUREAU OF ECONOMIC RESEARCH 1050 Massachusetts Avenue Cambridge, MA 02138 June 2015 > 5. Asset Pricing Models with an Exogenous Stochastic Discount Factor

## 5.4. Heterogeneous Agent Models

The models discussed so far are all representative agent models. Lustig and Nieuwerburgh (2006) are the first to propose a heterogeneous-agents model that produces a downwardsloping term structure of dividend strip risk premia. Agents differ in their histories of labor income shocks. In the model, the risk sharing of income shocks is limited by the amount of housing collateral that agents have. Agents face both shocks to the wealth distribution, which fluctuates at the business cycle frequency, and shocks to housi
````

### 14. Carbon tail risk

- Channel: body
- Page: 2
- Distance: strict_cache_score:17.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.526
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.5
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: mixed
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.5
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: mixed
- Document structure: results
- Document structure primary: results
- Document structure secondary: data
- Document structure confidence: 0.288
- Document structure tags: ["results", "data", "model", "assumptions", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: method_procedure
- Content role primary: method_procedure
- Content role secondary: 
- Content role tags: ["method_procedure"]
- Evidence role: method_design
- Evidence role primary: method_design
- Evidence role secondary: contribution_boundary
- Evidence role tags: ["method_design", "contribution_boundary", "novelty_audit", "citation_support", "paper_structure"]
- Agent use: write_methods
- Agent use primary: write_methods
- Agent use secondary: audit_contribution
- Agent use tags: ["write_methods", "audit_contribution", "audit_novelty", "audit_citation_logic", "learn_dissertation_structure"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: method_contribution
- Contribution role tags: ["method_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 2016-2016
- Citation span: 2016
- Topic: carbon
- Topic tags: ["carbon", "option", "market", "selection", "equation"]
- Attachment: 257NWW2L
- Parent attachment: 
- Record ID: 5a9d7ef99108-body-00003
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/257NWW2L/rag_pack
- Zotero file: /Users/klause/Zotero/storage/257NWW2L/Ilhan et al. 2021 - Carbon tail risk.pdf

````text
Title: Carbon tail risk
Channel: body
Page: 2
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: method_procedure
Evidence role: method_design
Agent use: write_methods
Design risk: translation_style_risk
Contribution role: method_contribution
Quality risk: translation_syntax_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: claim_support
Section path: Carbon Tail Risk

In this paper, we test whether climate policy uncertainty is priced in the option market. $^{2}$ Specifically, we explore whether the cost of option protection against downside tail risks is larger for firms with more carbon-intense business models. We also explore whether the cost of option protection against increases in return volatility (variance risk) is larger for more carbon-intense firms. Our analysis builds on prior work documenting that political or regulatory uncertainty is priced in the option market. Notably, Kelly, Pastor, and Veronesi (2016, KPV hereafter) show that options which provide insurance against tail and variance risks are more expensive when general political uncertainty is higher. The be
````

### 15. Going underwater? Flood risk belief heterogeneity and coastal home price dynamics

- Channel: body
- Page: 24
- Distance: strict_cache_score:17.645
- Section role: other
- Section role primary: other
- Section role secondary: model
- Section role tags: ["other", "model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.318
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.318
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.333
- Document structure tags: ["model", "results", "related_work", "conclusion", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: 
- Content role tags: ["model_setup"]
- Evidence role: model_setup
- Evidence role primary: model_setup
- Evidence role secondary: contribution_boundary
- Evidence role tags: ["model_setup", "contribution_boundary", "novelty_audit", "model_design_logic", "model_derivation"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: explain_formula
- Agent use tags: ["write_model", "explain_formula", "audit_contribution", "audit_novelty", "learn_model_design"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1968-2017
- Citation span: 1968;2012;2013;2014;2017
- Topic: flood
- Topic tags: ["flood", "going", "risk", "beliefs", "main"]
- Attachment: NMZK24MN
- Parent attachment: 
- Record ID: 7819ac26c521-body-00038
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NMZK24MN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NMZK24MN/Bakkensen et al. 2022 - Going underwater Flood risk belief heterogeneity and coastal home price dynamics.pdf

````text
Title: Going underwater? Flood risk belief heterogeneity and coastal home price dynamics
Channel: body
Page: 24
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_setup
Agent use: write_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: citation_cluster
Section path: Going Underwater? Flood Risk Belief Heterogeneity and Coastal Home Price Dynamics > 1 Flood risk and beliefs

We solve for pricing dynamics through backwards iteration. We assume that effective flood risk beliefs will not diverge indefinitely. Over our model horizon of interest, arguably the most likely and interesting scenario forcing effective belief convergence is reform of the NFIP. Congress enacted the NFIP in 1968 in response to rising damages from flooding and limited private-market insurance take-up. To this day, NFIP remains the dominant insurer for flooding in the United States, with more than 5 million policies in force as of January 2017 covering more than $1.2 tril
````

### 16. Firm-level climate change exposure

- Channel: body
- Page: 21
- Distance: strict_cache_score:16.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.518
- Document family: methodology
- Document family primary: methodology
- Document family secondary: empirical
- Document family confidence: 0.449
- Document family tertiary: theory
- Document family quaternary: policy
- Document family quinary: conceptual
- Paper shape: methodology
- Paper shape primary: methodology
- Paper shape secondary: empirical
- Paper shape confidence: 0.449
- Paper shape tertiary: theory
- Paper shape quaternary: policy
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.495
- Document structure tags: ["data", "model", "results", "abstract", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: policy_report
- Document genre confidence: 0.8
- Document genre tags: ["research_article", "policy_report"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: measurement_design
- Content role primary: measurement_design
- Content role secondary: 
- Content role tags: ["measurement_design"]
- Evidence role: measurement_design
- Evidence role primary: measurement_design
- Evidence role secondary: index_measurement
- Evidence role tags: ["measurement_design", "index_measurement", "contribution_boundary", "novelty_audit", "citation_support"]
- Agent use: build_measurement_index
- Agent use primary: build_measurement_index
- Agent use secondary: validate_measurement
- Agent use tags: ["build_measurement_index", "validate_measurement", "write_methods", "write_variable_definition", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_measurement_context
- Table context role: none
- Formula context role: formula_measurement_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: measurement_validity_needed
- Design risk tags: ["measurement_validity_needed", "translation_style_risk"]
- Contribution role: measurement_contribution
- Contribution role tags: ["measurement_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk", "mechanical_rewrite_risk"]
- Paragraph function: citation_support
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2010-2019
- Citation span: 2010;2016;2019
- Topic: climate
- Topic tags: ["climate", "exposure", "change", "firms", "measures"]
- Attachment: D68BDVBN
- Parent attachment: 
- Record ID: d6783edda3be-body-00037
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/D68BDVBN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/D68BDVBN/Sautner et al. 2023 - Firm-level climate change exposure.pdf

Inline formula LaTeX preview:

````latex
$^{Reg}_{TotalEnergies}$; $^{Reg}_{ExxonMobil}$; $^{Opp}_{TotalEnergies}$; $^{Opp}_{ExxonMobil}$
````

````text
Title: Firm-level climate change exposure
Channel: body
Page: 21
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: measurement_design
Evidence role: measurement_design
Agent use: build_measurement_index
Design risk: measurement_validity_needed
Contribution role: measurement_contribution
Quality risk: translation_syntax_risk
Paragraph function: citation_support
Logic progression: moderate
Citation support type: literature_stream
Context role: formula_measurement_context
Formula context role: formula_measurement_context
Section path: The Journal of Finance® > Industry Distribution of Climate Change Exposure Measures

average regulatory exposure since 2010, TotalEnergies' score is similar to that of ExxonMobil (CCExposure $^{Reg}_{TotalEnergies}$ = 0.21 vs. CCExposure $^{Reg}_{ExxonMobil}$ = 0.18), but the French oil major exhibits much higher average opportunity exposure (CCExposure $^{Opp}_{TotalEnergies}$ = 1.13 vs. CCExposure $^{Opp}_{ExxonMobil}$ = 0.15). This divergence reflects a broader perception in the market about the extent to which these firms embrace renewable energy and the net-zero transition in their business mod
````

### 17. Welfare consequences of sustainable finance

- Channel: body
- Page: 5
- Distance: strict_cache_score:16.595
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.385
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.386
- Document family tertiary: conceptual
- Document family quaternary: empirical
- Document family quinary: application
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.386
- Paper shape tertiary: conceptual
- Paper shape quaternary: empirical
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: theory
- Document structure confidence: 0.231
- Document structure tags: ["model", "theory", "framework", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.571
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: 
- Content role tags: ["model_setup"]
- Evidence role: model_specification
- Evidence role primary: model_specification
- Evidence role secondary: model_design_logic
- Evidence role tags: ["model_specification", "model_design_logic", "model_setup", "contribution_boundary", "novelty_audit"]
- Agent use: design_regression_model
- Agent use primary: design_regression_model
- Agent use secondary: learn_model_design
- Agent use tags: ["design_regression_model", "learn_model_design", "write_model", "explain_formula", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_regression_model_context
- Table context role: none
- Formula context role: formula_regression_model_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: method_precedent
- Citation year range: 2011-2013
- Citation span: 2011;2013
- Topic: market
- Topic tags: ["market", "mandate", "first", "best", "welfare"]
- Attachment: UBHU73XM
- Parent attachment: 
- Record ID: 3dcb5390d3b8-body-00010
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/UBHU73XM/rag_pack
- Zotero file: /Users/klause/Zotero/storage/UBHU73XM/Hong et al. 2023 - Welfare consequences of sustainable finance.pdf

Inline formula LaTeX preview:

````latex
$(d\mathcal{J}_{t}=1)$; $(1-Z)$; $K_{t-}$; $Z\in(0,1)$; $S_{t}$; $dJ_{t}=0$; $\Xi(Z)$; $\xi(Z)$
````

````text
Title: Welfare consequences of sustainable finance
Channel: body
Page: 5
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_specification
Agent use: design_regression_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: translation_syntax_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: method_precedent
Context role: formula_regression_model_context
Formula context role: formula_regression_model_context
Section path: Welfare Consequences of Sustainable Finance > 2 Firm production and productive capital (K) accumulation

An arriving jump $(d\mathcal{J}_{t}=1)$ permanently destroys a stochastic fraction $(1-Z)$ of the firm's capital stock $K_{t-}$ , as $Z\in(0,1)$ is the recovery fraction. (If a shock destroyed 15% of capital stock, for example, we would have Z=0.85.) There is no limit to the number of these weather disaster shocks. If a jump does not arrive in state $S_{t}$ , that is, $dJ_{t}=0$ , the third term disappears. Let $\Xi(Z)$ and $\xi(Z)$ denote the cumulative distribution function (cdf) and proba
````

### 18. Mitigating disaster risks in the age of climate change

- Channel: body
- Page: 19
- Distance: strict_cache_score:16.595
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: mixed
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.25
- Document family: theory
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.315
- Document family tertiary: empirical
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.315
- Paper shape tertiary: empirical
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: appendix
- Document structure confidence: 0.282
- Document structure tags: ["model", "appendix", "implications", "theory", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Econometrica
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: data_description
- Content role primary: data_description
- Content role secondary: 
- Content role tags: ["data_description"]
- Evidence role: data_source
- Evidence role primary: data_source
- Evidence role secondary: data_variable_definition
- Evidence role tags: ["data_source", "data_variable_definition", "variable_role_map", "variable_definition", "contribution_boundary"]
- Agent use: extract_data_sources
- Agent use primary: extract_data_sources
- Agent use secondary: write_methods
- Agent use tags: ["extract_data_sources", "write_methods", "audit_variable_roles", "design_regression_model", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: data_contribution
- Contribution role tags: ["data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: sample_only_contribution_risk
- Quality risk tags: ["sample_only_contribution_risk", "translation_syntax_risk"]
- Paragraph function: citation_support
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2014-2014
- Citation span: 2014
- Topic: market
- Topic tags: ["market", "first", "best", "optimization", "equilibrium"]
- Attachment: VZ4DY4MA
- Parent attachment: 
- Record ID: 9d91b28da9d6-body-00044
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VZ4DY4MA/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VZ4DY4MA/Hong et al. 2023 - Mitigating disaster risks in the age of climate change.pdf

````text
Title: Mitigating disaster risks in the age of climate change
Channel: body
Page: 19
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Econometrica
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: data_description
Evidence role: data_source
Agent use: extract_data_sources
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: data_contribution
Quality risk: sample_only_contribution_risk
Paragraph function: citation_support
Logic progression: moderate
Citation support type: literature_stream
Section path: Source of Externality: Technology Reducing Tail Risk of the Damage Distribution $\Xi(Z)$ for All Firms Inline formula LaTeX: $\Xi(Z)$ > 1. Frequencies of Landfalls and Spendings on Flood Control

The primary adaptation for countries in our sample is government flood control budgets. Unlike the landfall data, such data is not readily available. We hand collected data on government flood control budgets based on public sources by focusing on countries in the West Pacific (including Oceania), which according to Table I faces the most frequent tropical cyclone landfalls. We are able to obtain through various sources 72 country-year observations of government flood cont
````

### 19. Does the stock market fully value intangibles? Employee satisfaction and equity prices

- Channel: body
- Page: 1
- Distance: strict_cache_score:16.595
- Section role: abstract
- Section role primary: abstract
- Section role secondary: 
- Section role tags: ["abstract"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.595
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.57
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: mixed
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.57
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: mixed
- Document structure: abstract
- Document structure primary: abstract
- Document structure secondary: results
- Document structure confidence: 0.19
- Document structure tags: ["abstract", "results", "data", "related_work", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Financial Economics
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: abstract_digest
- Content role primary: abstract_digest
- Content role secondary: 
- Content role tags: ["abstract_digest"]
- Evidence role: abstract_summary
- Evidence role primary: abstract_summary
- Evidence role secondary: variable_role_map
- Evidence role tags: ["abstract_summary", "variable_role_map", "variable_definition", "contribution_boundary", "novelty_audit"]
- Agent use: draft_abstract
- Agent use primary: draft_abstract
- Agent use secondary: audit_variable_roles
- Agent use tags: ["draft_abstract", "audit_variable_roles", "design_regression_model", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: control_variable
- Variable role tags: ["control_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: author_claimed_contribution
- Contribution role tags: ["author_claimed_contribution", "claim_unverified", "citation_support_logic", "paper_outline_logic"]
- Quality risk: list_like_prose_risk
- Quality risk tags: ["list_like_prose_risk", "parallel_phrase_noise", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: abstract_purpose
- Logic progression: fragmented
- Citation support type: literature_stream
- Citation year range: 1984-2011
- Citation span: 1984;2009;2011
- Topic: satisfaction
- Topic tags: ["satisfaction", "stock", "value", "returns", "employee"]
- Attachment: RXMRRUN8
- Parent attachment: 
- Record ID: e3329c59af48-body-00001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RXMRRUN8/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RXMRRUN8/Edmans et al. 2011 - Does the stock market fully value intangibles Employee satisfaction and equity prices.pdf

````text
Title: Does the stock market fully value intangibles? Employee satisfaction and equity prices
Channel: body
Page: 1
Section role: abstract
Document structure: abstract
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Financial Economics
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: abstract_digest
Evidence role: abstract_summary
Agent use: draft_abstract
Variable role: control_variable
Design risk: translation_style_risk
Contribution role: author_claimed_contribution
Quality risk: list_like_prose_risk
Paragraph function: abstract_purpose
Logic progression: fragmented
Citation support type: literature_stream
Section path: Abstract

This paper analyzes the relationship between employee satisfaction and long-run stock returns. A value-weighted portfolio of the “100 Best Companies to Work For in America” earned an annual four-factor alpha of 3.5% from 1984 to 2009, and 2.1% above industry benchmarks. The results are robust to controls for firm characteristics, different weighting methodologies, and the removal of outliers. The Best Companies also exhibited significantly more positive earnings surprises and announcement returns. These findings have three main implications. First, consistent with human capital-centered theories of t
````

### 20. Going underwater? Flood risk belief heterogeneity and coastal home price dynamics

- Channel: body
- Page: 27
- Distance: strict_cache_score:16.145
- Section role: model
- Section role primary: model
- Section role secondary: 
- Section role tags: ["model"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.318
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.318
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.333
- Document structure tags: ["model", "results", "related_work", "conclusion", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: method_procedure
- Content role tags: ["model_setup", "method_procedure", "empirical_result"]
- Evidence role: model_setup
- Evidence role primary: model_setup
- Evidence role secondary: method_design
- Evidence role tags: ["model_setup", "method_design", "empirical_finding", "contribution_boundary", "novelty_audit"]
- Agent use: write_model
- Agent use primary: write_model
- Agent use secondary: explain_formula
- Agent use tags: ["write_model", "explain_formula", "write_methods", "interpret_results", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "method_contribution", "theory_contribution", "citation_support_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "thin_paragraph_risk", "fragmented_paragraph_risk", "paragraph_coherence_risk"]
- Paragraph function: model_setup
- Logic progression: fragmented
- Citation support type: citation_cluster
- Citation year range: 2000-2050
- Citation span: 2000;2011;2014;2017;2030;2050
- Topic: flood
- Topic tags: ["flood", "going", "risk", "beliefs", "main"]
- Attachment: NMZK24MN
- Parent attachment: 
- Record ID: 7819ac26c521-body-00044
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NMZK24MN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NMZK24MN/Bakkensen et al. 2022 - Going underwater Flood risk belief heterogeneity and coastal home price dynamics.pdf

````text
Title: Going underwater? Flood risk belief heterogeneity and coastal home price dynamics
Channel: body
Page: 27
Section role: model
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: model_setup
Agent use: write_model
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: model_setup
Logic progression: fragmented
Citation support type: citation_cluster
Section path: Going Underwater? Flood Risk Belief Heterogeneity and Coastal Home Price Dynamics > 3 Model calibration

3.3.1 Flood risk changes. We quantify future flood risk changes based on probabilistic SLR projections by Kopp et al. (2014, 2017) and on corresponding flood frequency amplification factors (AFs) estimated by Buchanan et al. (2017). These studies are widely used in both policy and academic analyses. $^{32}$ In addition to this section, see the Internet Appendix for greater detail on flood frequency AFs and our procedure for estimating future flood risk. For Newport, RI, Kopp et al. (2014) project median SLR of 20 cm by 2030 and 38 cm by 2050 in a business-as-usual, or high
````

### 21. The importance of climate risks for institutional investors

- Channel: body
- Page: 6
- Distance: strict_cache_score:16.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: application
- Research paradigm confidence: 0.364
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.212
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.212
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: application
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: conclusion
- Document structure confidence: 0.148
- Document structure tags: ["appendix", "conclusion", "model", "references", "related_work"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: literature_map
- Content role primary: literature_map
- Content role secondary: 
- Content role tags: ["literature_map"]
- Evidence role: literature_synthesis
- Evidence role primary: literature_synthesis
- Evidence role secondary: survey_taxonomy
- Evidence role tags: ["literature_synthesis", "survey_taxonomy", "review_synthesis", "novelty_audit", "contribution_boundary"]
- Agent use: write_literature_review
- Agent use primary: write_literature_review
- Agent use secondary: map_literature_taxonomy
- Agent use tags: ["write_literature_review", "map_literature_taxonomy", "audit_novelty", "audit_contribution", "position_research_gap"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: frontier_map
- Contribution role tags: ["frontier_map", "citation_support_logic", "paper_outline_logic"]
- Quality risk: claim_citation_mismatch
- Quality risk tags: ["claim_citation_mismatch", "translation_syntax_risk"]
- Paragraph function: literature_positioning
- Logic progression: moderate
- Citation support type: claim_support
- Citation year range: 2013-2018
- Citation span: 2013;2018
- Topic: climate
- Topic tags: ["climate", "risk", "risks", "characteristics", "investor"]
- Attachment: RC5IJK5X
- Parent attachment: 
- Record ID: 8c27c796d65a-body-00011
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RC5IJK5X/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RC5IJK5X/Krueger et al. 2020 - The importance of climate risks for institutional investors.pdf

````text
Title: The importance of climate risks for institutional investors
Channel: body
Page: 6
Section role: other
Document structure: appendix
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: literature_map
Evidence role: literature_synthesis
Agent use: write_literature_review
Design risk: translation_style_risk
Contribution role: frontier_map
Quality risk: claim_citation_mismatch
Paragraph function: literature_positioning
Logic progression: moderate
Citation support type: claim_support
Section path: The Importance of Climate Risks for Institutional Investors

We find that investors that are more concerned about the financial effects of climate risks engage firms along more dimensions. Larger investors also engage firms across a wider range of channels, possibly because they have more resources to engage and they have larger firm holdings. The latter reduces free-rider concerns and implies stronger engagement incentives (Dimson, Karakaş, and Li 2018).

The survey's fourth section addresses the implications of climate risks for asset pricing. Understanding institutional investors' perceptions of any potential mispricing is particularly relevant as they likely act as
````

### 22. Climate change, the food problem, and the challenge of adaptation through sectoral reallocation

- Channel: body
- Page: 33
- Distance: strict_cache_score:15.645
- Section role: estimation
- Section role primary: estimation
- Section role secondary: 
- Section role tags: ["estimation"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.3
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.3
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.24
- Document structure tags: ["model", "data", "results", "estimation", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Political Economy
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: robustness_check
- Content role tags: ["empirical_result", "robustness_check", "estimation_design"]
- Evidence role: robustness_evidence
- Evidence role primary: robustness_evidence
- Evidence role secondary: empirical_table
- Evidence role tags: ["robustness_evidence", "empirical_table", "estimation_strategy", "empirical_finding", "contribution_boundary"]
- Agent use: write_robustness
- Agent use primary: write_robustness
- Agent use secondary: interpret_results
- Agent use tags: ["write_robustness", "interpret_results", "write_methods", "write_identification", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: table_robustness_context
- Formula context role: none
- Empirical context role: robustness
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk", "translation_syntax_risk"]
- Paragraph function: data_method
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 2017-2019
- Citation span: 2017;2018;2019
- Topic: countries
- Topic tags: ["countries", "change", "agricultural", "climate", "productivity"]
- Attachment: RET7DZJH
- Parent attachment: 
- Record ID: 397c9df58f14-body-00062
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RET7DZJH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RET7DZJH/Nath et al. 2025 - Climate change, the food problem, and the challenge of adaptation through sectoral reallocation.pdf

````text
Title: Climate change, the food problem, and the challenge of adaptation through sectoral reallocation
Channel: body
Page: 33
Section role: estimation
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Political Economy
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: robustness_evidence
Agent use: write_robustness
Design risk: translation_style_risk
Contribution role: research_content_contribution
Quality risk: citation_cluster_risk
Paragraph function: data_method
Logic progression: moderate
Citation support type: citation_cluster
Table context role: table_robustness_context
Empirical context role: robustness
Section path: Climate Change, The Food Problem, and the Challenge of Adaptation through Sectoral Reallocation > 5 Accounting for Baseline Economic Growth

Second, the effects of openness to trade vary substantially across countries. For 40 countries representing 15% of the global population, WTP to avoid climate change as a share of GDP is higher in the low trade cost scenario. $^{41}$ The intuition for this result is as follows. When trade barriers are high and local consumption depends mostly on local production, the effects of deteriorating productivity are also con
````

### 23. Climate risk and capital structure

- Channel: body
- Page: 5
- Distance: strict_cache_score:15.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.714
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.593
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: mixed
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.593
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: mixed
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.362
- Document structure tags: ["data", "results", "abstract", "assumptions", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Management Science
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: 
- Content role tags: ["empirical_result"]
- Evidence role: empirical_finding
- Evidence role primary: empirical_finding
- Evidence role secondary: variable_role_map
- Evidence role tags: ["empirical_finding", "variable_role_map", "variable_definition", "contribution_boundary", "novelty_audit"]
- Agent use: interpret_results
- Agent use primary: interpret_results
- Agent use secondary: audit_variable_roles
- Agent use tags: ["interpret_results", "audit_variable_roles", "design_regression_model", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: measurement_variable
- Variable role tags: ["measurement_variable"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "citation_not_systematic_risk", "translation_syntax_risk"]
- Paragraph function: empirical_finding
- Logic progression: moderate
- Citation support type: citation_cluster
- Citation year range: 1994-2023
- Citation span: 1994;2008;2009;2015;2016;2017;2019;2023
- Topic: climate
- Topic tags: ["climate", "risk", "leverage", "effect", "firm"]
- Attachment: 7Q87872C
- Parent attachment: 
- Record ID: 555f062a0214-body-00015
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7Q87872C/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7Q87872C/Ginglinger et al. 2023 - Climate risk and capital structure.pdf

````text
Title: Climate risk and capital structure
Channel: body
Page: 5
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_finding
Agent use: interpret_results
Variable role: measurement_variable
Design risk: translation_style_risk
Contribution role: research_content_contribution
Quality risk: citation_cluster_risk
Paragraph function: empirical_finding
Logic progression: moderate
Citation support type: citation_cluster
Section path: Climate Risk and Capital Structure > 1. Climate Risks and Operating Costs

Third, our paper is also related to the literature that examines the impact of operating costs on firms' financial leverage. Physical climate risks may increase operating costs (climate resilience expenses, costs related to operational disruptions, supply chain changes, insurance premiums), which could lead to a substitution effect between operating and financial leverage. Several authors examine various types of operating costs and risks and find a negative relationship between operating leverage and financial leverage (Petersen 1994, Reinartz and Schmid 2016, Chen et al. 2019, Kahl et al. 2019)
````

### 24. Demanding innovation: the impact of consumer subsidies on solar panel production costs

- Channel: body
- Page: 11
- Distance: strict_cache_score:15.595
- Section role: other
- Section role primary: model
- Section role secondary: other
- Section role tags: ["model", "other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.406
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.39
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: policy
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.39
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: policy
- Document structure: model
- Document structure primary: model
- Document structure secondary: estimation
- Document structure confidence: 0.189
- Document structure tags: ["model", "estimation", "appendix", "results", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Management Science
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: estimation_design
- Content role primary: estimation_design
- Content role secondary: model_setup
- Content role tags: ["estimation_design", "model_setup"]
- Evidence role: estimation_strategy
- Evidence role primary: estimation_strategy
- Evidence role secondary: model_setup
- Evidence role tags: ["estimation_strategy", "model_setup", "contribution_boundary", "novelty_audit", "model_design_logic"]
- Agent use: write_identification
- Agent use primary: write_identification
- Agent use secondary: explain_formula
- Agent use tags: ["write_identification", "explain_formula", "write_model", "write_methods", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: formula_estimator_context
- Table context role: none
- Formula context role: formula_estimator_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: translation_syntax_risk
- Quality risk tags: ["translation_syntax_risk"]
- Paragraph function: model_setup
- Logic progression: moderate
- Citation support type: literature_stream
- Citation year range: 2012-2013
- Citation span: 2012;2013
- Topic: subsidies
- Topic tags: ["subsidies", "solar", "innovation", "first", "second"]
- Attachment: 773SGQ7E
- Parent attachment: 
- Record ID: 82a93b7bf0e6-body-00022
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/773SGQ7E/rag_pack
- Zotero file: /Users/klause/Zotero/storage/773SGQ7E/Gerarden et al. 2023 - Demanding innovation the impact of consumer subsidies on solar panel production costs.pdf

Inline formula LaTeX preview:

````latex
$s_{it}$; $\omega_{it}$; $Q_{mt}$; $P_{mt}$; $Q_{m}(\cdot)$; $d_{mt}(S_{mt})$; $S_{mt}$
````

````text
Title: Demanding innovation: the impact of consumer subsidies on solar panel production costs
Channel: body
Page: 11
Section role: other
Section role primary: model
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: estimation_design
Evidence role: estimation_strategy
Agent use: write_identification
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: translation_syntax_risk
Paragraph function: model_setup
Logic progression: moderate
Citation support type: literature_stream
Context role: formula_estimator_context
Formula context role: formula_estimator_context
Section path: Demanding Innovation: The Impact of Consumer Subsidies on Solar Panel Production Costs* > 1 Demand

Inline formula LaTeX: $s_{it}$; $s_{it}$; $\omega_{it}$

## 3.1 Demand

Consumers demand electricity, a prototypical homogeneous good. Solar panels are one potential source of electricity. I assume that consumers do not have preferences over solar panels per se, but instead have preferences over the electricity generating capacity of undifferentiated solar panels (in Watts). $^{23}$ I refer to this final good as “solar panels” throughout the paper.
````

## Table evidence

### 1. CLIMATEBERT: a pretrained language model for climate-related text

- Channel: table
- Page: 10
- Distance: strict_cache_score:19.105
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.324
- Document family: mixed
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.298
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.298
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.377
- Document structure tags: ["model", "data", "abstract", "appendix", "background"]
- Document genre: working_paper
- Document genre primary: working_paper
- Document genre secondary: research_article
- Document genre confidence: 0.667
- Document genre tags: ["working_paper", "research_article"]
- Document language: en
- Record language: en
- Publication: SSRN Electronic Journal
- Authority tier: working_paper (55)
- Authority scope: working_paper
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: False
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_evidence
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: debate_position
- Content role tags: ["empirical_result", "debate_position", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "debate_position", "table_blueprint"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_commentary_position", "learn_table_blueprint", "audit_contribution"]
- Table role: other
- Table spec family: other
- Table design role: other
- Table style signature: other|other|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "viewpoint_contribution", "research_content_contribution", "citation_support_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: claim_support
- Citation year range: 2017-2019
- Citation span: 2017;2019
- Topic: language
- Topic tags: ["language", "climate", "related", "climatebert", "text"]
- Attachment: KP8UFUF2
- Parent attachment: 
- Record ID: 3a70f11190ed-table-00029
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/KP8UFUF2/rag_pack
- Zotero file: /Users/klause/Zotero/storage/KP8UFUF2/Webersinke et al. 2022 - CLIMATEBERT a pretrained language model for climate-related text.pdf

````text
Title: CLIMATEBERT: a pretrained language model for climate-related text
Channel: table
Page: 10
Section role: other
Document structure: model
Document genre: working_paper
Document language: en
Record language: en
Publication: SSRN Electronic Journal
Authority tier: working_paper
Source use role: en_evidence
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: other
Table design role: other
Table caption: Table 11: Examples for the annotation task sentiment (Opportunity/Neutral/Risk).
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: claim_support
Section path: CLIMATEBERT: A Pretrained Language Model for Climate-Related Text > C Added Tokens

Table caption: Table 11: Examples for the annotation task sentiment (Opportunity/Neutral/Risk).

Markdown table:
| Label | Examples |
| --- | --- |
| Opportunity | Grid & Infrastructure and Retail – today represent the energy world of tomorrow. We rank among Europe's market leaders in the grid and retail business and have leading positions in renewables. We intend to spend a total of between Euro 6.5 billion and Euro 7.0 billion in capital throughout the Gro
````

### 2. Foreign currency for long-term investors

- Channel: table
- Page: 35
- Distance: strict_cache_score:9.565
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: application
- Research paradigm confidence: 0.286
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.295
- Document family tertiary: application
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.295
- Paper shape tertiary: application
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.195
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "commentary"]
- Document language: en
- Record language: en
- Publication: The Economic Journal
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: style_template
- Content role tags: ["empirical_result", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "table_blueprint", "specification_family"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "audit_contribution", "audit_novelty"]
- Table role: other
- Table spec family: other
- Table design role: other
- Table style signature: other|other|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2000-2000
- Citation span: 2000
- Topic: currency
- Topic tags: ["currency", "term", "foreign", "real", "rate"]
- Attachment: 8TVR6DES
- Parent attachment: 
- Record ID: 6a2db57ea26a-table-00052
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8TVR6DES/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8TVR6DES/Campbell et al. 2003 - Foreign currency for long‐term investors.pdf

````text
Title: Foreign currency for long-term investors
Channel: table
Page: 35
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Economic Journal
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: other
Table design role: other
Table caption: Portfolio Allocation Results: US and Germany TABLE 6
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: literature_stream

Table caption: Portfolio Allocation Results: US and Germany TABLE 6

Markdown table:
| Domestic US, Foreign Germany |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- |
|  |  | Relative Risk Aversion |  |  | Min. Short-Term Variance |
|  |  | 1 | 5 | 2000 | Min. Short-Term Variance |
| Unrestricted VAR | Domestic | 50.0 | 39.9 | 35.1 | 99.7 |
| Unrestricted VAR | Foreign | 50.0 | 60.1 | 64.9 | 0.3 |
| UIP | Domestic | 50.0 | 39.3 | 36.6 | 99.7 |
| UIP | Foreign | 50.0 | 60.7 | 63.4 | 0.3 |
| Domestic Germany, Foreign US |  |  |  |  |  |
|  |  | Relative Risk Aversion |  |  | Min. Short-Te
````

### 3. Foreign currency for long-term investors

- Channel: table
- Page: 36
- Distance: strict_cache_score:9.565
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: application
- Research paradigm confidence: 0.286
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.295
- Document family tertiary: application
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.295
- Paper shape tertiary: application
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.195
- Document structure tags: ["data", "model", "abstract", "appendix", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "commentary"]
- Document language: en
- Record language: en
- Publication: The Economic Journal
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: style_template
- Content role tags: ["empirical_result", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "table_blueprint", "specification_family"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "audit_contribution", "audit_novelty"]
- Table role: other
- Table spec family: other
- Table design role: other
- Table style signature: other|other|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2000-2000
- Citation span: 2000
- Topic: currency
- Topic tags: ["currency", "term", "foreign", "real", "rate"]
- Attachment: 8TVR6DES
- Parent attachment: 
- Record ID: 6a2db57ea26a-table-00053
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/8TVR6DES/rag_pack
- Zotero file: /Users/klause/Zotero/storage/8TVR6DES/Campbell et al. 2003 - Foreign currency for long‐term investors.pdf

````text
Title: Foreign currency for long-term investors
Channel: table
Page: 36
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Economic Journal
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: other
Table design role: other
Table caption: Portfolio Allocation Results: US and Japan TABLE 7
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: literature_stream

Table caption: Portfolio Allocation Results: US and Japan TABLE 7

Markdown table:
| Domestic US, Foreign Japan |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- |
|  |  | Relative Risk Aversion |  |  | Min. Short-Term Variance |
|  |  | 1 | 5 | 2000 | Min. Short-Term Variance |
| Unrestricted VAR | Domestic | 50.0 | 74.0 | 88.1 | 100.1 |
| Unrestricted VAR | Foreign | 50.0 | 26.0 | 11.9 | -0.1 |
| UIP | Domestic | 50.0 | 82.6 | 90.8 | 100.1 |
| UIP | Foreign | 50.0 | 17.4 | 9.2 | -0.1 |
| Domestic Japan, Foreign US |  |  |  |  |  |
|  |  | Relative Risk Aversion |  |  | Min. Short-Term Va
````

### 4. The time-varying performance of UK analyst recommendation revisions: Do market conditions matter?

- Channel: table
- Page: 24
- Distance: strict_cache_score:9.065
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.538
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.491
- Document family tertiary: simulation
- Document family quaternary: theory
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.491
- Paper shape tertiary: simulation
- Paper shape quaternary: theory
- Paper shape quinary: review
- Document structure: results
- Document structure primary: results
- Document structure secondary: simulation
- Document structure confidence: 0.183
- Document structure tags: ["results", "simulation", "abstract", "assumptions", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Financial Markets, Institutions and Instruments
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: policy_recommendation
- Content role primary: policy_recommendation
- Content role secondary: style_template
- Content role tags: ["policy_recommendation", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "policy_implication", "table_blueprint", "specification_family"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_policy_implications", "learn_table_blueprint", "audit_contribution"]
- Table role: appendix_table
- Table spec family: other
- Table design role: appendix
- Table style signature: other|appendix|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "context_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1995-2007
- Citation span: 1995;1996;1997;1998;1999;2000;2001;2002;2003;2004;2005;2006
- Topic: market
- Topic tags: ["market", "conditions", "performance", "recommendation", "time"]
- Attachment: PYUUHCIH
- Parent attachment: 
- Record ID: 736dcd4b850d-table-00056
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PYUUHCIH/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PYUUHCIH/Su et al. 2020 - The time-varying performance of UK analyst recommendation revisions Do market conditions matter.pdf

````text
Title: The time-varying performance of UK analyst recommendation revisions: Do market conditions matter?
Channel: table
Page: 24
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Financial Markets, Institutions and Instruments
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: policy_recommendation
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: appendix_table
Table specification family: other
Table design role: appendix
Table caption: APPENDIX A: THE DISTRIBUTION OF UK ANALYST RECOMMENDATIONS
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster

Table caption: APPENDIX A: THE DISTRIBUTION OF UK ANALYST RECOMMENDATIONS

Markdown table:
| Year | No. of firms covered | No. of broke- rage houses | Average duration | Average rating | No. of analyst recommendations | Analyst recommendation frequency |  |  |  |  |  |  |  |  |  |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Year | No. of firms covered | No. of broke- rage houses | Average duration | Average rating | No. of analy
````

### 5. The risk-adjusted carbon price

- Channel: table
- Page: 78
- Distance: strict_cache_score:6.095
- Section role: results
- Section role primary: results
- Section role secondary: appendix
- Section role tags: ["results", "appendix"]
- Research paradigm: theory
- Research paradigm primary: theory
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.435
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.369
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.369
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: appendix
- Document structure primary: appendix
- Document structure secondary: derivation
- Document structure confidence: 0.19
- Document structure tags: ["appendix", "derivation", "model", "references", "robustness"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: theory_article
- Document genre confidence: 0.833
- Document genre tags: ["research_article", "theory_article"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: style_template
- Content role tags: ["empirical_result", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "appendix_detail", "table_blueprint"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "write_methods", "learn_table_blueprint", "audit_contribution"]
- Table role: other
- Table spec family: other
- Table design role: other
- Table style signature: other|other|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: claim_support
- Citation year range: unknown-unknown
- Citation span: 
- Topic: risk
- Topic tags: ["risk", "carbon", "scc", "climate", "damage"]
- Attachment: 4XI8I635
- Parent attachment: 
- Record ID: 83f4ada6fce8-table-00062
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/4XI8I635/rag_pack
- Zotero file: /Users/klause/Zotero/storage/4XI8I635/Van den Bremer et al. 2021 - The risk-adjusted carbon price.pdf

````text
Title: The risk-adjusted carbon price
Channel: table
Page: 78
Section role: results
Document structure: appendix
Document genre: research_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: other
Table design role: other
Table caption: TABLE G1 – ACCURACY OF RESULT 3 COMPARED TO RESULT 1
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other
Citation support type: claim_support
Section path: D.2. Evolution equations for $\hat{K}$ and $\hat{E}$ Inline formula LaTeX: $\hat{K}$; $\hat{E}$ > Appendix G: Accuracy of Results 3 (For Online Publication)

Table caption: TABLE G1 – ACCURACY OF RESULT 3 COMPARED TO RESULT 1

Markdown table:
| Impatience $\rho$ [/year] | 5.8% | 1.5% | 0.1% | 0.1% | 0.1% |
| --- | --- | --- | --- | --- | --- |
| Economic volatility $\sigma_{K}$ [/year $^{1/2}$ ] | 12% | 12% | 1.5% | 1.5% | 1.5% |
| Damages | Proportional | Proportional | Proportional | Convex | Highly convex (AS12) |
| Total error in risk-adjusted SCC | -0.02% | -2.0% | 0.73% | 1.9% | -1.3% |

LaTeX tabular:
\begin{tabular}{ll
````

### 6. Multi-period experimental asset markets with distinct fundamental value regimes

- Channel: table
- Page: 14
- Distance: strict_cache_score:3.065
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.522
- Document family: empirical
- Document family primary: empirical
- Document family secondary: application
- Document family confidence: 0.534
- Document family tertiary: conceptual
- Document family quaternary: review
- Document family quinary: methodology
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: application
- Paper shape confidence: 0.534
- Paper shape tertiary: conceptual
- Paper shape quaternary: review
- Paper shape quinary: methodology
- Document structure: experiment
- Document structure primary: experiment
- Document structure secondary: framework
- Document structure confidence: 0.226
- Document structure tags: ["experiment", "framework", "results", "abstract", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The International Journal of Advanced Manufacturing Technology
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: style_template
- Content role tags: ["empirical_result", "style_template"]
- Evidence role: empirical_table
- Evidence role primary: empirical_table
- Evidence role secondary: table_style
- Evidence role tags: ["empirical_table", "table_style", "empirical_finding", "table_blueprint", "specification_family"]
- Agent use: learn_empirical_table_style
- Agent use primary: learn_empirical_table_style
- Agent use secondary: interpret_results
- Agent use tags: ["learn_empirical_table_style", "interpret_results", "learn_table_blueprint", "audit_contribution", "audit_novelty"]
- Table role: other
- Table spec family: other
- Table design role: other
- Table style signature: other|other|n|latex
- Formula role: none
- Context binding: none
- Context match type: none
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk", "mixed_table_style_noise"]
- Contribution role: empirical_table_blueprint
- Contribution role tags: ["empirical_table_blueprint", "research_content_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: markets
- Topic tags: ["markets", "fundamental", "value", "fvs", "regimes"]
- Attachment: QUUJVQXB
- Parent attachment: 
- Record ID: 829ef41ed4a2-table-00027
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/QUUJVQXB/rag_pack
- Zotero file: /Users/klause/Zotero/storage/QUUJVQXB/Fassas et al. 2015 - Multi-period experimental asset markets with distinct fundamental value regimes.pdf

````text
Title: Multi-period experimental asset markets with distinct fundamental value regimes
Channel: table
Page: 14
Section role: other
Document structure: experiment
Document genre: research_article
Document language: en
Record language: en
Publication: The International Journal of Advanced Manufacturing Technology
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: empirical_table
Agent use: learn_empirical_table_style
Table role: other
Table specification family: other
Table design role: other
Table caption: Table 5 Individual market results for RAD, RD, SPREAD, VOLA and ST for regimes R1(\) to R5(N)
Design risk: translation_style_risk
Contribution role: empirical_table_blueprint
Paragraph function: other

Table caption: Table 5 Individual market results for RAD, RD, SPREAD, VOLA and ST for regimes R1(\) to R5(N)

Markdown table:
| Regime | Market | RAD (%) | RD (%) | SPREAD (%) | VOLA (%) | ST |
| --- | --- | --- | --- | --- | --- | --- |
| R1(\) | 1 | 25.6 | 16.7 | 16.2 | 16.1 | 2.08 |
| R1(\) | 2 | 44.7 | 44.4 | 15.9 | 11.2 | 5.79 |
| R1(\) | 3 | 54.9 | 54.5 | 36.0 | 5.5 | 3.28 |
| R1(\) | 4 | 8.5 | 1.2 | 8.0 | 5.0 | 3.36 |
| R1(\) | 5 | 65.9 | 62.9 | 13.4 | 7.8 | 3.65 |
| R1(\) | 6 | 59.4 | 59.4 | 10.3 | 12.6 | 3.87 |
| Mean |  | 43.2 | 3
````

## Formula evidence

### 1. Market-based emissions regulation and industry dynamics

- Channel: formula
- Page: 21
- Distance: strict_cache_score:21.095
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.277
- Document family: empirical
- Document family primary: empirical
- Document family secondary: conceptual
- Document family confidence: 0.217
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: conceptual
- Paper shape confidence: 0.217
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: framework
- Document structure primary: framework
- Document structure secondary: data
- Document structure confidence: 0.197
- Document structure tags: ["framework", "data", "model", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Political Economy
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: proof_derivation
- Content role primary: proof_derivation
- Content role secondary: model_setup
- Content role tags: ["proof_derivation", "model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: proof_logic
- Evidence role tags: ["formula_interpretation", "proof_logic", "model_derivation", "model_setup", "contribution_boundary"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_theory_proposition
- Agent use tags: ["explain_formula", "write_theory_proposition", "write_model", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["8.0 \\times 10^{7}", "$8.0 \\times 10^{7}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "formalization_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2010-2010
- Citation span: 2010
- Topic: emissions
- Topic tags: ["emissions", "market", "based", "welfare", "parameters"]
- Attachment: VKU2XB2T
- Parent attachment: 
- Record ID: 3c6a084d5f78-formula-00138
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VKU2XB2T/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VKU2XB2T/Fowlie et al. 2016 - Market-based emissions regulation and industry dynamics.pdf

Context window preview:

````text
[body:3c6a084d5f78-body-00034 p.21 other] ssumption that cement firms are price-takers in the permit market, a change in the net supply or demand for permits from the domestic cement industry does not affect this price.

Inline formula LaTeX: $\tau$; $\tau$

The environmental compliance cost to the firm becomes:

Grandfathering In this policy scenario, a share of emissions permits are allocated for free to incumbent firms that pre-date the carbon trading program. Firm-specific permit allocation
````

Formula LaTeX:

````latex
8.0 \times 10^{7}
````

````text
Title: Market-based emissions regulation and industry dynamics
Channel: formula
Page: 21
Section role: other
Document structure: framework
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Political Economy
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: proof_derivation
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Market-Based Emissions Regulation and Industry Dynamics > 1 Static payoffs

Formula (inline):
8.0 \times 10^{7}

Formula context:
[body:3c6a084d5f78-body-00034 p.21 other] ssumption that cement firms are price-takers in the permit market, a change in the net supply or demand for permits from the domestic cement industry does not affect this price.

Inline formula LaTeX: $\tau$; $\tau$

The environmental compliance cost to the firm becomes:

Grandfathering In this policy scenario, a share of emissions permits are allocated for free to incumbent firms that pr
````

### 2. The problem of the commons: still unsettled after 100 years

- Channel: formula
- Page: 18
- Distance: strict_cache_score:19.095
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: review
- Research paradigm primary: review
- Research paradigm secondary: 
- Research paradigm confidence: 1.0
- Document family: review
- Document family primary: review
- Document family secondary: application
- Document family confidence: 0.765
- Document family tertiary: mixed
- Document family quaternary: theory
- Document family quinary: 
- Paper shape: review
- Paper shape primary: review
- Paper shape secondary: application
- Paper shape confidence: 0.765
- Paper shape tertiary: mixed
- Paper shape quaternary: theory
- Paper shape quinary: 
- Document structure: related_work
- Document structure primary: related_work
- Document structure secondary: abstract
- Document structure confidence: 0.273
- Document structure tags: ["related_work", "abstract", "conclusion", "references", "framework"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: working_paper
- Document genre confidence: 0.667
- Document genre tags: ["research_article", "working_paper"]
- Document language: en
- Record language: en
- Publication: American Economic Review
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: debate_position
- Content role primary: debate_position
- Content role secondary: model_setup
- Content role tags: ["debate_position", "model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: debate_position
- Evidence role tags: ["formula_interpretation", "debate_position", "model_setup", "contribution_boundary", "novelty_audit"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_commentary_position
- Agent use tags: ["explain_formula", "write_commentary_position", "write_model", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["CO_{2}", "$CO_{2}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "viewpoint_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1980-2010
- Citation span: 1980;1990;2003;2006;2007;2008;2009;2010
- Topic: problem
- Topic tags: ["problem", "commons", "100", "resources", "important"]
- Attachment: FQ97RVNC
- Parent attachment: 
- Record ID: 67d5c4860af5-formula-00091
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/FQ97RVNC/rag_pack
- Zotero file: /Users/klause/Zotero/storage/FQ97RVNC/Stavins et al. 2011 - The problem of the commons still unsettled after 100 years.pdf

Context window preview:

````text
[body:67d5c4860af5-body-00032 p.18 other] Although the 2008-2009 global recession slowed emissions growth significantly, the world is on a path to more than double current global atmospheric GHG concentrations (in $CO_{2}$ -equivalent terms) well before the end of the century, resulting in an average global temperature increase of 1.8 to 4.0°C (3.2 to 7.2°F), relative to 1980-1990 levels, depending upon the quantity of future emissions (Pachauri and Reisinger 2007). But increased temperatures —
````

Formula LaTeX:

````latex
CO_{2}
````

````text
Title: The problem of the commons: still unsettled after 100 years
Channel: formula
Page: 18
Section role: other
Document structure: related_work
Document genre: research_article
Document language: en
Record language: en
Publication: American Economic Review
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: debate_position
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: THE PROBLEM OF THE COMMONS: STILL UNSETTLED AFTER 100 YEARS > D. The Ultimate Commons Problem: Global Climate Change

Formula (inline):
CO_{2}

Context: Although the 2008-2009 global recession slowed emissions growth significantly, the world is on a path to more than double current global atmospheric GHG concentrations (in $CO_{2}$ -equivalent terms) well before the end of the century, resulting in an average global temperature increase of 1.8 to 4.0°C (3.2 to 7.2°F), relative to 1980-1990 levels, depending upon the quan
````

### 3. Extrapolative Bubbles and Trading Volume

- Channel: formula
- Page: 7
- Distance: strict_cache_score:18.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.381
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.362
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.362
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: theory
- Document structure confidence: 0.122
- Document structure tags: ["model", "theory", "background", "conclusion", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: 
- Content role tags: ["model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "contribution_boundary", "novelty_audit", "model_design_logic"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "audit_contribution", "audit_novelty", "learn_model_design"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["W_{t}", "$W_{t}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2018-2018
- Citation span: 2018
- Topic: bubbles
- Topic tags: ["bubbles", "trading", "volume", "level", "evidence"]
- Attachment: BADFU7AE
- Parent attachment: 
- Record ID: 643ae66c8cbc-formula-00076
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BADFU7AE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BADFU7AE/Liao et al. 2022 - Extrapolative Bubbles and Trading Volume.pdf

Context window preview:

````text
[body:643ae66c8cbc-body-00013 p.7 other] onship between fundamentals and prices, (b) how crashes (endogenously) occur, (c) the time-series relationship between price and volume, and (d) the time lag between the peak and the trough.

## 1.1 The setup

1.1.1 Market. There are $T+1$ dates, denoted by $t=0,1,\ldots,T$ . On date t, a risk-neutral investor allocates her wealth $W_{t}$ between two assets: a risk-free asset (cash) with returns normalized to zero and a risky asset (stock) with a fixed su
````

Formula LaTeX:

````latex
W_{t}
````

````text
Title: Extrapolative Bubbles and Trading Volume
Channel: formula
Page: 7
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Paragraph function: other
Citation support type: literature_stream
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Extrapolative Bubbles and Trading Volume > 1 The setup

Formula (inline):
W_{t}

Context: 1.1.1 Market. There are $T+1$ dates, denoted by $t=0,1,\ldots,T$ . On date t, a risk-neutral investor allocates her wealth $W_{t}$ between two assets: a risk-free asset (cash) with returns normalized to zero and a risky asset (stock) with a fixed supply of Q shares. There is no transaction cost. The stock, potentially subject to a bubble, is a claim to a dividend $D_{T}$ paid on the final date T, where $D_{T}$ is given by the process

Formula context:
[body:643ae66c8cbc-body-00013 p.7 other] on
````

### 4. Extrapolative Bubbles and Trading Volume

- Channel: formula
- Page: 8
- Distance: strict_cache_score:18.645
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.381
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.362
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.362
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: model
- Document structure primary: model
- Document structure secondary: theory
- Document structure confidence: 0.122
- Document structure tags: ["model", "theory", "background", "conclusion", "data"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: assumption_setup
- Content role primary: assumption_setup
- Content role secondary: model_setup
- Content role tags: ["assumption_setup", "model_setup", "empirical_result"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: theoretical_assumption
- Evidence role tags: ["formula_interpretation", "theoretical_assumption", "model_setup", "empirical_finding", "contribution_boundary"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_theory_assumptions
- Agent use tags: ["explain_formula", "write_theory_assumptions", "write_model", "interpret_results", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["X_{1}", "$X_{1}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "research_content_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2018-2021
- Citation span: 2018;2021
- Topic: bubbles
- Topic tags: ["bubbles", "trading", "volume", "level", "evidence"]
- Attachment: BADFU7AE
- Parent attachment: 
- Record ID: 643ae66c8cbc-formula-00089
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BADFU7AE/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BADFU7AE/Liao et al. 2022 - Extrapolative Bubbles and Trading Volume.pdf

Context window preview:

````text
[body:643ae66c8cbc-body-00015 p.8 other] where $0 < \theta \leq 1$ and $X_{1}$ measures investor enthusiasm on date 1. $X_{t}$ is an exponentially weighted average of past price changes, with more recent ones weighted more heavily. The degree of overweighting is determined by $\theta$ : as $\theta$ decreases, investors increasingly overweight recent periods. Thus, a lower $\theta$ corresponds to higher extrapolation. We follow Barberis et al. (2018) and assume that investors also incorporate a v
````

Formula LaTeX:

````latex
X_{1}
````

````text
Title: Extrapolative Bubbles and Trading Volume
Channel: formula
Page: 8
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: assumption_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Extrapolative Bubbles and Trading Volume > 1 The setup

Formula (inline):
X_{1}

Context: where $0 < \theta \leq 1$ and $X_{1}$ measures investor enthusiasm on date 1. $X_{t}$ is an exponentially weighted average of past price changes, with more recent ones weighted more heavily. The degree of overweighting is determined by $\theta$ : as $\theta$ decreases, investors increasingly overweight recent periods. Thus, a lower $\theta$ corresponds to higher extrapolation. We follow Barberis et al. (2018) and assume that investors also incorporate a v
````

### 5. Local risk, local factors, and asset prices

- Channel: formula
- Page: 19
- Distance: strict_cache_score:18.095
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.646
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.536
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: mixed
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.536
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: mixed
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.24
- Document structure tags: ["model", "results", "estimation", "data", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: 
- Content role tags: ["model_setup"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "contribution_boundary", "novelty_audit", "model_design_logic"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "audit_contribution", "audit_novelty", "learn_model_design"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: regression_equation
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["W_{m,t}", "$W_{m,t}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: citation_cluster_risk
- Quality risk tags: ["citation_cluster_risk", "stale_literature_risk", "citation_not_systematic_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: citation_cluster
- Citation year range: 1999-2014
- Citation span: 1999;2005;2013;2014
- Topic: local
- Topic tags: ["local", "firms", "real", "beta", "estate"]
- Attachment: U8GDSSSI
- Parent attachment: 
- Record ID: 5a45e85264e9-formula-00198
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/U8GDSSSI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/U8GDSSSI/Tuzel et al. 2017 - Local risk, local factors, and asset prices.pdf

Context window preview:

````text
[body:5a45e85264e9-body-00042 p.17 other] Local labor markets are competitive and labor is free to move between firms in the same

area. The marginal product of labor therefore equals the wage rate, $^{43}$

where $W_{m,t}$ is the wage that clears local labor market m at time t.

Inline formula LaTeX: $W_{m,t}$

The capital accumulation rule for equipment is

where $I_{ijm,t}$ denotes investment in equipment and $\delta$ denotes the depreciation rate of installed equipment.

Inline formula LaTeX
````

Formula LaTeX:

````latex
W_{m,t}
````

````text
Title: Local risk, local factors, and asset prices
Channel: formula
Page: 19
Section role: other
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: citation_cluster_risk
Paragraph function: other
Citation support type: citation_cluster
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Local Risk, Local Factors, and Asset Prices > D Equilibrium and Calibration

Formula (inline):
W_{m,t}

Context: Solving our model generates the pricing functions for local land prices $P_{m,t}$ and local wages $W_{m,t}$ as well as firms' investment and hiring decisions as functions of the state variables, namely, firms' industry and local industry shares, $s_{m}$ . Since the stochastic discount factor is specified exogenously, the solution does not require economy-wide aggregation. However, since local land prices and wages are determined endogenou
````

### 6. Seawalls and stilts: a quantitative macro study of climate adaptation

- Channel: formula
- Page: 31
- Distance: strict_cache_score:17.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.343
- Document family: empirical
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.404
- Document family tertiary: methodology
- Document family quaternary: policy
- Document family quinary: review
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.404
- Paper shape tertiary: methodology
- Paper shape quaternary: policy
- Paper shape quinary: review
- Document structure: results
- Document structure primary: results
- Document structure secondary: model
- Document structure confidence: 0.203
- Document structure tags: ["results", "model", "theory", "data", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Review of Economic Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: data_description
- Content role tags: ["model_setup", "data_description"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "data_source", "data_variable_definition", "contribution_boundary"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "extract_data_sources", "write_methods", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: other
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["\\lambda", "$\\lambda$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "data_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: stale_literature_risk
- Quality risk tags: ["stale_literature_risk"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2011-2018
- Citation span: 2011;2014;2018
- Topic: adaptation
- Topic tags: ["adaptation", "climate", "change", "damage", "calibration"]
- Attachment: EFE2ZFA3
- Parent attachment: 
- Record ID: ae228538f5fa-formula-00404
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/EFE2ZFA3/rag_pack
- Zotero file: /Users/klause/Zotero/storage/EFE2ZFA3/Fried et al. 2022 - Seawalls and stilts a quantitative macro study of climate adaptation.pdf

Context window preview:

````text
[body:ae228538f5fa-body-00054 p.31 other] reates damage that is far less than one percent of US GDP. For the US economy as a whole, these storms are part of the regular weather patterns, as opposed to very rare and destructive macro events (like the Great Depression or a pandemic), studied in the literature on rare disasters and catastrophes.

## 3.4. Insurance

Parameter $\lambda$ is the unit cost of disbursing an insurance claim. Using data from the Insurance Information Institute, I calculate
````

Formula LaTeX:

````latex
\lambda
````

````text
Title: Seawalls and stilts: a quantitative macro study of climate adaptation
Channel: formula
Page: 31
Section role: other
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Review of Economic Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Quality risk: stale_literature_risk
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Calibration of the effectiveness of adaptation, $\theta$ Inline formula LaTeX: $\theta$ > 5. Final-good production

Formula (inline):
\lambda

Context: Parameter $\lambda$ is the unit cost of disbursing an insurance claim. Using data from the Insurance Information Institute, I calculate that the average annual value of insured losses divided by total damages for thunderstorms, floods, and cyclones from 2014-2018 (the time period over which the relevant data are available) equals 0.57. Note that this target applies to
````

### 7. Market-based emissions regulation and industry dynamics

- Channel: formula
- Page: 22
- Distance: strict_cache_score:17.095
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.277
- Document family: empirical
- Document family primary: empirical
- Document family secondary: conceptual
- Document family confidence: 0.217
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: conceptual
- Paper shape confidence: 0.217
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: framework
- Document structure primary: framework
- Document structure secondary: data
- Document structure confidence: 0.197
- Document structure tags: ["framework", "data", "model", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Political Economy
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: proof_derivation
- Content role tags: ["model_setup", "proof_derivation"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "proof_logic", "model_derivation", "contribution_boundary"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "write_theory_proposition", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: objective_function
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["s_{i0}", "$s_{i0}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "formalization_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2010-2010
- Citation span: 2010
- Topic: emissions
- Topic tags: ["emissions", "market", "based", "welfare", "parameters"]
- Attachment: VKU2XB2T
- Parent attachment: 
- Record ID: 3c6a084d5f78-formula-00140
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VKU2XB2T/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VKU2XB2T/Fowlie et al. 2016 - Market-based emissions regulation and industry dynamics.pdf

Context window preview:

````text
[body:3c6a084d5f78-body-00036 p.22 other] When permits are grandfathered in a cap-and-trade program, policy makers must decide ex- ante how to deal with firms who exit and new entrants. We assume that the share of emissions allowances allocated to a firm is proportional the installed kiln capacity at the outset of the pro- gram, $s_{i0}$ . However, if firms divest part of their historic capacity, they give up part of their initial allocation, i.e. $A_{i} = 0.425 \cdot e_{i} \min\{s_{i0}, s_{i}\}
````

Formula LaTeX:

````latex
s_{i0}
````

````text
Title: Market-based emissions regulation and industry dynamics
Channel: formula
Page: 22
Section role: other
Document structure: framework
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Political Economy
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Market-Based Emissions Regulation and Industry Dynamics > 1 Static payoffs

Formula (inline):
s_{i0}

Context: When permits are grandfathered in a cap-and-trade program, policy makers must decide ex- ante how to deal with firms who exit and new entrants. We assume that the share of emissions allowances allocated to a firm is proportional the installed kiln capacity at the outset of the pro- gram, $s_{i0}$ . However, if firms divest part of their historic capacity, they give up part of their initial allocation, i.e. $A_{i} = 0.425 \cdot e_{i} \min\{s_{i0}, s_{i}\}
````

### 8. Market-based emissions regulation and industry dynamics

- Channel: formula
- Page: 22
- Distance: strict_cache_score:17.095
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: conceptual
- Research paradigm confidence: 0.277
- Document family: empirical
- Document family primary: empirical
- Document family secondary: conceptual
- Document family confidence: 0.217
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: conceptual
- Paper shape confidence: 0.217
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: theory
- Document structure: framework
- Document structure primary: framework
- Document structure secondary: data
- Document structure confidence: 0.197
- Document structure tags: ["framework", "data", "model", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Political Economy
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: model_setup
- Content role primary: model_setup
- Content role secondary: proof_derivation
- Content role tags: ["model_setup", "proof_derivation"]
- Evidence role: formula_interpretation
- Evidence role primary: formula_interpretation
- Evidence role secondary: model_setup
- Evidence role tags: ["formula_interpretation", "model_setup", "proof_logic", "model_derivation", "contribution_boundary"]
- Agent use: explain_formula
- Agent use primary: explain_formula
- Agent use secondary: write_model
- Agent use tags: ["explain_formula", "write_model", "write_theory_proposition", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: objective_function
- Context binding: same_page_or_same_section
- Context match type: explicit_anchor
- Context match terms: ["A_{i} = 0.425 \\cdot e_{i} \\min\\{s_{i0}, s_{i}\\}", "$A_{i} = 0.425 \\cdot e_{i} \\min\\{s_{i0}, s_{i}\\}$"]
- Context role: formula_inline_prose_context
- Table context role: none
- Formula context role: formula_inline_prose_context
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: model_contribution
- Contribution role tags: ["model_contribution", "formalization_contribution", "theory_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: method_precedent
- Citation year range: 2010-2010
- Citation span: 2010
- Topic: emissions
- Topic tags: ["emissions", "market", "based", "welfare", "parameters"]
- Attachment: VKU2XB2T
- Parent attachment: 
- Record ID: 3c6a084d5f78-formula-00141
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VKU2XB2T/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VKU2XB2T/Fowlie et al. 2016 - Market-based emissions regulation and industry dynamics.pdf

Context window preview:

````text
[body:3c6a084d5f78-body-00036 p.22 other] decide ex- ante how to deal with firms who exit and new entrants. We assume that the share of emissions allowances allocated to a firm is proportional the installed kiln capacity at the outset of the pro- gram, $s_{i0}$ . However, if firms divest part of their historic capacity, they give up part of their initial allocation, i.e. $A_{i} = 0.425 \cdot e_{i} \min\{s_{i0}, s_{i}\}$ . $^{27}$ Furthermore, we assume that a firm forfeits its future entitlement
````

Formula LaTeX:

````latex
A_{i} = 0.425 \cdot e_{i} \min\{s_{i0}, s_{i}\}
````

````text
Title: Market-based emissions regulation and industry dynamics
Channel: formula
Page: 22
Section role: other
Document structure: framework
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Political Economy
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: model_setup
Evidence role: formula_interpretation
Agent use: explain_formula
Formula type: inline
Design risk: translation_style_risk
Contribution role: model_contribution
Paragraph function: other
Citation support type: method_precedent
Context binding: same_page_or_same_section
Context match type: explicit_anchor
Context role: formula_inline_prose_context
Formula context role: formula_inline_prose_context
Section path: Market-Based Emissions Regulation and Industry Dynamics > 1 Static payoffs

Formula (inline):
A_{i} = 0.425 \cdot e_{i} \min\{s_{i0}, s_{i}\}

Context: When permits are grandfathered in a cap-and-trade program, policy makers must decide ex- ante how to deal with firms who exit and new entrants. We assume that the share of emissions allowances allocated to a firm is proportional the installed kiln capacity at the outset of the pro- gram, $s_{i0}$ . However, if firms divest part of their historic capacity, they give up part of their initial allocation, i.e. $A_{i}
````

## Figure evidence

### 1. Young, Old, Conservative, and Bold: The Implications of Heterogeneity and Finite Lives for Asset Pricing

- Channel: figure
- Page: 14
- Distance: strict_cache_score:17.595
- Section role: implications
- Section role primary: implications
- Section role secondary: 
- Section role tags: ["implications"]
- Research paradigm: policy
- Research paradigm primary: policy
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.308
- Document family: theory
- Document family primary: theory
- Document family secondary: empirical
- Document family confidence: 0.361
- Document family tertiary: policy
- Document family quaternary: methodology
- Document family quinary: review
- Paper shape: theory
- Paper shape primary: theory
- Paper shape secondary: empirical
- Paper shape confidence: 0.361
- Paper shape tertiary: policy
- Paper shape quaternary: methodology
- Paper shape quinary: review
- Document structure: implications
- Document structure primary: implications
- Document structure secondary: model
- Document structure confidence: 0.286
- Document structure tags: ["implications", "model", "conclusion", "references", "theory"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Political Economy
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: policy_recommendation
- Content role primary: policy_recommendation
- Content role secondary: visual_framework
- Content role tags: ["policy_recommendation", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: policy_implication
- Evidence role tags: ["figure_framework", "policy_implication", "conceptual_framework", "contribution_boundary", "novelty_audit"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "write_policy_implications", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "context_contribution", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: none
- Citation year range: unknown-unknown
- Citation span: 
- Topic: implications
- Topic tags: ["implications", "young", "old", "conservative", "bold"]
- Attachment: VXFLF7L9
- Parent attachment: 
- Record ID: e86a50fd2e3c-figure-00208
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VXFLF7L9/rag_pack
- Zotero file: /Users/klause/Zotero/storage/VXFLF7L9/Gârleanu et al. 2015 - Young, Old, Conservative, and Bold The Implications of Heterogeneity and Finite Lives for Asset Pri.pdf

````text
Title: Young, Old, Conservative, and Bold: The Implications of Heterogeneity and Finite Lives for Asset Pricing
Channel: figure
Page: 14
Section role: implications
Document structure: implications
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Political Economy
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: policy_recommendation
Evidence role: figure_framework
Agent use: redraw_figure
Design risk: translation_style_risk
Contribution role: research_content_contribution
Paragraph function: other
Section path: B. The Interest Rate $(r_t)$ Inline formula LaTeX: $(r_t)$ > IV. Quantitative Implications

Figure caption: FIG. 1.—Equity premium, market price of risk, interest rate, and return volatility for the baseline parameterization as a function of the consumption share of type A agents ( $X_{t}$ ). The range of values of $X_{t}$ is the interval between the 0.5 and the 99.5 percentiles of the stationary distribution of $X_{t}$ .

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/VXFLF7L9/unzipped/images/20d1134910521ae935d482ab1df2e5aa59d57f94be917eb776c88e245bfa79eb.jpg
````

### 2. Pricing of climate risk insurance: regulation and cross-subsidies

- Channel: figure
- Page: 14
- Distance: strict_cache_score:14.145
- Section role: other
- Section role primary: other
- Section role secondary: 
- Section role tags: ["other"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: policy
- Research paradigm confidence: 0.431
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.445
- Document family tertiary: policy
- Document family quaternary: review
- Document family quinary: application
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.445
- Paper shape tertiary: policy
- Paper shape quaternary: review
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: mechanism
- Document structure confidence: 0.304
- Document structure tags: ["data", "mechanism", "abstract", "background", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Journal of Finance
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: data_description
- Content role primary: data_description
- Content role secondary: visual_framework
- Content role tags: ["data_description", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: data_source
- Evidence role tags: ["figure_framework", "data_source", "data_variable_definition", "conceptual_framework", "contribution_boundary"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "extract_data_sources", "write_methods", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: data_contribution
- Contribution role tags: ["data_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2009-2019
- Citation span: 2009;2019
- Topic: states
- Topic tags: ["states", "friction", "losses", "state", "insurance"]
- Attachment: BZM3HI2W
- Parent attachment: 
- Record ID: 449bb0d68c1a-figure-00235
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BZM3HI2W/Oh et al. 2026 - Pricing of climate risk insurance regulation and cross-subsidies.pdf

````text
Title: Pricing of climate risk insurance: regulation and cross-subsidies
Channel: figure
Page: 14
Section role: other
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: The Journal of Finance
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: data_description
Evidence role: figure_framework
Agent use: redraw_figure
Design risk: translation_style_risk
Contribution role: data_contribution
Paragraph function: other
Citation support type: literature_stream
Section path: The Journal of Finance® > Table I Summary Statistics

Figure caption: Figure 1. Distribution of rate wedge. The figure shows the distribution of rate wedge, which is defined as the ratio of rate change received to the target rate change. The Y-axis shows the fraction of total rate filings. The data are from insurance product filings accessed through S&P MI for the period 2009 to 2019. (Color figure can be viewed at wileyonlinelibrary.com)

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BZM3HI2W/unzipped/images/5863926bf98c51335d34f7c90187b4dbc5f79b48830827ffb5949ea5730715f3.jpg
````

### 3. Going underwater? Flood risk belief heterogeneity and coastal home price dynamics

- Channel: figure
- Page: 18
- Distance: strict_cache_score:13.145
- Section role: results
- Section role primary: results
- Section role secondary: 
- Section role tags: ["results"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.333
- Document family: mixed
- Document family primary: empirical
- Document family secondary: theory
- Document family confidence: 0.318
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: review
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: theory
- Paper shape confidence: 0.318
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: review
- Document structure: model
- Document structure primary: model
- Document structure secondary: results
- Document structure confidence: 0.333
- Document structure tags: ["model", "results", "related_work", "conclusion", "references"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: The Review of Financial Studies
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: empirical_result
- Content role primary: empirical_result
- Content role secondary: visual_framework
- Content role tags: ["empirical_result", "visual_framework"]
- Evidence role: figure_framework
- Evidence role primary: figure_framework
- Evidence role secondary: empirical_finding
- Evidence role tags: ["figure_framework", "empirical_finding", "conceptual_framework", "results_figure", "contribution_boundary"]
- Agent use: redraw_figure
- Agent use primary: redraw_figure
- Agent use secondary: make_ppt_framework
- Agent use tags: ["redraw_figure", "make_ppt_framework", "interpret_results", "audit_contribution", "audit_novelty"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: none
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: research_content_contribution
- Contribution role tags: ["research_content_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: other
- Logic progression: none
- Citation support type: literature_stream
- Citation year range: 2091-2091
- Citation span: 2091
- Topic: flood
- Topic tags: ["flood", "going", "risk", "beliefs", "main"]
- Attachment: NMZK24MN
- Parent attachment: 
- Record ID: 7819ac26c521-figure-00255
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NMZK24MN/rag_pack
- Zotero file: /Users/klause/Zotero/storage/NMZK24MN/Bakkensen et al. 2022 - Going underwater Flood risk belief heterogeneity and coastal home price dynamics.pdf

````text
Title: Going underwater? Flood risk belief heterogeneity and coastal home price dynamics
Channel: figure
Page: 18
Section role: results
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: The Review of Financial Studies
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: empirical_result
Evidence role: figure_framework
Agent use: redraw_figure
Design risk: translation_style_risk
Contribution role: research_content_contribution
Paragraph function: other
Citation support type: literature_stream
Section path: Going Underwater? Flood Risk Belief Heterogeneity and Coastal Home Price Dynamics > 2 Main survey results

Figure caption: Figure 2 Expectations of net damages Figure displays the distribution of expected damages from a flood event (as a percentage of home value) net of expected insurance reimbursements and government assistance. The distribution for flood zone residents is shown in shaded and non-flood zone residents in white. Mean expectations of net damages do not significantly differ between the two groups.

Image path: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/NMZK24MN/unzipped/images/937fa25d9ff02091a10bc90888c7b296d3d082c674014c643d37cd5f62139759.jpg
````

## Reference evidence

### 1. Is gold still a safe haven for stock markets? New insights through the tail thickness of portfolio return distributions

- Channel: reference
- Page: 18
- Distance: strict_cache_score:17.615
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: mixed
- Research paradigm primary: review
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.286
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.397
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.397
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: related_work
- Document structure confidence: 0.161
- Document structure tags: ["data", "related_work", "results", "abstract", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.857
- Document genre tags: ["research_article", "review_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: gold
- Topic tags: ["gold", "safe", "haven", "stock", "tail"]
- Attachment: 7VGLXDIT
- Parent attachment: 
- Record ID: abe0326b696f-reference-entry-reference-0031-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/7VGLXDIT/rag_pack
- Zotero file: /Users/klause/Zotero/storage/7VGLXDIT/Echaust et al. 2022 - Is gold still a safe haven for stock markets New insights through the tail thickness of portfolio r.pdf

````text
Title: Is gold still a safe haven for stock markets? New insights through the tail thickness of portfolio return distributions
Channel: reference
Page: 18
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Disli, M., Nagayev, R., Salim, K., Rizkiah, S.K., Aysan, A.F., 2021. In search of safe haven assets during COVID-19 pandemic: an empirical analysis of different investor types. Res. Int. Bus. Financ. 58, 101461 https://doi.org/10.1016/j.ribaf.2021.101461.
````

### 2. Insurers' climate change risk management quality and natural disasters

- Channel: reference
- Page: 24
- Distance: strict_cache_score:15.615
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.757
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.651
- Document family tertiary: review
- Document family quaternary: application
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.651
- Paper shape tertiary: review
- Paper shape quaternary: application
- Paper shape quinary: conceptual
- Document structure: data
- Document structure primary: data
- Document structure secondary: results
- Document structure confidence: 0.206
- Document structure tags: ["data", "results", "estimation", "abstract", "appendix"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Risk and Insurance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: climate
- Topic tags: ["climate", "risk", "change", "management", "quality"]
- Attachment: RNMBNNJI
- Parent attachment: 
- Record ID: 37aea17561be-reference-entry-reference-0029-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/RNMBNNJI/rag_pack
- Zotero file: /Users/klause/Zotero/storage/RNMBNNJI/Berry‐Stölzle et al. 2024 - Insurers' climate change risk management quality and natural disasters.pdf

````text
Title: Insurers' climate change risk management quality and natural disasters
Channel: reference
Page: 24
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Risk and Insurance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- GATZERT, N. AND M. SCHUBERT (2022): “Cyber risk management in the US banking and insurance industry: A textual and empirical analysis of determinants and value,” Journal of Risk and Insurance, 89, 725–763.
````

### 3. Insurers' climate change risk management quality and natural disasters

- Channel: reference
- Page: 34
- Distance: strict_cache_score:15.615
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.675
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.591
- Document family tertiary: review
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.591
- Paper shape tertiary: review
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: results
- Document structure primary: results
- Document structure secondary: data
- Document structure confidence: 0.226
- Document structure tags: ["results", "data", "estimation", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Journal of Risk and Insurance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: risk
- Topic tags: ["risk", "climate", "change", "management", "quality"]
- Attachment: PHCP53J4
- Parent attachment: 
- Record ID: 92ef47719ae8-reference-entry-reference-0030-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PHCP53J4/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PHCP53J4/Berry-Stölzle et al. 2024 - Insurers' climate change risk management quality and natural disasters.pdf

````text
Title: Insurers' climate change risk management quality and natural disasters
Channel: reference
Page: 34
Section role: references
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Journal of Risk and Insurance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Gatzert, N., & Schubert, M. (2022). Cyber risk management in the US banking and insurance industry: A textual and empirical analysis of determinants and value. Journal of Risk and Insurance, 89, 725–763.
````

### 4. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 30
- Distance: strict_cache_score:13.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0136-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 30
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Wang, Huaqing, Tan, Zhongfu, Zhang, Amin, Pu, Lei, Zhang, Junjian, Zhang, Zhi, 2023b. Carbon market price prediction based on sequence decomposition-reconstruction-dimensionality reduction and improved deep learning model. J. Clean. Prod. 425, 139063.
````

### 5. The impact of joint events on oil price volatility: Evidence from a dynamic graphical news analysis model

- Channel: reference
- Page: 15
- Distance: strict_cache_score:11.615
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.356
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.367
- Document family tertiary: theory
- Document family quaternary: review
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.367
- Paper shape tertiary: theory
- Paper shape quaternary: review
- Paper shape quinary: conceptual
- Document structure: results
- Document structure primary: results
- Document structure secondary: data
- Document structure confidence: 0.169
- Document structure tags: ["results", "data", "model", "related_work", "estimation"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: commentary
- Document genre confidence: 0.579
- Document genre tags: ["research_article", "commentary", "data_note", "review_article", "method_article"]
- Document language: en
- Record language: en
- Publication: Economic Modelling
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: structural
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: oil
- Topic tags: ["oil", "events", "market", "risk", "price"]
- Attachment: PYZKWG6N
- Parent attachment: 
- Record ID: 5dcbeb9ec427-reference-entry-reference-0035-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/PYZKWG6N/rag_pack
- Zotero file: /Users/klause/Zotero/storage/PYZKWG6N/Zhao et al. 2024 - The impact of joint events on oil price volatility Evidence from a dynamic graphical news analysis.pdf

````text
Title: The impact of joint events on oil price volatility: Evidence from a dynamic graphical news analysis model
Channel: reference
Page: 15
Section role: references
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Economic Modelling
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: structural
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Patra, S., 2021. Revisiting value-at-risk and expected shortfall in oil markets under structural breaks: the role of fat-tailed distributions. Energy Econ. 101, 105452 https://doi.org/10.1016/j.eneco.2021.105452.
````

### 6. Hedging gas in a multi-frequency semiparametric CVaR portfolio

- Channel: reference
- Page: 17
- Distance: strict_cache_score:11.615
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.526
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.517
- Document family tertiary: methodology
- Document family quaternary: theory
- Document family quinary: conceptual
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.517
- Paper shape tertiary: methodology
- Paper shape quaternary: theory
- Paper shape quinary: conceptual
- Document structure: results
- Document structure primary: results
- Document structure secondary: data
- Document structure confidence: 0.268
- Document structure tags: ["results", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: data_note
- Document genre confidence: 0.75
- Document genre tags: ["research_article", "data_note", "review_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: gas
- Topic tags: ["gas", "cvar", "portfolios", "risk", "multi"]
- Attachment: D2RLFX33
- Parent attachment: 
- Record ID: 776952fdddbc-reference-entry-reference-0033-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/D2RLFX33/rag_pack
- Zotero file: /Users/klause/Zotero/storage/D2RLFX33/D. Živkov et al. 2024 - Hedging gas in a multi-frequency semiparametric CVaR portfolio.pdf

````text
Title: Hedging gas in a multi-frequency semiparametric CVaR portfolio
Channel: reference
Page: 17
Section role: references
Document structure: results
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Lu, X., Sheng, K. and Zhang, Z. (in press). Forecasting VaR and ES using the joint regression combined forecasting model in the Chinese stock market. International Journal of Emerging Markets, https://doi.org/10.1108/IJOEM-06-2022-0941.
````

### 7. Spillover dynamics in DeFi, G7 banks, and equity markets during global crises: A TVP-VAR analysis

- Channel: reference
- Page: 20
- Distance: strict_cache_score:11.615
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: empirical
- Research paradigm primary: empirical
- Research paradigm secondary: review
- Research paradigm confidence: 0.34
- Document family: empirical
- Document family primary: empirical
- Document family secondary: review
- Document family confidence: 0.304
- Document family tertiary: methodology
- Document family quaternary: conceptual
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: review
- Paper shape confidence: 0.304
- Paper shape tertiary: methodology
- Paper shape quaternary: conceptual
- Paper shape quinary: theory
- Document structure: framework
- Document structure primary: framework
- Document structure secondary: data
- Document structure confidence: 0.153
- Document structure tags: ["framework", "data", "related_work", "results", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: review_article
- Document genre confidence: 0.778
- Document genre tags: ["research_article", "review_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: defi
- Topic tags: ["defi", "markets", "g7", "equity", "tvp"]
- Attachment: 6GVH92HD
- Parent attachment: 
- Record ID: ae16dbf96c6a-reference-entry-reference-0006-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/6GVH92HD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/6GVH92HD/Younis et al. 2024 - Spillover dynamics in DeFi, G7 banks, and equity markets during global crises A TVP-VAR analysis.pdf

````text
Title: Spillover dynamics in DeFi, G7 banks, and equity markets during global crises: A TVP-VAR analysis
Channel: reference
Page: 20
Section role: references
Document structure: framework
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Ali, S., Ijaz, M.S., Yousaf, I., 2023. Dynamic spillovers and portfolio risk management between defi and metals: Empirical evidence from the Covid-19. Resour. Policy 83, 103672.
````

### 8. Can green investment funds hedge climate risk?

- Channel: reference
- Page: 10
- Distance: strict_cache_score:11.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: empirical
- Research paradigm confidence: 0.406
- Document family: mixed
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.311
- Document family tertiary: theory
- Document family quaternary: conceptual
- Document family quinary: application
- Paper shape: mixed
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.311
- Paper shape tertiary: theory
- Paper shape quaternary: conceptual
- Paper shape quinary: application
- Document structure: data
- Document structure primary: data
- Document structure secondary: model
- Document structure confidence: 0.16
- Document structure tags: ["data", "model", "framework", "results", "abstract"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Finance Research Letters
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: climate
- Topic tags: ["climate", "diversification", "benefits", "hedge", "risk"]
- Attachment: K9PIEV2W
- Parent attachment: 
- Record ID: 4605e37bf313-reference-entry-reference-0022-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/K9PIEV2W/rag_pack
- Zotero file: /Users/klause/Zotero/storage/K9PIEV2W/Arfaoui et al. 2024 - Can green investment funds hedge climate risk.pdf

````text
Title: Can green investment funds hedge climate risk?
Channel: reference
Page: 10
Section role: references
Document structure: data
Document genre: research_article
Document language: en
Record language: en
Publication: Finance Research Letters
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Ejaz, R., Ashraf, S., Hassan, A., Gupta, A., 2022. An empirical investigation of market risk, dependence structure, and portfolio management between green bonds and international financial markets. J. Cleaner Prod. 365 (10), 132666.
````

### 9. Pricing climate change exposure

- Channel: reference
- Page: 21
- Distance: strict_cache_score:10.145
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: mixed
- Research paradigm primary: empirical
- Research paradigm secondary: methodology
- Research paradigm confidence: 0.368
- Document family: empirical
- Document family primary: empirical
- Document family secondary: methodology
- Document family confidence: 0.455
- Document family tertiary: review
- Document family quaternary: policy
- Document family quinary: theory
- Paper shape: empirical
- Paper shape primary: empirical
- Paper shape secondary: methodology
- Paper shape confidence: 0.455
- Paper shape tertiary: review
- Paper shape quaternary: policy
- Paper shape quinary: theory
- Document structure: estimation
- Document structure primary: estimation
- Document structure secondary: abstract
- Document structure confidence: 0.205
- Document structure tags: ["estimation", "abstract", "conclusion", "data", "intro"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Management Science
- Authority tier: top_journal (95)
- Authority scope: intl_top
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: observational
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2019-2019
- Citation span: 2019
- Topic: exposure
- Topic tags: ["exposure", "risk", "climate", "change", "premium"]
- Attachment: 3EBLJYEF
- Parent attachment: 
- Record ID: 41d6951128cd-reference-entry-reference-0043-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/3EBLJYEF/rag_pack
- Zotero file: /Users/klause/Zotero/storage/3EBLJYEF/Sautner et al. 2023 - Pricing climate change exposure.pdf

````text
Title: Pricing climate change exposure
Channel: reference
Page: 21
Section role: references
Document structure: estimation
Document genre: research_article
Document language: en
Record language: en
Publication: Management Science
Authority tier: top_journal
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: observational
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- In SY, Park KY, Monk A (2019) Is “being green” rewarded in the market? An empirical investigation of decarbonization risk and stock returns. Working paper, Stanford Global Project Center, CA.
````

### 10. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 27
- Distance: strict_cache_score:10.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0012-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 27
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Cao, Yang, Zha, Donglan, Wang, Qunwei, Wen, Lei, 2023. Probabilistic carbon price prediction with quantile temporal convolutional network considering uncertain factors. J. Environ. Manag. 342, 118137.
````

### 11. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 27
- Distance: strict_cache_score:10.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2021-2021
- Citation span: 2021
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0014-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 27
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Chai, Shanglei, Zhang, Zixuan, Zhang, Zhen, 2021. Carbon price prediction for China's ETS pilots using variational mode decomposition and optimized extreme learning machine. Ann. Oper. Res. 1–22.
````

### 12. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 28
- Distance: strict_cache_score:10.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0021-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 28
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Cui, Shaoze, Wang, Dujuan, Yin, Yunqiang, Fan, Xin, Dhamotharan, Lalitha, Kumar, Ajay, 2022. Carbon trading price prediction based on a two-stage heterogeneous ensemble method. Ann. Oper. Res. 1–25.
````

### 13. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 29
- Distance: strict_cache_score:10.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2023-2023
- Citation span: 2023
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0062-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 29
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Jiang, Nijun, Yu, Xiaobing, Alam, Manawwer, 2023. A hybrid carbon price prediction model based-combinational estimation strategies of quantile regression and long short-term memory. J. Clean. Prod. 429, 139508.
````

### 14. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 29
- Distance: strict_cache_score:10.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0092-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 29
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Niu, Xinsong, Wang, Jiyang, Wei, Danxiang, Zhang, Lifang, 2022. A combined forecasting framework including point prediction and interval prediction for carbon emission trading prices. Renew. Energy 201, 46–59.
````

### 15. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 30
- Distance: strict_cache_score:10.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0123-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 30
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Sun, Wei, Zhang, Junjian, 2022. A novel carbon price prediction model based on optimized least square support vector machine combining characteristic-scale decomposition and phase space reconstruction. Energy 253, 124167.
````

### 16. Machine learning applications in climate finance: an overview

- Channel: reference
- Page: 30
- Distance: strict_cache_score:10.115
- Section role: references
- Section role primary: references
- Section role secondary: 
- Section role tags: ["references"]
- Research paradigm: methodology
- Research paradigm primary: methodology
- Research paradigm secondary: theory
- Research paradigm confidence: 0.3
- Document family: mixed
- Document family primary: theory
- Document family secondary: methodology
- Document family confidence: 0.259
- Document family tertiary: review
- Document family quaternary: empirical
- Document family quinary: conceptual
- Paper shape: mixed
- Paper shape primary: theory
- Paper shape secondary: methodology
- Paper shape confidence: 0.259
- Paper shape tertiary: review
- Paper shape quaternary: empirical
- Paper shape quinary: conceptual
- Document structure: model
- Document structure primary: model
- Document structure secondary: data
- Document structure confidence: 0.389
- Document structure tags: ["model", "data", "related_work", "abstract", "conclusion"]
- Document genre: research_article
- Document genre primary: research_article
- Document genre secondary: 
- Document genre confidence: 1.0
- Document genre tags: ["research_article"]
- Document language: en
- Record language: en
- Publication: Research in International Business and Finance
- Authority tier: peer_reviewed_unknown (65)
- Authority scope: peer_reviewed_unknown
- Style language: en
- Chinese writing use: evidence_only
- English writing use: style_and_evidence
- Style transfer: evidence_only_for_zh
- Style anchor eligible: True
- Evidence only for Chinese writing: True
- Exclude for English writing: False
- Translated secondary text: False
- Source use role: en_style_anchor
- Chinese policy discourse: False
- Content role: citation_anchor
- Content role primary: citation_anchor
- Content role secondary: 
- Content role tags: ["citation_anchor"]
- Evidence role: reference_entry
- Evidence role primary: reference_entry
- Evidence role secondary: citation_context
- Evidence role tags: ["reference_entry", "citation_context", "identification_strategy", "contribution_boundary", "novelty_audit"]
- Agent use: trace_references
- Agent use primary: trace_references
- Agent use secondary: match_citations
- Agent use tags: ["trace_references", "match_citations", "write_identification", "audit_model_logic", "audit_contribution"]
- Table role: none
- Table spec family: none
- Table design role: none
- Table style signature: 
- Formula role: none
- Context binding: 
- Context match type: 
- Context match terms: []
- Context role: none
- Table context role: none
- Formula context role: none
- Empirical context role: none
- Model family: none
- Identification family: machine_learning_prediction
- Variable role: none
- Variable role tags: ["none"]
- Design risk: translation_style_risk
- Design risk tags: ["translation_style_risk"]
- Contribution role: reference_lineage
- Contribution role tags: ["reference_lineage", "identification_contribution", "citation_support_logic", "paper_outline_logic"]
- Quality risk: none
- Quality risk tags: ["none"]
- Paragraph function: citation_support
- Logic progression: none
- Citation support type: frontier_lineage
- Citation year range: 2022-2022
- Citation span: 2022
- Topic: learning
- Topic tags: ["learning", "climate", "finance", "machine", "carbon"]
- Attachment: BNNU9QJD
- Parent attachment: 
- Record ID: 206c7e8a4dd1-reference-entry-reference-0130-001
- RAG pack: /Users/klause/Library/Application Support/mineru_workflow/outputs/zotero/BNNU9QJD/rag_pack
- Zotero file: /Users/klause/Zotero/storage/BNNU9QJD/Tian et al. 2025 - Machine learning applications in climate finance an overview.pdf

````text
Title: Machine learning applications in climate finance: an overview
Channel: reference
Page: 30
Section role: references
Document structure: model
Document genre: research_article
Document language: en
Record language: en
Publication: Research in International Business and Finance
Authority tier: peer_reviewed_unknown
Source use role: en_style_anchor
Chinese writing use: evidence_only
English writing use: style_and_evidence
Content role: citation_anchor
Evidence role: reference_entry
Agent use: trace_references
Identification family: machine_learning_prediction
Design risk: translation_style_risk
Contribution role: reference_lineage
Paragraph function: citation_support
Citation support type: frontier_lineage
Section path: References

- Wang, Jujie, Cui, Quan, He, Maolin, 2022a. Hybrid intelligent framework for carbon price prediction using improved variational mode decomposition and optimal extreme learning machine. Chaos Solitons Fractals 156, 111783.
````
