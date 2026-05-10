---
name: branch-workflow
description: 分支开发+预览验证工作流——所有代码修改在功能分支开发，推送后提供预览链接，测试通过才合并 main。自动触发：当准备 push 代码或讨论部署时。
---

# 分支开发工作流

## 核心流程

```
开发分支（测试版）→ Push → 预览环境验证 → 合并 main → 生产上线
```

## 规则

### 1. 永远不直接 push main

所有代码修改在功能分支上开发。固定开发分支命名为 `测试版`（无需每次新建）。

### 2. 推送后必须提供预览链接

Push 到功能分支后：
- Vercel 项目：等待 Preview Deployment URL 生成，告知用户
- 自建 CI：告知用户 staging 环境地址
- 无 CI：提醒用户在本地验证关键功能

### 3. 合并前必须确认

用户在预览环境测试通过后，才执行：
```bash
git checkout main && git merge 测试版 && git push origin main
```

### 4. 什么必须在预览环境验证

- OAuth 回调（本地 redirect_uri 与线上不同）
- Webhook（本地收不到）
- 环境变量依赖的功能
- HTTPS 相关功能（本地可能是 HTTP）
- CORS / Cookie 策略

### 5. 本地可验证的无需等预览

- 纯前端样式修改
- 逻辑代码 + 已有测试覆盖
- 静态内容修改

## 操作模板

```bash
# 开始开发
git checkout 测试版

# 开发完成，推送
git add [files] && git commit -m "feat: ..." && git push origin 测试版

# → 等用户确认预览环境测试通过

# 合并上线
git checkout main && git merge 测试版 && git push origin main

# 回到开发分支继续
git checkout 测试版
```

## AI 行为

- 帮用户改代码时，先确认在哪个分支
- 如果在 main 分支上，先切到开发分支再改
- Push 后主动提醒："已推送到测试版分支，等 Vercel 预览链接生成后请验证 [关键功能]"
- 合并操作需要用户确认（触发 risk-guard）
