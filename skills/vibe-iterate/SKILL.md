---
name: vibe-iterate
description: Run a post-MVP iteration workflow for an existing product. Use when the MVP already exists and the user wants to improve features, prioritize enhancements, refine scope, or plan the next iteration before building.
metadata:
  short-description: Run post-MVP feature iteration in Codex
---

# Vibe Workflow: Iterate

Use this skill for post-MVP iteration work on an existing product.

`feedback -> prioritize -> iteration brief -> optional tech note -> AGENTS update -> build`

## Default Stance

- Assume the product already exists and inspect the current repo before proposing the next step.
- Do not restart the full greenfield workflow unless the product direction, target user, or market thesis has materially changed.
- Keep the iteration tied to real inputs: user feedback, bugs, analytics, roadmap pressure, or a concrete product goal.
- Prefer the smallest planning artifact that can safely guide the next build slice.
- If the user explicitly invokes this skill but provides little or no iteration detail, switch into guided intake mode instead of waiting passively or guessing.
- Mirror the user's working language in generated artifacts. If the user is writing in Chinese, default to Chinese unless they ask for English.

## Inputs To Load

1. `AGENTS.md`, if it exists
2. Existing planning docs in `docs/`
3. Feedback sources such as issues, tickets, notes, changelog items, or roadmap docs
4. Current code, package manifests, and recent implementation shape

If the repo has no meaningful shipped-product context, say so clearly and fall back to the normal greenfield workflow instead of pretending this is post-MVP iteration.

## Step 1: Inspect The Current Product State

Look for:

- What already ships today
- What the repo says is in progress
- What the user wants to improve next
- Whether the request is a bugfix, a small enhancement, a feature iteration, or a strategy reset

Treat folder names, branch names, and vague repo labels as weak hints only. They are never enough to define the next iteration on their own.

## Step 1.5: Iteration Readiness Gate

Before creating any new artifact, decide whether the next iteration is already clear.

You can proceed immediately if the workflow has enough information to answer all of these:

- What is changing?
- Why is it changing now?
- Who benefits from the change?
- What is explicitly out of scope for this iteration?

If the answer to any of those is still unclear, run a short discovery interview before planning.

If the user explicitly invoked `vibe-iterate` with almost no usable input, treat that as a request for help shaping the iteration. Do not respond with a vague request for “more details.” Start the guided intake immediately.

## Step 1.6: Short Discovery Interview

When the next iteration is underspecified, ask one question at a time until the next slice is clear. For each question:

- Ask only for the highest-leverage missing detail
- Give a recommended answer or default when it helps the user respond faster
- Stop as soon as the next build slice is well-scoped

Default discovery order:

1. What should improve next?
2. What is driving this change: user feedback, bugs, growth, or internal priority?
3. Who is the primary beneficiary of this iteration?
4. What counts as success for this iteration?
5. What should stay out of scope for now?

Do not ask all five automatically if earlier answers already make the iteration clear.

## Step 1.7: Guided Intake Behavior

When explicit invocation happens with missing information:

- Acknowledge that you are helping define the next post-MVP slice
- Ask the first missing question instead of asking the user to “describe everything”
- Use short, concrete prompts that are easy to answer
- Offer a recommended framing when it helps, for example “bugfix vs enhancement” or “single feature vs small bundle”
- Keep going question-by-question until the iteration mode is clear enough to plan

Good opening examples:

- “先告诉我这轮最想改善的是什么：修 bug、补功能，还是优化现有体验？”
- “如果只做一件最值得做的事，这一轮你最想改哪块？”
- “这次迭代主要是为哪类用户解决什么问题？”

## Step 2: Choose The Iteration Mode

### Mode A: Patch

Use this when the change is small, local, and already obvious.

- No new planning doc is required
- Update `AGENTS.md` with the next milestone and constraints
- Hand off directly to explicit `vibe-build`

### Mode B: Feature Iteration

Use this when the change adds or reshapes user-visible capability.

- Create `docs/Iteration-[FeatureSlug].md`
- Capture the goal, scope, success criteria, dependencies, and non-goals
- Update `AGENTS.md` to make the iteration the active build target

### Mode C: Feature Iteration With Technical Risk

Use this when the change affects schema, architecture, performance, integrations, or other cross-cutting concerns.

- Create `docs/Iteration-[FeatureSlug].md`
- Create `docs/TechNote-[FeatureSlug].md`
- Update `AGENTS.md` with the chosen implementation order and constraints

### Mode D: Strategy Reset

Use this when the request materially changes the target user, product value, or market thesis.

- Do not treat it as normal iteration
- Recommend revisiting `vibe-prd` or `vibe-research` first
- Only continue with iteration planning after the new direction is clarified

## Step 3: Iteration Artifacts

### `docs/Iteration-[FeatureSlug].md`

Keep it concise and implementation-oriented. Include:

1. What is changing
2. Why now
3. Target user or beneficiary
4. In-scope changes
5. Out-of-scope items
6. Acceptance criteria
7. Open questions or assumptions

### `docs/TechNote-[FeatureSlug].md`

Only create this when technical choices need to be locked before implementation. Include:

1. Technical goal
2. Constraints and risks
3. Chosen approach
4. Rejected alternatives if they matter
5. Testing and migration implications

## Step 4: Update AGENTS

When the iteration is clear:

- Update `AGENTS.md` so it reflects the current post-MVP milestone
- Replace stale “current state” notes with the new active slice
- Keep `AGENTS.md` as the main execution handoff for Codex

If `AGENTS.md` does not exist but the project is clearly post-MVP, create a lightweight version rather than forcing the user back through the full greenfield setup.

## Step 5: Handoff To Build

Once the next slice is well-defined:

- Recommend explicit use of `vibe-build` for implementation
- Do not assume build should begin automatically
- If the user only asked for planning, stop after the iteration artifacts and `AGENTS.md` update

## Handoff Rules

- Prefer incremental iteration over rewriting the whole plan
- Keep new docs narrowly scoped to the current slice
- Reuse existing repo context before asking the user to restate it
- Be explicit when the request is too strategic or too ambiguous for normal post-MVP iteration

## Completion

When the iteration plan is ready, summarize:

- What the next slice is
- Which artifact, if any, was created
- What was updated in `AGENTS.md`
- Whether the next action is explicit `vibe-build` or a higher-level planning reset
