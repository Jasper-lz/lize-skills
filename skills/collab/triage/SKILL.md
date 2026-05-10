---
name: triage
description: Issue 状态机管理——通过角色标签驱动 Issue 流转。触发条件：用户说"triage"/"分诊"/"看看有什么 Issue 要处理"/"这个 Issue 什么状态"。
---

# Issue 分诊

通过状态机管理 Issue 流转。

## 角色标签

**分类角色（二选一）：**
- `bug` — 东西坏了
- `enhancement` — 新功能或改进

**状态角色（五选一）：**
- `needs-triage` — 需要评估
- `needs-info` — 等待反馈
- `ready-for-agent` — 已完全明确，可交给 AI Agent
- `ready-for-human` — 需要人工实现
- `wontfix` — 不予处理

每个 Issue 应有一个分类角色 + 一个状态角色。

## 状态流转

```
未标记 → needs-triage → needs-info（等反馈）→ needs-triage
                      → ready-for-agent（可自动）
                      → ready-for-human（需人工）
                      → wontfix（关闭）
```

## 调用方式

用户自然语言描述意图：
- "看看有什么需要我处理的"
- "看看 #42"
- "把 #42 移到 ready-for-agent"

## 分诊流程

### 1. 收集上下文
读完整 Issue（正文、评论、标签）。探索相关代码。

### 2. 给建议
告诉用户分类和状态建议，附理由。等指示。

### 3. 复现（仅 Bug）
尝试复现：读步骤、追踪代码、跑测试。报告结果。

### 4. 盘问（如需要）
Issue 需要补充细节时，运行 `/grill-me` 式对话。

### 5. 执行结果
- `ready-for-agent` → 写 Agent Brief（描述 + 验收标准 + 相关文件）
- `needs-info` → 写分诊笔记（已确认的 + 还需要的）
- `wontfix` → 礼貌解释 + 关闭

## Agent Brief 模板

```markdown
## 要做什么
[端到端行为描述]

## 验收标准
- [ ] ...

## 相关文件
- [文件路径和简述]

## 注意事项
- [边缘情况/约束]
```

## Issue Tracker 支持

- GitHub Issues：`gh issue` 命令
- 飞书多维表格：`bitable_ops` MCP
- 本地：`.scratch/issues/` 目录
