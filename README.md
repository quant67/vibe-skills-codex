# Vibe Skills for Codex

[简体中文说明](./README.zh-CN.md)

A Codex-first adaptation of the `vibe-*` workflow for building MVPs and iterating on shipped products.

This repo packages a small, opinionated set of skills for:

- greenfield MVP planning
- requirements and technical design
- Codex-oriented `AGENTS.md` generation
- explicit build handoff
- post-MVP feature iteration

## Included Skills

| Skill | Purpose | When to use it |
| --- | --- | --- |
| `vibe-workflow` | Route the full greenfield workflow | Start from scratch and figure out the next planning step |
| `vibe-research` | Validate an idea and map the market | You need competitor, pricing, and MVP-scope research |
| `vibe-prd` | Turn an idea into an MVP PRD | You need a scoped requirements doc |
| `vibe-techdesign` | Turn the PRD into a technical plan | You need stack, architecture, and implementation guidance |
| `vibe-agents` | Generate Codex-friendly repo instructions | You want a strong `AGENTS.md` handoff |
| `vibe-build` | Implement the next milestone | You are ready to build from `AGENTS.md` |
| `vibe-iterate` | Plan the next post-MVP slice | The product already exists and you want to improve it |

## Workflow Model

### Greenfield

`idea -> research -> PRD -> tech design -> AGENTS -> build`

Use:

- `$vibe-workflow` when you want the router
- the individual planning skills when you already know the exact step

### Post-MVP

`feedback -> prioritize -> iteration brief -> optional tech note -> AGENTS update -> build`

Use `$vibe-iterate` when the MVP already exists and you want to plan the next slice without restarting the whole greenfield flow.

## Trigger Behavior

Some skills are designed to be explicit:

- `vibe-build` is explicit-only
- `vibe-iterate` is explicit-only

That means they should be invoked directly instead of being treated as default background routing.

## Language Behavior

Planning-oriented skills are written to mirror the user's working language.

- If the user writes in Chinese, they should default to Chinese artifacts
- If the user writes in English, they should default to English artifacts

## Installation

### Option A: Install with the helper script

```bash
bash scripts/install_to_codex.sh
```

By default this installs all `skills/vibe-*` folders into:

```bash
~/.codex/skills
```

If `CODEX_HOME` is set, the script installs into:

```bash
$CODEX_HOME/skills
```

### Option B: Copy manually

Copy any skill folder you want from:

```text
skills/<skill-name>
```

to:

```text
~/.codex/skills/<skill-name>
```

## Usage Examples

### Start a new MVP workflow

```text
Use $vibe-workflow to help me plan an MVP from scratch.
```

### Create a PRD directly

```text
Use $vibe-prd to turn this idea into a tight MVP requirements doc.
```

### Generate Codex repo instructions

```text
Use $vibe-agents to generate AGENTS.md for this project.
```

### Build the next milestone

```text
Use $vibe-build to implement the next milestone from AGENTS.md.
```

### Plan the next post-MVP iteration

```text
Use $vibe-iterate to scope the next feature iteration for this product.
```

If you explicitly invoke `$vibe-iterate` without enough detail, it should guide you through a short intake instead of guessing.

## Repo Structure

```text
skills/
  vibe-workflow/
  vibe-research/
  vibe-prd/
  vibe-techdesign/
  vibe-agents/
  vibe-build/
  vibe-iterate/
scripts/
  install_to_codex.sh
  sync_from_codex.sh
README.md
README.zh-CN.md
```

## Maintaining the Repo

This repo is intended to be the public, versioned home for the skill pack.

Recommended maintenance loop:

1. Edit the skill under `skills/`
2. Update `README.md` and `README.zh-CN.md` if public behavior changed
3. Reinstall locally with `bash scripts/install_to_codex.sh`
4. Test the behavior in Codex
5. Commit once the change is coherent and publishable

If you changed the local `~/.codex/skills` version first, sync it back with:

```bash
bash scripts/sync_from_codex.sh
```

## Notes

- This repo is released under the MIT License
