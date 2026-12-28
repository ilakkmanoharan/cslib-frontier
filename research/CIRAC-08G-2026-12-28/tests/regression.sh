#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 experiments/shell_census.py > /tmp/cirac08g-regression.json
cmp /tmp/cirac08g-regression.json evidence/regression.json
