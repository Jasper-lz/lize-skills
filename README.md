# Lize Skills — AI 工程师的行为技能包

融合 Matt Pocock 的工程方法论 + 实战沉淀的安全/记忆/设计工作流，打造最完善的 AI Agent 行为规范。

## 设计理念

解决 AI 编码的四大失败模式：

| 失败模式 | 对应 Skill |
|---------|-----------|
| AI 做了但不是我想要的 | `/grill-me`、`/grill-with-context` |
| 代码写完不能跑 | `/tdd`、`/diagnose` |
| 改一处破坏多处 | `/improve-architecture`、`/simplify` |
| 重复犯同样的错 | `/session-memory`、`/context-keeper`、`/adr` |

额外覆盖：
- **安全守卫**：`/risk-guard`、`/security-scan`、`/branch-workflow`
- **设计品质**：`/figma-implement`、`/frontend-craft`、`/review-adapt`
- **协作效率**：`/feishu`、`/triage`、`/to-prd`、`/to-issues`

## 快速安装（30 秒）

### 方式 1：本地 symlink（推荐）

```bash
git clone https://github.com/lize7/lize-skills.git
cd lize-skills
bash scripts/link-skills.sh
```

重启 Claude Code 会话后生效。

### 方式 2：npx 安装

```bash
npx skills@latest add lize7/lize-skills
```

### 首次使用

在 Claude Code 中运行：
```
/setup-lize-skills
```

它会引导你配置 Issue Tracker、分支策略和领域词典。

---

## Skill 速览

### 对齐类（动手前）

| Skill | 功能 |
|-------|------|
| **[/grill-me](skills/alignment/grill-me/SKILL.md)** | 需求盘问——逐条厘清决策树，动手前先对齐 |
| **[/grill-with-context](skills/alignment/grill-with-context/SKILL.md)** | 深度盘问 + 自动更新 CONTEXT.md 和 ADR |
| **[/to-prd](skills/alignment/to-prd/SKILL.md)** | 对话合成为 PRD 文档 |
| **[/to-issues](skills/alignment/to-issues/SKILL.md)** | PRD 拆解为垂直切片 Issue |

### 工程类（动手中）

| Skill | 功能 |
|-------|------|
| **[/tdd](skills/engineering/tdd/SKILL.md)** | 红绿重构循环，一次一个垂直切片 |
| **[/diagnose](skills/engineering/diagnose/SKILL.md)** | 6 阶段调试纪律，禁止连续 Revert |
| **[/improve-architecture](skills/engineering/improve-architecture/SKILL.md)** | 架构深化，找浅模块变深模块 |
| **[/prototype](skills/engineering/prototype/SKILL.md)** | 写了就扔的验证原型 |
| **[/zoom-out](skills/engineering/zoom-out/SKILL.md)** | 跳出局部看全局模块地图 |

### 安全类（约束）

| Skill | 功能 |
|-------|------|
| **[/risk-guard](skills/safety/risk-guard/SKILL.md)** | 风险操作 ⚠️ 先确认后执行 |
| **[/security-scan](skills/safety/security-scan/SKILL.md)** | 提交前安全自检清单 |
| **[/branch-workflow](skills/safety/branch-workflow/SKILL.md)** | 分支开发 + 预览验证工作流 |

### 记忆类（持续）

| Skill | 功能 |
|-------|------|
| **[/context-keeper](skills/memory/context-keeper/SKILL.md)** | 维护 CONTEXT.md 领域词典 |
| **[/session-memory](skills/memory/session-memory/SKILL.md)** | 实时记忆写入协议 |
| **[/adr](skills/memory/adr/SKILL.md)** | 轻量架构决策记录 |

### 设计类

| Skill | 功能 |
|-------|------|
| **[/figma-implement](skills/design/figma-implement/SKILL.md)** | Figma 设计稿 → 高保真代码 |
| **[/frontend-craft](skills/design/frontend-craft/SKILL.md)** | 高质量前端构建规范 |
| **[/review-adapt](skills/design/review-adapt/SKILL.md)** | 多端适配问题审查 |

### 协作类

| Skill | 功能 |
|-------|------|
| **[/feishu](skills/collab/feishu/SKILL.md)** | 飞书文档/表格/知识库操作 |
| **[/triage](skills/collab/triage/SKILL.md)** | Issue 状态机管理 |

### 效率类

| Skill | 功能 |
|-------|------|
| **[/caveman](skills/productivity/caveman/SKILL.md)** | 极简输出，省 75% token |
| **[/simplify](skills/productivity/simplify/SKILL.md)** | 代码精简审查 |

---

## 与同类项目的区别

| | Matt Pocock Skills | Lize Skills |
|---|---|---|
| 语言 | 英文 | 中文 |
| 工程方法论 | ✅ 强 | ✅ 强（继承+增强） |
| 记忆/持续性 | ❌ 无 | ✅ session-memory + CONTEXT.md |
| 安全守卫 | ❌ 无 | ✅ risk-guard + security-scan |
| 设计工作流 | ❌ 无 | ✅ Figma + 适配审查 |
| 飞书生态 | ❌ 无 | ✅ 完整支持 |
| 多项目管理 | ❌ 无 | ✅ setup + 分项目配置 |

## 贡献

每个 Skill 是独立目录，必须包含 `SKILL.md`。参考 [CONTEXT.md](CONTEXT.md) 了解项目术语。

## License

MIT
