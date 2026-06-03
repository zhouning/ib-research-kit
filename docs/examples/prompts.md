# 起手提示词清单

直接复制粘贴到 Claude 里，按需要替换 `[]` 里的内容。

---

## ① 端到端写一份行业研报

```
用 /market-researcher 起一份 [行业] 的研报草稿，标的是 [公开公司名]，
私域资料在 private/，按 template/report.md 的字段交付到 output/draft-v1.md。
私域抽取派 Explore 子代理（不给 Web 工具），公网检索派 general-purpose
子代理（不给 private/ 路径）。
```

---

## ② 标的首次覆盖（机构级长报告）

```
用 /initiating-coverage 给 [公司公开名] 写一份首次覆盖报告。
- 私域资料：private/
- 公网信息：自抓
- 用 Times New Roman，最终输出 .docx 到 output/initiation-v1.docx
- 估值用 DCF + comps，DCF 假设见 private/dcf-assumptions.xlsx（如果有，否则你来推）
- 财务模型分别落在 output/model.xlsx 的 Income / Balance / Cashflow 三 sheet
按 skill 的 5-task 流程一步步来，每步前问我确认。
```

---

## ③ 投委会 pitch deck

```
基于 output/draft-v1.md，用 /pitch-deck 生成一份 12-15 页的投委会路演稿，
- 模板：template/firm-template.pptx（如果存在）
- 输出：output/pitch-v1.pptx
- 关键页：投资观点、行业空间、竞争位置、单位经济、估值、风险
- 数字必须可追溯到 draft-v1.md 的字段
完成后用 /ib-check-deck 自查一遍格式与数据。
```

---

## ④ 仅做可比公司估值表

```
用 /comps-analysis 做 [公司] 的可比公司估值表。
- 同行公司：[A, B, C, D, E]（如不确定可先跑 /idea-generation 选）
- 财务数据：永远走公网，禁止用我的私域数字
- 输出：output/comps.xlsx + output/comps-summary.md
- 报告里要标记每个数字的来源 URL 和抓取日期
```

---

## ⑤ 财报后更新模型 + 写短评

```
用 /earnings-analysis 处理 [公司] 的最新财报：
- 财报原文：private/2026Q1-earnings-call.pdf 和 private/2026Q1-press-release.pdf
- 现有模型：private/model-pre-earnings.xlsx（拷一份到 output/model-post.xlsx 再改）
- 跟踪去年的逻辑：output/notes-thesis.md
然后用 /model-update 更新模型，用 /morning-note 出一份 1 页的早评，
markdown 格式，输出到 output/morning-note.md。
```

---

## ⑥ 给一份现有 deck 做 QC

```
用 /ib-check-deck 检查 input.pptx：
- 字号一致性、对齐、配色
- 表格里的数字与 source 文件对得上吗
- 找出所有 "TBD" / "TODO" / 占位符
出一份 QC 报告到 output/qc-report.md，最严重的问题排第一。
```

---

## ⑦ 让 Claude 自校验报告

```
对 output/draft-v1.md 做自校验：
1. 随机抽 5 个 {{私.*}} 字段，从 private/ 原文核对数值与语义。
2. 抽 3 个 {{公.*}} 字段，访问 URL 验证还在线且数据一致。
3. 找所有未回填来源的事实陈述（没有 src/url 的句子）。
出一份差异报告到 output/qa-v1.md。
```

---

## ⑧ 起一个新模板（不写报告，只设计模板）

```
我要做 [行业] 的研报，但 template/report.md 里的字段不够贴合这个行业的口径。
帮我重新设计一版 template/report-v2.md：
- 保留 {{私.*}} / {{公.*}} 的占位符约定
- 加上 [行业特有 KPI 1, 2, 3]
- 估值章节加上 [行业常用估值方法]
- 行业空间章节细化到 [细分维度]
设计完先给我看大纲再写完整文件。
```

---

## ⑨ 团队协作版（多人改同一份草稿）

```
当前在 output/draft-v3.md，请：
1. 读最近的 git log（output/ 不进 git，但 template/ 和 CLAUDE.md 进），看团队同事改了哪些约定
2. 把 [同事名] 在 review/ 目录下留的批注（review/zhang-comments.md）合并进草稿
3. 冲突的地方先列出来等我决定，不要自动选
```

---

## ⑩ 让 Claude 帮你想新角度

```
我在写 [公司] 的研报，目前 output/draft-v1.md 的核心逻辑是 [一句话]。
请用 /idea-generation 跳出来想：
- 卖空逻辑会怎么挑战这个论点？
- 同行的最近 10 份卖方报告（公网搜）有哪些我没覆盖到的角度？
- 如果你是 PM，你会问 analyst 哪 5 个最尖锐的问题？
出一份 output/devil-advocate.md。
```
