# 脱敏样例报告

> ⚠️ 本文为**虚构示例**，公司、数字、URL 全部为编造，仅用于展示
> ib-research-kit 生成报告的格式与字段回填风格。

---

# Acme AI 行业研究报告

> 报告日期：2026-06-03　|　分析师：J. Smith　|　版本：v1

## 摘要

- 投资观点：增持（目标价 $120，潜在回报 +25%）
- 一句话逻辑：在企业搜索这一垂直市场，Acme 凭借专有领域语料 + 私有部署能力，
  正在把 OEM 大模型厂商的"通用搜索"压缩到 commodity，自己拿走 60% 的工作流附加值。
- 主要风险：超大模型厂商（OpenAI / Anthropic）下场做企业版；中国监管对跨境模型推理的限制。

---

## 一、公司概况

### 1.1 业务

- 主营业务：面向 Fortune 1000 的企业级 AI 搜索 + 知识合成 PaaS（src: private/IM-2026Q2.pdf:p12）
- 收入结构：订阅 76% / 实施 18% / 数据托管 6%（src: private/IM-2026Q2.pdf:p18）
- 核心产品矩阵：
  - Acme Search（旗舰，私有部署）
  - Acme Insight（多文档合成）
  - Acme Connect（与 Salesforce / Confluence / SharePoint 集成）
- 客户结构：当前 142 个 enterprise 客户，前五大占比 23%（src: private/customer-list-confidential.xlsx:Summary!B5）

### 1.2 团队与股东

- 创始人：Jane Doe（前 Google 搜索基础架构组）+ John Roe（前 Palantir 首席架构师）
- 股东结构：管理层 28% / Sequoia 19% / Andreessen 15% / 其他 38%
- 历轮融资：Seed $5M (2023) → A $30M (2024) → B $90M (2025, $750M post)

---

## 二、财务摘要

### 2.1 历史财务

| 指标 | 2023A | 2024A | 2025A |
|---|---|---|---|
| 营收 | $4.2M | $18.6M | $52.3M |
| 毛利率 | 42% | 64% | 71% |
| 净利率 | -210% | -85% | -22% |
| 经营现金流 | -$8.0M | -$12.5M | -$5.8M |

src: private/financials-2026Q2.xlsx:IS!B3:E10

### 2.2 关键运营指标（KPI）

- ARR 期末：$68M（src: private/arr-bridge.xlsx:Summary!C25）
- NDR：138%（连续 8 个季度 >130%）
- Gross-LTV/CAC：8.2x（vs 行业基准 4-5x）
- 单位经济：单客户首年 GP $145K，CAC $18K，回收期 5.7 个月

---

## 三、行业空间与驱动因素

### 3.1 市场规模

- 全球企业级 AI 搜索 / 知识合成市场 2025：$8.4 bn
  ([Gartner, 2026-04-15](https://example.com/gartner-ai-search-2026), as of 2026-05-28)
- 5 年 CAGR：34%（同上来源）
- 细分结构：金融 28% / 法律 22% / 制造 18% / 医药 15% / 其他 17%

### 3.2 驱动因素

- 政策驱动：欧盟 AI Act 推动企业内部署需求
  ([European Commission, 2026-02-12](https://example.com/eu-ai-act-impl), as of 2026-05-30)
- 技术驱动：长上下文模型成本 24 个月降 80%；RAG → agentic search 的范式迁移
- 需求驱动：知识工作者每天 19% 时间花在"找信息"，企业平均每位员工年成本 $14K
  ([McKinsey Global Institute, 2025-11](https://example.com/mgi-knowledge-work), as of 2026-05-30)

### 3.3 竞争格局

- 主要玩家：Glean、Hebbia、Microsoft Copilot for Business、Google Agentspace、Acme
  ([Forrester Wave Q1 2026](https://example.com/forrester-q1-2026), as of 2026-05-25)
- 集中度：CR3 ~58%；Acme 列第 4，市场份额 ~7%
- 标的相对位置：在"金融 + 法律"两大垂直跑前两名，靠领域语料和私有部署护城河
  （src: private/competitive-deep-dive.docx:p4-7）

---

## 四、可比公司估值

| 公司 | EV/Sales 2026E | Rule of 40 | NDR |
|---|---|---|---|
| Glean (private) | 23x | 65 | 145% |
| Hebbia (private) | 19x | 52 | 132% |
| MongoDB (public, 数据) | 11x | 38 | 118% |
| Snowflake (public) | 13x | 41 | 124% |
| Acme | **17x（推算）** | 58 | 138% |

来源：公网估值数字 [PitchBook 2026-05](https://example.com/pitchbook-mlops), as of 2026-05-28；
Acme 自身指标见私域。

---

## 五、估值

- DCF 假设：WACC 11.5%，永续增长 3.5%，2030E 营收 $480M（src: private/dcf-2026Q2.xlsx:Inputs!B5:B12）
- 目标估值：$1.4 bn EV → $120 / 股
- 可比公司中位数：18.5x EV/Sales 2026E（[PitchBook](https://example.com/pitchbook-mlops)）

---

## 六、风险

- 上行：垂直 SaaS 整合并购窗口打开，Acme 是最显眼标的之一。
- 下行：超大模型厂商下场做企业版（OpenAI Enterprise Search 已传 2026Q4 GA）。
- 监管：中国市场拓展受阻，但目前营收占比仅 4%，影响有限。

---

## 附录 A：来源清单

私域来源（5 项）：
- private/IM-2026Q2.pdf — 投资备忘录
- private/financials-2026Q2.xlsx — 三表 + KPI
- private/customer-list-confidential.xlsx — 客户结构
- private/competitive-deep-dive.docx — 竞争分析
- private/dcf-2026Q2.xlsx — DCF 模型

公网来源（5 项，含访问日期）：
- Gartner AI Search Market Size 2026, as of 2026-05-28
- European Commission AI Act Implementation, as of 2026-05-30
- McKinsey Global Institute Knowledge Work, as of 2026-05-30
- Forrester Wave Q1 2026, as of 2026-05-25
- PitchBook MLOps Vertical Valuations, as of 2026-05-28
