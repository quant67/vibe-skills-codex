# Vibe Skills for Codex

[English README](./README.md)

这是一套面向 Codex 的 `vibe-*` 工作流技能，目标是把“从想法到 MVP，再到 post-MVP 迭代”的常见路径整理成一组清晰、可组合、可维护的 skills。

这套 skills 主要覆盖：

- 从零开始的 MVP 规划
- 需求文档和技术设计
- 面向 Codex 的 `AGENTS.md` 生成
- 显式触发的构建阶段
- 已上线产品的 post-MVP 迭代

## 包含的 Skills

| Skill | 用途 | 适合什么时候用 |
| --- | --- | --- |
| `vibe-workflow` | 路由完整的 greenfield 流程 | 从零开始做产品，不确定下一步该进哪个规划阶段 |
| `vibe-research` | 做想法验证和市场研究 | 需要竞品、价格、MVP 范围判断 |
| `vibe-prd` | 生成 MVP 需求文档 | 需要一份收敛后的 PRD |
| `vibe-techdesign` | 把 PRD 变成技术方案 | 需要技术栈、架构和实现路线 |
| `vibe-agents` | 生成 Codex 友好的 repo 指令 | 想产出可执行的 `AGENTS.md` |
| `vibe-build` | 实现下一段里程碑 | 已经有 `AGENTS.md`，准备进入实现 |
| `vibe-iterate` | 规划 post-MVP 下一轮迭代 | 产品已经存在，想继续补功能或优化 |

## 工作流模型

### 从零开始

`idea -> research -> PRD -> tech design -> AGENTS -> build`

使用建议：

- 不确定下一步时，先用 `$vibe-workflow`
- 已经知道处在哪一步时，直接调用单个规划 skill

### Post-MVP 迭代

`feedback -> prioritize -> iteration brief -> optional tech note -> AGENTS update -> build`

如果 MVP 已完成、你只是想继续完善功能，不要重新走完整 greenfield 流程，直接使用 `$vibe-iterate`。

## 触发方式

有两个 skill 默认建议显式调用：

- `vibe-build`
- `vibe-iterate`

也就是说，它们更适合作为明确入口使用，而不是默认隐式路由。

## 语言行为

规划类 skill 会尽量跟随用户当前工作语言输出：

- 用户用中文，就默认输出中文工件
- 用户用英文，就默认输出英文工件

## 安装方式

### 方式 A：使用安装脚本

```bash
bash scripts/install_to_codex.sh
```

默认会把仓库中的所有 `skills/vibe-*` 安装到：

```bash
~/.codex/skills
```

如果你设置了 `CODEX_HOME`，则会安装到：

```bash
$CODEX_HOME/skills
```

### 方式 B：手动复制

把想安装的 skill 从：

```text
skills/<skill-name>
```

复制到：

```text
~/.codex/skills/<skill-name>
```

## 使用示例

### 从零开始一个 MVP

```text
Use $vibe-workflow to help me plan an MVP from scratch.
```

### 直接生成 PRD

```text
Use $vibe-prd to turn this idea into a tight MVP requirements doc.
```

### 生成 Codex repo 指令

```text
Use $vibe-agents to generate AGENTS.md for this project.
```

### 实现下一段里程碑

```text
Use $vibe-build to implement the next milestone from AGENTS.md.
```

### 规划 post-MVP 下一轮迭代

```text
Use $vibe-iterate to scope the next feature iteration for this product.
```

如果你显式调用 `$vibe-iterate` 但没有给足信息，它应先进入一个简短 intake，引导你补齐这轮迭代所需的信息，而不是直接脑补。

## 仓库结构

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

## 维护方式

建议把这个仓库当作公开版本的 source of truth。

推荐维护流程：

1. 先修改 `skills/` 下对应的 skill
2. 如果公共行为变了，同时更新 `README.md` 和 `README.zh-CN.md`
3. 用 `bash scripts/install_to_codex.sh` 重新安装到本地 Codex
4. 在 Codex 里实际测试行为
5. 当改动达到可发布状态时再提交

如果你是先改了本地 `~/.codex/skills` 版本，再想同步回仓库，可以运行：

```bash
bash scripts/sync_from_codex.sh
```

## 备注

- 这个仓库使用 MIT License 开源
