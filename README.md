# ma-search

Discovery-first research for agents that need to find what categories miss.

`ma-search` is a standalone research skill for Codex, Claude, and local agent
systems. It turns broad questions into structured investigations, searches
before it classifies, preserves local and non-standard language, and turns
evidence into usable research maps, reports, and opportunity models.

Most research workflows organize too early. They start with fixed categories,
then force everything into the boxes they already know. `ma-search` does the
opposite: it collects raw market terms, community language, recruiting patterns,
reward structures, edge cases, and weak signals first. The taxonomy comes later,
after the field has been explored.

## Why ma-search

Use `ma-search` when a shallow summary is not enough and a fixed keyword list
would miss the useful parts.

- Find hidden examples, local expressions, and emerging patterns.
- Separate raw terms from normalized models.
- Track weak evidence instead of hiding it.
- Compare Korea and global markets without flattening local context.
- Convert research findings into practical opportunity models.
- Keep a coverage ledger so gaps, suppressed candidates, and unresolved items
  stay visible.

## What it does

`ma-search` runs a discovery-first pipeline built around:

- question reframing
- discovery planning
- open-world discovery
- candidate normalization
- dynamic taxonomy
- evidence search
- coverage ledger analysis
- targeted gap search
- synthesis
- opportunity design
- self-verification
- wiki ingest

It is especially useful for trend research, market mapping, monetization
research, product strategy, competitive discovery, and "find as many real
examples as possible" requests.

## Best for

- Trend scans where the important signals are still messy.
- Market research where users, communities, and platforms use different names
  for the same behavior.
- Monetization research that needs actual earning patterns, not generic
  business-model labels.
- Korea/global comparisons where local vocabulary and platform dynamics matter.
- Product, strategy, and growth work that needs both evidence and new options.
- Deep research requests that need source quality, freshness, and coverage
  checks.

## How it works

The canonical pipeline is:

```text
Request Intake
  -> Question Reframing
  -> Discovery Planning
  -> Open-World Discovery
  -> Candidate Normalization
  -> Dynamic Taxonomy
  -> Evidence Search
  -> Analysis + Coverage Ledger
  -> Targeted Gap Search
  -> Synthesis
  -> Opportunity Design
  -> Self-Verify + Output Routing
  -> Wiki Ingest
```

The same pipeline supports quick, standard, deep, and full research depths. Deep
and full modes do not switch to a different system; they increase discovery
breadth, evidence strength, gap search, and self-verification.

## Install

Clone the repository and run the installer:

```bash
git clone https://github.com/mane23-ai/ma-search.git
cd ma-search
./install.sh
```

The installer copies the skill into:

```text
~/.agents/skills/research
```

If an existing research skill is already installed there, the installer creates
a timestamped backup under:

```text
~/.agents/backups/
```

## Use

Trigger it directly:

```text
/research "요즘 AI 수익화 방식 최대한 많이 조사해줘"
```

Or use the short alias:

```text
ds "한국에서 뜨는 로컬 서비스 모델 찾아줘"
```

Good prompts include:

```text
/research "B2B SaaS에서 아직 덜 알려진 리드 생성 방식을 한국과 글로벌로 나눠 조사해줘"
/research "creator economy에서 새롭게 등장한 수익화 모델을 사례 중심으로 정리해줘"
/research "AI agent 시장의 숨은 vertical use case를 최대한 많이 찾아줘"
ds "일본과 한국에서 커뮤니티 기반 커머스가 돈 버는 방식 비교해줘"
```

## Output style

A typical report includes:

- a direct one-line answer
- reframed research question
- discovery snapshot
- candidate map
- normalized model structure
- local, emergent, and hidden models
- unresolved candidates
- implications
- next actions
- follow-up questions
- sources

For business, product, strategy, and monetization topics, `ma-search` can also
produce opportunity cards with the model structure, evidence, required assets,
risks, and a one-week experiment.

## Repository layout

- `SKILL.md`: top-level skill definition and trigger behavior
- `orchestrator/`: canonical pipeline, stage contracts, and fallback routing
- `agents/`: role definitions, configs, prompts, and protocols
- `references/`: schemas, templates, source guides, and workflow references
- `quality/`: citation, fact-checking, freshness, disclaimer, and rubric rules
- `methodology/`: supporting evaluation frameworks
- `safeguards/`: fallback, source health, progress, and conflict handling rules
- `mcp/`: MCP integration notes
- `install.sh`: local installer for agent skill workspaces

## Philosophy

- Discovery before classification.
- Candidates before categories.
- Local terms are evidence, not noise.
- Weak but repeated signals should be labeled, not deleted.
- Unresolved candidates should remain visible.
- Opportunity ideas must be synthesized from observed patterns, not invented
  from scratch.

## Notes

This repository packages the `research` skill independently from a larger local
agent workspace. The source of truth for the runtime behavior is `SKILL.md`, with
the canonical pipeline defined in `orchestrator/orchestrator.md`.
