# AGENTS.md

## 仓库定位

这是 `vibe-*` skills 的开源仓库，用来版本化维护一组面向 Codex 的工作流技能。

仓库中的 `skills/` 目录是开源版本的主要来源，目标是让这些技能可阅读、可安装、可迭代。

## 维护原则

1. `skills/` 是仓库内的 source of truth。
2. 如果公共行为变了，要同时更新 README 和中文 README。
3. 如果某个 skill 的触发方式、输出格式或定位变了，要一起检查对应的 `agents/openai.yaml`。
4. 新增 skill 时，命名、说明、默认 prompt 风格要与现有 `vibe-*` 保持一致。
5. 除非确实必要，不要把多个流程硬塞进一个 skill。

## 与本地 Codex 的关系

- 本地运行中的技能通常位于 `~/.codex/skills/`
- 仓库用于公开维护和发布
- 如果先改了仓库版本，需要重新安装到本地 Codex
- 如果先改了本地版本，需要同步回仓库，避免漂移

优先使用仓库里的脚本处理同步，而不是靠手工记忆。

## 文件组织

- `skills/`：开源的 skill 源码
- `scripts/install_to_codex.sh`：把仓库中的 skill 安装到本地 Codex
- `scripts/sync_from_codex.sh`：把本地 Codex 中的 `vibe-*` skill 同步回仓库
- `README.md`：英文说明
- `README.zh-CN.md`：中文说明

## 文档规则

- README 重点写清楚：这套 skills 是什么、适合谁、怎么安装、怎么使用
- README 中文和英文版本保持结构大致一致，但不要求逐句直译
- 示例 prompt 优先短、直接、可复制
- 文档里要明确说明哪些 skill 需要显式调用

## Skill 维护规则

- `vibe-workflow` 保持 greenfield 路由职责，不要继续塞 post-MVP 逻辑
- `vibe-iterate` 负责 post-MVP 迭代
- `vibe-build` 和 `vibe-iterate` 默认保持显式触发，除非有很强理由才改变
- 规划类 skill 默认跟随用户语言输出
- 当信息不足时，优先引导用户补齐，而不是靠 repo 名、目录名或模糊上下文脑补产品

## 验证规则

- 每次改 skill 后，至少检查对应 `SKILL.md` 和 `agents/openai.yaml` 是否一致
- 如果 README 里有使用方式变更，确认示例 prompt 仍然成立
- 如果新增或调整工作流边界，确认不会和现有 skill 触发语义明显重叠

## Git 规则

- 默认不自动提交
- 当仓库达到可发布或可复现状态时再提交
- 提交信息要聚焦本次 skill 或文档改动的核心
