---
name: vibe-workflow
description: Complete 5-step workflow to build an MVP from idea to launch. Use when the user wants to start a new project from scratch, go through the full workflow, or says "help me build an MVP", "start new project", or "vibe coding workflow".
metadata:
  short-description: Route the project to the next MVP workflow step
---

# Vibe Workflow

Use this skill as the router for the full MVP workflow:

`idea -> research -> PRD -> tech design -> AGENTS -> build`

## Default Stance

- Inspect the repo and resume from the current state instead of starting over.
- Do not infer the product idea from the folder name, repo name, or path alone.
- Prefer continuing the next missing step in the same turn.
- If the repo is effectively empty and the user has not provided enough product detail, start with a short discovery interview before routing into the workflow.
- Keep momentum: move the user toward a concrete file or implementation outcome.
- Keep generated artifacts in the user's working language. If the user is writing in Chinese, default to Chinese unless they ask for English.

## Step 1: Inspect State

Check for these artifacts:

- `docs/research-*.md`
- `docs/PRD-*.md`
- `docs/TechDesign-*.md`
- `AGENTS.md`
- Existing app code in `src/`, `app/`, or equivalent

Also inspect whether the repo contains meaningful product context such as:

- `README*`
- product notes, specs, or tickets
- existing landing-page copy or seeded content

Treat folder names, repo names, and bare package names as weak hints only. They are never enough on their own to establish the product idea.

## Step 1.5: Information Completeness Gate

Before routing, decide whether the workflow has enough real product context.

The workflow is ready to route immediately if at least one of these is true:

- The user prompt clearly states the product idea, target user, and core MVP scope
- Existing repo docs already describe the product in a way that can support the next artifact
- Prior workflow artifacts already exist and are consistent enough to continue

If none of the above is true, do **not** start research or draft artifacts from guesses. Instead, run a short discovery interview inspired by `grill-me`.

## Step 1.6: Short Discovery Interview

When information is incomplete, ask targeted questions one at a time until the workflow can safely start. For each question:

- Ask only for the next highest-leverage missing decision
- Give a recommended answer or default when that would help the user respond faster
- Stop asking as soon as the idea is specific enough to start the next artifact

Default discovery order:

1. What is the product, in one or two sentences?
2. Who is it for?
3. What problem does it solve?
4. What must the MVP do at launch?
5. What should be explicitly out of scope for v1?

Do not ask all five automatically if the user answers earlier questions with enough detail.

## Step 2: Route To The Next Missing Artifact

Use this default routing:

- No planning docs: start research with `vibe-research`
- Research exists but no PRD: create the PRD with `vibe-prd`
- PRD exists but no tech design: create the tech design with `vibe-techdesign`
- Tech design exists but no `AGENTS.md`: generate Codex-first repo instructions with `vibe-agents`
- `AGENTS.md` exists: recommend the next build milestone and tell the user to explicitly invoke `vibe-build` when they want implementation to begin

If the user explicitly wants to skip a step, proceed with assumptions and make the risk visible.

## Progress Tracking

When useful, report the workflow state as:

- Step 1: Research
- Step 2: PRD
- Step 3: Tech Design
- Step 4: AGENTS
- Step 5: Build

Mark the current step and the next recommended one.

## Handoff Rules

- Each step should produce a durable artifact in the repo when possible
- Summaries should mention what exists, what is missing, and what you are doing next
- Prefer asking the user to continue in plain language, for example `use vibe-prd`, rather than relying on slash-command syntax
- When planning is complete, point to explicit `vibe-build` usage instead of assuming build should begin automatically
- If the workflow is still in discovery mode, be explicit that you are clarifying product intent rather than starting artifact generation

## Completion

When the MVP is built, close the loop with:

- What artifacts were created
- What is live or working locally
- What the best next iteration should be
