---
name: vibe-techdesign
description: Create a Technical Design Document for your MVP. Use when the user wants to plan architecture, choose tech stack, or says "plan technical design", "choose tech stack", or "how should I build this".
metadata:
  short-description: Turn the PRD into a build plan and stack
---

# Vibe Workflow: Tech Design

Use this skill to convert the PRD into a realistic technical plan that Codex can build against.

## Default Stance

- Read the PRD and any existing repo structure before proposing a stack.
- Ask only about real tradeoffs that affect architecture or cost.
- Default to the simplest architecture that can ship the MVP safely.
- Recommend tools that match the user's skill level, budget, and timeline.
- Mirror the user's working language in generated artifacts. If the user is writing in Chinese, default to Chinese unless they ask for English.

## Required Context

1. `docs/PRD-*.md`
2. `docs/research-*.md` if present
3. Existing app code, package manifests, or deployment configuration if the project has already started

If no PRD exists, create or request that first unless the user explicitly wants a rough technical sketch.

## Discovery

Ask for missing decisions only when they matter. Common question areas:

- Target platform: web, mobile, desktop, or hybrid
- Team skill level and appetite for learning
- Budget for hosting and third-party services
- Core product complexity: CRUD, real-time, uploads, payments, AI, background jobs
- Data sensitivity, compliance, or security constraints
- Launch timeline and expected early scale

If the user has no preference, make a reasonable default and explain why.

## Output

Write the design to `docs/TechDesign-[AppName]-MVP.md`.

Recommended structure:

1. Recommended approach
2. Architecture overview
3. Tech stack choices with rationale
4. Project structure
5. Data model and storage
6. External services and integrations
7. Feature-by-feature implementation notes
8. Testing strategy
9. Deployment and environments
10. Cost and scaling expectations
11. Risks, tradeoffs, and open questions

## Codex-Specific Guidance

The document should be practical for an agent working in the repo:

- Prefer clear implementation phases over vague architecture prose
- Call out irreversible choices and migration costs
- Note where schema, auth, or deployment decisions can block later work
- Keep recommendations consistent with the actual repo if code already exists

## Handoff

Close with the recommended build order and the next artifact to generate.

Default next step: create Codex-first repo instructions with `vibe-agents`.
