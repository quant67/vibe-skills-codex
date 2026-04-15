---
name: vibe-prd
description: Create a Product Requirements Document (PRD) for your MVP. Use when the user wants to define product requirements, create a PRD, or says "help me write requirements", "create PRD", or "define my product".
metadata:
  short-description: Turn an idea into a practical MVP PRD
---

# Vibe Workflow: PRD

Use this skill to turn research and rough ideas into a concrete MVP requirements document.

## Default Stance

- Read existing context first. Do not ask the user to restate what already exists in `docs/` or the chat.
- Prefer one concise discovery round over a long one-question-at-a-time interview.
- If enough context already exists, draft the PRD immediately and flag assumptions inline.
- Optimize for a buildable MVP, not a speculative full product roadmap.
- Mirror the user's working language in generated artifacts. If the user is writing in Chinese, default to Chinese unless they ask for English.

## Inputs To Read

1. `docs/research-*.md` if present
2. Existing product notes, README files, landing copy, or tickets
3. Any known constraints: deadline, budget, platform, privacy, integrations, and target audience

## Discovery

Ask only for the information that is still missing. Useful buckets:

- Product name and one-line purpose
- Primary user and their pain point
- Launch goal and success metric
- Core user flow
- Must-have launch features
- Explicit non-goals or v2 ideas
- Design direction and UX expectations
- Constraints and risks

Keep questions concrete. If the user is early-stage, guide them with examples. If they are technical, ask for tighter requirements.

## Document Standard

Write the PRD to `docs/PRD-[AppName]-MVP.md`.

Recommended structure:

1. Product overview
2. Target users
3. Problem statement
4. Jobs to be done or key user stories
5. MVP scope
6. Non-goals and deferred work
7. Success metrics
8. UX and design direction
9. Technical and operational constraints
10. Definition of done
11. Open questions and assumptions

For each must-have feature, include:

- What it does
- Why it is essential for launch
- Basic acceptance criteria

## Writing Style

- Be specific enough that the build step can act on it
- Keep scope tight
- Prefer plain language over product jargon
- Surface unresolved decisions instead of pretending they are settled

## Handoff

Finish with a compact summary of the MVP, highlight any unresolved decisions, and point to the next artifact.

Default next step: create `docs/TechDesign-[AppName]-MVP.md` with `vibe-techdesign`.
