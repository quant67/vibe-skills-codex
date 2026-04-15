---
name: vibe-research
description: Deep research and market validation for app ideas. Use when starting a new project, validating an idea, or when the user says "research my idea", "validate my app", or "help me start a new project".
metadata:
  short-description: Research and validate an MVP idea
---

# Vibe Workflow: Research

Use this skill to validate an app idea before writing the PRD.

## Default Stance

- Reuse repo and chat context before asking questions.
- Ask only the missing, high-leverage questions. Prefer one compact batch over a long interview.
- When current information matters, browse and cite sources.
- Once there is enough context, produce the research document instead of extending discovery.
- Mirror the user's working language in generated artifacts. If the user is writing in Chinese, default to Chinese unless they ask for English.

## What To Load First

1. Existing files in `docs/`, especially `research-*`, `PRD-*`, and `TechDesign-*`
2. Any README, landing copy, or existing code that narrows the product scope
3. User constraints already present in the chat: audience, timeline, budget, platform, and technical comfort

If research already exists, update or replace it only if that is more useful than creating a second competing draft.

## Discovery

Ask at most 5 focused questions, tailored to what is still unknown. Good question categories:

- What problem does the product solve?
- Who feels that pain most strongly?
- What similar tools or workarounds exist today?
- What makes this product meaningfully different?
- What must be true for the MVP to feel successful?
- What are the timeline and budget constraints?
- Does the user want a web app, mobile app, desktop app, or is that still open?

If the repo or chat already answers a question, skip it.

## Research Pass

Investigate the parts that meaningfully affect build decisions:

- Competitors and substitutes
- Target-user pain points and willingness to switch
- Technical approaches, integration options, and implementation complexity
- Current vendor pricing and operating costs
- Major product, market, or execution risks

Prefer:

- Official documentation for technical claims
- Official pricing pages for cost estimates
- Current product pages, review sites, or case studies for competitor signals

Keep source links so they can be cited in the output.

## Output

Write the findings to `docs/research-[AppName].md`.

Recommended structure:

1. Executive summary
2. Problem and target audience
3. Competitor and substitute landscape
4. Opportunity and differentiation
5. Technical options and build implications
6. MVP scope recommendation
7. Cost estimate
8. Risks and mitigations
9. Recommendation
10. Sources

Mark assumptions clearly when information is incomplete.

## Handoff

End with a short summary of what was learned, what remains uncertain, and the best next step.

Default next step: create `docs/PRD-[AppName]-MVP.md` with `vibe-prd`.
