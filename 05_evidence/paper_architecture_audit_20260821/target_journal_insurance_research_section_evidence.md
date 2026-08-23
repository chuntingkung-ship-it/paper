# MinerU Evidence Pack

- Query: 保险研究 气候变化 保险业 风险冲击 洪水 保险风险 文献述评 理论分析 研究假设 基准回归 机制分析 异质性 结论
- Generated: 2026-08-21T02:49:43
- Collection: mineru_sidecar
- Chroma DB: /Users/klause/.config/zotero-mcp/chroma_db
- Embedding model: intfloat/multilingual-e5-small

## Coverage Guard

- Readiness: insufficient_for_paper_writing
- Total hits: 0
- Unique sources: 0
- Unique titles: 0
- Unique journals: 0
- Source diversity: 0.0
- High-authority source share: 0.0
- Year range: unknown-unknown
- Recent 5y share: 0.0
- Recent 10y share: 0.0
- Top-5 source share: 0.0
- Channel counts: body=0, figure=0, formula=0, reference=0, table=0
- Document languages: none
- Record languages: none
- Authority tiers: none
- Source use roles: none
- Citation support types: none
- Translated secondary text hits: 0
- Full-paper gate failures: unique_sources_below_50, reference_channel_missing
- Draft gate: DRAFT_BLOCKED
- Required readiness: local_argument_pack
- Allowed use: diagnostic only
- Required next step: do not draft from this pack; broaden topic, synonym, authority, and reference-channel retrieval
- Warnings: too_few_unique_sources_for_any_broad_writing, reference_channel_missing

For full paper writing, do not treat a small evidence pack as the whole reference system. A normal economics or management paper usually needs roughly 50-70 well-matched references, with authority, classic/frontier recency balance, language, and citation-role coverage adjusted to genre. Use this pack as local evidence unless the coverage guard says it is a full-paper reference-system candidate.

Use body hits for claims, theory, and paragraph logic only when their source-use role fits the writing language. For Chinese prose imitation, only Chinese-native authority records such as `source_use_role=zh_style_anchor` should be used as wording templates. English records are evidence, mechanism, method, formula, or table inputs for Chinese writing, not translated sentence templates. Records marked as translated secondary text should be excluded from both style imitation and evidence support. For English writing, use English document and record language only.

Use table hits for empirical presentation, formula hits for model notation and variable definitions, figure hits for captions or local image paths, and reference hits for cited-literature tracing. Use section-role and content-role metadata to target literature maps, theory arguments, formal propositions, proof derivations, measurement designs, data descriptions, identification logic, empirical results, policy recommendations, or commentary positions.

## Zotero Supplement Gate

- Status: required
- Action: SUPPLEMENT_REQUIRED: do not draft from this pack. Build a literature gap matrix, add only high-quality missing references to Zotero with explicit classic/frontier year balance, run MinerU OCR on new PDFs when attachments exist, sync Chroma, then rerun the relevant preflight.
- Reasons: local pack is too small for a normal 50-70 reference economics/management paper; local pack is diagnostic only; it cannot support broad writing; reference-channel evidence is missing, so citation lineage is not auditable
- Language policy: Chinese writing: Chinese authority papers are style anchors; English papers are evidence/method/formula/table inputs, not translated sentence templates.
- Chinese collection standard: prioritize the user's authority-journal list; do not add ordinary low-quality journals just to raise counts; fill recent 3-5 year frontier gaps from authority journals before adding weaker sources.
- Preferred Chinese journals: 经济研究, 经济学(季刊), 金融研究, 世界经济, 管理世界, 财贸经济, 中国工业经济, 数量经济技术经济研究, 会计研究, 审计研究, 管理科学学报, 经济学动态, 财经研究, 计量经济学报, 经济评论, 经济科学
- English collection standard: use verified top/field-leading journals or clearly central working papers, with recent 3-5 year frontier coverage plus classics; do not infer journal tier from vague search snippets.
- Operational route: use the literature-support-builder workflow first, then CNKI-to-Zotero for China/context gaps and Google-Scholar-to-Zotero for international frontier, method, identification, and theory gaps.
- After supplementing Zotero: run MinerU OCR/sync on new attachments and rerun this preflight before drafting.

## Body evidence

No hits.

## Table evidence

No hits.

## Formula evidence

No hits.

## Figure evidence

No hits.

## Reference evidence

No hits.


## Draft Gate Failure

DRAFT_BLOCKED: evidence pack readiness insufficient_for_paper_writing is below required local_argument_pack. Unique sources=0; full-paper gate failures=['unique_sources_below_50', 'reference_channel_missing']; required next step: do not draft from this pack; broaden topic, synonym, authority, and reference-channel retrieval.
