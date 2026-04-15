---
name: vibe-agents
description: Generate AGENTS.md and Codex-friendly project instruction files. Use when the user wants to create agent instructions, set up AI configs, or says "create AGENTS.md", "configure my AI assistant", or "generate agent files".
metadata:
  short-description: Generate Codex-first project instructions
---

# Vibe Workflow: Agents

Use this skill to turn product and technical planning into repo instructions that Codex can execute against.

## Goal

Generate a canonical `AGENTS.md` for the project. Add `agent_docs/` only when detailed context would otherwise make `AGENTS.md` noisy.

## Default Stance

- Codex is the primary builder unless the user explicitly asks for multi-tool support.
- Prefer one source of truth: `AGENTS.md`.
- Merge with existing instructions when possible instead of overwriting useful repo conventions.
- Keep instructions concrete, repo-specific, and actionable.
- Mirror the user's working language in generated repo docs. If the user is writing in Chinese, default to Chinese unless they ask for English.

## Prerequisites

Load these first:

1. `docs/PRD-*.md`
2. `docs/TechDesign-*.md`
3. Existing `AGENTS.md`, if present
4. The real repo layout so the instructions match current files and scripts

If the PRD or tech design is missing, create that artifact first unless the user explicitly wants a lightweight bootstrap.

## Ask Only If Needed

If the answer is not already obvious, clarify:

- Is Codex the only tool, or should companion configs also be generated for other assistants?
- How much explanation should the instructions assume: beginner-friendly, balanced, or terse?
- Are there repo-specific constraints that must always be followed?

Default assumptions:

- Codex only
- Balanced explanation level
- Existing repo patterns should be preserved

## Files To Generate

Default output:

```text
project/
├── AGENTS.md
└── agent_docs/
    ├── tech_stack.md
    ├── code_patterns.md
    ├── project_brief.md
    ├── product_requirements.md
    └── testing.md
```

Only create a file if it adds real value. If a section fits cleanly in `AGENTS.md`, keep it there.

Optional companion files should be created only if the user asks for them. Keep `AGENTS.md` as the primary source of truth even in multi-tool setups.

## What `AGENTS.md` Should Cover

Use a Codex-friendly structure:

1. Project overview
2. Goal and current phase
3. How the agent should work in this repo
4. Key docs and when to read them
5. Roadmap or build order
6. Verification expectations
7. Current state tracker
8. Guardrails and non-goals

The operating guidance should align with Codex behavior:

- Inspect the codebase before editing
- Make reasonable assumptions and note them
- Ask only when a hidden-risk decision could change the outcome
- Prefer small, verifiable increments
- Do not overwrite unrelated user changes
- Verify what changed before marking work complete

## What To Put In `agent_docs/`

- `tech_stack.md`: concrete stack choices, commands, environments, integrations
- `code_patterns.md`: architecture and implementation conventions
- `project_brief.md`: persistent product and business constraints
- `product_requirements.md`: condensed PRD-to-build summary
- `testing.md`: commands, smoke tests, and release checks

Do not create filler docs. Each file should reduce ambiguity during the build step.

## Handoff

Finish by summarizing what was generated, what assumptions were made, and what the next concrete build step should be.

Default next step: start implementation with `vibe-build`.
