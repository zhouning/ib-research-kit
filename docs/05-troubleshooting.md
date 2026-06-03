# 05 · 常见报错 / 国内坑

## 找不到 `claude` 命令

```
bash: claude: command not found
```

- 没装：见 [01-prerequisites.md](01-prerequisites.md)。
- 装了但 PATH 不对：检查 `~/.zshrc` / `~/.bashrc` 里有没有 npm / brew 的 bin 路径；
  重开终端再试。
- Windows：在 PowerShell 里跑 `where.exe claude`，看安装路径是否在 `$env:Path`。

## marketplace 添加失败 — GitHub 拉不下来

```
Cloning repository... timeout / fatal: unable to access 'https://github.com/...'
```

国内常见。两种解法：

**A. 用 SSH 替代 HTTPS（推荐）：**

```bash
# 提前确认 SSH key 已加到 GitHub 账号
ssh -T git@github.com

# 全局把 https://github.com/ 替换为 git@github.com:
git config --global url."git@github.com:".insteadOf "https://github.com/"

# 重新跑
claude plugin marketplace add anthropics/financial-services
```

**B. 配代理：**

```bash
git config --global http.proxy http://127.0.0.1:7890
git config --global https.proxy http://127.0.0.1:7890
```

## `claude plugin install` 卡住

通常是 plugin 仓库子模块拉取慢。先 `Ctrl+C`，确保 marketplace 已通过 SSH/代理加成功后重试。
也可以先手 clone 到本地缓存：

```bash
cd ~/.claude/plugins/marketplaces/
ls
# 看到 claude-for-financial-services 就说明 marketplace 拉成功了
```

## `private/` 不小心被 commit 了

仓库根 `.gitignore` 已经屏蔽 `**/private/*`，但你如果在子项目目录单独 `git init` 又没继承
本仓库的 `.gitignore`，可能漏。补救：

```bash
# 把 private/ 从 git 历史里彻底删掉（破坏性，慎用）
git rm -r --cached private/
echo "private/" >> .gitignore
git commit -m "remove private/ from tracking"

# 如果已经 push 过，需要 git filter-repo 或 BFG 清历史；
# 同时通知所有协作者重 clone。
```

最稳的还是从一开始就用本仓库的 `_template/`。

## Claude 不调用我装的 skill

- 名字打错了：`/skill-name` 必须和 SKILL.md frontmatter 里的 `name:` 完全一致。
- 没启用：`claude plugin list` 看 status；
  `claude plugin enable <name>@<marketplace>` 启用。
- 自动触发不灵：每个 skill 的 `description` 里列了触发关键词，话术不沾边它就不会自动跳。
  显式调 `/skill-name` 最稳。

## Excel / PPT 输出文件打不开

skill 里的 `xlsx-author` / `pptx-author` 直接生成文件二进制。如果打不开：

- 文件大小为 0：往往是脚本提前退出。看 Claude 的对话，找最后一次工具调用的报错。
- 提示损坏：让 Claude 跑 `/audit-xls` / `/ib-check-deck` 自检并修复。

## 报告里出现明显错误的数字

养成自校验习惯（见 [03-workflow.md](03-workflow.md)）。常见原因：

- 私域字段抽取时 OCR 错位 → Read PDF 时让 Claude 用 `pages: <range>` 精读关键页面。
- 公网信息时效失配 → `template/report.md` 的占位符强制带 `{{公._date.*}}`，过期数据一看便知。
- LLM 自由发挥 → skill 提示词都强调"必须回填来源"，如果一段事实没来源，让它要么补来源要么删除。

## 感觉吃了很多 token

- 把大资料包先索引化（RAG MCP），子代理按需检索而不是全量 Read。
- 让 Explore 子代理只返回结构化抽取（字段、值、来源）而不是 dump 全文。
- 长项目跨多次会话时，把上一轮结论写进 `output/notes.md`，下次开局让 Claude 先读这份。

## 我想自定义模板 / skill / 隔离规则

- 模板：改 `template/report.md`，占位符随便加。
- 隔离规则：改 `CLAUDE.md`，每个项目可以不一样。
- 自己写 skill：在项目根建 `.claude/skills/<name>/SKILL.md`，只在本项目生效；
  或装到 `~/.claude/skills/` 全局生效。

## 还没解决？

提 issue：<https://github.com/zhouning/ib-research-kit/issues>，附上：

1. 操作系统 + `claude --version`
2. 报错完整输出
3. 你跑的命令
