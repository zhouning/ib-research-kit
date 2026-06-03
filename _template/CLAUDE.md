# 行研报告项目 — 私公隔离规则

本目录是单个标的 / 行业的报告工作区。每个新项目从仓库根目录的 `_template/` 复制一份到 `~/research/<项目代号>/`。

## 目录约定

- `private/` — 客户或标的非公开资料包（PDF、xlsx、访谈纪要、内部模型）。**视为机密**，不进入版本控制。
- `public/` — 公网抓取结果的本地缓存（每个文件首行注明 URL 和抓取日期 `as of YYYY-MM-DD`）。
- `template/` — 报告模板（带占位符）。
- `output/` — 生成的报告草稿，按版本编号 `draft-vN.md` / `.docx` / `.pptx`。

## 数据通道（强约束）

1. `private/` 下的文件内容、字段值、文件名、内部代号 **不得**作为参数出现在以下工具调用中：
   - `WebSearch.query`
   - `WebFetch.url` / `WebFetch.prompt`
   - 任何外发的 MCP 工具（不含本地的 filesystem / xlsx / pptx 类）

2. 公网检索的查询词只能使用**公开行业关键词**（公司公开名、公开产品名、行业术语）。

3. `private/` 的事实必须能回填来源 `file:line` 或 `file:p<page>`；`public/` 的事实必须附 URL + 抓取日期。模板里的占位符约定：
   - `{{私.X.Y}}` → 来源在 `private/`，回填 `_src` 字段。
   - `{{公.X.Y}}` → 来源在公网，回填 `_url` + `_date` 字段。

4. 写入仅限 `output/`。不主动 push 到任何远端、不上传到第三方服务。

## 工作流推荐

写一份完整行研报告的标准动作：

1. 把私域资料丢到 `private/`，模板放到 `template/report.md`（或保留默认）。
2. 调用 **`/market-researcher`** agent（行业 + 主题 + 一句 angle）。
3. 标的级深度信息用 **`/initiating-coverage`** 5 步流水线。
4. 财务模型用 **`/dcf-model`** / `/comps-analysis` / `/3-statement-model`。
5. 出 PPT 用 **`/pitch-deck`** 或 `/competitive-analysis`。

## 子代理分工（避免私域字段回灌公网）

- **私域抽取**：用 Explore 子代理只读 `private/`，按字段清单返回 `(value, file:line)`。它不持有 WebSearch/WebFetch 权限。
- **公网检索**：用 general-purpose 子代理只拿到"公开字段清单"，跑 WebSearch + WebFetch，返回 `(claim, URL, date)`。它读不到 `private/`。
- 主代理拿两边结果填模板，并在最后做自校验：随机抽 5 个 `{{私}}` 对照 `private/` 原文；抽 3 个 `{{公}}` 访问 URL 验证。

## 反例（绝对不要做）

- ❌ `WebSearch.query = "<标的代号> 2025 营收"` — 标的代号若属私域代号，泄密。
- ❌ 把 `private/管理层访谈.pdf` 全文塞到 WebFetch 的 prompt 里。
- ❌ 在 `output/` 之外的位置写文件（特别是 `private/`，会污染原始资料）。
