---
name: feishu
description: 飞书协作技能——通过 MCP 管控飞书文档、知识库、多维表格、日历、任务。触发条件：用户说"飞书"/"写到飞书"/"导出到飞书"/"创建飞书文档"，或涉及飞书资源操作时。
---

# 飞书协作

通过 feishu-mcp-pro MCP Server 操作飞书全量资源。

## 可用能力

### 文档操作
- `doc_create` — 新建文档（支持 Markdown）
- `doc_read` / `doc_fetch` — 读取文档内容
- `doc_append` / `doc_update` / `doc_write` — 编辑文档
- `doc_insert` — 指定位置插入内容
- `search_docs` — 搜索文档

### 知识库
- `wiki_list_spaces` — 列出知识库
- `wiki_list_nodes` / `wiki_get_node` — 浏览节点
- `wiki_create_node` — 创建页面
- `wiki_copy_node` / `wiki_move_node` — 复制/移动

### 多维表格（Bitable）
- `bitable_ops` — 完整 CRUD：get_meta / list_records / search_records / create_record / batch_create
- 支持筛选、排序、分页
- 字段类型：文本/数字/单选/多选/日期/复选框/人员/附件

### 电子表格
- `sheet_ops` — 读写、追加、查找替换、样式设置

### 日历
- `calendar_ops` — 事件创建/查询/更新/删除、空闲忙碌查询

### 任务
- `task_ops` — 创建/完成/分配/设提醒/子任务

## 常用场景模板

### 导出分析结果到多维表格
```
1. bitable_ops(create_app) → 获取 app_token
2. bitable_ops(create_table) → 获取 table_id
3. bitable_ops(create_field) × N → 建字段
4. bitable_ops(batch_create) → 批量写入数据
```

### 写会议纪要
```
1. doc_create(title, markdown) → 创建文档
2. 返回文档链接给用户
```

### 搜索知识库内容
```
1. wiki_list_spaces → 找到目标空间
2. wiki_list_nodes(space_id) → 浏览目录
3. doc_fetch(document_id, scope="keyword") → 关键词搜索
```

## 行为规则

- 创建文档/表格后，必须返回链接给用户
- 写入飞书属于"对外可见操作"，如果内容含敏感信息需触发 risk-guard
- 优先用 `doc_fetch(scope="outline")` 了解文档结构再做精确编辑
- 多维表格操作前先 `get_meta` 获取表结构
