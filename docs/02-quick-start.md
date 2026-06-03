# 02 · 5 分钟跑通第一份报告

假设你已经按 [01-prerequisites.md](01-prerequisites.md) 装好 Claude Code，并且本仓库
`bash install.sh`（或 PowerShell 版）跑过一遍。下面是第一次实战。

## 1. 起一个项目

```bash
# 假设你做"AI 搜索 / 百度"研究
cp -R ~/research/_template ~/research/baidu-2026Q2
cd ~/research/baidu-2026Q2
```

## 2. 把客户/标的的非公开资料丢进去

```bash
# 任意拖动到 private/ 即可，支持 PDF / xlsx / docx / md / txt
ls private/
# 例：
# 20260520_管理层访谈纪要.pdf
# 20260601_财务模型_v3.xlsx
# 20260603_产品路线图.docx
```

## 3. 启动 Claude Code

```bash
claude
```

## 4. 第一句话（直接抄）

```
用 /market-researcher 起一份 AI 搜索 行业的研报草稿，标的是 百度，
私域资料在 private/，按 template/report.md 的字段交付到 output/draft-v1.md。
私域抽取派 Explore 子代理（不给 Web 工具），公网检索派 general-purpose
子代理（不给 private/ 路径）。
```

Claude 会做几件事：

1. 读 `CLAUDE.md`（自动），知道私公隔离规则。
2. 读 `template/report.md`，列出所有 `{{私.*}}` 与 `{{公.*}}` 字段。
3. 派 **Explore** 子代理在 `private/` 检索，返回 `(值, 文件:行号)`。
4. 同时派 **general-purpose** 子代理跑 WebSearch + WebFetch，返回 `(值, URL, 日期)`。
5. 填模板，写入 `output/draft-v1.md`。
6. 自校验：随机抽 5 个 `{{私}}` 对照原文；抽 3 个 `{{公}}` 访问 URL。

## 5. 看草稿

```bash
# 用你喜欢的工具看
open output/draft-v1.md           # macOS
# 或
code output/draft-v1.md           # VS Code
```

## 6. 让 Claude 改

直接告诉它要改什么，例如：

```
第三章行业空间补一段政策梳理，特别是 2025 年生成式 AI 服务备案管理办法之后的影响。
然后第五章 DCF 加上敏感性分析（WACC ±100bp、永续增长 ±50bp）。
```

它会用 `/sector-overview` 重写第三章对应段落、用 `/dcf-model` 在 Excel 里更新模型并把数字回填到报告。

## 7. 出 PPT

报告满意后：

```
基于 output/draft-v1.md，用 /pitch-deck 生成一份 12-15 页的投委会路演稿，
模板用我放在 template/ 下的 firm-template.pptx（如果有），输出到 output/pitch-v1.pptx。
```

## 8. 收工

```bash
# 仓库根的 .gitignore 已经屏蔽 private/ public/ output/
# 如果你想自己版本管理这个项目（仅模板和提示词），可以：
git init
git add CLAUDE.md README.md template/
git commit -m "init baidu-2026Q2"
```

## 几个常见追问

**Q：私域资料里有真敏感的数据，Claude 会不会上传？**
A：Claude Code 的请求都走你 Anthropic 账号的 API，按账户数据策略。本仓库 `CLAUDE.md`
额外加了硬约束：`private/` 内容不得作为 WebSearch/WebFetch 参数。但**最终安全责任在使用者**，
重要数据建议先脱敏。详见 [03-workflow.md](03-workflow.md)。

**Q：Skill 是怎么知道在什么时候触发的？**
A：每个 skill 在 `SKILL.md` frontmatter 写了 `description`，里面列了触发关键词。
你说"做一份 DCF"就触发 `/dcf-model`，说"comps 表"就触发 `/comps-analysis`。
也可以直接 `/skill-name` 显式调用。

**Q：写出来的内容质量？**
A：把它当**资深 associate 的草稿**。逻辑骨架、数据交叉、来源标注都已具备，
但行业判断、终稿表述、合规复核仍需要人工把关。
