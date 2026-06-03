# ib-research-kit

[![ci](https://github.com/zhouning/ib-research-kit/actions/workflows/ci.yml/badge.svg)](https://github.com/zhouning/ib-research-kit/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> Investment-banking / equity-research report kit, built on Anthropic's
> [Claude Code](https://docs.claude.com/en/docs/claude-code) +
> [financial-services](https://github.com/anthropics/financial-services) plugin suite.
> Designed for the "private deal-room data + public market intel" workflow.
>
> Audience: bankers, sell-side analysts, PE/VC associates, corp-strat teams.
> No software background required.

[中文](README.md) · English

```
   ┌─────────────────┐    ┌─────────────────┐
   │  private/       │    │  public/        │
   │  client docs    │    │  web intel      │
   │  PDF/xlsx/docx  │    │  WebSearch dump │
   └────────┬────────┘    └────────┬────────┘
            │ Read tool            │ WebSearch / WebFetch
            ▼                      ▼
     Explore subagent        general-purpose subagent
     (no Web tools)          (no private/ access)
            │                      │
            └─────────┬────────────┘
                      ▼
            Claude main agent (orchestrator)
                      │
                      ▼
         template/report.md  ──fill──▶  output/draft-vN.md
         {{私.X.Y}} / {{公.X.Y}}        provenance back-filled
```

## Why

A research report mixes two info classes:

- **Private** — non-public materials from the client / target: product specs,
  financials, customer concentration, management interview notes, internal models.
- **Public** — industry size, policy, peer multiples, news.

When you ask Claude to write the report, the hard part isn't drafting — it's
**keeping private content out of public channels**. Analysts routinely paste a
target codename + a financial question straight into a search box, leaking
deal info in one shot.

This repo gives you a turnkey working environment:

- Anthropic's 4 official finance plugins pre-installed (30+ skills covering
  DCF / comps / pitch deck / CIM / initiating coverage / sector overview / earnings).
- A hard `CLAUDE.md` rule telling Claude **never to pass `private/` content as
  parameters to WebSearch / WebFetch**.
- A report template with placeholders that auto-backfill provenance
  (`file:line` for private, `URL + as-of date` for public).
- A starter prompt library.

## Three steps to install

### Step 1 · Install Claude Code (one-time)

Follow the official guide: <https://docs.claude.com/en/docs/claude-code/quickstart>

```bash
claude --version
```

### Step 2 · Get this repo

Either download the ZIP from the GitHub page, or:

```bash
git clone https://github.com/zhouning/ib-research-kit.git
cd ib-research-kit
```

### Step 3 · Run the installer

**macOS / Linux:**

```bash
bash install.sh
```

**Windows (PowerShell):**

```powershell
powershell -ExecutionPolicy Bypass -File install.ps1
```

The script:
1. Adds the marketplace `anthropics/financial-services`.
2. Installs four plugins: `financial-analysis` / `market-researcher` /
   `equity-research` / `investment-banking`.
3. Copies the project skeleton to `~/research/_template/`.

## Starting a new project

```bash
cp -R ~/research/_template ~/research/baidu-2026Q2
cd ~/research/baidu-2026Q2
# Drop the client materials into private/
claude
```

First message into Claude:

> Use `/market-researcher` to start a sector primer on AI search, target is
> Baidu. Private materials are in `private/`. Deliver to `output/draft-v1.md`
> per the field map in `template/report.md`. Spawn an Explore subagent for
> private extraction (no Web tools) and a general-purpose subagent for public
> retrieval (no `private/` access).

## Doc map

| You want | Go to |
|---|---|
| Install / login Claude Code | [docs/01-prerequisites.md](docs/01-prerequisites.md) |
| 5-minute walkthrough | [docs/02-quick-start.md](docs/02-quick-start.md) |
| Private/public separation SOP | [docs/03-workflow.md](docs/03-workflow.md) |
| 30+ skills cheat-sheet | [docs/04-skills-map.md](docs/04-skills-map.md) |
| Troubleshooting | [docs/05-troubleshooting.md](docs/05-troubleshooting.md) |
| Prompt library | [docs/examples/prompts.md](docs/examples/prompts.md) |
| Sample report (redacted) | [docs/examples/demo-report.md](docs/examples/demo-report.md) |

## Safety

- `private/` never enters git — `.gitignore` blocks `**/private/*`.
- This repo is just installer + docs + template. All network traffic is
  handled by Claude Code under your Anthropic account's data policy.
- Outputs are analyst drafts and must be reviewed by qualified professionals.
  Not investment / legal / tax / accounting advice.

## Acknowledgements

- [Anthropic / financial-services](https://github.com/anthropics/financial-services)
  — the plugin suite this repo depends on. This repo is a thin wrapper
  (installer + private/public guardrails + report template + Chinese docs).

## License

MIT — see [LICENSE](LICENSE).
