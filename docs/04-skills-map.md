# 04 · skill 速查表（按场景）

来源：`anthropics/financial-services` marketplace。所有 skill 通过 `/skill-name` 调用，
或在描述对的话术下自动触发。下表只列你最可能用到的；完整列表跑 `claude plugin list`
后到 `~/.claude/plugins/marketplaces/.../skills/` 看 SKILL.md。

## 行业 / 主题研究

| skill / agent | 适合 | 触发关键词 |
|---|---|---|
| `/market-researcher`（agent） | 端到端：行业概览 + 竞争 + comps + 标的清单 + 草稿 | "行业研究"、"主题研报"、"sector primer" |
| `/sector-overview` | 行业概览（5-30 页） | "行业报告"、"sector overview"、"市场地图" |
| `/competitive-analysis` | 竞争格局 + 市场地图 + 同行对标 | "竞争分析"、"benchmark"、"market map" |
| `/idea-generation` | 主题下挑 3-5 个标的 + 一句话逻辑 | "选股"、"标的清单" |

## 标的深度研究

| skill | 适合 | 触发 |
|---|---|---|
| `/initiating-coverage` | 机构级首次覆盖 5 步流水线 | "initiating coverage"、"首次覆盖" |
| `/morning-note` | 早报 / 短评 | "morning note" |
| `/earnings-preview` | 财报前瞻 | "earnings preview" |
| `/earnings-analysis` | 财报后分析 | "earnings recap" |
| `/model-update` | 财报后更新模型 | "update the model" |
| `/thesis-tracker` | 跟踪逻辑变化 | "thesis update" |
| `/catalyst-calendar` | 催化剂日历 | "catalysts" |

## 财务建模

| skill | 适合 | 触发 |
|---|---|---|
| `/dcf-model` | DCF 估值（Excel 活模型） | "DCF"、"贴现现金流" |
| `/lbo-model` | LBO 模型 | "LBO"、"杠杆收购模型" |
| `/comps-analysis` | 可比公司估值表 | "comps"、"可比公司"、"trading multiples" |
| `/3-statement-model` | 三表模型 | "三表"、"3-statement" |
| `/audit-xls` | 审计现有 Excel 模型 | "审 Excel"、"check this model" |
| `/clean-data-xls` | 数据清洗 | "clean data" |
| `/xlsx-author` | 从头建 Excel 工作簿 | "build a spreadsheet" |

## 投行交付物

| skill | 适合 | 触发 |
|---|---|---|
| `/cim-builder` | Confidential Information Memorandum | "CIM"、"info memo" |
| `/teaser` | 教师页（1-2 页匿名介绍） | "teaser" |
| `/strip-profile` | 公司一页纸 | "strip profile"、"one-pager" |
| `/buyer-list` | 潜在买方清单 | "buyer list" |
| `/process-letter` | 流程信 | "process letter" |
| `/merger-model` | 并购模型 | "merger model"、"accretion/dilution" |
| `/datapack-builder` | 数据包打包 | "data pack" |
| `/deal-tracker` | deal pipeline 跟踪 | "deal tracker" |

## 演示文档

| skill | 适合 | 触发 |
|---|---|---|
| `/pitch-deck` | 投行 pitch 模板填充 | "pitch deck"、"投委会路演" |
| `/pptx-author` | 从头建 PPT | "build a deck" |
| `/deck-refresh` | 旧 deck 刷新数据 | "refresh this deck" |
| `/ib-check-deck` | pitchbook QC 检查 | "check this deck" |

## 子代理（不是 skill，但常用）

| 类型 | 适合 |
|---|---|
| `Explore` | 在 `private/` 大量文件中检索关键事实，不持 Web 工具，省主上下文 |
| `general-purpose` | 公网检索 + WebFetch，独立上下文 |

## 怎么知道某个 skill 具体要什么输入？

```bash
# 找到 skill 文件
find ~/.claude/plugins -name "SKILL.md" | xargs grep -l "name: dcf-model"
# 直接读
cat ~/.claude/plugins/.../skills/dcf-model/SKILL.md
```

第一段通常就是工作流和必填输入。

## 我想要的功能没有现成 skill

跑 `/skill-creator` 让 Claude 帮你写一个 — 它会面试你的需求然后吐出 SKILL.md。
模板放到 `~/.claude/skills/<your-name>/SKILL.md`，或塞进本仓库 `_template/.claude/skills/`
（项目级），之后 `git push` 给团队共享。
