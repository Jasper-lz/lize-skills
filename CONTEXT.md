# Lize Skills

一套融合工程纪律、安全守卫、记忆管理和设计工作流的 AI Agent 行为技能包。

## 术语

**Skill**:
一个独立的 AI Agent 行为协议，以 SKILL.md 文件定义，通过 /命令 触发。
_避免使用_: 插件、扩展、prompt

**Bucket**:
Skills 的分类目录（alignment/engineering/safety/memory/design/collab/productivity）。
_避免使用_: 文件夹、分类、category

**CONTEXT.md**:
项目的领域词典文件，定义专有术语、关系和歧义解决方案。
_避免使用_: 词汇表、glossary、术语文件

**ADR (Architecture Decision Record)**:
记录重大且难逆转的技术决策的轻量文档。
_避免使用_: 设计文档、决策日志

**深模块 (Deep Module)**:
简单接口背后封装大量行为的模块。与"浅模块"（接口跟实现一样复杂）相对。
_避免使用_: 好模块、封装良好的模块

**垂直切片 (Vertical Slice)**:
贯穿所有集成层（Schema→API→UI→测试）的薄完整功能片段。
_避免使用_: 任务、ticket、水平切片

**盘问 (Grill)**:
AI 对用户的计划进行结构化深度提问，逐条厘清决策树。
_避免使用_: 访谈、问答、clarify

## 关系

- 一个 **Bucket** 包含多个 **Skill**
- 一个 **Skill** 可能引用 **CONTEXT.md** 和 **ADR**
- `/grill-with-context` 在盘问过程中更新 **CONTEXT.md** 和 **ADR**
- `/to-issues` 把 PRD 拆为多个 **垂直切片**

## 标记的歧义

- "memory" 在本仓库中指 Claude Code 的 memory/ 持久化系统，不是 session-memory Skill 本身
- "context" 既指 CONTEXT.md 文件，也指 AI 的上下文窗口——通过大写区分：CONTEXT.md vs 上下文
