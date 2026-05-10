---
name: figma-implement
description: 把 Figma 设计稿高保真落地为可用代码。触发条件：用户分享 Figma URL 并要求实现，或说"把这个设计做出来"/"实现这个 Figma"。
---

# Figma → 代码

把 Figma 设计节点转化为高保真代码实现。

## 流程

### 1. 获取设计上下文

从 Figma URL 提取 fileKey 和 nodeId，调用 `get_design_context`：
- URL格式: `figma.com/design/:fileKey/:fileName?node-id=:nodeId`
- nodeId 中的 `-` 转为 `:`

获取结果包含：参考代码、截图、Code Connect 映射、设计 token。

### 2. 理解设计意图

- 看截图理解视觉效果
- 检查 Code Connect：是否有已映射到代码库的组件？
- 检查设计 token：颜色/间距/字体是否有对应 CSS 变量？
- 注意设计师的标注（annotation）

### 3. 适配到项目技术栈

`get_design_context` 返回的是参考代码（React+Tailwind），必须适配：
- 项目用什么框架？（Vue/React/纯 HTML）
- 项目用什么样式方案？（Tailwind/CSS Modules/styled-components）
- 项目有设计系统/组件库吗？优先复用
- 项目的命名规范是什么？

### 4. 实现

- 结构遵循截图布局
- 尺寸/间距/颜色从设计 token 或截图中推导
- 响应式：除非设计稿明确只做固定宽度
- 交互状态：hover/active/disabled 从设计稿变体推导

### 5. 验证

- 视觉对比：实现结果 vs 设计截图
- 响应式缩放是否正常
- 交互状态是否完整

## 行为规则

- 参考代码是起点，不是终点——必须适配项目规范
- 发现 Code Connect 映射 → 直接使用已有组件
- 不要猜颜色：用设计 token 或从截图中精确取值
- 复杂组件先用 `/prototype` 验证布局方案
