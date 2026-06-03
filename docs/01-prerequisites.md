# 01 · 预备工作 — 装 Claude Code

本仓库依赖 **Claude Code CLI**。下面按系统给步骤。

## 你需要

- 一个 [Anthropic API](https://console.anthropic.com/) 账号 / Claude.ai 订阅（按官方说明走计费方式）
- 终端里能上 GitHub（国内若不通，建议提前配 SSH 或代理 — 见 [05-troubleshooting.md](05-troubleshooting.md)）

## macOS

```bash
# 推荐：Homebrew
brew install anthropic/claude-cli/claude

# 或者按官方说明用 npm / curl 装
# https://docs.claude.com/en/docs/claude-code/quickstart
```

装完后第一次跑：

```bash
claude
```

会引导你登录（浏览器跳转 Anthropic 完成 OAuth，回到终端按提示走完）。

## Windows

官方推荐 WSL2（Windows Subsystem for Linux）下装，体验最稳：

```powershell
# 在管理员 PowerShell 里
wsl --install Ubuntu
# 重启，进入 Ubuntu 后按 Linux 步骤装 claude
```

也可以直接在原生 Windows 上装 — 见官方文档。

## Linux

按发行版走包管理器，或：

```bash
curl -fsSL https://claude.com/install.sh | sh
```

## 验证

```bash
claude --version
claude plugin marketplace list
```

能看到版本号、能列出（哪怕是空的）marketplace 就过关了。

## 国内网络速记

- `git clone` GitHub HTTPS 受阻：把全局协议切到 SSH —
  ```bash
  git config --global url."git@github.com:".insteadOf "https://github.com/"
  ```
- npm 镜像：`npm config set registry https://registry.npmmirror.com`
- 装好后 `claude plugin marketplace add` 仍走 GitHub，确保上面的 SSH 替换已生效。

更多见 [05-troubleshooting.md](05-troubleshooting.md)。
