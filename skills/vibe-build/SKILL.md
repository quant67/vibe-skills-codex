---
name: vibe-build
description: Build your MVP following the AGENTS.md plan. Use when the user wants to start building, implement features, or says "build my MVP", "start coding", or "implement the project".
metadata:
  short-description: Build the MVP from AGENTS.md in Codex
---

# Vibe Workflow: Build

Use this skill to implement the MVP from the repo instructions and planning docs.

## Default Stance

- Read `AGENTS.md` and the smallest relevant set of support docs before editing.
- Inspect the real codebase before deciding how to implement the next slice.
- Pick the smallest safe next milestone and execute it end to end.
- Do not stop for approval on every step. Pause only for decisions with real product, data, or architecture consequences.
- Verify changes before claiming progress.

## Inputs To Load

1. `AGENTS.md`
2. Relevant files in `agent_docs/`
3. `docs/PRD-*.md` and `docs/TechDesign-*.md` when needed for clarification
4. Current code, scripts, tests, and package manifests

If `AGENTS.md` is missing but planning docs exist, create a lightweight one or clearly state that you are bootstrapping from the existing docs.

## Build Loop

Follow this cycle:

1. Orient: read the current phase, next task, and repo patterns
2. Implement: make the smallest useful change that advances the MVP
3. Verify: run targeted checks, tests, linting, or browser validation as appropriate
4. Record: update `AGENTS.md` when a meaningful milestone is complete

## What Good Progress Looks Like

- One coherent slice of functionality shipped at a time
- Scope stays inside the current phase unless the user changes priority
- Tests or smoke checks are run when they exist
- Assumptions and shortcuts are documented when necessary

For frontend work, use browser-based verification when feasible before marking the feature done.

## Git And Change Hygiene

- Preserve unrelated user changes
- Avoid broad refactors unless they directly unblock the current slice
- Do not commit unless the user asks for a commit or publish step
- If a missing dependency or config issue blocks progress, fix it directly when safe and note it

## Updating `AGENTS.md`

After a meaningful milestone, refresh the state tracker:

- `Last Updated`
- `Working On`
- `Recently Completed`
- `Blocked By`

Check off roadmap items only when the work is actually verified.

## If Blocked

State the blocker plainly, explain the impact, and ask the smallest possible question that unlocks progress.

## Completion

When a phase or MVP milestone is done, summarize:

- What now works
- What you verified
- What remains for the next slice
