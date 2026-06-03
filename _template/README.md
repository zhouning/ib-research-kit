# <项目代号> 工作区

## 目录

```
private/    # 把客户 / 标的非公开资料丢这里（机密，不上 git）
public/     # Claude 抓取的公网信息缓存
template/   # 报告模板（{{私}} / {{公}} 占位符）
output/     # 生成的草稿
CLAUDE.md   # 私公隔离硬约束（Claude 自动读）
```

## 起手提示词

进入本目录后跑 `claude`，第一句可以是：

> 用 `/market-researcher` 起一份 [行业] 的研报草稿，标的是 [公开公司名]，私域资料在 `private/`，按 `template/report.md` 的字段交付到 `output/draft-v1.md`。私域抽取派 Explore 子代理（不给 Web 工具），公网检索派 general-purpose 子代理（不给 private/ 路径）。

更多模板见仓库 `docs/examples/prompts.md`。

## 已装的核心 skill / agent

由 `anthropics/financial-services` marketplace 提供（30+ skill），常用：

- `/market-researcher` — 行业 / 主题研究 agent，端到端
- `/initiating-coverage` — 机构级首次覆盖 5 步流水线
- `/sector-overview` `/competitive-analysis` `/comps-analysis` `/idea-generation`
- `/dcf-model` `/lbo-model` `/3-statement-model`
- `/pitch-deck` `/cim-builder` `/teaser` `/strip-profile`
- `/morning-note` `/earnings-preview` `/earnings-analysis` `/model-update`
- `/xlsx-author` `/pptx-author` `/audit-xls`

完整速查表见仓库 `docs/04-skills-map.md`。
