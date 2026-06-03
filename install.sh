#!/usr/bin/env bash
# ib-research-kit installer (macOS / Linux)
# 装好 Anthropic 官方 financial-services 4 个 plugin，并把项目骨架放到 ~/research/_template/

set -e

# ----- 颜色 -----
RED=$'\033[31m'; GRN=$'\033[32m'; YLW=$'\033[33m'; BLU=$'\033[34m'; RST=$'\033[0m'
say() { printf "%s\n" "$*"; }
ok()  { say "${GRN}✔${RST} $*"; }
warn(){ say "${YLW}!${RST} $*"; }
err() { say "${RED}✗${RST} $*" >&2; }
hdr() { say ""; say "${BLU}== $* ==${RST}"; }

REPO_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
TEMPLATE_SRC="$REPO_DIR/_template"
TEMPLATE_DST="${HOME}/research/_template"

PLUGINS=(
  financial-analysis
  market-researcher
  equity-research
  investment-banking
)

# ----- Step 0: 检查 claude CLI -----
hdr "Step 0 · 检查 Claude Code"
if ! command -v claude >/dev/null 2>&1; then
  err "找不到 claude 命令。请先安装 Claude Code："
  say "  https://docs.claude.com/en/docs/claude-code/quickstart"
  say "  装完后重开终端，再跑一次本脚本。"
  exit 1
fi
CLAUDE_VER="$(claude --version 2>/dev/null | head -1 || echo unknown)"
ok "Claude Code 已安装：$CLAUDE_VER"

# ----- Step 1: 加 marketplace -----
hdr "Step 1 · 添加 Anthropic financial-services marketplace"
if claude plugin marketplace list 2>/dev/null | grep -q "claude-for-financial-services"; then
  ok "marketplace 已存在，跳过"
else
  if claude plugin marketplace add anthropics/financial-services; then
    ok "marketplace 添加成功"
  else
    err "marketplace 添加失败。可能是网络问题（GitHub 访问受限）。"
    say "  解决方案：配置 git 走 SSH 或代理，再重试。"
    exit 1
  fi
fi

# ----- Step 2: 装 plugin -----
hdr "Step 2 · 安装 4 个 plugin"
for p in "${PLUGINS[@]}"; do
  if claude plugin list 2>/dev/null | grep -q "${p}@claude-for-financial-services"; then
    ok "${p} 已装"
  else
    say "  装 ${p}..."
    if claude plugin install "${p}@claude-for-financial-services"; then
      ok "${p} 装好"
    else
      err "${p} 安装失败"
      exit 1
    fi
  fi
done

# ----- Step 3: 复制项目骨架 -----
hdr "Step 3 · 部署项目骨架到 ~/research/_template/"
if [[ -d "$TEMPLATE_DST" ]]; then
  warn "$TEMPLATE_DST 已存在"
  read -r -p "  覆盖？[y/N] " ans
  if [[ "$ans" =~ ^[Yy]$ ]]; then
    rm -rf "$TEMPLATE_DST"
    cp -R "$TEMPLATE_SRC" "$TEMPLATE_DST"
    ok "已覆盖"
  else
    warn "保留原样，跳过"
  fi
else
  mkdir -p "$(dirname "$TEMPLATE_DST")"
  cp -R "$TEMPLATE_SRC" "$TEMPLATE_DST"
  ok "已复制到 $TEMPLATE_DST"
fi

# ----- Done -----
hdr "完成 ✓"
cat <<EOF

下一步：起一个新项目

  ${GRN}cp -R ~/research/_template ~/research/<项目代号>${RST}
  ${GRN}cd ~/research/<项目代号>${RST}
  # 把客户/标的资料丢到 private/
  ${GRN}claude${RST}

进入 claude 后，第一句可以是：

  用 /market-researcher 起一份 [行业] 的研报草稿，标的是 [公开公司名]，
  私域资料在 private/，按 template/report.md 的字段交付到 output/draft-v1.md。

更多：见仓库 docs/02-quick-start.md 与 docs/examples/prompts.md
EOF
