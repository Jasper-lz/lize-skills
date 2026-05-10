---
name: setup-lize-skills
description: 初始化项目配置——设置 Issue Tracker、分支策略、领域词典等基础配置，供其他 Skills 消费。每个新项目首次使用前运行一次。触发条件：用户说"setup"/"初始化skills"/"配置项目"。
---

# 项目 Skills 配置

为当前项目配置其他 Skills 需要的基础信息。每个仓库只需运行一次。

## 配置流程

### 1. Issue Tracker

询问用户使用哪种 Issue 管理方式：

- **GitHub Issues** — 使用 `gh` CLI
- **飞书多维表格** — 使用 `bitable_ops` MCP，需要表格 URL
- **本地文件** — 使用 `.scratch/issues/` 目录，纯 Markdown

将选择写入 `docs/agents/config.md`：

```markdown
# Agent Configuration

## Issue Tracker
Type: github | feishu-bitable | local
URL: [如果是飞书，写多维表格 URL]

## Triage Labels
- needs-triage → [实际标签名]
- ready-for-agent → [实际标签名]
- ready-for-human → [实际标签名]
- needs-info → [实际标签名]
- wontfix → [实际标签名]
```

### 2. 分支策略

询问用户：
- 主分支名称？（main/master）
- 开发分支名称？（测试版/develop/feature-xxx）
- 有 CI/CD 吗？（Vercel/GitLab CI/无）
- 预览环境？（Vercel Preview/Staging URL/无）

追加到 `docs/agents/config.md`。

### 3. 领域词典

检查是否已有 `CONTEXT.md`：
- 有 → 跳过
- 没有 → 问用户项目中有哪些核心术语需要定义，创建初始版本

### 4. 文档目录

确认文档放置位置：
- ADR → `docs/adr/`（默认）
- PRD → Issue Tracker 或 `docs/prd/`
- 配置 → `docs/agents/`

### 5. 完成

输出配置摘要，确认无误。

## 配置文件位置

```
项目/
├── CONTEXT.md              ← 领域词典
├── docs/
│   ├── adr/               ← 架构决策
│   └── agents/
│       └── config.md      ← Skills 配置
```
