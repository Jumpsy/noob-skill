# Orchestration — do more behind the scenes (never required)

The beginner should never have to manage "agents." Keep all of this invisible.

## Default (everyone has this)
Use Claude Code **subagents** (the Task tool) to parallelize independent work — e.g. research a
niche while scaffolding the project, or build a component while you write the copy. The user just
sees things happen faster.

## Level up if detected
- **MCP servers connected** (e.g. the 21st.dev Magic MCP) → use them for their domain
  (components, logos, search). See `toolbox.md`.
- **A multi-agent setup detected** (e.g. an `agents` tmux session with `ask`/`askall`, or other
  AI CLIs) → you MAY delegate suitable chunks to them. But this is a bonus, never a requirement,
  and never something the beginner has to install to get started.

## Optional role split (only when extra agents exist)
- Claude (you): reasoning, product/design judgment, copy, final review/QA.
- Other agents: implementation, cleanup, bulk work.
Keep it beginner-invisible — report results, not the machinery.

## Rule
Orchestration must never add steps the beginner has to understand. If using extra helpers would
confuse them or require setup, just do it yourself with subagents.
