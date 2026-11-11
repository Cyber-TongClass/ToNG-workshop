#!/usr/bin/env bash
set -euo pipefail
mode="${1:-project}"
[[ "$mode" == project || "$mode" == final ]] || { echo 'usage: bash scripts/check.sh [project|final]'; exit 2; }
python -m hybridml.environment
bash scripts/build.sh
python -m pytest -q tests/public
if [[ "$mode" == final ]]; then
    bash scripts/train.sh
    python -m hybridml.evaluate
fi
echo 'Checks passed.'
