#!/usr/bin/env bash
set -euo pipefail

repos=(
  "JerBouma/FinanceToolkit"
  "dgunning/edgartools"
  "ranaroussi/quantstats"
  "dcajasn/Riskfolio-Lib"
  "akfamily/akshare"
  "microsoft/qlib"
  "QuantConnect/Lean"
  "TauricResearch/TradingAgents"
  "OpenBB-finance/OpenBB"
  "polakowo/vectorbt"
  "kernc/backtesting.py"
  "edtechre/pybroker"
  "AI4Finance-Foundation/FinRL"
  "stefan-jansen/machine-learning-for-trading"
)

if ! command -v gh >/dev/null 2>&1; then
  echo "GitHub CLI is not installed. On macOS, install it with: brew install gh"
  exit 1
fi

gh auth status >/dev/null

for repo in "${repos[@]}"; do
  echo "Forking ${repo} ..."
  gh repo fork "$repo" --clone=false || true
done

echo "Done. Check your GitHub repositories page for the forks."
