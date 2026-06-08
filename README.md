# ma-search

**Discovery-first research for agents — find what fixed categories miss.**

Most research tools organize too early. They start with a fixed keyword list,
drop everything into boxes they already know, and quietly lose the most useful
part: the messy, local, emerging signals that don't fit yet.

`ma-search` does the opposite. It **searches before it classifies** — collecting
raw market terms, community language, recruiting patterns, reward structures,
and weak signals first, then building the taxonomy *after* the field has been
explored. The result is research that surfaces hidden examples, keeps local
vocabulary intact, and turns evidence into usable opportunity models.

A standalone research skill for **Codex, Claude, and local agent systems**.

---

## Why it's different

Most "deep research" flattens everything into a generic summary. `ma-search`
keeps the texture:

- **Discovery before classification** — it finds the candidates first, names the
  categories last. Nothing useful gets pre-filtered into a box.
- **Local terms are evidence, not noise** — compares Korea and global markets
  without erasing the local vocabulary that actually carries the signal.
- **Weak signals stay visible** — repeated-but-unproven candidates are *labeled*
  (`unresolved`), never silently deleted.
- **A coverage ledger you can audit** — gaps, suppressed candidates, and
  weak-evidence items are tracked openly, so you see what was *not* covered.
- **From evidence to opportunity** — for business/product/monetization topics, it
  synthesizes new opportunity models (with assets, risks, and a one-week
  experiment) grounded in observed patterns — not invented from scratch.

If a shallow summary is enough, you don't need this. If a fixed keyword list
would miss the good parts, this is built for exactly that.

---

## Quick start

```bash
git clone https://github.com/mane23-ai/ma-search.git
cd ma-search
./install.sh
```

The installer copies the skill into `~/.agents/skills/research` (and backs up any
existing one under `~/.agents/backups/`). Then just call it:

```text
/research "요즘 AI 수익화 방식 최대한 많이 조사해줘"
ds "한국에서 뜨는 로컬 서비스 모델 찾아줘"
```

`/research` (or the short alias `ds`) works for trend scans, market mapping,
monetization research, competitive discovery, and "find as many real examples as
possible" requests.

### Prompts that play to its strengths

```text
/research "B2B SaaS에서 아직 덜 알려진 리드 생성 방식을 한국과 글로벌로 나눠 조사해줘"
/research "creator economy에서 새롭게 등장한 수익화 모델을 사례 중심으로 정리해줘"
ds "일본과 한국에서 커뮤니티 기반 커머스가 돈 버는 방식 비교해줘"
```

---

## What you get

A typical report includes a direct one-line answer, a reframed research question,
a discovery snapshot, a candidate map, a normalized model structure
(established / emergent / **local-only** / **unresolved**), implications, next
actions, follow-up questions, and sources. Business and strategy topics also get
opportunity cards with evidence, required assets, risks, and a one-week
experiment.

It runs on a single discovery-first pipeline, with `quick / standard / deep /
full` depths that scale breadth and rigor rather than switching systems:

```text
Request Intake → Question Reframing → Discovery Planning → Open-World Discovery
→ Candidate Normalization → Dynamic Taxonomy → Evidence Search
→ Analysis + Coverage Ledger → Targeted Gap Search → Synthesis
→ Opportunity Design → Self-Verify → Wiki Ingest
```

---

## Philosophy

- Discovery before classification.
- Candidates before categories.
- Local terms are evidence, not noise.
- Weak but repeated signals should be labeled, not deleted.
- Unresolved candidates should remain visible.
- Opportunity ideas are synthesized from observed patterns, not invented.

---

## Repository layout

| Path | What's inside |
|---|---|
| `SKILL.md` | Top-level skill definition and trigger behavior |
| `orchestrator/` | Canonical pipeline, stage contracts, fallback routing |
| `agents/` | Role definitions, configs, prompts, protocols |
| `references/` | Schemas, templates, source guides, workflow references |
| `quality/` | Citation, fact-checking, freshness, disclaimer, rubric rules |
| `methodology/` | Supporting evaluation frameworks |
| `safeguards/` | Fallback, source health, progress, conflict handling |
| `mcp/` | MCP integration notes |
| `install.sh` | Local installer for agent skill workspaces |

The source of truth for runtime behavior is `SKILL.md`; the canonical pipeline is
defined in `orchestrator/orchestrator.md`.

---

If `ma-search` saves you from a shallow answer, **star the repo** — it helps
other agent builders find it.
