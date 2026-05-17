# Finance Open Source Watchlist - 2026-05-17

这个文件是金融开源项目入口，不是把全部代码塞进一个仓库。正确做法是：在 GitHub 上逐个 fork 重要项目，保留原始仓库历史、license、upstream 关系；本地使用时再按项目安装环境。

## 第一梯队：最适合先 fork / copy / reuse

| 项目 | 用途 | 为什么值得先看 | 许可证 / 复用提醒 |
|---|---|---|---|
| [JerBouma/FinanceToolkit](https://github.com/JerBouma/FinanceToolkit) | 基本面、财务比率、估值模型、风险和表现指标 | 最贴近“分析师方法开源”：包含 DCF、WACC、DuPont、Altman Z-Score、CAPM 等 | MIT；数据常接 FinancialModelingPrep，生产使用要确认数据源授权 |
| [dgunning/edgartools](https://github.com/dgunning/edgartools) | SEC EDGAR、10-K/10-Q/8-K、XBRL、13F、Form 4 | 把 SEC filings 直接变成 Python objects 和 DataFrames；适合公司基本面、机构持仓、内幕交易、财报段落提取 | MIT；非常适合拆模块复用 |
| [ranaroussi/quantstats](https://github.com/ranaroussi/quantstats) | 策略 / 组合表现评估 | 一行生成 HTML tearsheet，含收益、回撤、Sharpe 等报告 | Apache-2.0 |
| [dcajasn/Riskfolio-Lib](https://github.com/dcajasn/Riskfolio-Lib) | 组合优化、风险平价、CVaR、Kelly、风险贡献 | 组合构建方法完整，基于 CVXPY/Pandas；适合资产配置、组合约束、风险预算 | BSD-3-Clause 为主，但仓库显示还有 unknown license 文件，商用前单独查 |
| [akfamily/akshare](https://github.com/akfamily/akshare) | A股、债券、期货、宏观等中文金融数据接口 | 国内金融数据抓取入口很全；适合补中文市场数据层 | MIT；数据来自公开网页/API，生产分发前确认数据源条款 |

## 第二梯队：研究平台 / 回测引擎

| 项目 | 用途 | 适合怎么用 | 许可证 / 复用提醒 |
|---|---|---|---|
| [OpenBB-finance/OpenBB](https://github.com/OpenBB-finance/OpenBB) | 金融数据平台、研究接口、AI agent 数据层 | 覆盖股票、期权、加密、宏观、固定收益等；适合作为外部工具/服务接入 | AGPLv3；不建议直接拆代码进闭源项目 |
| [microsoft/qlib](https://github.com/microsoft/qlib) | AI 量化研究平台 | 因子、模型训练、回测、组合优化、订单执行的完整 research pipeline | MIT；体系大，适合学架构和复用模块 |
| [QuantConnect/Lean](https://github.com/QuantConnect/Lean) | 专业事件驱动回测 / 实盘交易引擎 | 多资产、多语言、Docker/CLI；未来要接 broker 或严肃回测值得学 | Apache-2.0；C# 为主，Python 策略可用 |
| [polakowo/vectorbt](https://github.com/polakowo/vectorbt) | 快速向量化回测、批量策略实验、可视化 | 适合快速跑大量 trading idea | Apache-2.0 with Commons Clause；不能把它作为主要产品拿去卖 |
| [kernc/backtesting.py](https://github.com/kernc/backtesting.py) | 轻量 Python 回测 | API 简单，适合策略教学、快速原型 | AGPL-3.0；闭源项目直接嵌入风险高 |
| [edtechre/pybroker](https://github.com/edtechre/pybroker) | 机器学习交易策略回测 | 自带 walkforward、Numba 加速、Yahoo/Alpaca/AKShare 数据源 | 需单独查 license 文件；适合先作为研究工具 |

## 第三梯队：AI / Agent / 深度学习实验

| 项目 | 用途 | 适合怎么用 | 风险 |
|---|---|---|---|
| [TauricResearch/TradingAgents](https://github.com/TauricResearch/TradingAgents) | 多 Agent LLM 金融交易框架 | 借鉴“基本面分析师、情绪分析师、技术分析师、风险管理、组合经理”的报告/决策流水线 | 适合作为研究和报告生成架构，不要直接信号实盘 |
| [AI4Finance-Foundation/FinRL](https://github.com/AI4Finance-Foundation/FinRL) | 金融强化学习 | 学习 DRL 交易环境、agent、benchmark | 强化学习在真实市场很容易过拟合 |
| [stefan-jansen/machine-learning-for-trading](https://github.com/stefan-jansen/machine-learning-for-trading) | 机器学习交易代码和 notebook | 学习 factor research、ML4T、zipline 工作流 | 教材型代码库，复用时要挑模块 |

## 优先 fork 清单

1. `JerBouma/FinanceToolkit`
2. `dgunning/edgartools`
3. `ranaroussi/quantstats`
4. `dcajasn/Riskfolio-Lib`
5. `microsoft/qlib`
6. `akfamily/akshare`
7. `QuantConnect/Lean`
8. `TauricResearch/TradingAgents`
9. `OpenBB-finance/OpenBB`，只建议作为工具/服务接入

## 本地环境建议

最实用的本地金融分析栈：

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -U pip
pip install financetoolkit edgartools quantstats riskfolio-lib akshare
pip install openbb
```

研究型量化栈：

```bash
git clone https://github.com/microsoft/qlib.git
git clone https://github.com/QuantConnect/Lean.git
git clone https://github.com/TauricResearch/TradingAgents.git
```

## 结论

复制到 GitHub 只是保存入口，不能替代运行环境。Python 包需要虚拟环境、依赖、数据源 API key；Lean 需要 .NET / Docker；TradingAgents 需要 LLM API key；OpenBB / FinanceToolkit 的很多数据源还要单独配置授权。

许可证规则：MIT / Apache-2.0 / BSD-3-Clause 通常最适合复制、修改、内嵌，但要保留 license notice。AGPL / GPL 适合自用研究，闭源产品慎用。Commons Clause 源码可看可用，但不能把该软件本身作为主要商业产品销售。金融数据源授权与代码许可证是两件事，代码开源不等于数据可商用。
