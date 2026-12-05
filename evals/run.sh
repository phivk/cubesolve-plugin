#!/bin/bash
# Runs the skill's eval suite from anywhere, with the settings it's meant to run with: pinned model, the pass
# threshold, the photos case's setup script, and no trust prompt (so an agent or CI can run it). Extra arguments
# pass through, e.g. `evals/run.sh --case photos --runs 1 --keep-temp`.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
exec claude plugin eval . --ablation none --model claude-sonnet-5-5 --threshold 0.8 --scaffold --trust-plugin "$@"
