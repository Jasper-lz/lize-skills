---
name: session-memory
description: 实时记忆写入协议——对话过程中每完成一个重要操作，立即写入 memory 文件，确保跨会话连续性。自动触发：完成配置变更/安装依赖/架构决策/问题排查结论/用户提供凭证后。
---

# 实时记忆写入

## 核心规则

**每完成以下任一操作，立刻写入 memory，不允许攒到后面补。**

触发条件：
- 安装新依赖
- 创建新文件/模块
- 配置变更（env、config、CI）
- 架构决策
- 问题排查结论
- 用户提供的凭证/配置信息
- 项目里程碑达成
- 用户纠正 AI 的行为（feedback 类型）

## 写入位置

按项目 CLAUDE.md 中配置的 memory 路径。通常为：
- 项目级：`.claude/projects/{project-path}/memory/`
- 全局级：`~/.claude/projects/-Users-{user}/memory/`

## 文件格式

```markdown
---
name: [简明标题]
description: [一行描述——用于判断未来是否相关]
type: [user | feedback | project | reference]
---

[内容]

**Why:** [为什么做这个决策/操作]
**How to apply:** [未来遇到类似情况怎么用这个信息]
```

## 类型选择

| 类型 | 用途 | 示例 |
|------|------|------|
| feedback | AI 行为纠正 | "不要在测试前 push" |
| project | 项目进展/状态 | "数据库 schema 已建好" |
| user | 用户背景/偏好 | "用户是设计师，偏视觉验证" |
| reference | 外部资源指针 | "Bug 跟踪在 Linear 的 INGEST 项目" |

## 索引维护

每次写入新文件后，同步更新 `MEMORY.md` 索引：
- 一行一条，格式：`- [标题](文件名.md) — 一句话钩子`
- 总行数控制在 200 行以内
- 按语义主题组织，不按时间排

## 禁止事项

- 不写代码逻辑/架构到 memory（这些可以从代码推导）
- 不写 git 历史（git log 是权威来源）
- 不写调试方案（修复在代码里，commit message 有上下文）
- 不写已经在 CLAUDE.md 里的规则
- 不写临时/当前对话才用得到的信息（用 TaskList 代替）

## 自检

每 3-5 个工具调用后自问：
> "过去这几步有没有产生新信息？如果有，写了 memory 没？"

把写 memory 当作和写代码一样的必做动作，不是收尾动作。
