# 03 · 私公分离写报告 SOP

本文是"为什么要分私公 + 怎么分"的完整说明。读一遍能避开 90% 的泄密坑。

## 为什么必须分

```
非公开资料           公网信息
   │                    │
   ▼                    ▼
[Read 工具]      [WebSearch / WebFetch]
   │                    │
   └────┐        ┌──────┘
        ▼        ▼
       Claude 主上下文
        │
        ▼
   生成的报告
```

风险点：**主上下文里的私域内容可能反向流到 Web 工具的 query/prompt 里**。
例如：

> 错误示范：`WebSearch.query = "百度 2026Q2 内部预测营收 320 亿元 增速"`

`320 亿元` 来自客户给的预测，发出去就失控（搜索引擎日志、缓存、第三方）。

## 三道隔离

### Door 1：硬规则（CLAUDE.md）

每个项目目录的 `CLAUDE.md` 写明：

> `private/` 下的文件内容、字段值、文件名、内部代号 **不得**作为参数出现在
> `WebSearch.query` / `WebFetch.url` / `WebFetch.prompt` / 外发 MCP 工具中。

Claude 进入项目目录会自动读这个文件，把规则纳入系统提示。

### Door 2：子代理分工（首选执行模式）

```
                 主代理（编排）
                /            \
       Explore 子代理      general-purpose 子代理
       (只读 private/)     (只持 Web 工具)
       (无 Web 工具)        (拿不到 private/ 路径)
```

为什么有效：每个子代理是一个独立上下文，Explore 子代理 **从未看到 Web 工具的工具表**，
就算它想"搜一下"也调不到。同样 general-purpose 子代理 **没有 private/ 的 Read 调用**，
不会读到非公开内容。

主代理拿两边的结构化结果（`(值, 来源)` 元组）拼模板，自身的 Web 调用最少甚至没有。

### Door 3（可选）：PreToolUse hook

进阶用户可以在 `~/.claude/settings.json` 加 hook：每次调 WebSearch/WebFetch 之前，
扫描参数是否命中 `private/` 路径片段或其内容（取首 N 字 + hash 比对）。命中就拒绝。
这是纵深防御，本仓库不强制；想配置见
<https://docs.claude.com/en/docs/claude-code/hooks>。

## 模板里的占位符约定

```markdown
## 一、公司概况
- 主营业务：{{私.业务.主营}}（src: {{私._src.业务_主营}}）

## 三、行业空间
- 规模 2025：{{公.市场.规模2025}}（{{公._url.市场规模}}, as of {{公._date.市场规模}}）
```

- `{{私.X.Y}}` → Claude 知道这字段必须从 `private/` 取，并回填 `_src` 字段（`file:line` 或 `file:p<page>`）。
- `{{公.X.Y}}` → Claude 知道走公网，回填 `_url` + `_date`。
- `{{综合.X}}` → 既需要私域口径又需要公网对照（如 comps 表里"标的 vs 同行"）。

附录 A 自动汇总两类来源清单，方便复核。

## 自校验（最后一关）

每次生成完报告，让 Claude 跑：

```
随机抽 5 个 {{私}} 字段，对照 private/ 原文确认数值/语义一致；
抽 3 个 {{公}} 字段，访问 URL 验证还在且数值一致。报告差异。
```

15 秒就能过完。养成习惯比什么都管用。

## 反例锦集

| 错法 | 正确做法 |
|---|---|
| `WebSearch "目标A 内部毛利率 65%"` | `WebSearch "[行业] 平均毛利率"`，标的口径单独从 private 取 |
| 把 `private/IM.pdf` 全文塞 WebFetch.prompt 让 LLM 对照 | 改用 Read 把 IM 进主上下文，对比信息从 public/ 已抓取的本地缓存里取 |
| 在 `private/` 里直接编辑生成新草稿 | 永远写 `output/`；`private/` 视为只读 |
| 把客户内部代号当 ticker 在公网搜 | 用公开公司名；内部代号脱敏后再放进任何 query |

## 极端敏感场景

如果资料涉及上市重组、未公告并购、监管敏感，再加两条措施：

1. **本地索引化**：用 RAG MCP（chroma / sqlite-vec）把 `private/` 索引化，
   子代理只通过 MCP 拿到"匹配片段"而不是全文，进一步降低泄露面。
2. **离线模型**：把 Claude 替换为本地 LLM（Ollama 系列）做私域抽取这一步，
   报告合成仍用 Claude；私域内容不出本机。
3. **审计**：用 hook 把所有 WebSearch/WebFetch 的 query 落本地日志，事后审计。

这些是后置选项，先把上面的 Door 1 / Door 2 + 自校验执行到位，已经能挡住绝大多数情况。
