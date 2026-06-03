# ib-research-kit installer (Windows PowerShell)
# 装好 Anthropic 官方 financial-services 4 个 plugin，并把项目骨架放到 ~/research/_template/

$ErrorActionPreference = "Stop"

function Write-Hdr($msg) { Write-Host ""; Write-Host "== $msg ==" -ForegroundColor Cyan }
function Write-Ok($msg)  { Write-Host "[ok] $msg" -ForegroundColor Green }
function Write-Wrn($msg) { Write-Host "[!]  $msg" -ForegroundColor Yellow }
function Write-Er($msg)  { Write-Host "[x]  $msg" -ForegroundColor Red }

$RepoDir     = Split-Path -Parent $MyInvocation.MyCommand.Path
$TemplateSrc = Join-Path $RepoDir "_template"
$TemplateDst = Join-Path $HOME "research\_template"

$Plugins = @(
  "financial-analysis",
  "market-researcher",
  "equity-research",
  "investment-banking"
)

# ----- Step 0 -----
Write-Hdr "Step 0 - 检查 Claude Code"
if (-not (Get-Command claude -ErrorAction SilentlyContinue)) {
  Write-Er "找不到 claude 命令。请先安装 Claude Code："
  Write-Host "  https://docs.claude.com/en/docs/claude-code/quickstart"
  exit 1
}
$ver = & claude --version 2>$null | Select-Object -First 1
Write-Ok "Claude Code 已安装：$ver"

# ----- Step 1 -----
Write-Hdr "Step 1 - 添加 Anthropic financial-services marketplace"
$mpList = & claude plugin marketplace list 2>$null
if ($mpList -match "claude-for-financial-services") {
  Write-Ok "marketplace 已存在，跳过"
} else {
  & claude plugin marketplace add anthropics/financial-services
  if ($LASTEXITCODE -ne 0) {
    Write-Er "marketplace 添加失败。可能是网络问题。"
    exit 1
  }
  Write-Ok "marketplace 添加成功"
}

# ----- Step 2 -----
Write-Hdr "Step 2 - 安装 4 个 plugin"
$plList = & claude plugin list 2>$null
foreach ($p in $Plugins) {
  if ($plList -match "$p@claude-for-financial-services") {
    Write-Ok "$p 已装"
  } else {
    Write-Host "  装 $p ..."
    & claude plugin install "$p@claude-for-financial-services"
    if ($LASTEXITCODE -ne 0) {
      Write-Er "$p 安装失败"
      exit 1
    }
    Write-Ok "$p 装好"
  }
}

# ----- Step 3 -----
Write-Hdr "Step 3 - 部署项目骨架到 $TemplateDst"
if (Test-Path $TemplateDst) {
  Write-Wrn "$TemplateDst 已存在"
  $ans = Read-Host "  覆盖？[y/N]"
  if ($ans -match "^[Yy]$") {
    Remove-Item -Recurse -Force $TemplateDst
    Copy-Item -Recurse $TemplateSrc $TemplateDst
    Write-Ok "已覆盖"
  } else {
    Write-Wrn "保留原样，跳过"
  }
} else {
  New-Item -ItemType Directory -Force -Path (Split-Path -Parent $TemplateDst) | Out-Null
  Copy-Item -Recurse $TemplateSrc $TemplateDst
  Write-Ok "已复制到 $TemplateDst"
}

Write-Hdr "完成"
@"

下一步：起一个新项目

  Copy-Item -Recurse ~/research/_template ~/research/<项目代号>
  cd ~/research/<项目代号>
  # 把客户/标的资料丢到 private/
  claude

进入 claude 后，第一句可以是：

  用 /market-researcher 起一份 [行业] 的研报草稿，标的是 [公开公司名]，
  私域资料在 private/，按 template/report.md 的字段交付到 output/draft-v1.md。

更多：见仓库 docs/02-quick-start.md 与 docs/examples/prompts.md
"@
